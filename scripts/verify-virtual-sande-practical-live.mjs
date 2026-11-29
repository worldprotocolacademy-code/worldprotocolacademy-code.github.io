/** Read-only static delivery verification. No AI calls, writes or uploads. */
import { createHash } from 'node:crypto';
import { readFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';
const site = 'https://worldprotocolacademy.mk';
const normalize = s => s.replace(/\r\n/g, '\n');
const sha = s => createHash('sha256').update(s).digest('hex');
const readSource = file => readFileSync(file, 'utf8');
export function homeLoader(html) {
  const sources = [...html.matchAll(/<script\b[^>]*?\s+src\s*=\s*(["'])(\/scripts\/wpa-performance\.js(?:\?[^"']*)?)\1[^>]*>/gi)].map(m => m[2]);
  if (sources.length !== 1 || !/^\/scripts\/wpa-performance\.js\?v=[A-Za-z0-9._-]+$/.test(sources[0])) {
    throw new Error('INVALID_HOME_LOADER');
  }
  return sources[0];
}
export function buildPlan(read = readSource) {
  const loader = homeLoader(read('index.html'));
  const specs = [
    { path: '/', file: 'index.html', loader },
    { path: '/virtual-sande-ai.html', file: 'virtual-sande-ai.html', marker: 'WPA_PROTOCOL_PLANNER_RC1' },
    { path: '/scripts/wpa-performance.js', file: 'scripts/wpa-performance.js', marker: '20261124-practical-v1', exact: true },
    { path: loader, file: 'scripts/wpa-performance.js', marker: '20261124-practical-v1', exact: true },
    { path: '/scripts/virtual-sande-public-widget.js', file: 'scripts/virtual-sande-public-widget.js', marker: 'WPA_PROTOCOL_PLANNER_RC1', exact: true },
    { path: '/scripts/virtual-sande-protocol-practice.mjs', file: 'scripts/virtual-sande-protocol-practice.mjs', marker: 'wpa-practical-protocol/0.1', exact: true },
    { path: '/scripts/virtual-sande-protocol-practice-ui.mjs', file: 'scripts/virtual-sande-protocol-practice-ui.mjs', marker: 'createProtocolPracticeStudio', exact: true },
    { path: '/data/bibliography-public.json', file: 'data/bibliography-public.json', exact: true }
  ];
  return specs.map(spec => {
    const local = normalize(read(spec.file));
    if (!local || (spec.marker && !local.includes(spec.marker))) throw new Error('LOCAL_MARKER_MISSING:' + spec.file);
    if (spec.file.endsWith('.json')) {
      const data = JSON.parse(local);
      if (data.schema !== 1 || data.generated !== true || !Array.isArray(data.records)) throw new Error('INVALID_LOCAL_PROJECTION');
    }
    return { ...spec, local };
  });
}
export async function checkOnce(spec, { fetcher = fetch, nonce = '' } = {}) {
  const url = new URL(spec.path, site);
  if (nonce) url.searchParams.set('wpa_verify', nonce);
  const resp = await fetcher(url, { redirect: 'error', cache: 'no-store',
    headers: { 'Cache-Control': 'no-cache', Accept: 'text/html, application/javascript, application/json, */*;q=0.1' },
    signal: AbortSignal.timeout(16000) });
  const result = { path: spec.path, probe: nonce ? 'diagnostic' : 'public-url', http: resp.status,
    cache: resp.headers.get('cf-cache-status'), age: resp.headers.get('age') };
  if (resp.status !== 200) return { ...result, error: 'HTTP_' + resp.status };
  const body = normalize(await resp.text());
  const evidence = { ...result, localSha256: sha(spec.local), remoteSha256: sha(body) };
  if (spec.loader) {
    try { if (homeLoader(body) !== spec.loader) return { ...evidence, error: 'HOME_LOADER_DIFFERS' }; }
    catch { return { ...evidence, error: 'MISSING_OR_INVALID_HOME_LOADER' }; }
  }
  if (spec.marker && !body.includes(spec.marker)) return { ...evidence, error: 'MISSING_RELEASE_MARKER' };
  if (spec.exact && body !== spec.local) return { ...evidence, error: 'LIVE_ASSET_DIFFERS_FROM_APPROVED_SOURCE' };
  return evidence;
}
export async function runSmoke({ plan = buildPlan(), tries = 8, fetcher = fetch, sleep = ms => new Promise(r => setTimeout(r, ms)), nonce = Date.now().toString(36) } = {}) {
  if (!Number.isInteger(tries) || tries < 1 || tries > 12) throw new Error('BAD_SMOKE_TRIES');
  const probe = async (spec, cacheKey = '') => {
    try { return await checkOnce(spec, { fetcher, nonce: cacheKey }); }
    catch (error) { return { path: spec.path, error: String(error.message || error).slice(0, 200) }; }
  };
  let last = [];
  for (let attempt = 1; attempt <= tries; attempt++) {
    last = await Promise.all(plan.map(spec => probe(spec)));
    if (last.every(x => !x.error)) return { ok: true, status: 'LIVE_STATIC_ASSETS_VERIFIED', files: last };
    console.error('Live public URL check ' + attempt + '/' + tries + ': ' + last.filter(x => x.error).map(x => x.path + ':' + x.error).join('; '));
    if (attempt < tries) await sleep(15000);
  }
  // A fresh URL is diagnostic evidence only. Never promote a failed public URL to PASS.
  const failed = new Set(last.filter(x => x.error).map(x => x.path));
  const diagnostic = await Promise.all(plan.filter(x => failed.has(x.path)).map(spec => probe(spec, nonce)));
  return { ok: false, status: 'LIVE_NOT_VERIFIED', files: last, diagnostic };
}
if (process.argv[1] && pathToFileURL(process.argv[1]).href === import.meta.url) {
  try {
    const result = await runSmoke({ tries: Number(process.env.WPA_LIVE_SMOKE_TRIES || 8) });
    console.log(JSON.stringify(result, null, 2));
    process.exitCode = result.ok ? 0 : 1;
  } catch (error) { console.error('BLOCKED:', error.message); process.exitCode = 1; }
}
