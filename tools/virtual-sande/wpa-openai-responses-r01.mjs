/* First-party OpenAI Responses API adapter for the existing protected WPA pilot.
 * No browser keys, public /ask override, tool execution or automatic provider fallback.
 */
export const OPENAI_MODEL='gpt-6.2-sol';
export const OPENAI_URL='https://api.openai.com/v1/responses';
const MAX_PROMPT_BYTES=240000, MAX_RESPONSE_BYTES=1000000;
const fail=(status,code)=>Object.assign(new Error(code),{status,code});
const encoder=new TextEncoder();
export function usesOpenAI(env){return env.SYNTHESIS_PROVIDER==='openai';}
export function requireOpenAI(env){
 if(env.OPENAI_ENABLED!=='true'||env.OPENAI_MODEL!==OPENAI_MODEL||typeof env.OPENAI_API_KEY!=='string'||env.OPENAI_API_KEY.trim().length<20)throw fail(503,'OPENAI_NOT_CONFIGURED');
 const limit=Number(env.OPENAI_DAILY_MAX_CALLS);
 if(!/^[1-9][0-9]*$/.test(String(env.OPENAI_DAILY_MAX_CALLS))||!Number.isSafeInteger(limit)||limit>100)throw fail(503,'OPENAI_QUOTA_NOT_CONFIGURED');
 if(typeof env.OPENAI_QUOTA?.idFromName!=='function'||typeof env.OPENAI_QUOTA?.get!=='function')throw fail(503,'OPENAI_QUOTA_NOT_CONFIGURED');
 return limit;
}
async function reserve(env){
 const limit=requireOpenAI(env);
 let reply;
 try{reply=await env.OPENAI_QUOTA.get(env.OPENAI_QUOTA.idFromName('wpa-protected-openai-global')).fetch('https://quota.internal/reserve',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({limit})});}catch{throw fail(503,'OPENAI_QUOTA_UNAVAILABLE');}
 if(reply.status===429)throw fail(429,'OPENAI_DAILY_QUOTA_REACHED');
 if(!reply.ok)throw fail(503,'OPENAI_QUOTA_UNAVAILABLE');
 let record;try{record=await reply.json();}catch{throw fail(503,'OPENAI_QUOTA_UNAVAILABLE');}
 if(record?.reserved!==true)throw fail(503,'OPENAI_QUOTA_UNAVAILABLE');
}
async function readBounded(res){
 if(!res.body)throw fail(502,'OPENAI_RESPONSE_INVALID');
 const reader=res.body.getReader(),chunks=[];let size=0;
 try{for(;;){const {done,value}=await reader.read();if(done)break;size+=value.byteLength;if(size>MAX_RESPONSE_BYTES){await reader.cancel();throw fail(502,'OPENAI_RESPONSE_TOO_LARGE');}chunks.push(value);}}
 finally{reader.releaseLock();}
 const all=new Uint8Array(size);let offset=0;for(const chunk of chunks){all.set(chunk,offset);offset+=chunk.byteLength;}
 try{return JSON.parse(new TextDecoder('utf-8',{fatal:true}).decode(all));}catch{throw fail(502,'OPENAI_RESPONSE_INVALID');}
}
// Literal model prefix plus a bounded ASCII date suffix; no dynamic regex escaping.
function approvedResponseModel(model){
 if(typeof model!=='string')return false;
 if(model===OPENAI_MODEL)return true;
 const prefix=OPENAI_MODEL+'-';
 if(!model.startsWith(prefix)||model.length!==prefix.length+10)return false;
 return /^[0-9]{4}-[0-9]{2}-[0-9]{2}$/.test(model.slice(prefix.length));
}
export function responseText(data){
 if(data?.status!=='completed'||data?.error||data?.incomplete_details)throw fail(502,'OPENAI_RESPONSE_INCOMPLETE');
 if(!approvedResponseModel(data.model))throw fail(502,'OPENAI_MODEL_MISMATCH');
 if(!Array.isArray(data.output))throw fail(502,'OPENAI_RESPONSE_INVALID');
 const parts=[];
 for(const item of data.output){
  if(item.type==='reasoning')continue;
  if(item.type!=='message'||item.role!=='assistant'||item.status!=='completed'||!Array.isArray(item.content))throw fail(502,'OPENAI_RESPONSE_INVALID');
  for(const part of item.content){
   if(part.type==='refusal')throw fail(502,'OPENAI_RESPONSE_WITHHELD');
   if(part.type!=='output_text'||typeof part.text!=='string')throw fail(502,'OPENAI_RESPONSE_INVALID');
   parts.push(part.text);
  }
 }
 const answer=parts.join('\n').trim();
 if(!answer||answer.length>100000)throw fail(502,'OPENAI_RESPONSE_INVALID');
 return answer;
}
export async function runOpenAI(env,messages,{image='',maxOutput=1800,fetcher=fetch}={}){
 requireOpenAI(env);
 if(!Array.isArray(messages)||messages.length!==2||messages[0]?.role!=='system'||messages[1]?.role!=='user'||messages.some(m=>typeof m.content!=='string')||encoder.encode(JSON.stringify(messages)).byteLength>MAX_PROMPT_BYTES)throw fail(400,'OPENAI_INPUT_LIMIT');
 if(!Number.isSafeInteger(maxOutput)||maxOutput<1||maxOutput>2400)throw fail(400,'OPENAI_OUTPUT_LIMIT');
 if(image&&(typeof image!=='string'||image.length>7000000||!/^data:image\/(?:png|jpeg);base64,[A-Za-z0-9+/]+={0,2}$/.test(image)))throw fail(400,'OPENAI_IMAGE_INVALID');
 const userContent=[{type:'input_text',text:messages[1].content}];
 if(image)userContent.push({type:'input_image',image_url:image,detail:'auto'});
 const body={model:OPENAI_MODEL,store:false,reasoning:{effort:'low'},max_output_tokens:maxOutput,input:[
  {role:'developer',content:[{type:'input_text',text:messages[0].content}]},
  {role:'user',content:userContent}]};
 await reserve(env); // Reservation is never refunded on errors: caps attempts, not invoice amount.
 const controller=new AbortController(),timer=setTimeout(()=>controller.abort(),45000);
 try{
  const res=await fetcher(OPENAI_URL,{method:'POST',redirect:'error',headers:{Authorization:'Bearer '+env.OPENAI_API_KEY,'Content-Type':'application/json',Accept:'application/json'},body:JSON.stringify(body),signal:controller.signal});
  if(!res.ok){if(res.status===429)throw fail(429,'OPENAI_PROVIDER_LIMIT');throw fail(502,'OPENAI_PROVIDER_ERROR');}
  return responseText(await readBounded(res));
 }catch(e){if(e?.code)throw e;throw fail(502,controller.signal.aborted?'OPENAI_TIMEOUT':'OPENAI_UNAVAILABLE');}
 finally{clearTimeout(timer);}
}
// A single named Durable Object with atomic reservations across authenticated users.
// No public route to this object; current production config remains disabled.
export class OpenAIQuota{
 constructor(state){this.state=state;}
 async fetch(req){
  if(req.method!=='POST'||new URL(req.url).pathname!=='/reserve')return Response.json({reserved:false},{status:404});
  let limit;try{({limit}=await req.json());}catch{return Response.json({reserved:false},{status:400});}
  if(!Number.isSafeInteger(limit)||limit<1||limit>100)return Response.json({reserved:false},{status:400});
  const day=new Date().toISOString().slice(0,10);
  const reserved=await this.state.storage.transaction(async tx=>{
   const prior=await tx.get('daily');
   const count=prior?.day===day?prior.count:0;
   if(!Number.isSafeInteger(count)||count<0||count>=limit)return false;
   await tx.put('daily',{day,count:count+1});return true;
  });
  return Response.json({reserved},{status:reserved?200:429});
 }
}
