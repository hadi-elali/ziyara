begin;
create extension if not exists pgtap with schema extensions;
set local search_path = public, extensions;
select plan(16);

insert into auth.users (id, email, raw_user_meta_data) values
  ('8c000000-0000-0000-0000-000000000001', 'capture-admin@example.invalid', '{"display_name":"Capture Admin","name":"Capture","surname":"Admin","age":30}'),
  ('8c000000-0000-0000-0000-000000000002', 'capture-user@example.invalid', '{"display_name":"Capture User","name":"Capture","surname":"User","age":30}');
update public.profiles set role = 'admin' where user_id = '8c000000-0000-0000-0000-000000000001';

select ok((select relrowsecurity from pg_class where oid = 'public.screen_capture_settings'::regclass), 'RLS is enabled');
select ok(exists (
  select 1 from pg_publication_tables
  where pubname = 'supabase_realtime' and schemaname = 'public' and tablename = 'screen_capture_settings'
), 'setting is published to Realtime');
select ok(not has_function_privilege('anon', 'public.admin_set_screen_capture_allowed(boolean)', 'execute'), 'anonymous clients cannot call the setter');

set local role anon;
select is((select allowed from public.screen_capture_settings where id = 1), false, 'default protection applies before login');
select throws_ok($$update public.screen_capture_settings set allowed = true where id = 1$$, '42501', null, 'anonymous clients cannot update the policy');
reset role;

select set_config('request.jwt.claim.sub', '8c000000-0000-0000-0000-000000000002', true);
set local role authenticated;
select is((select allowed from public.screen_capture_settings where id = 1), false, 'ordinary users see the shared default');
select throws_ok($$select public.admin_set_screen_capture_allowed(true)$$, '42501', null, 'ordinary users cannot allow capture');
select throws_ok($$update public.screen_capture_settings set allowed = true$$, '42501', null, 'ordinary users cannot bypass the setter');
select throws_ok($$insert into public.screen_capture_settings values (2, true)$$, '42501', null, 'ordinary users cannot add settings');
select throws_ok($$delete from public.screen_capture_settings$$, '42501', null, 'ordinary users cannot delete settings');
reset role;

select set_config('request.jwt.claim.sub', '8c000000-0000-0000-0000-000000000001', true);
set local role authenticated;
select throws_ok($$select public.admin_set_screen_capture_allowed(null)$$, '23514', null, 'invalid policy is rejected');
select is(public.admin_set_screen_capture_allowed(true), true, 'admin can allow capture globally');
reset role;

set local role anon;
select is((select allowed from public.screen_capture_settings where id = 1), true, 'the global change is visible before login');
reset role;

select set_config('request.jwt.claim.sub', '8c000000-0000-0000-0000-000000000002', true);
set local role authenticated;
select is((select allowed from public.screen_capture_settings where id = 1), true, 'another account reads the same change');
select set_config('request.jwt.claim.sub', '8c000000-0000-0000-0000-000000000001', true);
select is(public.admin_set_screen_capture_allowed(false), false, 'admin can restore the global block');
reset role;

select set_config('request.jwt.claim.sub', '', true);
select throws_ok($$select public.admin_set_screen_capture_allowed(true)$$, '42501', null, 'a missing session cannot change the policy');
select * from finish();
rollback;
