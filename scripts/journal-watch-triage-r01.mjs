// Conservative rule-based editorial triage, not independent verification.
export const TRIAGE_VERSION="JW-R01";
const RULES={
  protocol:[/\bdiplomatic protocol\b|\bstate protocol\b|\bceremonial (?:order|protocol|precedence)\b|\bflag (?:order|protocol)\b|\bnational anthem\b|\bseating plan\b|\bforms? of address\b|\bpresents? (?:his |her )?(?:letters of )?credentials\b|\bstate visit\b|\bofficial visit\b/i],
  academic:[/\bcrossref\b|\bopenalex\b|\bdatacite\b|\bdoaj\b|\bdoi\b|\bscholarly (?:publishing|communication|metadata)\b|\bopen access (?:publishing|journals?|research)\b|\bbibliometric\w*\b|\bresearch integrity\b|\bpublication ethics\b|\bjournal (?:indexing|metadata)\b/i],
  diplomacy:[/\bdiplomac\w*\b|\bdiplomat(?:ic|s)?\b|\bforeign minister\w*\b|\bforeign affairs\b|\bambassador\w*\b|\b(?:bilateral|multilateral) (?:meeting|talks|consultations?|relations|cooperation)\b|\bpeace talks\b|\bstate recognition\b|\bconsul(?:ate| general)\b|\bjoint (?:ministerial )?(?:statement|declaration)\b/i],
  security:[/\bcybersecurity\b|\bsecurity\b|\barmed conflict\b|\bhumanitarian crisis\b|\bhuman security\b|\bmilitary\b|\bwar\b|\bterrorism\b|\bdisaster risk\b|\bcrisis preparedness\b|\bepidemic\b|\boutbreak\b|\bdefen[cs]e policy\b|\bdeterrence\b|\bviolence\b/i],
  pr:[/\bpublic relations\b|\bpublic communication\b|\bmedia relations\b|\bpress freedom\b|\bjournalists?\b|\bnewsroom\b|\bmedia briefing\b|\bcrisis communication\b|\binstitutional reputation\b|\bpublic information\b|\bpress release\b/i],
  communicology:[/\bcommunicology\b|\bintercultural (?:dialogue|communication)\b|\bnonverbal communication\b|\bcommunication (?:processes|theory|studies|research|strategy|strategies)\b|\borganizational communication\b|\bpersuasion\b|\bhuman communication\b|\blinguistics\b/i]
};
export function triage(item){
  const title=String(item.title||"").slice(0,240),summary=String(item.summary||item.contentSnippet||item.content||"").slice(0,700);
  const matches=(s)=>Object.entries(RULES).filter(([,rules])=>rules.some(r=>r.test(s))).map(([d])=>d);
  const titleTracks=matches(title),summaryTracks=matches(summary);
  // A protocol-specific title may also mention an ambassador or foreign ministry.
  // An explicit ceremonial frame takes precedence over generic diplomatic identity.
  const titleCandidates=titleTracks.includes("protocol")?titleTracks.filter(d=>d!=="diplomacy"):titleTracks;
  const candidates=[...new Set([...titleCandidates,...summaryTracks])];
  if(titleCandidates.length===1){
    const d=titleCandidates[0],conflicts=candidates.filter(x=>x!==d&&!(d==="protocol"&&x==="diplomacy"));
    return {proposed_discipline:conflicts.length?null:d,matched_tracks:candidates,classification_basis:conflicts.length?"MULTI_TRACK_REVIEW":"TITLE_RULE_CANDIDATE",hold:conflicts.length?"ambiguous_disciplinary_fit":null};
  }
  return {proposed_discipline:null,matched_tracks:candidates,classification_basis:candidates.length?"SUMMARY_OR_MULTI_TRACK_REVIEW":"NO_EXPLICIT_DISCIPLINARY_EVIDENCE",hold:candidates.length?"ambiguous_disciplinary_fit":"disciplinary_fit_not_evidenced"};
}
export function safeSource(value){
  if(typeof value!=="string"||!value||value.length>2048||/[\x00-\x20\x7f]/.test(value))return null;
  try{const u=new URL(value);return ["http:","https:"].includes(u.protocol)&&u.hostname&&!u.username&&!u.password?u.href:null;}catch{return null;}
}
export function dateEvidence(raw,now=Date.now()){
  if(!raw)return {date:null,date_basis:"unknown",hold:"publication_date_unknown"};
  const d=new Date(raw);
  if(!Number.isFinite(d.getTime()))return {date:null,date_basis:"unknown",hold:"publication_date_invalid"};
  if(d.getTime()>now+300000)return {date:null,date_basis:"unknown",hold:"publication_date_future"};
  return {date:d.toISOString().slice(0,10),date_basis:"source_published",hold:null};
}
export function validateHealth(status,items,now=Date.now()){
  const n=(v)=>Number.isSafeInteger(v)&&v>=0;
  if(!status||!Array.isArray(items)||items.length<10)throw Error("Invalid upstream snapshot");
  const generated=typeof status.generated==="string"?Date.parse(status.generated):NaN;
  const ageHours=(now-generated)/3600000;
  if(!Number.isFinite(ageHours)||ageHours<0||ageHours>8)throw Error("WPA Watch upstream is stale or invalid");
  const fields=["sources_total","sources_live","sources_dead","tier_a_total","tier_a_live","items_total"];
  if(fields.some(k=>!n(status[k])))throw Error("WPA Watch health field missing or invalid");
  if(status.sources_total===0||status.tier_a_total===0||status.sources_live+status.sources_dead!==status.sources_total||status.tier_a_total>status.sources_total||status.tier_a_live>status.tier_a_total||status.tier_a_live>status.sources_live||status.tier_a_total-status.tier_a_live>status.sources_dead)throw Error("WPA Watch health totals inconsistent");
  if(status.sources_live<40||status.sources_live/status.sources_total<0.90||status.tier_a_live/status.tier_a_total<0.90||typeof status.live_ratio!=="number"||!Number.isFinite(status.live_ratio)||Math.abs(status.live_ratio-status.sources_live/status.sources_total)>0.00011||status.live_ratio<0.90)throw Error("WPA Watch source health insufficient");
  if(status.items_total!==items.length||status.classification_version!=="WW3.0")throw Error("WPA Watch snapshot contract mismatch");
  for(const item of items)if(!item||typeof item.title!=="string"||!item.title.trim()||item.title.length>240||typeof item.source!=="string"||!item.source.trim()||!safeSource(item.link)||item.classification_version!=="WW3.0"||!item.source_domain||!["protocol","diplomacy","pr","security","communicology","academic","general"].includes(item.domain))throw Error("WPA Watch item provenance invalid");
  return {ageHours};
}
