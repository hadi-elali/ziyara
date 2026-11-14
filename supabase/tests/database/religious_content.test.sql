begin;
create extension if not exists pgtap with schema extensions;
select no_plan();

select has_table('public', 'religious_contents', 'complete documents have one table');
select hasnt_table('public', 'religious_text_paragraphs', 'paragraph records are removed');
select has_column('public', 'religious_contents', 'body', 'whole text has a plain text column');
select has_column('public', 'religious_contents', 'translation_language', 'plain translations have an explicit language');
select has_column('public', 'religious_contents', 'reader_blocks', 'edited layout stays within the same document');
select ok(has_table_privilege('anon', 'public.religious_contents', 'select'), 'published documents remain readable');
select ok(not has_table_privilege('anon', 'public.religious_contents', 'insert'), 'anonymous document writes remain denied');
select ok(not has_table_privilege('authenticated', 'public.religious_contents', 'update'), 'reader document writes remain denied');

select throws_ok($$
  insert into public.religious_contents (id, slug, title, content_type, source_references,
    verification_status, content_policy, version, is_published)
  values ('invalid-publication', 'invalid-publication', 'Invalid publication', 'dua', array['source'],
    'needs_review', 'pending_rights_review', '1', true)
$$, '23514', null, 'non-imported unreviewed publication remains forbidden');

insert into public.religious_contents (id, slug, title, content_type, source_references,
  verification_status, content_policy, reviewed_by, reviewed_at, version, is_published, body, reader_blocks)
values ('published-test-content', 'published-test-content', 'Published sample', 'dua', array['qualified-source'],
  'verified', 'approved_for_offline', 'Reviewer', now(), '1', true,
  E'نص تجريبي\nlatin sample\nEnglish sample',
  '[{"kind":"text","arabic":"نص تجريبي","transliteration":"latin sample","translation_de":"","translation_en":"English sample"}]'),
('draft-test-content', 'draft-test-content', 'Draft sample', 'dua', array['source-under-review'],
  'needs_review', 'pending_rights_review', null, null, '1', false,
  'Private draft text', null);

select throws_ok($$update public.religious_contents set translation_language = 'fr' where id = 'draft-test-content'$$,
  '23514', null, 'plain translation language must be supported');
select throws_ok($$update public.religious_contents set reader_blocks = '{}' where id = 'draft-test-content'$$,
  '23514', null, 'editor layout must be an array');

-- A direct full-text replacement must never display obsolete edited cards.
update public.religious_contents set body = E'نص تجريبي آخر\n*new latin*\nNew English' where id = 'published-test-content';
select is((select reader_blocks from public.religious_contents where id = 'published-test-content'), null::jsonb,
  'pasting a new body clears obsolete layout');
update public.religious_contents set reader_blocks = '[{"translation_en":"old layout"}]' where id = 'published-test-content';
update public.religious_contents set translation_language = 'de' where id = 'published-test-content';
select is((select reader_blocks from public.religious_contents where id = 'published-test-content'), null::jsonb,
  'changing translation language clears obsolete layout');
update public.religious_contents set reader_blocks = '[{"translation_de":"corrected layout"}]' where id = 'published-test-content';
update public.religious_contents set title = 'New title' where id = 'published-test-content';
select is((select reader_blocks -> 0 ->> 'translation_de' from public.religious_contents where id = 'published-test-content'),
  'corrected layout', 'metadata changes preserve editor corrections');

select set_config('request.jwt.claim.sub', '', true);
set local role anon;
select is((select count(*) from public.religious_contents where id = 'published-test-content'), 1::bigint,
  'published document remains visible');
select is((select body from public.religious_contents where id = 'published-test-content'),
  E'نص تجريبي آخر\n*new latin*\nNew English', 'whole pasted body is available in the same read');
select is((select count(*) from public.religious_contents where id = 'draft-test-content'), 0::bigint,
  'draft body and layout remain hidden');
reset role;
select * from finish();
rollback;
