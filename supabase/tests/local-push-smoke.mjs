/** Run against an empty, disposable local Supabase stack. See the release notes in LLM_CONTEXT.md. */
import assert from 'node:assert/strict';
import { createClient } from 'npm:@supabase/supabase-js@2.112.3';

const url = Deno.env.get('SUPABASE_URL');
const container = Deno.env.get('TEST_DB_CONTAINER');
assert.equal(new URL(url).hostname, '127.0.0.1');
assert.match(container, /^supabase_db_[a-z0-9_]+$/);
const options = { auth: { persistSession: false, autoRefreshToken: false } };
const service = createClient(url, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY'), options);
const published = [];
const localFetch = globalThis.fetch;
globalThis.fetch = async (input, init) => {
  const target = new URL(input instanceof Request ? input.url : input);
  if (target.href === 'https://exp.host/--/api/v2/push/send') {
    const batch = JSON.parse(init.body);
    published.push(...batch);
    return Response.json({ data: batch.map(() => ({ status: 'ok', id: crypto.randomUUID() })) });
  }
  assert.equal(target.origin, new URL(url).origin);
  return localFetch(input, init);
};

function sql(statement) {
  const result = new Deno.Command('docker', { args: [
    'exec', container, 'psql', '-XAtq', '-v', 'ON_ERROR_STOP=1', '-U', 'supabase_admin', '-d', 'postgres', '-c', statement,
  ] }).outputSync();
  assert.equal(result.code, 0, new TextDecoder().decode(result.stderr));
  return new TextDecoder().decode(result.stdout).trim();
}

function data(result) {
  assert.ifError(result.error);
  return result.data;
}

async function account(name) {
  const email = name + '@push-smoke.example.invalid';
  const password = crypto.randomUUID();
  const user = data(await service.auth.admin.createUser({
    email, password, email_confirm: true, user_metadata: { display_name: name },
  })).user;
  const client = createClient(url, Deno.env.get('SUPABASE_ANON_KEY'), options);
  const session = data(await client.auth.signInWithPassword({ email, password })).session;
  // A freshly started PostgREST can briefly disagree with GoTrue's issue time.
  for (let attempt = 0; ; attempt++) {
    const probe = await client.from('daily_programs').select('id').limit(1);
    if (!probe.error) break;
    if (probe.error.message !== 'JWT issued at future' || attempt >= 10) throw probe.error;
    await new Promise((resolve) => setTimeout(resolve, 500));
  }
  const token = 'ExpoPushToken[smoke' + name + '123456789]';
  data(await client.rpc('register_push_notification_device', {
    p_expo_push_token: token, p_platform: 'android', p_locale: 'de', p_wake_up_channel_id: 'wake-up-calls-v2',
  }));
  return { client, id: user.id, auth: 'Bearer ' + session.access_token, token };
}

// Capture the HTTP handler registered by each real entrypoint. Auth and database
// requests go to GoTrue/PostgREST, while Expo never receives network traffic.
async function entrypoint(path) {
  let handler;
  const serve = Deno.serve;
  try {
    Deno.serve = (callback) => { handler = callback; };
    await import(path);
  } finally {
    Deno.serve = serve;
  }
  assert.equal(typeof handler, 'function');
  return (headers, body) => handler(new Request(url, { method: 'POST', headers, body: JSON.stringify(body) }));
}

assert.equal(sql('select count(*) from auth.users'), '0', 'Use a fresh disposable database');
assert.equal(sql('select count(*) from public.daily_programs'), '0');
const location = await entrypoint('../functions/dispatch-group-location/index.ts');
const minute = await entrypoint('../functions/dispatch-general-alarm/index.ts');
const [admin, leader, other] = await Promise.all(['Admin', 'Leader', 'Other'].map(account));
assert.match(admin.id, /^[0-9a-f-]{36}$/);
assert.equal(sql(`update public.profiles set role='admin' where user_id='${admin.id}' returning id`).length > 0, true);
const group = data(await admin.client.rpc('admin_save_organization_group', {
  p_name: 'Synthetic group', p_leader_user_ids: [leader.id, other.id], p_member_user_ids: [],
}));
const requestLocation = async () => data(await admin.client.rpc('admin_request_organization_group_location', {
  p_group_id: group.id, p_leader_user_id: leader.id,
})).id;
const dispatch = (id, caller = admin) => location({ Authorization: caller.auth }, { requestId: id });
const old = await requestLocation();
const current = await requestLocation();
assert.equal((await dispatch(current, other)).status, 403);
assert.equal((await dispatch(old)).status, 200);
assert.equal(published.length, 0);
const both = await Promise.all([dispatch(current), dispatch(current)]);
assert.deepEqual(both.map((response) => response.status), [200, 200]);
assert.equal(published.length, 1);
assert.equal(published[0].to, leader.token);
assert.deepEqual(published[0].data, { kind: 'group_location_requested', requestId: current, route: '/group' });
const expired = await requestLocation();
assert.ok(Number.isSafeInteger(expired));
sql(`update public.organization_group_location_requests set requested_at=now()-interval '16 minutes' where id=${expired}`);
assert.equal((await dispatch(expired)).status, 200);
assert.equal(published.length, 1);

const publish = (details) => admin.client.rpc('admin_upsert_daily_programs', {
  p_programs: [{ program_date: '2099-12-01', title: 'Test', details }],
}).then(data);
function joinProgramItems() {
  const events = [];
  return new Promise((resolve, reject) => {
    const timeout = setTimeout(() => reject(new Error('Postgres Realtime subscription did not become ready')), 15_000);
    const channel = admin.client.channel('local-smoke-program-items')
      .on('system', {}, (event) => {
        if (event.extension === 'postgres_changes' && event.status === 'ok') {
          clearTimeout(timeout);
          resolve({ channel, events });
        }
      })
      .on('postgres_changes', { schema: 'public', table: 'daily_programs', event: '*' }, (event) => events.push(event))
      .on('postgres_changes', { schema: 'public', table: 'daily_program_items', event: '*' }, (event) => events.push(event));
    channel.subscribe((status, error) => {
      if (status === 'CHANNEL_ERROR' || status === 'TIMED_OUT') {
        clearTimeout(timeout);
        reject(error ?? new Error(status));
      }
    });
  });
}

async function waitForEvent(events, predicate) {
  for (let attempt = 0; attempt < 40; attempt++) {
    if (events.some(predicate)) return;
    await new Promise((resolve) => setTimeout(resolve, 250));
  }
  assert.fail('Realtime did not report the expected item change');
}
const firstJoin = await joinProgramItems();
await publish('Cancelled item\nImmediate item');
const items = data(await admin.client.from('daily_program_items').select('id').order('position'));
const schedule = (id, args) => admin.client.rpc('admin_schedule_daily_program_item_push', {
  p_item_id: id, p_scheduled_at: null, ...args,
}).then(data);
await schedule(items[0].id, { p_scheduled_at: '2099-12-01T10:00:00Z' });
await publish('Immediate item');
await waitForEvent(firstJoin.events, (event) => event.table === 'daily_program_items'
  && event.eventType === 'DELETE' && event.old.id === items[0].id);
await waitForEvent(firstJoin.events, (event) => event.table === 'daily_programs'
  && event.eventType === 'UPDATE' && event.new.details === 'Immediate item');
assert.equal(sql('select count(*) from public.daily_program_push_jobs where item_id is null and cancelled_at is not null'), '1');
await schedule(items[1].id, { p_send_now: true });
const scheduledParent = data(await admin.client.from('daily_programs').select('updated_at').single());
const beforeClaim = firstJoin.events.length;
data(await admin.client.rpc('admin_start_wake_up_call', { p_message: 'Synthetic wake-up call' }));
const tick = () => minute({ 'x-general-alarm-cron-secret': Deno.env.get('GENERAL_ALARM_CRON_SECRET') }, {});
const results = await Promise.all([tick(), tick()]);
assert.deepEqual(results.map((response) => response.status), [200, 200]);
const agenda = published.filter((n) => n.data.kind === 'daily_program');
assert.deepEqual(agenda.map((n) => n.to).sort(), [admin.token, leader.token, other.token].sort());
assert.ok(agenda.every((n) => n.data.itemId === items[1].id && n.body.includes('Immediate item')));
assert.ok(published.some((n) => n.data.kind === 'wake_up_call'));
assert.equal(sql('select count(*) from public.daily_program_push_attempts where accepted'), '3');
await waitForEvent(firstJoin.events, (event) =>
  event.table === 'daily_program_items'
  && event.eventType === 'UPDATE' && event.new.id === items[1].id && event.new.push_started_at);
await waitForEvent(firstJoin.events, (event) => event.table === 'daily_programs' && event.eventType === 'UPDATE'
  && firstJoin.events.indexOf(event) >= beforeClaim && event.new.updated_at > scheduledParent.updated_at);
await admin.client.removeChannel(firstJoin.channel);
await admin.client.realtime.disconnect();
await publish('Race item');
const rejoined = await joinProgramItems();
const reloaded = data(await admin.client.from('daily_programs')
  .select('program_date,items:daily_program_items(id,details)').gte('program_date', '2099-12-01').single());
assert.equal(reloaded.items[0].details, 'Race item');
await admin.client.removeChannel(rejoined.channel);
await admin.client.realtime.disconnect();
const total = published.length;
assert.equal((await tick()).status, 200);
assert.equal(published.length, total);
// Hold an uncommitted content edit in one session while the scheduler in a
// second session examines the already-due item. SKIP LOCKED must skip this day.
const race = data(await admin.client.from('daily_program_items').select('id,program_id').single());
await schedule(race.id, { p_send_now: true });
assert.ok(Number.isSafeInteger(race.program_id));
sql('create extension if not exists dblink with schema extensions');
assert.equal(sql(`
  begin;
  update public.daily_programs set details='Replacement line' where id=${race.program_id};
  select n from extensions.dblink('dbname=postgres user=supabase_admin', 'select count(*) from public.claim_due_daily_program_notifications()') as result(n bigint);
  commit;`), '0');
assert.equal((await tick()).status, 200);
assert.equal(published.length, total);
// A real service-role PostgREST lookup must work after rebuilding from migrations.
const status = await entrypoint('../functions/dispatch-group-check/index.ts');
const check = data(await admin.client.rpc('start_group_check', { p_question: 'Synthetic status check' }));
data(await other.client.rpc('respond_to_group_check', { p_check_id: check.id, p_answer: false }));
assert.equal((await status({ Authorization: other.auth }, { checkId: check.id })).status, 403);
const statusResponse = await status({ Authorization: admin.auth }, { checkId: check.id });
assert.equal(statusResponse.status, 200);
assert.deepEqual(await statusResponse.json(), { code: 'processed', pushFailed: false });
const statusPushes = published.filter((n) => n.data.kind === 'group_check_started');
assert.deepEqual(statusPushes.map((n) => n.to).sort(), [admin.token, leader.token].sort());
data(await admin.client.rpc('close_group_check', { p_check_id: check.id }));

const emergency = await entrypoint('../functions/dispatch-emergency-alert/index.ts');
sql(`update public.profiles set role='medical_staff' where user_id='${leader.id}'`);
const [request] = data(await other.client.rpc('submit_emergency_request', {
  p_target_team: 'medical', p_message: 'Synthetic private details', p_location_label: 'Synthetic location',
}));
assert.equal(request.recipient_count, 2);
const dispatched = await emergency({ Authorization: other.auth }, { requestId: request.request_id });
assert.equal(dispatched.status, 200);
assert.equal((await dispatched.json()).accepted, 2);
const emergencyPushes = published.slice(-2);
assert.deepEqual(emergencyPushes.map((n) => n.to).sort(), [admin.token, leader.token].sort());
assert.ok(!JSON.stringify(emergencyPushes).includes('Synthetic private details'));
assert.equal(sql('select count(*) from public.emergency_requests'), '1');

const broadcast = await entrypoint('../functions/dispatch-admin-push/index.ts');
const messageId = data(await admin.client.rpc('admin_prepare_push_message', {
  p_title: 'Synthetic', p_body: 'Synthetic broadcast', p_audience: 'all',
}));
assert.equal((await broadcast({ Authorization: leader.auth }, { messageId })).status, 403);
assert.equal((await broadcast({ Authorization: admin.auth }, { messageId })).status, 200);
assert.equal((await broadcast({ Authorization: admin.auth }, { messageId })).status, 200);
assert.equal(published.filter((n) => n.data.kind === 'admin_broadcast').length, 3);

console.log('PASS: location audience, authorization, replacement, expiry, concurrent dispatch, both scheduling RPCs, cancellation, minute job with mocked daily and wake-up pushes, Realtime events and rejoin, mandatory status, emergency and admin broadcast.');
