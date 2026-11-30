import {pendingQuality} from '../../scripts/wpa-truth-trust.mjs';
// WPA NEWS -> Global Media Network: data-only, deterministic editorial handoff.
import {safeHttps,classify} from './engine.mjs';
export const outputNames=['latest.json','teleprompter.md','transcript.md','captions.vtt','shorts.json','video-description.md','social-copy.md'];
export const inputNames=[...outputNames,'status.json','editorial-report.json'];
const fail=msg=>{throw new Error('HOLD: '+msg);};
const require=(ok,msg)=>{if(!ok)fail(msg);};
const decoder=new TextDecoder('utf-8',{fatal:true});
const encoder=new TextEncoder();
const isHash=s=>typeof s==='string'&&/^[a-f0-9]{64}$/.test(s);
const object=x=>x!==null&&typeof x==='object'&&!Array.isArray(x);
export function skopjeDay(now=new Date()){
 const p=new Intl.DateTimeFormat('en-GB',{timeZone:'Europe/Skopje',year:'numeric',month:'2-digit',day:'2-digit'}).formatToParts(now);
 const part=t=>p.find(x=>x.type===t).value;return part('year')+'-'+part('month')+'-'+part('day');
}
export async function webHash(bytes){
 const buf=await globalThis.crypto.subtle.digest('SHA-256',bytes);
 return Array.from(new Uint8Array(buf),x=>x.toString(16).padStart(2,'0')).join('');
}
function parse(files,name){try{return JSON.parse(decoder.decode(files.get(name)));}catch{fail('Invalid JSON: '+name);}}
const timestamp=s=>typeof s==='string'&&/T.*(?:Z|[+-]\d\d:\d\d)$/.test(s)?Date.parse(s):NaN;
const plans={
 linkedin:['PROFESSIONAL_POST','Daily professional brief; one takeaway and canonical programme link.'],
 youtube:['VIDEO_DESCRIPTION','Full edition description and source list; actual video, captions and rights review pending.'],
 facebook:['DAILY_POST','Daily factual digest with distinct WPA analysis.'],
 instagram:['REEL_OR_CAROUSEL','Select reviewed stories; original visual assets and caption review pending.'],
 tiktok:['SHORT_VIDEO','First three reviewed story scripts; no rendered video.'],
 x:['THREAD','One story per thread candidate; length and attribution must be reviewed.'],
 telegram:['OPT_IN_CHANNEL','Daily digest for official opted-in channel only.'],
 whatsapp:['OPT_IN_CHANNEL','Official channel update only; no contact harvesting or direct messaging.'],
 viber:['OPT_IN_CHANNEL','Official channel update only; no unsolicited messages.'],
 signal:['MANUAL_GROUP','Manual governed group draft only; no automation.']
};
export async function buildNewsHandoff(files,{matrix,policy,truthPolicy,now=new Date(),hash=webHash}){
 const today=skopjeDay(now);
 const truthTrust=pendingQuality(truthPolicy);
 require(policy?.mode==='draft_only'&&policy.automatic_publication===false&&policy.automatic_messaging===false,'Policy drift');
 require(files instanceof Map&&files.size===inputNames.length&&inputNames.every(n=>files.has(n)),'Exactly nine named input files required');
 for(const n of inputNames){const bytes=files.get(n);require(bytes instanceof Uint8Array&&bytes.byteLength>0&&bytes.byteLength<=2*1024*1024,'Invalid input size: '+n);}
 const pack=parse(files,'latest.json'),status=parse(files,'status.json'),report=parse(files,'editorial-report.json');
 require(object(pack)&&object(status)&&object(report),'Invalid input objects');
 require(pack.schema==='wpa-news-daily-production-pack/1.0'&&pack.programme_id==='WPA-NEWS-DAILY-v1','Unknown programme');
 require(status.schema==='wpa-news-web-production-status/1.0','Unknown status schema');
 const generated=timestamp(pack.generated_at);
 require(Number.isFinite(generated)&&generated<=now.getTime()+300000&&skopjeDay(new Date(generated))===today&&pack.product_date===today&&status.product_date===today&&report.product_date===today,'Edition is not current Skopje day');
 for(const k of ['generated_at','programme_id','word_count','runtime_estimate_minutes'])require(status[k]===pack[k],'Status/manifest mismatch: '+k);
 for(const x of [pack,status])require(x.boundaries?.automatic_external_publication===false&&x.boundaries?.human_gate_required===true,'Human Gate boundary drift');
 require(pack.boundaries.source_facts_and_wpa_analysis_separated===true&&pack.boundaries.canonical_presenter_faces_locked===true&&pack.boundaries.macedonian_editorial_review_required_before_on_air===true,'Editorial or identity boundary drift');
 require(pack.presenters?.female?.public_alias==='Дипломатка'&&pack.presenters?.male?.public_alias==='Дипломат','Presenter identity drift');
 require(pack.canonical_input?.system==='WPA Journal Live'&&pack.canonical_input.original_sources_authoritative===true,'Canonical source boundary drift');
 require(status.release_state==='PENDING_HUMAN_GATE','Unexpected release state');
 const hashes=status.integrity?.files;
 require(status.integrity?.algorithm==='sha256'&&object(hashes)&&Object.keys(hashes).length===outputNames.length,'Missing seven-output integrity map');
 for(const n of outputNames)require(isHash(hashes[n])&&await hash(files.get(n))===hashes[n],'Output hash mismatch: '+n);
 const revision=hashes['latest.json'];
 require(report.status==='PREFLIGHT_PASS'&&Array.isArray(report.issues)&&report.issues.length===0&&report.draft_sha256===revision&&report.source_verification==='NOT_PROVEN_BY_PREFLIGHT'&&report.human_gate==='PENDING'&&report.external_release===false,'Editorial preflight not passed for exact manifest');
 require(decoder.decode(files.get('captions.vtt')).startsWith('WEBVTT\n'),'Invalid captions');
 require(JSON.stringify(parse(files,'shorts.json'))===JSON.stringify(pack.shorts),'Shorts mismatch');
 const review=pack.editorial_review;
 require(review?.schema==='wpa-news-editorial-input/1.0'&&review.product_date===today&&review.source_verification==='REVIEWER_ATTESTED_NOT_MACHINE_VERIFIED'&&review.human_gate==='PENDING'&&isHash(review.draft_sha256)&&Array.isArray(review.items),'Missing source review record');
 require(Array.isArray(pack.source_items)&&pack.source_items.length>=1&&pack.source_items.length<=8&&status.source_count===pack.source_items.length&&Array.isArray(pack.script_lines),'Invalid source coverage');
 const kept=review.items.filter(r=>r.disposition==='KEEP');
 require(kept.length===pack.source_items.length&&new Set(kept.map(r=>r.source_url)).size===kept.length,'KEEP coverage mismatch');
 const reports=pack.script_lines.filter(l=>l.kind==='source_report'),analyses=pack.script_lines.filter(l=>l.kind==='wpa_analysis');
 require(reports.length===kept.length&&analyses.length===kept.length,'Fact/analysis coverage mismatch');
 const seen=new Set(),stories=[];
 for(const s of pack.source_items){
   const url=s.original_url, r=kept.find(x=>x.source_url===url), f=reports.filter(x=>x.source_url===url), a=analyses.filter(x=>x.source_url===url);
   require(safeHttps(url)&&!seen.has(url)&&typeof s.source==='string'&&s.source.trim()&&policy.topics.some(t=>t.id===s.domain),'Invalid source or field');
   seen.add(url);
   const checked=timestamp(r?.checked_at);
   require(r&&safeHttps(r.evidence_url)&&['official_statement','secondary_report'].includes(r.source_type)&&typeof r.evidence_note==='string'&&r.evidence_note.trim().length>=15&&Number.isFinite(checked)&&checked>=generated&&checked<=now.getTime()+300000&&skopjeDay(new Date(checked))===today,'Incomplete source review');
   require(f.length===1&&a.length===1,'Non-unique story mapping');
   for(const line of [f[0],a[0]])require(line.source===s.source&&line.domain===s.domain&&typeof line.text==='string'&&line.text.trim()&&!line.text.includes('…')&&!line.text.includes('...'),'Invalid source attribution or clipped text');
   require(await hash(encoder.encode(f[0].text))===r.facts_sha256&&await hash(encoder.encode(a[0].text))===r.analysis_sha256,'Editorial text binding mismatch');
   const topics=[...new Set([s.domain,...classify(f[0].text+' '+a[0].text,policy).map(t=>t.id)])];
   stories.push({id:'STORY-'+(stories.length+1),domain:s.domain,topic_candidates:topics,source:s.source,original_url:url,evidence_url:r.evidence_url,source_type:r.source_type,checked_at:r.checked_at,facts_mk:f[0].text,wpa_analysis_mk:a[0].text});
 }
 require(matrix.length>0&&new Set(matrix.map(c=>c.id)).size===matrix.length,'Invalid channel matrix');
 const registered=matrix.filter(c=>c.registered&&c.delivery==='MANUAL_DRAFT_ONLY');
 require(registered.length>0,'No registered channel');
 const canonical='https://worldprotocolacademy.mk/media/news/';
 const blocks=s=>['ФАКТИ — '+s.source,s.facts_mk,'WPA АНАЛИЗА',s.wpa_analysis_mk,'Оригинален извор: '+s.original_url,'Извор за проверка: '+s.evidence_url].join('\n');
 const drafts=registered.map(c=>{
   const [format,note]=plans[c.id]||['NATIVE_REVIEW','Adapt the reviewed core to the platform format; no automatic publishing.'];
   const selected=['instagram','tiktok'].includes(c.id)?stories.slice(0,3):stories;
   const key=['WPA-NEWS-DAILY-v1',today,c.id,'mk'].join(':');
   return {channel:c.id,delivery_key:key,revision_sha256:revision,state:'HUMAN_REVIEW_PENDING',adapter:c.adapter,registry_difference:c.registry_difference,format,format_review:note,story_ids:selected.map(s=>s.id),
     text_blocks:selected.map(s=>({story_id:s.id,text:blocks(s)})),programme_link:canonical,language:'mk',length_and_media_review_required:true};
 });
 return {schema:'wpa-news-social-handoff/0.2',version:'0.2.0',edition_key:'WPA-NEWS-DAILY-v1:'+today,product_date:today,manifest_sha256:revision,editorial_report_sha256:await hash(files.get('editorial-report.json')),verified_output_hashes:hashes,
   state:'HUMAN_REVIEW_PENDING',source_verification:'REVIEWER_ATTESTED_NOT_MACHINE_VERIFIED',human_gate:'PENDING',automatic_publication:false,automatic_messaging:false,language:'mk',programme_link:canonical,truth_trust:truthTrust,stories,
   channel_drafts:drafts,unregistered_channels:matrix.filter(c=>!registered.includes(c)).map(c=>({id:c.id,state:'ACCOUNT_VERIFICATION_REQUIRED'})),
   limitations:['Input integrity and review record consistency only; not independent source verification or approval','Draft blocks are not native platform-ready posts, translations or rendered media','Stable delivery keys are not a persistent deduplication ledger; no external delivery','Current programme link is not a permanent edition URL','No personal profiles, tracking, unsolicited messaging or paid services']};
}
