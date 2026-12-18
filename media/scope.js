/* WPA NEWS candidate classification: text is evidence to review, never an approval. */
(function(root,factory){const api=factory(typeof module==='object'&&module.exports?require('../scripts/wpa-intake-identity.js'):root.WPAIntakeIdentity);if(typeof module==='object'&&module.exports)module.exports=api;else root.WPAMediaScope=api;})(typeof globalThis!=='undefined'?globalThis:this,function(identity){
'use strict';
const RULES={
 protocol:/diplomatic protocol|state protocol|official protocol|ceremon|precedence|credential|state visit|official visit|official reception|etiquette|honou?r guard|flag[- ]raising|flag ceremony|national anthem|државен протокол|дипломатски протокол|церемони|официјална посета|акредитив|почесна гарда|државна химна/i,
 diplomacy:/diplomat|embassy|ambassador|foreign minist|foreign affairs|\bmfa\b|summit|bilateral|multilateral|consular|treaty|дипломат|амбасад|надворешни работи|билатерал|мултилатерал|конзулар/i,
 public_relations:/public relations|\bpr\b|press release|press briefing|spokesperson|reputation|crisis communication|media relations|public information|односи со јавност|соопштение за јавност|портпарол|репутац/i,
 communicology:/media literacy|disinformation|misinformation|strategic communication|public communication|journalism|press freedom|media framing|communication research|communication study|communicolog|медиумска писменост|дезинформац|комуникологи|новинарство|јавна комуникац/i,
 security:/\bsecurity\b|defen[cs]e|interpol|europol|frontex|cyber|intelligence agency|military intelligence|police|military|\bnato\b|ceasefire|безбедност|одбран|полициј|воен|сајбер/i,
 artificial_intelligence:/\b(?:ai|artificial intelligence|generative ai|large language models?|GPT[- ]?\d+(?:\.\d+)?|ChatGPT|machine learning|llms?|foundation models?)\b|вештачк[аеи]\s+интелигенц|машинско учење/i
};
function classify(title,summary=''){const text=String(title??'')+' '+String(summary??'');return Object.keys(RULES).filter(k=>RULES[k].test(text));}
function selectIntake(packet,now=Date.now()){
  if(!packet||!Array.isArray(packet.items)||typeof packet.generated_at!=='string')throw new Error('INVALID_PACKET');
  const generated=Date.parse(packet.generated_at);
  if(!Number.isFinite(generated)||now-generated>8*3600000||generated-now>1800000)throw new Error('STALE_PACKET');
  if(!identity)throw new Error("IDENTITY_POLICY_UNAVAILABLE");
  const byUrl=new Map();
  for(const x of packet.items){
    if(!x||typeof x!=='object'||typeof x.title!=='string'||!x.title.trim()||typeof x.source!=='string'||!x.source.trim()||typeof x.published_at!=='string')continue;
    const published=Date.parse(x.published_at);
    if(!Number.isFinite(published)||now-published>48*3600000||published-now>1800000)continue;
    if(/dead|fail|unhealthy|down/i.test(String(x.source_health_status||'')))continue;
    const key=identity.articleKey(x.original_url);
    if(!key||!classify(x.title,x.summary).length)continue;
    const prior=byUrl.get(key);
    const aliases=[...new Set([...(prior?.source_aliases||[]), ...(Array.isArray(x.source_aliases)?x.source_aliases:[]), x.source].filter(s=>typeof s==='string'&&s.trim()))];
    const quality=v=>(Number(v.relevance_score)||0)+(Number(v.source_confidence)||0);
    const preferred=prior&&quality(prior)>=quality(x)?prior:x;
    byUrl.set(key,{...preferred,source_aliases:aliases,duplicate_count:(prior?.duplicate_count||0)+1});
  }
  return {rawCount:packet.items.length,items:[...byUrl.values()],generatedAt:new Date(generated).toISOString()};
}
return Object.freeze({classify,selectIntake,domains:Object.freeze(Object.keys(RULES))});
});
