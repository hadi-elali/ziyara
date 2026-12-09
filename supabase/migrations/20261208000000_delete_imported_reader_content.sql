begin;

create function public.admin_delete_reader_content(
  p_content_id text,
  p_expected_updated_at timestamptz
) returns void
language plpgsql security definer set search_path = '' as $$
declare
  entry public.religious_contents;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if p_content_id is null or p_expected_updated_at is null then
    raise exception 'A reader document and its revision are required.' using errcode = '22023';
  end if;

  -- Use the same lock order as admin_save_reader_content.
  perform pg_advisory_xact_lock(hashtextextended('reader-content:' || p_content_id, 0));
  perform 1 from public.profiles where user_id = (select auth.uid()) and role = 'admin' for share;
  if not found then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  select * into entry from public.religious_contents where id = p_content_id for update;
  if not found then
    return;
  end if;
  if not entry.is_imported then
    raise exception 'Bundled content is managed in the source repository.' using errcode = '22023';
  end if;
  if entry.updated_at <> p_expected_updated_at then
    raise exception 'This text has changed. Reload it before deleting.' using errcode = '40001';
  end if;

  -- The foreign key removes the original import. The delete trigger versions the published catalog.
  delete from public.religious_contents where id = p_content_id;
end;
$$;

revoke all on function public.admin_delete_reader_content(text, timestamptz) from public, anon;
grant execute on function public.admin_delete_reader_content(text, timestamptz) to authenticated;

notify pgrst, 'reload schema';
commit;
