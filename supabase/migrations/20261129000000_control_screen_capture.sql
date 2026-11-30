create table public.screen_capture_settings (
  id integer primary key default 1 check (id = 1),
  allowed boolean not null default false
);

insert into public.screen_capture_settings (id) values (1);
alter table public.screen_capture_settings enable row level security;
revoke all on public.screen_capture_settings from public, anon, authenticated;
grant select on public.screen_capture_settings to anon, authenticated;

create policy "Clients can read screen capture settings"
on public.screen_capture_settings
for select to anon, authenticated
using (id = 1);

create function public.admin_set_screen_capture_allowed(p_allowed boolean)
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
begin
  if (select auth.uid()) is null or not coalesce((select public.is_admin()), false) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;
  if p_allowed is null then
    raise exception 'Screen capture setting must be a boolean.' using errcode = '23514';
  end if;

  insert into public.screen_capture_settings (id, allowed) values (1, p_allowed)
  on conflict (id) do update set allowed = excluded.allowed;
  return p_allowed;
end;
$$;

revoke all on function public.admin_set_screen_capture_allowed(boolean) from public, anon;
grant execute on function public.admin_set_screen_capture_allowed(boolean) to authenticated;

do $$
begin
  if exists (select 1 from pg_publication where pubname = 'supabase_realtime') then
    alter publication supabase_realtime add table public.screen_capture_settings;
  end if;
end;
$$;

notify pgrst, 'reload schema';
