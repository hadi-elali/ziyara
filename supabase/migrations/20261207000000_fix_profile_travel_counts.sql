alter table public.profiles add column carry_on_count bigint;

-- Use the current number of travellers, including those on older accounts
-- that have a party size but no named registration roster.
update public.profiles
set carry_on_count = party_size,
    luggage_count = least(luggage_count, party_size);

alter table public.profiles
  alter column carry_on_count set not null,
  add constraint profiles_carry_on_count_check check (carry_on_count between 0 and party_size),
  add constraint profiles_luggage_party_size_check check (luggage_count <= party_size);

comment on column public.profiles.carry_on_count is
  'Total pieces of hand luggage for all people represented by this account.';

create function public.capture_registration_luggage()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  requested_carry_on_count text;
begin
  select users.raw_user_meta_data ->> 'carry_on_count' into requested_carry_on_count
  from auth.users as users where users.id = new.user_id;

  if requested_carry_on_count is not null then
    if requested_carry_on_count !~ '^[0-9]{1,2}$' then
      raise exception 'Hand luggage count must be a whole number between zero and the party size.'
        using errcode = '23514';
    end if;
    new.carry_on_count := requested_carry_on_count::bigint;
  else
    new.carry_on_count := coalesce(new.carry_on_count, new.party_size);
  end if;

  -- Older apps used the global suitcase limit. Keep their signups working.
  new.luggage_count := least(new.luggage_count, new.party_size);
  return new;
end;
$$;
revoke all on function public.capture_registration_luggage() from public, anon, authenticated;

-- PostgreSQL runs same-kind triggers in name order. Capture luggage after
-- capture_family_members_before_profile_insert has set the final party size.
create trigger capture_luggage_before_profile_insert
before insert on public.profiles
for each row execute function public.capture_registration_luggage();

create function public.reduce_luggage_with_party_size()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.luggage_count = old.luggage_count then
    new.luggage_count := least(new.luggage_count, new.party_size);
  end if;
  if new.carry_on_count = old.carry_on_count then
    new.carry_on_count := least(new.carry_on_count, new.party_size);
  end if;
  return new;
end;
$$;
revoke all on function public.reduce_luggage_with_party_size() from public, anon, authenticated;

create trigger reduce_luggage_before_party_size_decrease
before update of party_size on public.profiles
for each row when (new.party_size < old.party_size)
execute function public.reduce_luggage_with_party_size();

-- Repair these column grants while keeping existing own-profile RLS.
grant update (party_size, luggage_count, carry_on_count, sim_card_count)
  on table public.profiles to authenticated;

-- Preserve the existing admin list and its age calculation on both fresh
-- and historical databases. Only the extended result remains callable.
alter function public.admin_list_users() rename to admin_list_users_without_carry_on;
revoke all on function public.admin_list_users_without_carry_on() from public, anon, authenticated;

create function public.admin_list_users()
returns table (
  user_id uuid,
  display_name text,
  member_type public.member_type,
  party_size bigint,
  luggage_count bigint,
  sim_card_count bigint,
  role public.app_role,
  family_id bigint,
  family_name text,
  emergency_on_duty boolean,
  age integer,
  is_sick boolean,
  is_battery_empty boolean,
  carry_on_count bigint
)
language sql
stable
security definer
set search_path = ''
as $$
  select listed.user_id, listed.display_name, listed.member_type, listed.party_size,
         listed.luggage_count, listed.sim_card_count, listed.role, listed.family_id,
         listed.family_name, listed.emergency_on_duty, listed.age,
         listed.is_sick, listed.is_battery_empty, profiles.carry_on_count
  from public.admin_list_users_without_carry_on() as listed
  join public.profiles on profiles.user_id = listed.user_id
  order by listed.family_name nulls last, listed.display_name, listed.user_id;
$$;
revoke all on function public.admin_list_users() from public, anon;
grant execute on function public.admin_list_users() to authenticated;

notify pgrst, 'reload schema';
