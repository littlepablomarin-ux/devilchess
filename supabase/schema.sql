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
