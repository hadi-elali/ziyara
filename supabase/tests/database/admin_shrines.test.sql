begin;
create extension if not exists pgtap with schema extensions;
select no_plan();

insert into auth.users (id, email, raw_user_meta_data) values
 ('89130200-0000-0000-0000-000000000001', 'shrines-admin@example.invalid', '{"display_name":"Shrine Admin","name":"Shrine","surname":"Admin","age":30}'),
 ('89130200-0000-0000-0000-000000000002', 'shrines-user@example.invalid', '{"display_name":"Shrine User","name":"Shrine","surname":"User","age":30}');
update public.profiles set role = 'admin' where user_id = '89130200-0000-0000-0000-000000000001';

select ok(not has_table_privilege('anon', 'public.shrine_places', 'select'), 'anonymous cannot read shrines');
select ok(not has_function_privilege('anon', 'public.admin_create_shrine(jsonb)', 'execute'), 'anonymous cannot create shrines');
select ok(not has_table_privilege('authenticated', 'public.shrine_places', 'insert'), 'direct client inserts are denied');
select ok(not has_table_privilege('authenticated', 'public.shrine_places', 'update'), 'direct client updates are denied');
select ok(not has_table_privilege('authenticated', 'public.shrine_places', 'delete'), 'direct client deletes are denied');

set local role authenticated;
select set_config('request.jwt.claims', '{"sub":"89130200-0000-0000-0000-000000000002","role":"authenticated"}', true);
select throws_ok($$select public.admin_create_shrine('{"id":"custom-sqltest-1234","name":"Synthetic shrine","city":"Teststadt","latitude":32.5,"longitude":44}')$$,
 '42501', 'Admin access required.', 'ordinary users cannot create shrines');
select set_config('request.jwt.claims', '{"sub":"89130200-0000-0000-0000-000000000001","role":"authenticated"}', true);
select lives_ok($$select public.admin_create_shrine('{"id":"custom-sqltest-1234","name":" Synthetic shrine ","city":" Teststadt ","latitude":32.5,"longitude":44,"verification_status":"verified"}')$$,
 'admin can add a shrine');
select is((select name from public.shrine_places where id = 'custom-sqltest-1234'), 'Synthetic shrine', 'name is trimmed');
select is((select slug from public.shrine_places where id = 'custom-sqltest-1234'), 'schrein-custom-sqltest-1234', 'generated slug cannot shadow bundled places');
select is((select verification_status from public.shrine_places where id = 'custom-sqltest-1234'), 'needs_review', 'client cannot mark a shrine verified');
select lives_ok($$select public.admin_create_shrine('{"id":"custom-sqltest-1234","name":"Synthetic shrine","city":"Teststadt","latitude":32.5,"longitude":44}')$$,
 'retrying a successful request is idempotent');
select is((select count(*) from public.shrine_places where id = 'custom-sqltest-1234'), 1::bigint, 'retries do not duplicate shrines');
select throws_ok($$select public.admin_create_shrine('{"id":"custom-sqltest-1234","name":"Changed name","city":"Teststadt","latitude":32.5,"longitude":44}')$$,
 '23505', 'This shrine request was already saved with different values. Reload before creating another shrine.', 'a request ID cannot overwrite a shrine');
select throws_ok($$select public.admin_create_shrine('{"id":"custom-sqltest-invalid","name":"Test","city":"Teststadt","latitude":91,"longitude":44}')$$,
 '23514', null, 'invalid latitude is rejected');
select throws_ok($$select public.admin_create_shrine('{"id":"custom-sqltest-invalid","name":"Test","city":"Teststadt","latitude":32,"longitude":181}')$$,
 '23514', null, 'invalid longitude is rejected');
select throws_ok($$select public.admin_create_shrine('{"id":"custom-sqltest-invalid","name":"Test","city":"Teststadt","latitude":"NaN","longitude":44}')$$,
 '23514', null, 'NaN coordinate is rejected');
select throws_ok($$select public.admin_create_shrine('{"id":"custom-sqltest-invalid","name":"Test","city":"Teststadt","longitude":44}')$$,
 '23502', null, 'missing coordinate is rejected');
select throws_ok($$select public.admin_create_shrine('{"id":"custom-sqltest-invalid","name":"Test","city":"Teststadt","latitude":32,"longitude":44,"source_url":"javascript:alert(1)"}')$$,
 '23514', null, 'unsafe source scheme is rejected');
select throws_ok($$select public.admin_create_shrine('{"id":"custom-sqltest-invalid","name":"Test","city":"Teststadt","latitude":32,"longitude":44,"image_url":"https://example.invalid/image.jpg"}')$$,
 '23514', null, 'image attribution is required');
select lives_ok($$select public.admin_create_shrine('{"id":"custom-sqltest-image","name":"Test image","city":"Teststadt","latitude":32,"longitude":44,"image_url":"https://example.invalid/image.jpg","source_url":"https://example.invalid/source"}')$$,
 'admin can save an image with attribution');
select set_config('request.jwt.claims', '{"sub":"89130200-0000-0000-0000-000000000002","role":"authenticated"}', true);
select is((select count(*) from public.shrine_places where id like 'custom-sqltest-%'), 2::bigint, 'another signed-in account can see the saved shrines');
reset role;
update public.profiles set role = 'user' where user_id = '89130200-0000-0000-0000-000000000001';
set local role authenticated;
select set_config('request.jwt.claims', '{"sub":"89130200-0000-0000-0000-000000000001","role":"authenticated"}', true);
select throws_ok($$select public.admin_create_shrine('{}')$$, '42501', 'Admin access required.', 'revoked admin rights take effect immediately');

select * from finish();
rollback;
