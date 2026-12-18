begin;

alter table public.religious_contents
  add column additional_source_urls text[] not null default '{}';

create or replace view public.published_reader_documents with (security_invoker = true) as
  select id, slug, title, content_type, language, notes, source_references, verification_status,
    content_policy, reviewed_by, reviewed_at, version, is_published, created_at, updated_at,
    is_imported, place_ids, source_title, source_url, translation_language, reader_blocks,
    case when reader_blocks is null then body else '' end as body, additional_source_urls
  from public.religious_contents where is_published;

create or replace function public.admin_save_reader_content(
  p_content jsonb,
  p_paragraphs jsonb,
  p_raw_text text,
  p_raw_german text,
  p_expected_updated_at timestamptz default null
) returns public.religious_contents
language plpgsql security definer set search_path = '' as $$
declare
  saved public.religious_contents;
  previous public.religious_contents;
  entry_id text := p_content ->> 'id';
  publish boolean := coalesce((p_content ->> 'publish')::boolean, false);
  places text[];
  unresolved integer[];
  additional_urls text[];
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if jsonb_typeof(p_content) is distinct from 'object'
    or entry_id is null or entry_id !~ '^[a-z0-9][a-z0-9-]{1,119}$'
    or coalesce(char_length(btrim(p_content ->> 'title')), 0) not between 2 and 200
    or char_length(coalesce(p_content ->> 'source_title', '')) > 2000
    or coalesce(p_content ->> 'slug', '') !~ '^[a-z0-9]+(-[a-z0-9]+)*$'
    or char_length(p_content ->> 'slug') > 120
    or char_length(coalesce(p_content ->> 'notes', '')) > 10000
    or char_length(coalesce(p_content ->> 'source_url', '')) > 2000
    or (coalesce(p_content ->> 'source_url', '') <> '' and (p_content ->> 'source_url') !~ '^https?://[^[:space:]]+$')
    or jsonb_typeof(p_content -> 'place_ids') is distinct from 'array'
    or coalesce(p_content ->> 'translation_language', 'en') not in ('de', 'en')
    or jsonb_typeof(p_paragraphs) is distinct from 'array'
    or char_length(coalesce(p_raw_text, '')) > 2000000
    or char_length(coalesce(p_raw_german, '')) > 2000000
    or octet_length(p_paragraphs::text) > 8000000 then
    raise exception 'Invalid reader content.' using errcode = '22023';
  end if;
  if p_content ? 'additional_source_urls' then
    if jsonb_typeof(p_content -> 'additional_source_urls') is distinct from 'array' then
      raise exception 'Invalid reader source links.' using errcode = '22023';
    end if;
    if exists (
      select 1 from jsonb_array_elements(p_content -> 'additional_source_urls') as url(value)
      where jsonb_typeof(value) <> 'string'
        or char_length(value #>> '{}') > 2000
        or (value #>> '{}') !~ '^https?://[^[:space:]]+$'
    ) then
      raise exception 'Invalid reader source links.' using errcode = '22023';
    end if;
    additional_urls := array(select jsonb_array_elements_text(p_content -> 'additional_source_urls'));
  end if;
  select array_agg(value) into places from jsonb_array_elements_text(p_content -> 'place_ids');
  select coalesce(array_agg(value::integer), '{}') into unresolved
    from jsonb_array_elements_text(coalesce(p_content -> 'unresolved_blocks', '[]'));
  if coalesce(cardinality(places), 0) not between 1 and 50
    or exists (select 1 from unnest(places) as id where id !~ '^[a-z0-9][a-z0-9-]{1,119}$')
    or jsonb_array_length(p_paragraphs) not between 1 and 5000 then
    raise exception 'Choose a place and provide text.' using errcode = '22023';
  end if;
  if exists (
    select 1 from jsonb_array_elements(p_paragraphs) as block where
      jsonb_typeof(block) <> 'object'
      or coalesce(block ->> 'kind', 'text') not in ('text', 'introduction', 'heading', 'note')
      or char_length(btrim(coalesce(block ->> 'arabic', '') || coalesce(block ->> 'transliteration', '')
        || coalesce(block ->> 'translation_de', '') || coalesce(block ->> 'translation_en', ''))) = 0
      or exists (
        select 1 from jsonb_each(block) as field where field.key in ('arabic', 'transliteration', 'translation_de', 'translation_en')
          and (jsonb_typeof(field.value) <> 'string' or char_length(field.value #>> '{}') > 50000)
      )
  ) then
    raise exception 'Invalid or empty reader block.' using errcode = '22023';
  end if;
  if publish and cardinality(unresolved) > 0 then
    raise exception 'Resolve section assignments before publishing.' using errcode = '22023';
  end if;

  perform pg_advisory_xact_lock(hashtextextended('reader-content:' || entry_id, 0));
  -- Serialize against admin role removal as well as another editor of this text.
  perform 1 from public.profiles where user_id = (select auth.uid()) and role = 'admin' for share;
  if not found then raise exception 'Admin access required.' using errcode = '42501'; end if;
  select * into previous from public.religious_contents where id = entry_id for update;
  if previous.id is not null and (p_expected_updated_at is null or previous.updated_at <> p_expected_updated_at) then
    raise exception 'This text has changed. Reload it before saving.' using errcode = '40001';
  end if;
  if previous.id is null and p_expected_updated_at is not null then
    raise exception 'Reader content no longer exists.' using errcode = '40001';
  end if;
  -- Preserve bundled entries: the editor manages only imported content.
  if previous.id is not null and not previous.is_imported then
    raise exception 'Bundled content is managed in the source repository.' using errcode = '22023';
  end if;
  if previous.id is not null and previous.slug <> p_content ->> 'slug' then
    raise exception 'The link name cannot change after the first save.' using errcode = '22023';
  end if;

  -- Older editors send only the first source. An explicitly empty list removes the additional links.
  additional_urls := coalesce(additional_urls, previous.additional_source_urls, '{}'::text[]);
  insert into public.religious_contents (
    id, slug, title, content_type, language, notes, source_references, verification_status,
    content_policy, reviewed_by, reviewed_at, version, is_published, place_ids, source_title, source_url, additional_source_urls, is_imported
  ) values (
    entry_id, p_content ->> 'slug', btrim(p_content ->> 'title'), coalesce(p_content ->> 'content_type', 'ziyarah'),
    'Arabisch / Deutsch / English', coalesce(p_content ->> 'notes', ''),
    case when btrim(coalesce(p_content ->> 'source_title', '') || coalesce(p_content ->> 'source_url', '')) = ''
      and cardinality(additional_urls) = 0 then array['editorial-review-required'] else array['import-' || entry_id] end,
    'needs_review', 'pending_rights_review', null, null,
    '1.0.0', publish, places,
    coalesce(nullif(btrim(p_content ->> 'source_title'), ''), p_content ->> 'source_url', ''),
    coalesce(p_content ->> 'source_url', ''), additional_urls, true
  ) on conflict (id) do update set
    slug = excluded.slug, title = excluded.title, content_type = excluded.content_type,
    notes = excluded.notes, source_references = excluded.source_references,
    verification_status = excluded.verification_status, content_policy = excluded.content_policy,
    reviewed_by = excluded.reviewed_by, reviewed_at = excluded.reviewed_at,
    is_published = excluded.is_published, place_ids = excluded.place_ids,
    source_title = excluded.source_title, source_url = excluded.source_url,
    additional_source_urls = excluded.additional_source_urls, is_imported = true
  returning * into saved;

  -- Body is readable full text. The optional in-row layout preserves exact edits,
  -- block kinds, Markdown and both translations without paragraph records.
  -- Updating body clears old layout; install the new layout afterward.
  update public.religious_contents set
    body = public.reader_body_from_blocks(p_paragraphs),
    translation_language = coalesce(p_content ->> 'translation_language', 'en')
  where id = entry_id;
  update public.religious_contents set reader_blocks = p_paragraphs
  where id = entry_id returning * into saved;

  insert into public.religious_content_imports values (entry_id, coalesce(p_raw_text, ''), coalesce(p_raw_german, ''), unresolved)
    on conflict (content_id) do update set raw_text = excluded.raw_text, raw_german = excluded.raw_german,
      unresolved_blocks = excluded.unresolved_blocks;
  return saved;
end;
$$;
revoke all on function public.admin_save_reader_content(jsonb, jsonb, text, text, timestamptz) from public, anon;
grant execute on function public.admin_save_reader_content(jsonb, jsonb, text, text, timestamptz) to authenticated;

notify pgrst, 'reload schema';
commit;
