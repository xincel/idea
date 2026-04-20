-- Allow reading display_name for users who share at least one trip with the caller.
-- Used by the app to show collaborator names on expenses (updated_by_user_id).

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
