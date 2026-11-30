// WPA Global Media Network: pure, deterministic, draft-only planning.
export function safeHttps(value) {
  try {
    const u = new URL(value);
    return u.protocol === 'https:' && !u.username && !u.password ? u.href : null;
  } catch { return null; }
}
const words = text => String(text ?? '').normalize('NFKC').toLowerCase().replace(/[^\p{L}\p{N}]+/gu, ' ').trim();
export function classify(text, policy) {
  const normal = ' ' + words(text) + ' ';
  return policy.topics.map(topic => {
    const hits = [...new Set(topic.terms)].filter(t => normal.includes(' ' + words(t) + ' '));
    return {id:topic.id, mk:topic.mk, en:topic.en, hits, score:hits.length};
  }).filter(t => t.score > 0).sort((a,b) => b.score-a.score || a.id.localeCompare(b.id));
}
export function channelMatrix(platforms, bridge, queue, policy) {
  if (platforms.mode !== 'draft_only' || bridge.governance?.automatic_posting !== false || policy.mode !== 'draft_only') throw new Error('Governance mismatch: HOLD');
  const entries = new Map(platforms.platforms.map(p => [p.id,p]));
  for (const id of Object.keys(bridge.channels)) if (!entries.has(id)) entries.set(id,{id,class:'direct-community',modes:['manual-channel-update']});
  const priority = id => policy.channel_priority.indexOf(id) < 0 ? 999 : policy.channel_priority.indexOf(id);
  return [...entries.values()].map(p => {
    const c = bridge.channels[p.id], q = queue.channels[p.id];
    const url = safeHttps(c?.url);
    const registered = c?.status === 'ACTIVE_OFFICIAL_CHANNEL' && !!url;
    return {id:p.id,label:c?.label || p.id,category:p.class,modes:p.modes || [],url:registered?url:null,
      registered,registry_status:c?.status || 'NOT_REGISTERED',adapter:c?.publishing_adapter || 'NOT_REGISTERED',
      queue_status:q?.status || 'NOT_LISTED',registry_difference:!!c && (!q || q.status!==c.status || q.publishing_adapter!==c.publishing_adapter),
      delivery:registered?'MANUAL_DRAFT_ONLY':'ACCOUNT_VERIFICATION_REQUIRED',priority:priority(p.id)};
  }).sort((a,b) => a.priority-b.priority || a.id.localeCompare(b.id));
}
export function discoverInstitutions(dataset, policy, {topic='',query='',limit=50}={}) {
  if (!Array.isArray(dataset?.institutions)) throw new Error('Institutional candidate dataset unavailable');
  if (topic && !policy.topics.some(t=>t.id===topic)) throw new Error('Unknown topic');
  const needle=words(query);
  const seen=new Set(), candidates=[];
  for (const row of dataset.institutions) {
    if (!row || typeof row.name!=='string' || row.group==='R' || !row.id || seen.has(row.id)) continue;
    seen.add(row.id);
    // Notes are used only as unverified matching evidence, never as a verified claim.
    const fields=[row.name,row.type,row.notes].filter(v=>typeof v==='string').join(' ');
    const matches=classify(fields,policy);
    const selected=topic?matches.filter(m=>m.id===topic):matches;
    if (!selected.length || (needle && !words([row.name,row.country,row.type].join(' ')).includes(needle))) continue;
    candidates.push({id:row.id,name:row.name,country:String(row.country||''),type:String(row.type||''),verification:String(row.verification||'Verification pending'),matches:selected,score:selected.reduce((s,t)=>s+t.score,0),status:'CANDIDATE_ONLY'});
  }
  candidates.sort((a,b)=>b.score-a.score||a.name.localeCompare(b.name));
  return {total:candidates.length,items:candidates.slice(0,Math.min(100,Math.max(1,Number(limit)||50))),dataset_status:String(dataset.dataset_status||'PRE_PUBLICATION_CANDIDATE')};
}
export function newsReadiness(status, localDate) {
  if (status?.schema !== 'wpa-news-web-production-status/1.0' || typeof status.product_date!=='string') return {state:'HOLD_INVALID',date:null};
  if (status.product_date!==localDate) return {state:'HOLD_NOT_CURRENT',date:status.product_date};
  // The public candidate is not a release attestation, even if a flag is changed.
  return {state:'HOLD_EDITORIAL_AND_HUMAN_GATE',date:status.product_date,release_state:String(status.release_state||'UNKNOWN')};
}
const format = c => {
  if (['video','china'].includes(c.category) || ['youtube','tiktok','instagram','rumble','rutube','douyin','bilibili','moj','kuaishou'].includes(c.id)) return 'MEDIA_REVIEW: prepare clean visual/audio asset, rights, captions and native metadata separately';
  if (c.category==='direct-community') return 'OPT_IN_CHANNEL: official channel only; no individual or bulk direct messages';
  if (c.category==='academic') return 'ACADEMIC_REVIEW: check publication status, rights and citation before manual export';
  if (c.category==='aggregator') return 'CANONICAL_SITE_FIRST: verify eligibility and feed; not a social post';
  if (c.id==='linkedin') return 'PROFESSIONAL_POST: one useful takeaway and one CTA; preserve source';
  if (['x','threads','bluesky','mastodon'].includes(c.id)) return 'SHORT_POST_OR_THREAD: editor must verify native length limits; never truncate facts';
  return 'NATIVE_REVIEW: adapt layout and length without changing the factual core';
};
export function draftPackage(input,matrix,policy) {
  const title=String(input.title||'').trim(), core=String(input.core||'').trim(), source=safeHttps(input.source), language=String(input.language||'').trim();
  if (!title || title.length>180 || !core || core.length>6000 || !source || !/^[a-z]{2,3}(?:-[A-Za-z0-9]{2,8})*$/.test(language)) throw new Error('Valid title, public HTTPS source, factual core and language required');
  const u=new URL(source);
  if (!['worldprotocolacademy.mk','www.worldprotocolacademy.mk'].includes(u.hostname) || u.port) throw new Error('Use a canonical WPA public page; external sources require editorial review first');
  const topics=classify(title+' '+core,policy);
  if (!topics.length) throw new Error('No match in the six WPA professional fields');
  const wanted=new Set(input.channels||[]);
  const selected=matrix.filter(c=>wanted.has(c.id));
  if (!selected.length || selected.length!==wanted.size) throw new Error('Choose known channels');
  const text=title+'\n\n'+core+'\n\n'+source;
  return {schema:'wpa-social-network-draft/0.1',state:'HUMAN_REVIEW_PENDING',automatic_publication:false,automatic_messaging:false,
    source_or_wpa_output_reference:source,factual_core:core,title,language,topics:topics.map(t=>({id:t.id,matches:t.hits})),
    correction_route:source,human_review_status:'PENDING',target_channels:selected.map(c=>c.id),
    variants:selected.map(c=>({channel:c.id,delivery:c.delivery,adapter:c.adapter,format_review:format(c),draft_text:text,review_required:true})),
    limitations:['Keyword matching only; source and rights not verified by this tool','No translation generated; language is the author-declared language','No platform API delivery or approval authority','No individual profiling, scraping or unsolicited messaging']};
}
