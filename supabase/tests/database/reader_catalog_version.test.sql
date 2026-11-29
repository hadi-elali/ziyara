begin;
create extension if not exists pgtap with schema extensions;
select no_plan();

create temporary table initial_reader_version as select version from public.reader_catalog_version;
select ok(has_table_privilege('anon', 'public.reader_catalog_version', 'select'), 'read version on first launch');
select ok(not has_table_privilege('authenticated', 'public.reader_catalog_version', 'update'), 'reader cannot change version');
select ok(not has_table_privilege('authenticated', 'public.published_reader_documents', 'insert'), 'download view is read only');

insert into public.religious_contents (id, slug, title, content_type, version, source_references, is_imported, body)
values ('catalog-fixture', 'catalog-fixture', 'Fixture', 'dua', '1', array['test'], true, 'Plain sample');
update public.religious_contents set title = 'Draft test' where id = 'catalog-fixture';
select is((select version from public.reader_catalog_version), (select version from initial_reader_version), 'draft edits leave version alone');
select is((select count(*) from public.published_reader_documents where id = 'catalog-fixture'), 0::bigint, 'even privileged readers exclude drafts');

update public.religious_contents set verification_status = 'needs_review', is_published = true where id = 'catalog-fixture';
select is((select version from public.reader_catalog_version), (select version+1 from initial_reader_version), 'publishing bumps version');
set local role anon;
select is((select body from public.published_reader_documents where id = 'catalog-fixture'), 'Plain sample', 'anon can read plain text');
reset role;
update public.religious_contents set reader_blocks = '[{"translation_en":"Edited sample"}]' where id = 'catalog-fixture';
select is((select version from public.reader_catalog_version), (select version+2 from initial_reader_version), 'published edit bumps version');
select is((select reader_blocks -> 0 ->> 'translation_en' from public.published_reader_documents where id = 'catalog-fixture'), 'Edited sample', 'edited blocks are returned');
select is((select body from public.published_reader_documents where id = 'catalog-fixture'), '', 'duplicate body is omitted');
update public.religious_contents set is_published = false where id = 'catalog-fixture';
select is((select version from public.reader_catalog_version), (select version+3 from initial_reader_version), 'withdrawal bumps version');
select is((select count(*) from public.published_reader_documents where id = 'catalog-fixture'), 0::bigint, 'withdrawn text excluded');

insert into public.religious_contents (id, slug, title, content_type, version, source_references,
  verification_status, content_policy, is_imported, is_published, body)
values ('catalog-published', 'catalog-published', 'Published fixture', 'ziyarah', '1', array['test'],
  'needs_review', 'pending_rights_review', true, true, 'Sample');
select is((select version from public.reader_catalog_version), (select version+4 from initial_reader_version), 'published insert bumps version');
delete from public.religious_contents where id in ('catalog-published', 'catalog-fixture');
select is((select version from public.reader_catalog_version), (select version+5 from initial_reader_version), 'only deletion of published text bumps version');
select * from finish();
rollback;
