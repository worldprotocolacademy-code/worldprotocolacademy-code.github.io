/* Bounded source priority and Macedonian-language QA. No new retrieval calls. */
export const LANGUAGE_STANDARD='MACEDONIAN_LANGUAGE_STANDARD.md + docs/WPA_PRAVOPIS_VODIC.md (based on Pravopis 2017)';
export const SOURCE_PRIORITY_VERSION='WPA_SOURCE_PRIORITY_R01';
export const MK_GUIDANCE='Use standard literary Macedonian Cyrillic in newly generated prose. Follow the 2017 Macedonian orthography and existing WPA language standard: sentence-case institutional titles, lowercase titles and functions within sentences, Macedonian quotation marks, correct Cyrillic letters and punctuation. Avoid nonstandard Serbian, Bulgarian and Russian calques and spelling; do not reject accepted Macedonian loanwords, names or technical identifiers. Use established WPA terminology. Preserve direct source quotations exactly in their original language; explain them in Macedonian. Do not invent language rules. Where uncertain, flag the need for language review.';
export const SOURCE_GUIDANCE='For WPA bibliographic support, first use relevant and eligible books and papers attributed to Sande Smiljanov in the reviewed server manifest, then relevant authorised works by other library authors. Distinguish authorial doctrine and interpretation from established fact. Prioritise relevance, applicable jurisdiction, source date and authoritative primary evidence; never suppress a contradiction. A source name or mere mention of an author does not prove authorship. Only cite actual supplied passages. Do not imply that the whole library was searched or that a bibliographic record was read. External source discovery is a separate authorised step; if unavailable, report the evidence gap and request the original source instead of inventing a citation.';
const RIGHTS=new Set(['wpa_owned','public_domain_verified','open_licence_verified','licensed_for_rag','explicit_permission_verified']);
const safeText=(v,n)=>typeof v==='string'&&v.trim().length>0&&v.length<=n&&!/[\u0000-\u001f\u007f]/u.test(v);
function safePath(s){
 if(!safeText(s,600)||/[\\:?#%]/u.test(s)||s.startsWith('/')||s.split('/').some(x=>!x||x==='.'||x==='..'||x.startsWith('.')))return false;
 return !/(?:answer[-_ ]?keys?|certification_pool|live_exam|student_records|applications|identity_documents|payments|private|classified|secrets)/i.test(s);
}
export function loadSourceManifest(raw,now=Date.now()){
 if(typeof raw!=='string'||!raw.length||raw.length>500000)throw Error('SOURCE_RIGHTS_MANIFEST_REQUIRED');
 let data;try{data=JSON.parse(raw);}catch{throw Error('SOURCE_RIGHTS_MANIFEST_INVALID');}
 if(data?.schema!=='wpa-reviewed-corpus-source-map/1.0'||!Array.isArray(data.entries)||!data.entries.length||data.entries.length>3000)throw Error('SOURCE_RIGHTS_MANIFEST_INVALID');
 const map=new Map();
 for(const x of data.entries){
  if(!x||!safePath(x.filename)||map.has(x.filename)||!safeText(x.source_identity,240)||!safeText(x.provenance,500)||!safeText(x.author,240)||!safeText(x.title,500)||!safeText(x.reviewed_by,160)||!safeText(x.reviewed_at,64)||!Number.isFinite(Date.parse(x.reviewed_at))||Date.parse(x.reviewed_at)>now||!RIGHTS.has(x.rights_status)||x.rag_permission!==true||x.retention_permission!==true||x.public_or_licensed_status!==true||!['author','library'].includes(x.tier))throw Error('SOURCE_RIGHTS_MANIFEST_INVALID');
  // This is an authorised maintainer's attribution, not name inference from an excerpt.
  if(x.tier==='author'&&(!['Sande Smiljanov','Санде Смиљанов'].includes(x.author)||!safeText(x.bibliography_id,80)||!(/^(?:AC|WP|PN)-\d{3}$|^STRATEGIC-2026$/.test(x.bibliography_id))))throw Error('AUTHOR_RECORD_ID_REQUIRED');
  if(x.bibliography_id!==undefined&&!safeText(x.bibliography_id,80))throw Error('SOURCE_RECORD_ID_INVALID');
  map.set(x.filename,Object.freeze({...x}));
 }
 return map;
}
export function selectLibraryRows(rows,manifest){
 if(!Array.isArray(rows)||!(manifest instanceof Map))throw Error('CORPUS_RESULT_INVALID');
 const accepted=[],seen=new Set();let excluded=0;
 for(const r of rows.slice(0,5)){
  const meta=manifest.get(r?.filename);
  const excerpt=(Array.isArray(r?.content)?r.content.map(x=>typeof x?.text==='string'?x.text:'').join('\n'):'').slice(0,1500);
  if(!meta||!excerpt.trim()||!Number.isFinite(r.score)||r.score<0.4||r.score>1){excluded++;continue;}
  const key=JSON.stringify([meta.filename,excerpt]);if(seen.has(key))continue;seen.add(key);
  accepted.push({source:meta.filename,source_identity:meta.source_identity,title:meta.title,author:meta.author,bibliography_id:meta.bibliography_id||null,tier:meta.tier,rights_status:meta.rights_status,score:r.score,excerpt});
 }
 accepted.sort((a,b)=>(a.tier==='author'?0:1)-(b.tier==='author'?0:1)||b.score-a.score||a.source.localeCompare(b.source));
 const corpus=accepted.map((r,i)=>({...r,id:'WPA-'+(i+1)}));
 return {corpus,selection:{version:SOURCE_PRIORITY_VERSION,scope:'BOUNDED_RETRIEVED_TOP5_NOT_EXHAUSTIVE',author_excerpts:corpus.filter(x=>x.tier==='author').length,library_excerpts:corpus.filter(x=>x.tier==='library').length,excluded_results:excluded,external_search_performed:false,independent_fact_verification:false}};
}
// A small high-specificity lint, not a complete Macedonian language verifier.
// The four lexical forms are examples already listed in the repository's WPA
// Pravopis guide. Exact cited text is exempt; names and foreign language
// examples can require human review. No blanket foreign-word deletion.
export function macedonianFlags(text,quotes=[]){
 let prose=text;
 for(const q of quotes)if(typeof q==='string'&&q)prose=prose.split(q).join(' ');
 const findings=[];
 if(/[ђћъщыэёіїєў]/iu.test(prose))findings.push('NON_MK_CYRILLIC_REVIEW');
 const words=prose.toLowerCase().normalize('NFC').match(/[\p{L}\p{M}]+(?:-[\p{L}\p{M}]+)*/gu)||[];
 const forms=new Set(['магистар','министар','сепство','себе-перцепција']);
 if(words.some(w=>forms.has(w)))findings.push('WPA_PRAVOPIS_EXAMPLE_REVIEW');
 return findings;
}
