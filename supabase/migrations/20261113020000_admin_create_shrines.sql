-- Additional shrines complement the bundled offline catalog. Writes only use the admin RPC.
create table public.shrine_places (
  id text primary key check (id ~ '^custom-[a-z0-9-]{8,100}$'),
  slug text generated always as ('schrein-' || id) stored unique,
  name text not null check (char_length(btrim(name)) between 2 and 200),
  city text not null check (char_length(btrim(city)) between 2 and 100),
  province text not null default '' check (char_length(province) <= 100),
  description text not null default '' check (char_length(description) <= 10000),
  latitude double precision not null check (latitude between -90 and 90),
  longitude double precision not null check (longitude between -180 and 180),
  source_url text not null default '' check (source_url = '' or (char_length(source_url) <= 2000 and source_url ~ '^https?://[^[:space:]]+$')),
  image_url text not null default '' check (image_url = '' or (char_length(image_url) <= 2000 and image_url ~ '^https?://[^[:space:]]+$')),
  verification_status text not null default 'needs_review' check (verification_status = 'needs_review'),
  created_at timestamptz not null default now(),
  constraint shrine_image_source check (image_url = '' or source_url <> '')
);

alter table public.shrine_places enable row level security;
revoke all on public.shrine_places from anon, authenticated;
grant select on public.shrine_places to authenticated;
create policy "Signed-in users read additional shrines" on public.shrine_places
  for select to authenticated using ((select auth.uid()) is not null);

create function public.admin_create_shrine(p_entry jsonb)
returns public.shrine_places
language plpgsql security definer set search_path = '' as $$
declare
  saved public.shrine_places;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if jsonb_typeof(p_entry) is distinct from 'object' then
    raise exception 'Invalid shrine.' using errcode = '22023';
  end if;

  insert into public.shrine_places (id, name, city, province, description, latitude, longitude, source_url, image_url)
  values (p_entry ->> 'id', btrim(p_entry ->> 'name'), btrim(p_entry ->> 'city'),
    btrim(coalesce(p_entry ->> 'province', '')), btrim(coalesce(p_entry ->> 'description', '')),
    (p_entry ->> 'latitude')::double precision, (p_entry ->> 'longitude')::double precision,
    btrim(coalesce(p_entry ->> 'source_url', '')), btrim(coalesce(p_entry ->> 'image_url', '')))
  on conflict (id) do nothing;

  -- Retrying a request whose response was lost must not create a duplicate or change an entry.
  select * into strict saved from public.shrine_places where id = p_entry ->> 'id';
  if saved.name is distinct from btrim(p_entry ->> 'name')
    or saved.city is distinct from btrim(p_entry ->> 'city')
    or saved.province is distinct from btrim(coalesce(p_entry ->> 'province', ''))
    or saved.description is distinct from btrim(coalesce(p_entry ->> 'description', ''))
    or saved.latitude is distinct from (p_entry ->> 'latitude')::double precision
    or saved.longitude is distinct from (p_entry ->> 'longitude')::double precision
    or saved.source_url is distinct from btrim(coalesce(p_entry ->> 'source_url', ''))
    or saved.image_url is distinct from btrim(coalesce(p_entry ->> 'image_url', '')) then
    raise exception 'This shrine request was already saved with different values. Reload before creating another shrine.' using errcode = '23505';
  end if;
  return saved;
end;
$$;
revoke all on function public.admin_create_shrine(jsonb) from public, anon;
grant execute on function public.admin_create_shrine(jsonb) to authenticated;
