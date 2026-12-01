import test from 'node:test';
import assert from 'node:assert/strict';
import { homeLoader, buildPlan, checkOnce, runSmoke } from '../scripts/verify-virtual-sande-practical-live.mjs';
const loader = '/scripts/wpa-performance.js?v=20261127-owner-gateway-1';
const home = '<script defer src="' + loader + '"></script>';
const sources = {
  'index.html': home,
  'virtual-sande-ai.html': 'WPA_PROTOCOL_PLANNER_RC1',
  'scripts/wpa-performance.js': '20261124-practical-v1 updated',
  'scripts/virtual-sande-public-widget.js': 'WPA_PROTOCOL_PLANNER_RC1',
  'scripts/virtual-sande-protocol-practice.mjs': 'wpa-practical-protocol/0.1',
  'scripts/virtual-sande-protocol-practice-ui.mjs': 'createProtocolPracticeStudio',
  'data/bibliography-public.json': '{"schema":1,"generated":true,"records":[]}\n'
};
const plan = buildPlan(file => sources[file]);
const response = (s, status = 200) => new Response(s, { status, headers: { 'cf-cache-status': 'HIT', age: '12' } });
const find = path => plan.find(x => x.path === path);
test('current home loader is derived from approved source', () => {
  assert.equal(homeLoader(home), loader);
  assert.ok(find(loader));
  assert.equal(plan.length, 8);
});
test('missing, duplicate and unversioned loader fail closed', () => {
  for (const html of ['', home + home, '<script src="/scripts/wpa-performance.js"></script>']) assert.throws(() => homeLoader(html), /INVALID_HOME_LOADER/);
});
test('actual homepage loader mismatch is rejected', async () => {
  const result = await checkOnce(find('/'), { fetcher: async () => response(home.replace('20261127', '20261124')) });
  assert.equal(result.error, 'HOME_LOADER_DIFFERS');
});
test('current homepage needs no obsolete date marker', async () => {
  const result = await checkOnce(find('/'), { fetcher: async () => response(home) });
  assert.equal(result.error, undefined);
});
test('stale script with valid feature marker is rejected', async () => {
  const result = await checkOnce(find(loader), { fetcher: async () => response('20261124-practical-v1 previous') });
  assert.equal(result.error, 'LIVE_ASSET_DIFFERS_FROM_APPROVED_SOURCE');
  assert.notEqual(result.localSha256, result.remoteSha256);
});
test('canonical public JSON is checked exactly', async () => {
  const result = await checkOnce(find('/data/bibliography-public.json'), { fetcher: async () => response('{}') });
  assert.equal(result.error, 'LIVE_ASSET_DIFFERS_FROM_APPROVED_SOURCE');
});
test('non-200 and missing feature marker fail', async () => {
  assert.equal((await checkOnce(find(loader), { fetcher: async () => response('missing', 404) })).error, 'HTTP_404');
  assert.equal((await checkOnce(find(loader), { fetcher: async () => response('missing') })).error, 'MISSING_RELEASE_MARKER');
});
test('fresh diagnostic cannot convert a stale visitor URL to success', async () => {
  const result = await runSmoke({ plan: [find(loader)], tries: 1, nonce: 'unit-test', fetcher: async url => response(url.searchParams.has('wpa_verify') ? sources['scripts/wpa-performance.js'] : '20261124-practical-v1 previous') });
  assert.equal(result.ok, false);
  assert.equal(result.files[0].error, 'LIVE_ASSET_DIFFERS_FROM_APPROVED_SOURCE');
  assert.equal(result.diagnostic[0].error, undefined);
});
test('all actual public URLs must pass without a cache-busting query', async () => {
  const result = await runSmoke({ plan, tries: 1, fetcher: async url => {
    assert.equal(url.searchParams.has('wpa_verify'), false);
    return response(find(url.pathname + url.search).local);
  } });
  assert.equal(result.ok, true);
  assert.equal(result.files.length, 8);
});
