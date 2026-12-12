/* Same-origin, authenticated pilot client. Never uses the public /ask API.
 * A staging page must explicitly provide a wpa-private-workspace-api meta tag.
 */
const READY='CONFIGURED_NOT_LIVE_TESTED';
const ENGINE_NAMES=['conversation','text_file','document','vision','corpus','synthesis'];
export function validateStartupReport(data){
 if(!data||data.version!=='WPA_VS_STARTUP_R01'||!['openai','workers_ai','unknown'].includes(data.provider)||![READY,'BLOCKED'].includes(data.status)||data.human_gate!=='HOLD'||data.provider_probe_performed!==false||data.live_verified!==false||data.automatic_activation!==false||data.paid_calls!==0||ENGINE_NAMES.some(k=>!data.engines?.[k]||![READY,'BLOCKED'].includes(data.engines[k].state)))throw Error('INVALID_STARTUP_REPORT');
 if(data.engines.conversation.state!==data.status)throw Error('INCONSISTENT_STARTUP_REPORT');
 return data;
}
export function planStartup(report,files=[],corpus=false){
 if(!report||report.status!==READY)return {ready:false,reason:'STARTUP_NOT_READY'};
 if(!Array.isArray(files)||files.length>20)return {ready:false,reason:'DOCUMENT_LIMIT'};
 const engines=new Set(['conversation','synthesis']);
 for(const file of files){
  const ext=String(file?.name||'').split('.').pop().toLowerCase();
  if(['jpg','jpeg','png'].includes(ext))engines.add('vision');
  else if(['pdf','docx'].includes(ext))engines.add('document');
  else if(['txt','md','markdown','csv','json'].includes(ext))engines.add('text_file');
  else return {ready:false,reason:'UNSUPPORTED_FORMAT'};
 }
 if(corpus)engines.add('corpus');
 const missing=[...engines].find(k=>report.engines?.[k]?.state!==READY);
 return {ready:!missing,reason:missing?(report.engines?.[missing]?.reason||'ENGINE_NOT_READY'):null,engines:[...engines]};
}
export function createPrivateWorkspaceClient({origin=window.location.origin,configuredPath='',fetcher=fetch}={}){
  let base=null;
  if(configuredPath){
    try{
      const url=new URL(configuredPath,origin);
      if(url.origin===origin&&url.protocol==='https:'&&!url.search&&!url.hash&&url.pathname!=='/')base=url.origin+url.pathname.replace(/\/+$/,'');
    }catch{}
  }
  async function call(path,body,signal,openaiConsent=false){
    if(!base)throw Error('PRIVATE_PILOT_NOT_CONFIGURED');
    const headers={'X-WPA-Consent':'document-processing','Accept':'application/json'};
    if(openaiConsent===true)headers['X-WPA-OpenAI-Consent']='synthetic-approved';
    if(!(body instanceof FormData)){headers['Content-Type']='application/json';body=JSON.stringify(body);}
    const controller=new AbortController(),abort=()=>controller.abort();
    if(signal?.aborted)abort();else signal?.addEventListener('abort',abort,{once:true});
    const timer=setTimeout(abort,path==='/readiness'?10000:60000);
    try{
      const response=await fetcher(base+path,{method:'POST',headers,body,credentials:'same-origin',cache:'no-store',redirect:'error',signal:controller.signal});
      let data;try{data=await response.json();}catch{throw Error('PILOT_AUTH_OR_SERVICE_UNAVAILABLE');}
      if(!response.ok)throw Error(data?.error||'PILOT_REQUEST_FAILED');
      return data;
    }finally{clearTimeout(timer);signal?.removeEventListener('abort',abort);}
  }
  return {
    configured:!!base,
    async readiness({signal}={}){return validateStartupReport(await call('/readiness',{},signal));},
    async convert(file,{signal,question='',openaiConsent=false}={}){
      const form=new FormData();form.append('file',file,file.name);form.append('question',question);
      const data=await call('/convert',form,signal,openaiConsent);
      if(!data?.document||typeof data.document.text!=='string'||!data.document.text.trim()||typeof data.document.receipt!=='string')throw Error('NO_EXTRACTED_TEXT');
      return data.document;
    },
    async analyze({question,documents,history,lang,signal,publicCorpusQuery='',corpusConsent=false,taskMode='auto',openaiConsent=false}){
      const data=await call('/analyze',{question,documents,history,lang,publicCorpusQuery,corpusConsent,taskMode},signal,openaiConsent);
      if(typeof data?.answer!=='string'||!Array.isArray(data.coverage)||data.semantic?.version!=='WPA_SEMANTIC_EVIDENCE_R01'||!['TRACE_CHECKED_NOT_FACT_VERIFIED','ABSTAINED_INVALID_MODEL_OUTPUT'].includes(data.semantic.status)||data.semantic.independent_fact_verification!==false||data.semantic.semantic_entailment_verified!==false||data.semantic.human_gate!=='HOLD')throw Error('INVALID_OR_UNGATED_PILOT_RESPONSE');
      return data;
    },
    async suggest({question,history,lang,signal,openaiConsent=false}){
      const data=await call('/suggest',{question,history,lang},signal,openaiConsent);
      if(!Array.isArray(data?.suggestions)||data.suggestions.length!==3||data.suggestions.some(s=>typeof s!=='string'))throw Error('INVALID_SUGGESTIONS');
      return data.suggestions;
    }
  };
}
