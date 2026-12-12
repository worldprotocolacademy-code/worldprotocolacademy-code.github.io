/* Virtual Sande start engine: pure configuration preflight, no paid probes.
 * Reuses the protected worker, evidence checks and provider adapter.
 * A configured binding is not a tested or live service.
 */
import {requireOpenAI,usesOpenAI} from './wpa-openai-responses-r01.mjs';
import {loadSourceManifest} from './wpa-source-language-r01.mjs';

export const STARTUP_VERSION='WPA_VS_STARTUP_R01';
export const TASK_GUIDANCE=Object.freeze({
 auto:'Respond naturally and directly; choose the proportionate structure for the confirmed task.',
 conversation:'Use a natural, attentive dialogue. Acknowledge concerns expressed by the user without claiming feelings, personhood or inferred mental states. Answer directly; ask a focused question only when needed.',
 schematic:'Present the requested content as concise ordered steps, a compact comparison or a labelled textual scheme when useful. Do not invent data or claim to have generated a graphic.',
 comparison:'Explain the deterministic comparison of the two extracted text versions. Distinguish changes from interpretation; never claim to merge or edit the original. Cite evidence for any substantive interpretation.',
 analysis:'Compare supplied materials, cite concrete excerpts, identify contradictions and limits. For images separate visible observations, uncertainty, contextual interpretation and synthesis.',
 synthesis:'Combine the supported information into a coherent assessment; separate observations, evidence, interpretation, limitations, constructive options and a proportionate next step. Do not suppress adverse evidence.',
 authoring:'Write the requested original draft or specific section with substantive prose, not just headings. Keep uncompleted sections explicit.',
 review:'Identify concrete errors and unsupported claims; provide revised text where requested.'
});
export const HYBRID_PROFILE='Virtual Sande remains an AI assistant, not Sande Smiljanov or a person. Use a warm, respectful, conversational and academically disciplined voice. Be empathetic in wording without claiming emotions, consciousness, a personal bond, or certainty about a user’s feelings. Do not flatter or replace evidence with reassurance. Use literary Macedonian or British English as requested. For substantial analytical work, prefer a clear answer, relevant structure, synthesis and practical next steps. For ordinary greetings or simple questions, respond briefly and naturally. Critical public-interest facts and limitations take priority over positive sentiment. No automatic action or institutional approval.';
const has=(o,k)=>typeof o?.[k]==='function';
const gate=(ok,reason)=>({state:ok?'CONFIGURED_NOT_LIVE_TESTED':'BLOCKED',reason:ok?null:reason});
export function startupReport(env={}){
 const enabled=env.PILOT_ENABLED==='true';
 const rate=has(env.PILOT_RATE_LIMIT,'limit');
 const provider=usesOpenAI(env)?'openai':(!env.SYNTHESIS_PROVIDER||env.SYNTHESIS_PROVIDER==='workers_ai')?'workers_ai':'unknown';
 let providerReason=null;
 if(provider==='openai'){try{requireOpenAI(env);}catch(e){providerReason=e?.code==='OPENAI_QUOTA_NOT_CONFIGURED'?'OPENAI_QUOTA_NOT_CONFIGURED':'OPENAI_NOT_CONFIGURED';}}
 else if(provider==='workers_ai'){if(!has(env.AI,'run')||typeof env.SYNTHESIS_MODEL!=='string'||!env.SYNTHESIS_MODEL.trim())providerReason='MODEL_NOT_CONFIGURED';}
 else providerReason='UNKNOWN_PROVIDER';
 const baseReason=!enabled?'PILOT_DISABLED':!rate?'RATE_LIMIT_REQUIRED':providerReason;
 const receipt=typeof env.EVIDENCE_RECEIPT_KEY==='string'&&env.EVIDENCE_RECEIPT_KEY.length>=32;
 const scan=has(env.FILE_SAFETY,'fetch');
 const receiptReason=baseReason||(!receipt?'RECEIPT_KEY_REQUIRED':null);
 const scanReason=receiptReason||(!scan?'BINARY_SAFETY_SERVICE_REQUIRED':null);
 const docReason=scanReason||(!has(env.AI,'toMarkdown')?'CONVERTER_UNAVAILABLE':null);
 const imageReason=scanReason||(provider==='workers_ai'&&(!has(env.AI,'run')||env.VISION_MODEL!=='@cf/meta/llama-3.2-11b-vision-instruct')?'VISION_MODEL_NOT_CONFIGURED':null);
 let corpusReason=baseReason;
 if(!corpusReason){
  if(env.CORPUS_ENABLED!=='true'||env.AI_SEARCH_NAME!=='protocol-ai-v4-final'||!has(env.AI,'autorag'))corpusReason='PUBLIC_CORPUS_NOT_CONFIGURED';
  else try{loadSourceManifest(env.WPA_CORPUS_SOURCE_MANIFEST);}catch{corpusReason='CORPUS_RIGHTS_MAP_REQUIRED';}
 }
 return {version:STARTUP_VERSION,provider,status:baseReason?'BLOCKED':'CONFIGURED_NOT_LIVE_TESTED',
  engines:{conversation:gate(!baseReason,baseReason),text_file:gate(!receiptReason,receiptReason),
   document:gate(!docReason,docReason),vision:gate(!imageReason,imageReason),corpus:gate(!corpusReason,corpusReason),
   synthesis:gate(!baseReason,baseReason)},
  voice:{state:'BROWSER_CAPABILITY_CHECK_REQUIRED'},human_gate:'HOLD',
  provider_probe_performed:false,live_verified:false,automatic_activation:false,paid_calls:0};
}
export function requireEngine(env,name){
 const g=startupReport(env).engines[name];
 if(!g||g.state!=='CONFIGURED_NOT_LIVE_TESTED')throw Object.assign(new Error(g?.reason||'ENGINE_UNKNOWN'),{status:503,code:g?.reason||'ENGINE_UNKNOWN'});
}
export function fileEngine(name){
 const ext=String(name||'').split('.').pop().toLowerCase();
 if(['txt','md','markdown','csv','json'].includes(ext))return 'text_file';
 if(['pdf','docx'].includes(ext))return 'document';
 if(['jpg','jpeg','png'].includes(ext))return 'vision';
 return null;
}
