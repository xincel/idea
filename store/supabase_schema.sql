-- Minimal Supabase schema for sync (LWW)
-- Run in Supabase SQL editor.

create table if not exists public.trips (
  sync_id text primary key,
  client_uuid text not null,
  name text not null,
  start_date_millis bigint not null,
  end_date_millis bigint not null,
  currency text not null default 'CNY',
  total_budget_minor bigint,
  updated_at_millis bigint not null,
  deleted_at_millis bigint
);

create table if not exists public.persons (
  sync_id text primary key,
  trip_sync_id text not null references public.trips(sync_id) on delete cascade,
  name text not null,
  color_argb bigint not null default 4279083144,
  sort_order int not null default 0,
  updated_at_millis bigint not null,
  deleted_at_millis bigint
);

create table if not exists public.expenses (
  sync_id text primary key,
  trip_sync_id text not null references public.trips(sync_id) on delete cascade,
  client_uuid text not null,
  title text not null,
  category text not null,
  amount_minor bigint not null,
  day_index int not null,
  payer_person_sync_id text not null references public.persons(sync_id),
  split_type int not null,
  selected_person_sync_ids jsonb,
  created_at_millis bigint not null,
  updated_at_millis bigint not null,
  deleted_at_millis bigint
);

create table if not exists public.trip_memberships (
  id uuid primary key default gen_random_uuid(),
  trip_sync_id text not null references public.trips(sync_id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  role text not null default 'member',
  invited_by uuid references auth.users(id),
  accepted_at timestamptz,
  created_at timestamptz not null default now(),
  unique (trip_sync_id, user_id)
);

create table if not exists public.trip_invites (
  invite_code text primary key,
  trip_sync_id text not null references public.trips(sync_id) on delete cascade,
  inviter_user_id uuid not null references auth.users(id) on delete cascade,
  expires_at timestamptz,
  used_at timestamptz,
  used_by uuid references auth.users(id)
);

alter table public.trips enable row level security;
alter table public.persons enable row level security;
alter table public.expenses enable row level security;
alter table public.trip_memberships enable row level security;
alter table public.trip_invites enable row level security;

-- Membership checks must not query trip_memberships inside trip_memberships RLS (infinite recursion).
-- SECURITY DEFINER + table owner bypasses RLS for the inner SELECT.
create or replace function public.is_trip_member(p_trip_sync_id text)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.trip_memberships m
    where m.trip_sync_id = p_trip_sync_id
      and m.user_id = auth.uid()
  );
$$;

grant execute on function public.is_trip_member(text) to authenticated;

-- App sync: upsert a trip row without hitting trips RLS (INSERT/UPSERT + policy quirks in some PG/PostgREST paths).
-- Runs as function owner (bypasses RLS); still requires auth.uid().
create or replace function public.sync_upsert_trip(
  p_sync_id text,
  p_client_uuid text,
  p_name text,
  p_start_date_millis bigint,
  p_end_date_millis bigint,
  p_currency text,
  p_total_budget_minor bigint,
  p_updated_at_millis bigint,
  p_deleted_at_millis bigint
)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if auth.uid() is null then
    raise exception 'not authenticated';
  end if;

  insert into public.trips (
    sync_id,
    client_uuid,
    name,
    start_date_millis,
    end_date_millis,
    currency,
    total_budget_minor,
    updated_at_millis,
    deleted_at_millis
  )
  values (
    p_sync_id,
    p_client_uuid,
    p_name,
    p_start_date_millis,
    p_end_date_millis,
    coalesce(nullif(trim(p_currency), ''), 'CNY'),
    p_total_budget_minor,
    p_updated_at_millis,
    p_deleted_at_millis
  )
  on conflict (sync_id) do update set
    client_uuid = excluded.client_uuid,
    name = excluded.name,
    start_date_millis = excluded.start_date_millis,
    end_date_millis = excluded.end_date_millis,
    currency = excluded.currency,
    total_budget_minor = excluded.total_budget_minor,
    updated_at_millis = excluded.updated_at_millis,
    deleted_at_millis = excluded.deleted_at_millis;

  -- Owner membership in the same definer context so first sync does not depend on
  -- trip_memberships RLS (WITH CHECK / is_trip_member ordering in PostgREST).
  insert into public.trip_memberships (trip_sync_id, user_id, role, accepted_at)
  values (p_sync_id, auth.uid(), 'owner', now() at time zone 'utc')
  on conflict (trip_sync_id, user_id) do update set
    role = excluded.role,
    accepted_at = excluded.accepted_at;
end;
$$;

alter function public.sync_upsert_trip(
  text,
  text,
  text,
  bigint,
  bigint,
  text,
  bigint,
  bigint,
  bigint
) owner to postgres;

grant execute on function public.sync_upsert_trip(
  text,
  text,
  text,
  bigint,
  bigint,
  text,
  bigint,
  bigint,
  bigint
) to authenticated;

drop policy if exists "auth_rw_trips" on public.trips;
drop policy if exists "auth_rw_trips_select" on public.trips;
drop policy if exists "auth_rw_trips_update" on public.trips;
drop policy if exists "auth_rw_trips_delete" on public.trips;
drop policy if exists "trips_insert_authenticated" on public.trips;

-- First sync inserts trip before membership exists — INSERT must not require is_trip_member.
create policy "trips_insert_authenticated" on public.trips
  for insert to authenticated
  with check (true);

-- Do not use FOR ALL here: it includes INSERT and would WITH CHECK is_trip_member (false for new rows).
create policy "auth_rw_trips_select" on public.trips
  for select to authenticated
  using (public.is_trip_member(sync_id));

create policy "auth_rw_trips_update" on public.trips
  for update to authenticated
  using (public.is_trip_member(sync_id))
  with check (public.is_trip_member(sync_id));

create policy "auth_rw_trips_delete" on public.trips
  for delete to authenticated
  using (public.is_trip_member(sync_id));

drop policy if exists "auth_rw_persons" on public.persons;
create policy "auth_rw_persons" on public.persons
  for all to authenticated
  using (public.is_trip_member(trip_sync_id))
  with check (public.is_trip_member(trip_sync_id));

drop policy if exists "auth_rw_expenses" on public.expenses;
create policy "auth_rw_expenses" on public.expenses
  for all to authenticated
  using (public.is_trip_member(trip_sync_id))
  with check (public.is_trip_member(trip_sync_id));

drop policy if exists "auth_rw_memberships" on public.trip_memberships;
create policy "auth_rw_memberships" on public.trip_memberships
  for all to authenticated
  using (user_id = auth.uid() or public.is_trip_member(trip_sync_id))
  with check (user_id = auth.uid() or public.is_trip_member(trip_sync_id));

drop policy if exists "auth_rw_invites" on public.trip_invites;
create policy "auth_rw_invites" on public.trip_invites
  for all to authenticated
  using (inviter_user_id = auth.uid() or public.is_trip_member(trip_sync_id))
  with check (inviter_user_id = auth.uid() or public.is_trip_member(trip_sync_id));

-- Incremental pull: filter by trip scope + updated_at_millis (client uses .gt on updated_at_millis).
create index if not exists trips_sync_id_updated_at_millis_idx
  on public.trips (sync_id, updated_at_millis);
create index if not exists persons_trip_sync_id_updated_at_millis_idx
  on public.persons (trip_sync_id, updated_at_millis);
create index if not exists expenses_trip_sync_id_updated_at_millis_idx
  on public.expenses (trip_sync_id, updated_at_millis);

-- ---------------------------------------------------------------------------
-- VIP / profiles / activation codes / remote copy (run on new environments)
-- ---------------------------------------------------------------------------

alter table public.expenses
  add column if not exists updated_by_user_id uuid references auth.users(id);

create table if not exists public.profiles (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  vip_until timestamptz,
  created_at timestamptz not null default (now() at time zone 'utc')
);

create table if not exists public.activation_codes (
  code text primary key,
  vip_duration_days int not null check (vip_duration_days > 0),
  code_expires_at timestamptz not null,
  redeemed_at timestamptz,
  redeemed_by uuid references auth.users(id)
);

create table if not exists public.app_public_copy (
  key text not null,
  locale_tag text not null,
  body text not null,
  updated_at timestamptz not null default (now() at time zone 'utc'),
  primary key (key, locale_tag)
);

alter table public.profiles enable row level security;
alter table public.activation_codes enable row level security;
alter table public.app_public_copy enable row level security;

drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own" on public.profiles
  for select to authenticated
  using (user_id = auth.uid());

drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own" on public.profiles
  for insert to authenticated
  with check (user_id = auth.uid());

drop policy if exists "activation_codes_no_client" on public.activation_codes;
create policy "activation_codes_no_client" on public.activation_codes
  for all to authenticated
  using (false)
  with check (false);

drop policy if exists "app_public_copy_read" on public.app_public_copy;
create policy "app_public_copy_read" on public.app_public_copy
  for select to authenticated
  using (true);

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (user_id)
  values (new.id)
  on conflict (user_id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

create or replace function public.update_my_display_name(p_display_name text)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if auth.uid() is null then
    raise exception 'not authenticated';
  end if;
  insert into public.profiles (user_id, display_name)
  values (auth.uid(), nullif(trim(p_display_name), ''))
  on conflict (user_id) do update set
    display_name = excluded.display_name;
end;
$$;

alter function public.update_my_display_name(text) owner to postgres;
grant execute on function public.update_my_display_name(text) to authenticated;

create or replace function public.redeem_activation_code(p_code text)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_norm text;
  v_days int;
  v_exp timestamptz;
  v_now timestamptz := (now() at time zone 'utc');
  v_redeemed_by uuid;
  v_cur_until timestamptz;
  v_new_until timestamptz;
begin
  if auth.uid() is null then
    raise exception 'not authenticated';
  end if;

  v_norm := upper(trim(p_code));
  if v_norm = '' then
    raise exception 'activation_code_empty';
  end if;

  select c.vip_duration_days, c.code_expires_at, c.redeemed_by
  into v_days, v_exp, v_redeemed_by
  from public.activation_codes c
  where c.code = v_norm
  for update;

  if v_days is null then
    raise exception 'activation_code_not_found';
  end if;

  if v_redeemed_by is not null then
    raise exception 'activation_code_already_used';
  end if;

  if v_exp < v_now then
    raise exception 'activation_code_expired';
  end if;

  insert into public.profiles (user_id)
  values (auth.uid())
  on conflict (user_id) do nothing;

  select p.vip_until into v_cur_until
  from public.profiles p
  where p.user_id = auth.uid()
  for update;

  v_new_until := greatest(coalesce(v_cur_until, timestamptz '-infinity'), v_now)
    + make_interval(days => v_days);

  update public.profiles
  set vip_until = v_new_until
  where user_id = auth.uid();

  update public.activation_codes
  set redeemed_at = v_now,
      redeemed_by = auth.uid()
  where code = v_norm;
end;
$$;

alter function public.redeem_activation_code(text) owner to postgres;
grant execute on function public.redeem_activation_code(text) to authenticated;

-- Join by invite: must bypass trip_invites RLS (joiner is not a member until after read).
create or replace function public.accept_trip_invite(p_code text)
returns text
language plpgsql
security definer
set search_path = public
as $$
declare
  v_norm text;
  v_trip_sync_id text;
  v_used_at timestamptz;
  v_expires_at timestamptz;
begin
  if auth.uid() is null then
    raise exception 'not_authenticated';
  end if;

  v_norm := upper(trim(p_code));
  if v_norm = '' then
    raise exception 'trip_share.invite_not_found';
  end if;

  select i.trip_sync_id, i.used_at, i.expires_at
  into v_trip_sync_id, v_used_at, v_expires_at
  from public.trip_invites i
  where i.invite_code = v_norm
  for update;

  if v_trip_sync_id is null or v_trip_sync_id = '' then
    raise exception 'trip_share.invite_not_found';
  end if;

  -- Second accept / self-share: show "already in trip" before "invite already used".
  if exists (
    select 1
    from public.trip_memberships m
    where m.trip_sync_id = v_trip_sync_id
      and m.user_id = auth.uid()
  ) then
    raise exception 'trip_share.already_member';
  end if;

  if v_used_at is not null then
    raise exception 'trip_share.invite_already_used';
  end if;

  if v_expires_at is not null and v_expires_at < (now() at time zone 'utc') then
    raise exception 'trip_share.invite_expired';
  end if;

  insert into public.trip_memberships (trip_sync_id, user_id, role, accepted_at)
  values (
    v_trip_sync_id,
    auth.uid(),
    'member',
    now() at time zone 'utc'
  );

  update public.trip_invites
  set
    used_at = now() at time zone 'utc',
    used_by = auth.uid()
  where invite_code = v_norm;

  return v_trip_sync_id;
end;
$$;

alter function public.accept_trip_invite(text) owner to postgres;
grant execute on function public.accept_trip_invite(text) to authenticated;

-- Collaborator display names (same trip as caller) for expense "last edited by" UI.
create or replace function public.display_names_for_trip_mates(p_user_ids uuid[])
returns table (user_id uuid, display_name text)
language sql
stable
security definer
set search_path = public
as $$
  select p.user_id, p.display_name
  from public.profiles p
  where p.user_id = any(p_user_ids)
    and exists (
      select 1
      from public.trip_memberships m_self
      inner join public.trip_memberships m_other
        on m_self.trip_sync_id = m_other.trip_sync_id
      where m_self.user_id = auth.uid()
        and m_other.user_id = p.user_id
    );
$$;

alter function public.display_names_for_trip_mates(uuid[]) owner to postgres;

grant execute on function public.display_names_for_trip_mates(uuid[]) to authenticated;

insert into public.app_public_copy (key, locale_tag, body) values
  ('activation_help', 'en', 'Contact the operator to obtain an activation code. After purchase or promotion, you will receive a code to enter below.'),
  ('activation_help', 'zh_Hans', '请联系运营方获取激活码。购买或活动发放后，您将收到可在下方填写的激活码。'),
  ('activation_help', 'zh_Hant', '請聯絡營運方取得啟用碼。購買或活動發放後，您將收到可在下方填寫的啟用碼。'),
  ('activation_help', 'ja', '運営までお問い合わせのうえ、有効化コードを取得してください。購入またはキャンペーン後に、下に入力するコードが届きます。')
on conflict (key, locale_tag) do nothing;

-- ---------------------------------------------------------------------------
-- Plan tab sync (trip transport fields + per-day notes + reminder settings)
-- Run after initial schema. Replaces sync_upsert_trip with extended signature.
-- ---------------------------------------------------------------------------

alter table public.trips add column if not exists plan_outbound_travel_mode text;
alter table public.trips add column if not exists plan_return_travel_mode text;
alter table public.trips add column if not exists plan_outbound_at_millis bigint;
alter table public.trips add column if not exists plan_return_at_millis bigint;

create table if not exists public.trip_plan_days (
  sync_id text primary key,
  trip_sync_id text not null references public.trips(sync_id) on delete cascade,
  client_uuid text not null default '',
  day_index int not null,
  plan_text text,
  travel_mode text,
  updated_at_millis bigint not null,
  deleted_at_millis bigint
);

create table if not exists public.trip_plan_settings (
  sync_id text primary key,
  trip_sync_id text not null references public.trips(sync_id) on delete cascade,
  default_reminder_enabled boolean not null default false,
  default_reminder_hour int not null default 20,
  default_reminder_minute int not null default 0,
  updated_at_millis bigint not null
);

alter table public.trip_plan_days enable row level security;
alter table public.trip_plan_settings enable row level security;

drop policy if exists "auth_rw_trip_plan_days" on public.trip_plan_days;
create policy "auth_rw_trip_plan_days" on public.trip_plan_days
  for all to authenticated
  using (public.is_trip_member(trip_sync_id))
  with check (public.is_trip_member(trip_sync_id));

drop policy if exists "auth_rw_trip_plan_settings" on public.trip_plan_settings;
create policy "auth_rw_trip_plan_settings" on public.trip_plan_settings
  for all to authenticated
  using (public.is_trip_member(trip_sync_id))
  with check (public.is_trip_member(trip_sync_id));

create index if not exists trip_plan_days_trip_sync_id_updated_at_millis_idx
  on public.trip_plan_days (trip_sync_id, updated_at_millis);
create index if not exists trip_plan_settings_trip_sync_id_updated_at_millis_idx
  on public.trip_plan_settings (trip_sync_id, updated_at_millis);

drop function if exists public.sync_upsert_trip(
  text, text, text, bigint, bigint, text, bigint, bigint, bigint
);

create or replace function public.sync_upsert_trip(
  p_sync_id text,
  p_client_uuid text,
  p_name text,
  p_start_date_millis bigint,
  p_end_date_millis bigint,
  p_currency text,
  p_total_budget_minor bigint,
  p_updated_at_millis bigint,
  p_deleted_at_millis bigint,
  p_plan_outbound_travel_mode text default null,
  p_plan_return_travel_mode text default null,
  p_plan_outbound_at_millis bigint default null,
  p_plan_return_at_millis bigint default null
)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if auth.uid() is null then
    raise exception 'not authenticated';
  end if;

  insert into public.trips (
    sync_id,
    client_uuid,
    name,
    start_date_millis,
    end_date_millis,
    currency,
    total_budget_minor,
    updated_at_millis,
    deleted_at_millis,
    plan_outbound_travel_mode,
    plan_return_travel_mode,
    plan_outbound_at_millis,
    plan_return_at_millis
  )
  values (
    p_sync_id,
    p_client_uuid,
    p_name,
    p_start_date_millis,
    p_end_date_millis,
    coalesce(nullif(trim(p_currency), ''), 'CNY'),
    p_total_budget_minor,
    p_updated_at_millis,
    p_deleted_at_millis,
    p_plan_outbound_travel_mode,
    p_plan_return_travel_mode,
    p_plan_outbound_at_millis,
    p_plan_return_at_millis
  )
  on conflict (sync_id) do update set
    client_uuid = excluded.client_uuid,
    name = excluded.name,
    start_date_millis = excluded.start_date_millis,
    end_date_millis = excluded.end_date_millis,
    currency = excluded.currency,
    total_budget_minor = excluded.total_budget_minor,
    updated_at_millis = excluded.updated_at_millis,
    deleted_at_millis = excluded.deleted_at_millis,
    plan_outbound_travel_mode = excluded.plan_outbound_travel_mode,
    plan_return_travel_mode = excluded.plan_return_travel_mode,
    plan_outbound_at_millis = excluded.plan_outbound_at_millis,
    plan_return_at_millis = excluded.plan_return_at_millis;

  insert into public.trip_memberships (trip_sync_id, user_id, role, accepted_at)
  values (p_sync_id, auth.uid(), 'owner', now() at time zone 'utc')
  on conflict (trip_sync_id, user_id) do update set
    role = excluded.role,
    accepted_at = excluded.accepted_at;
end;
$$;

alter function public.sync_upsert_trip(
  text,
  text,
  text,
  bigint,
  bigint,
  text,
  bigint,
  bigint,
  bigint,
  text,
  text,
  bigint,
  bigint
) owner to postgres;

grant execute on function public.sync_upsert_trip(
  text,
  text,
  text,
  bigint,
  bigint,
  text,
  bigint,
  bigint,
  bigint,
  text,
  text,
  bigint,
  bigint
) to authenticated;
