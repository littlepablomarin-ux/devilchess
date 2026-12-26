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

-- Automatically send a welcome message from the central admin to every new account.
create or replace function public.send_new_player_welcome()
returns trigger
language plpgsql
security definer
set search_path = ''
as $
declare
  v_admin_id uuid;
begin
  select id into v_admin_id from public.profiles where role = 'central_admin' limit 1;
  if v_admin_id is not null then
    insert into public.player_messages(user_id, sent_by, message)
    values (new.id, v_admin_id, 'Habla con el admin si encuentras algún problema o tienes sugerencias.');
  end if;
  return new;
end;
$;

drop trigger if exists on_profile_created_welcome on public.profiles;
create trigger on_profile_created_welcome
  after insert on public.profiles
  for each row execute function public.send_new_player_welcome();
revoke execute on function public.send_new_player_welcome() from public, anon, authenticated;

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


-- DEVILS, cosmetics and player-to-admin messages (v2.6)
alter table public.profiles
  add column if not exists devils integer not null default 0 check (devils >= 0),
  add column if not exists owned_cosmetics text[] not null default array['background:default','skin:default'],
  add column if not exists equipped_background text not null default 'default',
  add column if not exists equipped_skin text not null default 'default';

create table if not exists public.devil_level_rewards (
  id bigint generated always as identity primary key,
  user_id uuid not null references public.profiles(id) on delete cascade,
  piece text not null check (piece in ('pawn','knight')),
  level integer not null check (level between 1 and 10),
  difficulty text not null check (difficulty in ('easy','normal','hard')),
  reward integer not null check (reward in (5,10,20)),
  created_at timestamptz not null default now(),
  unique(user_id,piece,level)
);
alter table public.devil_level_rewards enable row level security;
revoke all on public.devil_level_rewards from anon, authenticated;
grant select on public.devil_level_rewards to authenticated;
drop policy if exists "Players read own devil rewards" on public.devil_level_rewards;
create policy "Players read own devil rewards" on public.devil_level_rewards
  for select to authenticated using (user_id = (select auth.uid()) or public.is_admin());

create or replace function public.claim_level_devils(p_piece text, p_difficulty text, p_level integer)
returns jsonb language plpgsql security definer set search_path = ''
as $$
declare v_user uuid := auth.uid(); v_reward integer; v_inserted bigint; v_balance integer;
begin
  if v_user is null then raise exception 'Debes iniciar sesión.'; end if;
  if p_piece not in ('pawn','knight') then raise exception 'Pieza no válida.'; end if;
  if p_difficulty not in ('easy','normal','hard') then raise exception 'Dificultad no válida.'; end if;
  if p_level < 1 or p_level > 10 then raise exception 'Nivel no válido.'; end if;
  v_reward := case p_difficulty when 'easy' then 5 when 'normal' then 10 else 20 end;
  insert into public.devil_level_rewards(user_id,piece,level,difficulty,reward)
  values(v_user,p_piece,p_level,p_difficulty,v_reward)
  on conflict(user_id,piece,level) do nothing returning id into v_inserted;
  if v_inserted is not null then
    update public.profiles set devils = devils + v_reward, updated_at = now() where id = v_user;
  end if;
  select devils into v_balance from public.profiles where id = v_user;
  return jsonb_build_object('awarded',coalesce(v_inserted is not null,false),'reward',case when v_inserted is not null then v_reward else 0 end,'balance',coalesce(v_balance,0));
end;
$$;
revoke all on function public.claim_level_devils(text,text,integer) from public, anon;
grant execute on function public.claim_level_devils(text,text,integer) to authenticated;

create or replace function public.purchase_cosmetic(p_item_id text)
returns jsonb language plpgsql security definer set search_path = ''
as $$
declare v_user uuid := auth.uid(); v_cost integer; v_balance integer; v_owned text[];
begin
  if v_user is null then raise exception 'Debes iniciar sesión.'; end if;
  if p_item_id='background:ember' then v_cost:=50;
  elsif p_item_id='background:frost' then v_cost:=75;
  elsif p_item_id='background:void' then v_cost:=100;
  elsif p_item_id='skin:ruby' then v_cost:=40;
  elsif p_item_id='skin:ice' then v_cost:=60;
  elsif p_item_id='skin:gold' then v_cost:=90;
  else raise exception 'Cosmético no válido.'; end if;
  select devils,owned_cosmetics into v_balance,v_owned from public.profiles where id=v_user for update;
  if p_item_id=any(coalesce(v_owned,array[]::text[])) then return jsonb_build_object('purchased',false,'reason','owned','balance',coalesce(v_balance,0)); end if;
  if coalesce(v_balance,0)<v_cost then return jsonb_build_object('purchased',false,'reason','funds','balance',coalesce(v_balance,0),'cost',v_cost); end if;
  update public.profiles set devils=devils-v_cost,owned_cosmetics=array_append(owned_cosmetics,p_item_id),updated_at=now() where id=v_user returning devils into v_balance;
  return jsonb_build_object('purchased',true,'cost',v_cost,'balance',v_balance);
end;
$$;
revoke all on function public.purchase_cosmetic(text) from public, anon;
grant execute on function public.purchase_cosmetic(text) to authenticated;

create or replace function public.equip_cosmetic(p_kind text,p_item text)
returns jsonb language plpgsql security definer set search_path = ''
as $$
declare v_user uuid := auth.uid(); v_key text; v_owned text[];
begin
  if v_user is null then raise exception 'Debes iniciar sesión.'; end if;
  if p_kind not in ('background','skin') then raise exception 'Tipo no válido.'; end if;
  if p_item not in ('default','ember','frost','void','ruby','ice','gold') then raise exception 'Cosmético no válido.'; end if;
  if p_item<>'default' and ((p_kind='background' and p_item not in ('ember','frost','void')) or (p_kind='skin' and p_item not in ('ruby','ice','gold'))) then raise exception 'Ese cosmético no pertenece a esta categoría.'; end if;
  v_key:=p_kind||':'||p_item;
  select owned_cosmetics into v_owned from public.profiles where id=v_user;
  if not (v_key=any(coalesce(v_owned,array[]::text[]))) then raise exception 'Todavía no has comprado ese cosmético.'; end if;
  if p_kind='background' then update public.profiles set equipped_background=p_item,updated_at=now() where id=v_user;
  else update public.profiles set equipped_skin=p_item,updated_at=now() where id=v_user; end if;
  return jsonb_build_object('equipped',true,'kind',p_kind,'item',p_item);
end;
$$;
revoke all on function public.equip_cosmetic(text,text) from public, anon;
grant execute on function public.equip_cosmetic(text,text) to authenticated;

create or replace function public.guard_player_economy_fields()
returns trigger language plpgsql set search_path = ''
as $$
begin
  if auth.uid()=old.id and current_user<>'postgres' and
    (new.devils is distinct from old.devils or new.owned_cosmetics is distinct from old.owned_cosmetics or
     new.equipped_background is distinct from old.equipped_background or new.equipped_skin is distinct from old.equipped_skin) then
    raise exception 'Los devils y cosméticos solo se modifican mediante las funciones del juego.';
  end if;
  return new;
end;
$$;
drop trigger if exists guard_player_economy_fields on public.profiles;
create trigger guard_player_economy_fields before update on public.profiles
for each row execute function public.guard_player_economy_fields();

drop policy if exists "Players send messages to admins" on public.player_messages;
create policy "Players send messages to admins" on public.player_messages
  for insert to authenticated with check (user_id=(select auth.uid()) and sent_by is null);

-- World leaderboard: public read-only records, written through an authenticated RPC.
create table if not exists public.world_records (
  id bigint generated always as identity primary key,
  user_id uuid not null references public.profiles(id) on delete cascade,
  username text not null,
  piece text not null check (piece in ('peon','caballo','alfil')),
  diff text not null check (diff in ('easy','normal','hard','-')),
  level integer not null check (level between 1 and 10),
  best_time numeric(8,1) not null check (best_time >= 0),
  time_at timestamptz not null default now(),
  least_deaths integer not null check (least_deaths >= 0),
  deaths_at timestamptz not null default now(),
  -- Multiple rows per player and level are intentional: every completed attempt can rank.
  check ((piece='peon' and diff in ('easy','normal','hard')) or (piece in ('caballo','alfil') and diff='-'))
);
alter table public.world_records drop constraint if exists world_records_user_id_piece_diff_level_key;
create index if not exists world_records_time_idx on public.world_records(piece,diff,level,best_time,least_deaths,time_at);
create index if not exists world_records_deaths_idx on public.world_records(piece,diff,level,least_deaths,best_time,deaths_at);
alter table public.world_records enable row level security;
revoke all on public.world_records from anon,authenticated;
grant select on public.world_records to anon,authenticated;
drop policy if exists "Anyone can read world records" on public.world_records;
create policy "Anyone can read world records" on public.world_records for select to anon,authenticated using (true);

create or replace function public.submit_world_record(p_piece text,p_diff text,p_level integer,p_time numeric,p_deaths integer)
returns jsonb language plpgsql security definer set search_path = ''
as $function$
declare
  v_user uuid := auth.uid();
  v_name text;
  v_record_id bigint;
  v_best_time numeric(8,1);
  v_time_at timestamptz;
  v_least_deaths integer;
  v_deaths_at timestamptz;
  v_time_rank integer;
  v_deaths_rank integer;
begin
  if v_user is null then raise exception 'Debes iniciar sesión.'; end if;
  if p_piece not in ('peon','caballo','alfil') then raise exception 'Ficha no válida.'; end if;
  if p_piece='peon' and p_diff not in ('easy','normal','hard') then raise exception 'Dificultad no válida.'; end if;
  if p_piece in ('caballo','alfil') and p_diff<>'-' then raise exception 'Dificultad no válida.'; end if;
  if p_level < 1 or p_level > 10 or p_time < 0 or p_deaths < 0 then raise exception 'Registro no válido.'; end if;
  select coalesce(username,'Jugador') into v_name from public.profiles where id=v_user;
  if v_name is null then raise exception 'No se encontró el perfil del jugador.'; end if;

  -- Each completed attempt is its own row, even when the same player already
  -- occupies other positions in this level's leaderboard.
  insert into public.world_records(user_id,username,piece,diff,level,best_time,time_at,least_deaths,deaths_at)
  values(v_user,v_name,p_piece,p_diff,p_level,p_time,now(),p_deaths,now())
  returning id,best_time,time_at,least_deaths,deaths_at
    into v_record_id,v_best_time,v_time_at,v_least_deaths,v_deaths_at;

  select count(*)+1 into v_time_rank from public.world_records w
    where w.piece=p_piece and w.diff=p_diff and w.level=p_level
      and (w.best_time,w.least_deaths,w.time_at,w.id)<(v_best_time,v_least_deaths,v_time_at,v_record_id);
  select count(*)+1 into v_deaths_rank from public.world_records w
    where w.piece=p_piece and w.diff=p_diff and w.level=p_level
      and (w.least_deaths,w.best_time,w.deaths_at,w.id)<(v_least_deaths,v_best_time,v_deaths_at,v_record_id);
  return jsonb_build_object('time_updated',true,'deaths_updated',true,'time_rank',v_time_rank,'deaths_rank',v_deaths_rank,'record_id',v_record_id);
end;
$function$;
revoke all on function public.submit_world_record(text,text,integer,numeric,integer) from public,anon;
grant execute on function public.submit_world_record(text,text,integer,numeric,integer) to authenticated;

-- Backfill every historical online attempt, while preserving the previous best-only rows.
insert into public.world_records(user_id,username,piece,diff,level,best_time,time_at,least_deaths,deaths_at)
select a.user_id,coalesce(p.username,'Jugador'),a.piece,a.diff,a.level,a.time_seconds,a.created_at,a.deaths,a.created_at
from public.attempts a
join public.profiles p on p.id=a.user_id
where a.piece in ('peon','caballo','alfil')
  and not exists (
    select 1 from public.world_records w
    where w.user_id=a.user_id and w.piece=a.piece and w.diff=a.diff and w.level=a.level
      and w.best_time=a.time_seconds and w.time_at=a.created_at
      and w.least_deaths=a.deaths and w.deaths_at=a.created_at
  );

-- Populate the world leaderboard from previously saved online attempts.
insert into public.world_records(user_id,username,piece,diff,level,best_time,time_at,least_deaths,deaths_at)
select keys.user_id,coalesce(p.username,'Jugador'),keys.piece,keys.diff,keys.level,
  (select a.time_seconds from public.attempts a where a.user_id=keys.user_id and a.piece=keys.piece and a.diff=keys.diff and a.level=keys.level order by a.time_seconds asc,a.created_at asc limit 1),
  (select a.created_at from public.attempts a where a.user_id=keys.user_id and a.piece=keys.piece and a.diff=keys.diff and a.level=keys.level order by a.time_seconds asc,a.created_at asc limit 1),
  (select a.deaths from public.attempts a where a.user_id=keys.user_id and a.piece=keys.piece and a.diff=keys.diff and a.level=keys.level order by a.deaths asc,a.time_seconds asc,a.created_at asc limit 1),
  (select a.created_at from public.attempts a where a.user_id=keys.user_id and a.piece=keys.piece and a.diff=keys.diff and a.level=keys.level order by a.deaths asc,a.time_seconds asc,a.created_at asc limit 1)
from (select distinct user_id,piece,diff,level from public.attempts where piece in ('peon','caballo')) keys
join public.profiles p on p.id=keys.user_id
on conflict(user_id,piece,diff,level) do nothing;


-- v2.8: Admin-managed cosmetic catalog and server-authoritative prices.
create table if not exists public.cosmetic_catalog (
  item_id text primary key,
  kind text not null check (kind in ('background','skin')),
  name text not null,
  price integer not null check (price >= 0),
  preview text not null default ''
);
alter table public.cosmetic_catalog enable row level security;
revoke all on public.cosmetic_catalog from anon, authenticated;
grant select on public.cosmetic_catalog to anon, authenticated;
drop policy if exists "Anyone can read cosmetic catalog" on public.cosmetic_catalog;
create policy "Anyone can read cosmetic catalog" on public.cosmetic_catalog
for select to anon, authenticated using (true);
insert into public.cosmetic_catalog(item_id,kind,name,price,preview) values
('background:ember','background','Brasas',50,'linear-gradient(135deg,#4a160f,#e05b28)'),
('background:frost','background','Hielo',75,'linear-gradient(135deg,#102b49,#79c9ec)'),
('background:void','background','Vacío',100,'linear-gradient(135deg,#080511,#633e8c)'),
('skin:ruby','skin','Rubí',40,'linear-gradient(135deg,#651c31,#e17b89)'),
('skin:ice','skin','Hielo',60,'linear-gradient(135deg,#28546e,#a1e5ff)'),
('skin:gold','skin','Oro',90,'linear-gradient(135deg,#76521a,#f4d36a)'),
('skin:black','skin','Negro',70,'linear-gradient(135deg,#090909,#555)'),
('skin:silver','skin','Plateado',85,'linear-gradient(135deg,#555b64,#f2f5fa)'),
('skin:crystal','skin','Cristal',120,'linear-gradient(135deg,#b9eaffaa,#ffffff55)')
on conflict(item_id) do update set kind=excluded.kind,name=excluded.name,preview=excluded.preview;

create or replace function public.purchase_cosmetic(p_item_id text)
returns jsonb language plpgsql security definer set search_path = ''
as $$
declare v_user uuid := auth.uid(); v_cost integer; v_balance integer; v_owned text[];
begin
  if v_user is null then raise exception 'Debes iniciar sesión.'; end if;
  select price into v_cost from public.cosmetic_catalog where item_id=p_item_id;
  if v_cost is null then raise exception 'Cosmético no válido.'; end if;
  select devils,owned_cosmetics into v_balance,v_owned from public.profiles where id=v_user for update;
  if p_item_id=any(coalesce(v_owned,array[]::text[])) then return jsonb_build_object('purchased',false,'reason','owned','balance',coalesce(v_balance,0)); end if;
  if coalesce(v_balance,0)<v_cost then return jsonb_build_object('purchased',false,'reason','funds','balance',coalesce(v_balance,0),'cost',v_cost); end if;
  update public.profiles set devils=devils-v_cost,owned_cosmetics=array_append(owned_cosmetics,p_item_id),updated_at=now() where id=v_user returning devils into v_balance;
  return jsonb_build_object('purchased',true,'cost',v_cost,'balance',v_balance);
end;
$$;
revoke all on function public.purchase_cosmetic(text) from public, anon;
grant execute on function public.purchase_cosmetic(text) to authenticated;

create or replace function public.equip_cosmetic(p_kind text,p_item text)
returns jsonb language plpgsql security definer set search_path = ''
as $$
declare v_key text; v_owned text[];
begin
  if auth.uid() is null then raise exception 'Debes iniciar sesión.'; end if;
  if p_kind not in ('background','skin') then raise exception 'Tipo no válido.'; end if;
  if p_item<>'default' and not exists(select 1 from public.cosmetic_catalog where item_id=p_kind||':'||p_item and kind=p_kind) then
    raise exception 'Cosmético no válido.';
  end if;
  v_key:=p_kind||':'||p_item;
  select owned_cosmetics into v_owned from public.profiles where id=auth.uid();
  if not (v_key=any(coalesce(v_owned,array[]::text[]))) then raise exception 'Todavía no has comprado ese cosmético.'; end if;
  if p_kind='background' then update public.profiles set equipped_background=p_item,updated_at=now() where id=auth.uid();
  else update public.profiles set equipped_skin=p_item,updated_at=now() where id=auth.uid(); end if;
  return jsonb_build_object('equipped',true,'kind',p_kind,'item',p_item);
end;
$$;
revoke all on function public.equip_cosmetic(text,text) from public, anon;
grant execute on function public.equip_cosmetic(text,text) to authenticated;
