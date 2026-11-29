begin;

create table public.reader_catalog_version (
  id smallint primary key default 1 check (id = 1),
  version bigint not null default 1 check (version > 0)
);
insert into public.reader_catalog_version (id) values (1);

alter table public.reader_catalog_version enable row level security;
revoke all on public.reader_catalog_version from public, anon, authenticated;
grant select on public.reader_catalog_version to anon, authenticated;
create policy "Readers can check the catalog version" on public.reader_catalog_version
  for select to anon, authenticated using (id = 1);

create function public.bump_reader_catalog_version() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  update public.reader_catalog_version set version = version + 1 where id = 1;
  return null;
end;
$$;
revoke all on function public.bump_reader_catalog_version() from public, anon, authenticated;

create trigger reader_catalog_insert after insert on public.religious_contents
  for each row when (new.is_published) execute function public.bump_reader_catalog_version();
create trigger reader_catalog_update after update on public.religious_contents
  for each row when (old.is_published or new.is_published) execute function public.bump_reader_catalog_version();
create trigger reader_catalog_delete after delete on public.religious_contents
  for each row when (old.is_published) execute function public.bump_reader_catalog_version();
create trigger reader_catalog_truncate after truncate on public.religious_contents
  for each statement execute function public.bump_reader_catalog_version();

-- Transfer exactly one representation of each published document, even for admins.
create view public.published_reader_documents with (security_invoker = true) as
  select id, slug, title, content_type, language, notes, source_references, verification_status,
    content_policy, reviewed_by, reviewed_at, version, is_published, created_at, updated_at,
    is_imported, place_ids, source_title, source_url, translation_language, reader_blocks,
    case when reader_blocks is null then body else '' end as body
  from public.religious_contents where is_published;
revoke all on public.published_reader_documents from public, anon, authenticated;
grant select on public.published_reader_documents to anon, authenticated;

notify pgrst, 'reload schema';
commit;
