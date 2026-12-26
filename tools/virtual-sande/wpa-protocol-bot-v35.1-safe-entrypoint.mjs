import {diplomaticDressDraft,inadequateThirdPartyResponse,consularConventionReference,possiblyIncompleteResponse} from './wpa-research-answer-quality-r01.mjs';
import {unsupportedMediaIntent,mediaLimit} from './wpa-media-scope-r01.mjs';
import {anthemOrderReference} from './wpa-symbols-procedure-routing-r01.mjs';
import orchestrator from './wpa-protocol-bot-v35.1-multisystem-orchestrator.mjs';
import {
  API_VERSION,
  ORCHESTRATOR_VERSION,
  SAFE_ENTRYPOINT_VERSION,
  BASE_VERSION,
  RESPONSE_CONTRACT,
  greetingIntent,
  greetingPayload,
  normalizePayload,
  normalizeResponse,
} from './wpa-protocol-bot-v35.1-response-contract.mjs';

const VERSION = SAFE_ENTRYPOINT_VERSION;
const LIVE_ROOT = 'https://wpa-live-production-bridge.worldprotocolacademy.workers.dev';
const MAX_MESSAGE_LENGTH = 700;
const MAX_URLS_IN_MESSAGE = 3;
const DEFAULT_ALLOWED_ORIGINS = [
  'https://worldprotocolacademy-code.github.io',
  'https://worldprotocolacademy.com',
  'https://www.worldprotocolacademy.com',
  'https://worldprotocolacademy.mk',
  'https://www.worldprotocolacademy.mk',
  'https://wpa.mk',
  'https://www.wpa.mk'
];

const STOPWORDS = new Set([
  'a','an','and','about','for','from','in','is','latest','live','news','of','on','show','the','today','what','which','with','you',
  'а','во','денес','за','и','кои','која','кој','ми','на','најнов','најнова','најнови','најновите','од','покажи','се','со','што','вести'
]);

const clean = (value) => String(value || '').normalize('NFKC').toLowerCase().replace(/[^\p{L}\p{N}]+/gu, ' ').trim();
const sanitize = (value) => String(value || '').replace(/\u0000/g, '').replace(/\r/g, '').trim();
const countUrls = (value) => (String(value || '').match(/https?:\/\/|www\./gi) || []).length;
const liveRoot = (env) => String(env?.WPA_LIVE_API_ROOT || LIVE_ROOT).replace(/\/+$/, '');

function allowedOrigins(env) {
  return [...new Set([
    ...DEFAULT_ALLOWED_ORIGINS,
    ...String(env?.ALLOWED_ORIGINS || '').split(',').map((x) => x.trim()).filter(Boolean)
  ])];
}

function headers(request, env) {
  const origin = request.headers.get('Origin') || '';
  const allowed = allowedOrigins(env);
  return {
    'content-type': 'application/json; charset=utf-8',
    'cache-control': 'no-store',
    'access-control-allow-origin': allowed.includes(origin) ? origin : allowed[0],
    'access-control-allow-methods': 'GET,POST,OPTIONS',
    'access-control-allow-headers': 'content-type,authorization',
    'x-wpa-runtime': ORCHESTRATOR_VERSION,
    'x-wpa-response-contract': RESPONSE_CONTRACT,
    vary: 'Origin'
  };
}

function json(data, request, env, status = 200) {
  return new Response(JSON.stringify(data, null, 2), { status, headers: headers(request, env) });
}

function contractJson(data, request, env, status = 200) {
  return json(normalizePayload(data), request, env, status);
}

async function payload(request, url) {
  let message = url.searchParams.get('message') || url.searchParams.get('q') || '';
  let lang = url.searchParams.get('lang') || '';
  if (request.method === 'POST') {
    try {
      const body = await request.clone().json();
      message = message || body.message || body.q || body.prompt || '';
      lang = lang || body.lang || body.rawLang || body.aiLang || body.language || '';
    } catch {}
  }
  return { message: sanitize(message), lang: String(lang).toLowerCase().trim() };
}

function validateAsk(request, env, message) {
  const origin = request.headers.get('Origin') || '';
  if (origin && !allowedOrigins(env).includes(origin)) return { status: 403, error: 'Origin not allowed.' };
  if (!message) return { status: 400, error: 'Use /ask?message=...&lang=mk|en|...' };
  if (message.length > MAX_MESSAGE_LENGTH) return { status: 400, error: 'Message too long.' };
  if (countUrls(message) > MAX_URLS_IN_MESSAGE) return { status: 400, error: 'Too many URLs in one request.' };
  return null;
}

function isLiveIntent(message) {
  const q = clean(message);
  return (/journal live|global monitor|live monitor|жив монитор/.test(q)) ||
    (/најнов|latest|today|денес|live|вести/.test(q) && /протокол|диплом|security|безбед|communication|комуника/.test(q));
}

function domainKeys(query) {
  const q = clean(query);
  const out = [];
  if (/протокол|protocol/.test(q)) out.push('protocol');
  if (/диплом|diplom/.test(q)) out.push('diplomacy');
  if (/безбед|security/.test(q)) out.push('security');
  if (/комуника|communication|public relations|\bpr\b/.test(q)) out.push('communication');
  return [...new Set(out)];
}

function isDomainToken(token) {
  return /^(протокол|protocol|диплом|diplom|безбед|security|комуника|communication|public|relations|pr)/.test(token);
}

function queryTerms(query) {
  const tokens = clean(query).split(' ').filter((token) => token.length > 2);
  const specific = [...new Set(tokens.filter((token) => !STOPWORDS.has(token) && !isDomainToken(token)))];
  return { specific, domains: domainKeys(query) };
}

function rank(items, query) {
  const { specific, domains } = queryTerms(query);
  return (Array.isArray(items) ? items : []).map((record) => {
    const haystack = clean([
      record.title, record.summary, record.source, record.country, record.region,
      record.primary_category, ...(Array.isArray(record.signals) ? record.signals : [])
    ].join(' '));
    const specificMatches = specific.filter((token) => haystack.includes(token)).length;
    const domainMatches = domains.filter((domain) => haystack.includes(domain)).length;
    const score = Number(record.relevance_score || 0) + Number(record.source_confidence || 0) + specificMatches * 25 + domainMatches * 8;
    return { record, score, specificMatches, domainMatches };
  }).filter((entry) => {
    if (specific.length) return entry.specificMatches > 0;
    if (domains.length) return entry.domainMatches > 0;
    return true;
  }).sort((a, b) => b.score - a.score).slice(0, 5);
}

async function fetchLive(query, env) {
  const root = liveRoot(env);
  const response = await fetch(`${root}/api/v1/live?limit=120`, { headers: { accept: 'application/json' } });
  if (!response.ok) return { root, total: 0, results: [] };
  const data = await response.json();
  const items = Array.isArray(data.items) ? data.items : [];
  return { root, total: items.length, results: rank(items, query) };
}

function isEnglish(lang, message) {
  return lang === 'en' || (lang !== 'mk' && !/[а-шѓќѕџјљњ]/i.test(message));
}

function liveAnswer(search, query, english) {
  if (!search.total) return english ? 'WPA Journal Live returned no items.' : 'WPA Journal Live не врати записи.';
  if (!search.results.length) {
    return english
      ? `WPA Journal Live found no query-matching public-source candidates for “${query}”. Unrelated feed items were not shown.`
      : `WPA Journal Live не најде јавно достапни изворни кандидати што одговараат на „${query}“. Нерелевантни записи не се прикажани.`;
  }
  const rows = search.results.map(({ record }) => `• ${record.title || 'Без наслов'} — ${record.source || 'Непознат извор'} · R ${record.relevance_score ?? '—'} / C ${record.source_confidence ?? '—'}${record.original_url ? ` · ${record.original_url}` : ''}`);
  const boundary = english
    ? 'These are not independently verified WPA findings. Check the original source and apply human review.'
    : 'Ова не се независно верификувани WPA наоди. Проверете го оригиналниот извор и применете човечка проверка.';
  return `${english ? 'Public-source candidates' : 'Јавно достапни изворни кандидати'} за „${query}“:\n${rows.join('\n')}\n\n${boundary}`;
}

export const __test = {
  validateAsk,
  isLiveIntent,
  queryTerms,
  rank,
  greetingIntent,
  greetingPayload,
  normalizePayload,
};

export default {
  async fetch(request, env) {
    if (request.method === 'OPTIONS') return new Response(null, { status: 204, headers: headers(request, env) });
    if (request.method !== 'GET' && request.method !== 'POST') {
      return contractJson({ ok: false, error: 'Method not allowed.', hasContext: false, mode: 'request_error', servedBy: VERSION }, request, env, 405);
    }

    const url = new URL(request.url);
    if (url.pathname === '/safe-entrypoint/health') {
      return contractJson({
        ok: true,
        version: API_VERSION,
        runtime: SAFE_ENTRYPOINT_VERSION,
        orchestrator: ORCHESTRATOR_VERSION,
        base: BASE_VERSION,
        contract: RESPONSE_CONTRACT,
        hasContext: false,
        mode: 'health',
        servedBy: SAFE_ENTRYPOINT_VERSION,
      }, request, env);
    }
    if (url.pathname === '/orchestrator/health') {
      return contractJson({
        ok: true,
        version: API_VERSION,
        runtime: ORCHESTRATOR_VERSION,
        base: BASE_VERSION,
        contract: RESPONSE_CONTRACT,
        hasContext: false,
        mode: 'health',
        servedBy: ORCHESTRATOR_VERSION,
      }, request, env);
    }
    if (url.pathname !== '/ask') {
      return normalizeResponse(await orchestrator.fetch(request, env), request.headers);
    }

    const delegated = request.clone();
    const p = await payload(request, url);
    const invalid = validateAsk(request, env, p.message);
    if (invalid) {
      return contractJson({ ok: false, error: invalid.error, hasContext: false, mode: 'request_error', servedBy: VERSION }, request, env, invalid.status);
    }

    if(unsupportedMediaIntent(p.message)){
      return contractJson({ok:true,mode:'unsupported_media',servedBy:VERSION,hasContext:false,sources:[],sourceDetails:[],human_review_required:true,answer:mediaLimit(isEnglish(p.lang,p.message))},request,env);
    }

    const greetingLang = greetingIntent(p.message);
    if (greetingLang) return contractJson(greetingPayload(greetingLang), request, env);

    const ceremonial=anthemOrderReference(p.message,p.lang);
    if(ceremonial)return contractJson(ceremonial,request,env);

    if (!isLiveIntent(p.message)) {
      const treaty=consularConventionReference(p.message,p.lang);
      if(treaty)return contractJson(treaty,request,env);
      const draft=diplomaticDressDraft(p.message,p.lang);
      if(draft)return contractJson(draft,request,env);
      const response=await orchestrator.fetch(delegated,env);
      if(response instanceof Response && response.ok && response.headers.get('content-type')?.includes('application/json')){
        try{
          const data=await response.clone().json();
          const corrected=inadequateThirdPartyResponse(data,p.message,p.lang)||possiblyIncompleteResponse(data,p.message,p.lang);
          if(corrected)return contractJson(corrected,request,env,response.status);
        }catch{}
      }
      return normalizeResponse(response, request.headers);
    }

    try {
      const search = await fetchLive(p.message, env);
      return contractJson({
        ok: true,
        version: API_VERSION,
        runtime: SAFE_ENTRYPOINT_VERSION,
        base: BASE_VERSION,
        contract: RESPONSE_CONTRACT,
        mode: 'journal_live_strict_search',
        servedBy: SAFE_ENTRYPOINT_VERSION,
        hasContext: search.results.length > 0,
        human_review_required: true,
        source: `${search.root}/api/v1/live`,
        sources: search.results.length ? [`${search.root}/api/v1/live`] : [],
        sourceDetails: [],
        results: search.results.map(({ record }) => record),
        answer: liveAnswer(search, p.message, isEnglish(p.lang, p.message))
      }, request, env);
    } catch {
      return contractJson({
        ok: true,
        version: API_VERSION,
        runtime: SAFE_ENTRYPOINT_VERSION,
        base: BASE_VERSION,
        contract: RESPONSE_CONTRACT,
        mode: 'journal_live_unavailable',
        servedBy: SAFE_ENTRYPOINT_VERSION,
        hasContext: false,
        human_review_required: true,
        sources: [],
        sourceDetails: [],
        results: [],
        answer: isEnglish(p.lang, p.message)
          ? 'WPA Journal Live is temporarily unavailable. No substitute or unrelated items were shown.'
          : 'WPA Journal Live моментално е недостапен. Не се прикажани заменски или нерелевантни записи.'
      }, request, env);
    }
  }
};
