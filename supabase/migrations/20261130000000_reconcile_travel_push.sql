-- Install the same triggers on both recorded variants of the item migration.
-- Transaction time is intentional: send-now stores now() in this transaction.
create or replace function public.queue_daily_program_item_push()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if tg_op = 'DELETE' then
    update public.daily_program_push_jobs set cancelled_at = coalesce(cancelled_at, now())
      where item_id = old.id and cancelled_at is null;
    return old;
  end if;
  if tg_op = 'UPDATE' and new.push_scheduled_at is not distinct from old.push_scheduled_at then
    return new;
  end if;
  if new.push_scheduled_at is not null and
    (not isfinite(new.push_scheduled_at) or new.push_scheduled_at < now()) then
    raise exception 'Choose a future push time.' using errcode = '22023';
  end if;
  update public.daily_program_push_jobs set cancelled_at = now()
    where item_id = new.id and cancelled_at is null;
  if new.push_scheduled_at is not null then
    insert into public.daily_program_push_jobs(program_id, item_id, scheduled_at)
      values(new.program_id, new.id, new.push_scheduled_at);
  end if;
  return new;
end;
$$;
revoke all on function public.queue_daily_program_item_push() from public, anon, authenticated;
drop trigger if exists queue_daily_program_item_push on public.daily_program_items;
drop trigger if exists cancel_daily_program_item_push on public.daily_program_items;
create trigger queue_daily_program_item_push
after insert or update of push_scheduled_at on public.daily_program_items
for each row execute function public.queue_daily_program_item_push();
create trigger cancel_daily_program_item_push
before delete on public.daily_program_items
for each row execute function public.queue_daily_program_item_push();

-- PostgREST must resolve both historical argument lists unambiguously.
-- Removing the default requires recreating this signature in the same migration.
drop function public.admin_schedule_daily_program_item_push(bigint, timestamptz, boolean);
create function public.admin_schedule_daily_program_item_push(
  p_item_id bigint, p_scheduled_at timestamptz, p_send_now boolean
)
returns public.daily_program_items
language plpgsql
security definer
set search_path = ''
as $$
declare
  parent_id bigint;
  saved public.daily_program_items;
begin
  if (select auth.uid()) is null or not (select public.is_admin()) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  select program_id into parent_id from public.daily_program_items where id = p_item_id;
  -- Preserve the program -> item -> job lock order used by edits and dispatch.
  perform 1 from public.daily_programs where id = parent_id for update;
  update public.daily_program_items
    set push_scheduled_at = case when p_send_now then now() else p_scheduled_at end
    where id = p_item_id returning * into saved;
  if not found then
    raise exception 'Daily program item not found.' using errcode = 'P0002';
  end if;

  update public.daily_programs set updated_at = now() where id = parent_id;
  return saved;
end;
$$;

revoke all on function public.admin_schedule_daily_program_item_push(bigint, timestamptz, boolean)
  from public, anon;
grant execute on function public.admin_schedule_daily_program_item_push(bigint, timestamptz, boolean)
  to authenticated;

create or replace function public.admin_schedule_daily_program_item_push(
  p_item_id bigint, p_scheduled_at timestamptz
) returns public.daily_program_items language sql security invoker set search_path = '' as $$
  select public.admin_schedule_daily_program_item_push(p_item_id, p_scheduled_at, false);
$$;
revoke all on function public.admin_schedule_daily_program_item_push(bigint, timestamptz) from public, anon;
grant execute on function public.admin_schedule_daily_program_item_push(bigint, timestamptz) to authenticated;

-- Only attached item jobs are eligible. A historical head job and a detached
-- item both have a null item_id. Neither can be reassigned to today's agenda.
create or replace function public.claim_due_daily_program_notifications()
returns table(attempt_id bigint, program_id bigint, item_id bigint, expo_push_token text, title text, body text)
language plpgsql security definer set search_path = '' as $$
declare
  program public.daily_programs;
  item public.daily_program_items;
  job public.daily_program_push_jobs;
begin
  for program in
    select p.* from public.daily_programs p where exists (
      select 1 from public.daily_program_push_jobs j
      where j.program_id = p.id and j.item_id is not null and j.cancelled_at is null and j.scheduled_at <= now()
        and (j.started_at is null or exists (
          select 1 from public.daily_program_push_attempts a where a.job_id = j.id and a.claimed_at is null
        ))
    ) order by p.id for update of p skip locked
  loop
    for job in
      select j.* from public.daily_program_push_jobs j
      where j.program_id = program.id and j.item_id is not null and j.cancelled_at is null and j.scheduled_at <= now()
        and (j.started_at is null or exists (
          select 1 from public.daily_program_push_attempts a where a.job_id = j.id and a.claimed_at is null
        )) order by j.id for update
    loop
      select * into item from public.daily_program_items i where i.id = job.item_id;
      if not found then continue; end if;
      if job.started_at is null then
        update public.daily_program_push_jobs j
          set started_at = now(), title = program.title, body = item.details
          where j.id = job.id returning * into job;
        update public.daily_program_items set push_started_at = now() where id = item.id;
        update public.daily_programs set updated_at = now() where id = program.id;
        insert into public.daily_program_push_attempts(job_id, device_id, recipient_profile_id)
          select job.id, d.id, d.profile_id from public.push_notification_devices d;
      end if;
      update public.daily_program_push_attempts a
        set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'device_unregistered'
        where a.job_id = job.id and a.claimed_at is null and not exists (
          select 1 from public.push_notification_devices d where d.id = a.device_id and d.profile_id = a.recipient_profile_id
        );
      return query
        with batch as (
          select a.id from public.daily_program_push_attempts a
            where a.job_id = job.id and a.claimed_at is null order by a.id limit 100
        ), claimed as (
          update public.daily_program_push_attempts a set claimed_at = now()
            from batch where a.id = batch.id returning a.id, a.device_id
        )
        select c.id, program.id, item.id, d.expo_push_token,
          (case d.locale when 'ar' then 'البرنامج اليومي' when 'en' then 'Daily program' else 'Tagesprogramm' end)
            || ' · ' || program.program_date::text,
          left(coalesce(job.title || E'\n', '') || job.body, 500)
        from claimed c join public.push_notification_devices d on d.id = c.device_id order by c.id;
      if found then return; end if;
    end loop;
  end loop;
end;
$$;
revoke all on function public.claim_due_daily_program_notifications() from public, anon, authenticated;
grant execute on function public.claim_due_daily_program_notifications() to service_role;

-- Production already publishes both tables. Bring fresh installations to parity.
do $$
begin
  if not exists (select 1 from pg_publication_tables where pubname = 'supabase_realtime'
    and schemaname = 'public' and tablename = 'daily_program_items') then
    alter publication supabase_realtime add table public.daily_program_items;
  end if;
end;
$$;

-- Bound delayed notifications using the existing 15-minute location window.
-- A pending request can still be answered explicitly; no rows are expired/deleted.
create or replace function public.claim_group_location_notifications(p_request_id bigint, p_requester_user_id uuid)
returns table(attempt_id bigint, expo_push_token text, title text, body text)
language plpgsql security definer set search_path = '' as $$
declare target public.organization_group_location_requests;
begin
  if not exists (
    select 1 from public.profiles where user_id = p_requester_user_id and role = 'admin'
  ) then
    raise exception 'Admin access required.' using errcode = '42501';
  end if;

  -- Use the same lock as request replacement, response and membership changes.
  perform pg_advisory_xact_lock(20261008, 1);
  select * into target from public.organization_group_location_requests where id = p_request_id;
  -- A replaced/deleted request is a successful no-op, never a new notification.
  if not found or target.status <> 'pending'
    or target.requested_at <= clock_timestamp() - interval '15 minutes' or not exists (
    select 1 from public.organization_group_members m
    where m.group_id = target.group_id and m.user_id = target.leader_user_id and m.is_leader
  ) then return; end if;

  update public.group_location_push_attempts a
    set claimed_at = now(), completed_at = now(), accepted = false, error_code = 'device_unregistered'
    where a.request_id = target.id and a.claimed_at is null and not exists (
      select 1 from public.push_notification_devices d
      join public.profiles p on p.id = d.profile_id
      where d.id = a.device_id and d.profile_id = a.recipient_profile_id
        and p.user_id = target.leader_user_id
    );

  return query
    with batch as (
      select a.id from public.group_location_push_attempts a
      where a.request_id = target.id and a.claimed_at is null
      order by a.id limit 100 for update skip locked
    ), claimed as (
      update public.group_location_push_attempts a set claimed_at = now()
      from batch where a.id = batch.id returning a.id, a.device_id
    )
    select c.id, d.expo_push_token,
      case d.locale
        when 'en' then 'Location requested'
        when 'ar' then 'طلب مشاركة الموقع'
        else 'Standort angefragt'
      end,
      case d.locale
        when 'en' then 'The travel team asks you to share your location once. Open your group to accept or decline.'
        when 'ar' then 'يطلب منك فريق الرحلة مشاركة موقعك مرة واحدة. افتح مجموعتك للموافقة أو الرفض.'
        else 'Das Reiseteam bittet dich, deinen Standort einmalig zu teilen. Öffne deine Gruppe, um zuzustimmen oder abzulehnen.'
      end
    from claimed c join public.push_notification_devices d on d.id = c.device_id order by c.id;
end;
$$;
revoke all on function public.claim_group_location_notifications(bigint, uuid) from public, anon, authenticated;
grant execute on function public.claim_group_location_notifications(bigint, uuid) to service_role;

notify pgrst, 'reload schema';
