-- DEVIL CHESS backend schema
-- Run this in Supabase SQL Editor after creating the project.
-- IMPORTANT: create your own admin auth user first, then promote that user's UUID
-- with the UPDATE statement in SUPABASE_SETUP.md. Never expose a service-role key.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  username text not null unique,
  role text not null default 'player' check (role in ('player','admin')),
  created_at timestamptz not null default now(),
  last_seen timestamptz,
  current_piece text,
  current_level integer,
  current_diff text,
  updated_at timestamptz not null default now()
);

create table if not exists public.attempts (
  id bigint generated always as identity primary key,
  user_id uuid not null references public.profiles(id) on delete cascade,
  piece text not null check (piece in ('peon','caballo','alfil')),
  diff text not null default '-',
  level integer not null check (level between 1 and 10),
  time_seconds numeric(8,1) not null check (time_seconds >= 0),
  deaths integer not null default 0 check (deaths >= 0),
  created_at timestamptz not null default now()
);

create index if not exists attempts_user_level_idx
  on public.attempts(user_id, piece, diff, level);
create index if not exists attempts_created_at_idx
  on public.attempts(created_at desc);

create table if not exists public.progress_entries (
  id uuid primary key default gen_random_uuid(),
  version text not null,
  entry_date date not null default current_date,
  content text not null,
  sort_order integer not null default 0,
  updated_by uuid references auth.users(id),
  updated_at timestamptz not null default now()
);

-- Keep a profile row synchronized with every new Supabase Auth account.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, username)
  values (
    new.id,
    coalesce(nullif(trim(new.raw_user_meta_data ->> 'username'), ''), split_part(new.email, '@', 1))
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.profiles
    where id = (select auth.uid()) and role = 'admin'
  );
$$;

alter table public.profiles enable row level security;
alter table public.attempts enable row level security;
alter table public.progress_entries enable row level security;

drop policy if exists "Players read own profile, admins read all" on public.profiles;
create policy "Players read own profile, admins read all"
  on public.profiles for select to authenticated
  using (id = (select auth.uid()) or public.is_admin());

drop policy if exists "Players update own activity, admins manage profiles" on public.profiles;
create policy "Players update own activity, admins manage profiles"
  on public.profiles for update to authenticated
  using (id = (select auth.uid()) or public.is_admin())
  with check (id = (select auth.uid()) or public.is_admin());

drop policy if exists "Players insert own profile" on public.profiles;
create policy "Players insert own profile"
  on public.profiles for insert to authenticated
  with check (id = (select auth.uid()));

drop policy if exists "Players read own attempts, admins read all" on public.attempts;
create policy "Players read own attempts, admins read all"
  on public.attempts for select to authenticated
  using (user_id = (select auth.uid()) or public.is_admin());

drop policy if exists "Players add own attempts" on public.attempts;
create policy "Players add own attempts"
  on public.attempts for insert to authenticated
  with check (user_id = (select auth.uid()));

drop policy if exists "Admins manage attempts" on public.attempts;
create policy "Admins manage attempts"
  on public.attempts for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

drop policy if exists "Anyone reads progress entries" on public.progress_entries;
create policy "Anyone reads progress entries"
  on public.progress_entries for select to anon, authenticated
  using (true);

drop policy if exists "Admins manage progress entries" on public.progress_entries;
create policy "Admins manage progress entries"
  on public.progress_entries for all to authenticated
  using (public.is_admin()) with check (public.is_admin());

grant usage on schema public to anon, authenticated;
grant select on public.progress_entries to anon, authenticated;
grant select, insert, update on public.profiles to authenticated;
grant select, insert on public.attempts to authenticated;
grant update, delete on public.attempts to authenticated;
grant insert, update, delete on public.progress_entries to authenticated;
grant usage, select on all sequences in schema public to authenticated;

-- Prevent a normal player from promoting their own account by editing profiles.role.
create or replace function public.protect_profile_role()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if old.role is distinct from new.role and not public.is_admin() then
    raise exception 'Only an administrator can change account roles';
  end if;
  return new;
end;
$$;

drop trigger if exists protect_profile_role_trigger on public.profiles;
create trigger protect_profile_role_trigger
  before update on public.profiles
  for each row execute procedure public.protect_profile_role();


-- One-time administrator invitation codes (store only SHA-256 hashes).
create table if not exists public.admin_invite_codes (
  code_hash text primary key,
  created_at timestamptz not null default now()
);
alter table public.admin_invite_codes enable row level security;
revoke all on public.admin_invite_codes from anon, authenticated;

-- Redeem an invitation once; role changes are performed only inside this function.
create or replace function public.redeem_admin_code(p_code text)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  v_uid uuid := auth.uid();
  v_hash text;
begin
  if v_uid is null or p_code is null or length(p_code) < 30 or length(p_code) > 100 then
    return false;
  end if;
  v_hash := encode(extensions.digest(p_code, 'sha256'), 'hex');
  delete from public.admin_invite_codes where code_hash = v_hash;
  if not found then return false; end if;
  perform set_config('app.admin_code_redeem', 'yes', true);
  update public.profiles set role = 'admin', updated_at = now() where id = v_uid;
  return found;
end;
$$;
revoke all on function public.redeem_admin_code(text) from public, anon;
revoke all on function public.redeem_admin_code(text) from public, anon, authenticated;

-- A role cannot be changed by a normal player, except by the one-use invite RPC.
create or replace function public.protect_profile_role()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if old.role is distinct from new.role
     and not public.is_admin()
     and coalesce(current_setting('app.admin_code_redeem', true), '') <> 'yes'
     and coalesce(current_setting('request.jwt.claim.role', true), '') <> 'service_role' then
    raise exception 'Only an administrator can change account roles';
  end if;
  return new;
end;
$$;

-- These functions are used internally by triggers/policies, not as public RPC endpoints.
revoke execute on function public.handle_new_user() from public, anon, authenticated;
revoke execute on function public.protect_profile_role() from public, anon, authenticated;
revoke execute on function public.is_admin() from public, anon;
grant execute on function public.is_admin() to authenticated;


-- Additional account-management fields and private admin messages.
alter table public.profiles
  add column if not exists is_banned boolean not null default false;

create table if not exists public.player_messages (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  sent_by uuid references auth.users(id) on delete set null,
  message text not null check (char_length(message) between 1 and 2000),
  created_at timestamptz not null default now(),
  read_at timestamptz
);
create index if not exists player_messages_user_created_idx
  on public.player_messages(user_id, created_at desc);

create table if not exists public.admin_audit (
  id bigint generated always as identity primary key,
  actor_id uuid,
  target_id uuid,
  action text not null,
  details jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);
create index if not exists admin_audit_target_created_idx
  on public.admin_audit(target_id, created_at desc);

alter table public.player_messages enable row level security;
alter table public.admin_audit enable row level security;

drop policy if exists "Players read their messages, admins read all" on public.player_messages;
create policy "Players read their messages, admins read all"
  on public.player_messages for select to authenticated
  using (user_id = (select auth.uid()) or public.is_admin());

drop policy if exists "Players mark their messages read" on public.player_messages;
create policy "Players mark their messages read"
  on public.player_messages for update to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

drop policy if exists "Admins send player messages" on public.player_messages;
create policy "Admins send player messages"
  on public.player_messages for insert to authenticated
  with check (public.is_admin());

drop policy if exists "Admins read audit log" on public.admin_audit;
create policy "Admins read audit log"
  on public.admin_audit for select to authenticated
  using (public.is_admin());

grant select, update on public.player_messages to authenticated;
grant insert on public.player_messages to authenticated;
grant select on public.admin_audit to authenticated;
grant usage, select on sequence public.admin_audit_id_seq to authenticated;


-- Administrative rank hierarchy. PMS is the single protected central administrator.
alter table public.profiles drop constraint if exists profiles_role_check;
alter table public.profiles add constraint profiles_role_check
  check (role in ('player','admin','privileged','central_admin'));

create unique index if not exists one_central_admin_profile
  on public.profiles ((role)) where role='central_admin';

create or replace function public.is_admin()
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists(select 1 from public.profiles
    where id=(select auth.uid()) and role in ('admin','central_admin'));
$$;

create or replace function public.is_central_admin()
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists(select 1 from public.profiles
    where id=(select auth.uid()) and role='central_admin' and username='PMS');
$$;


-- Saved level unlocks for each player's piece.
drop index if exists public.one_central_admin_profile;
alter table public.profiles
  add column if not exists unlocked_pawn_level integer not null default 1,
  add column if not exists unlocked_knight_level integer not null default 1;
alter table public.profiles drop constraint if exists profiles_unlocked_pawn_level_check;
alter table public.profiles add constraint profiles_unlocked_pawn_level_check check (unlocked_pawn_level between 1 and 10);
alter table public.profiles drop constraint if exists profiles_unlocked_knight_level_check;
alter table public.profiles add constraint profiles_unlocked_knight_level_check check (unlocked_knight_level between 1 and 10);

-- ADMIN CENTRAL is a rank, not a single hard-coded username.
create or replace function public.is_central_admin()
returns boolean language sql stable security definer set search_path = ''
as $$
  select exists(select 1 from public.profiles
    where id=(select auth.uid()) and role='central_admin');
$$;
