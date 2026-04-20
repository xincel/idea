-- Idempotent: safe to re-run on existing Supabase projects.
-- Join by invite: bypass trip_invites RLS until user is a member.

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
