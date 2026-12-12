import test from 'node:test';
import assert from 'node:assert/strict';
import {OPENAI_MODEL,OPENAI_URL,runOpenAI,responseText,OpenAIQuota} from '../tools/virtual-sande/wpa-openai-responses-r01.mjs';
import {createWorker} from '../tools/virtual-sande/wpa-private-workspace-pilot.mjs';
const origin='https://pilot.example.test';
const messages=[{role:'system',content:'Test instructions'},{role:'user',content:'Synthetic question'}];
const response=(text='Synthetic answer')=>({status:'completed',model:OPENAI_MODEL,output:[{type:'message',role:'assistant',status:'completed',content:[{type:'output_text',text}]}]});
function fixture(){
 const requests=[],reservations=[];
 const env={PILOT_ENABLED:'true',PILOT_ORIGIN:origin,SYNTHESIS_PROVIDER:'openai',OPENAI_ENABLED:'true',OPENAI_MODEL,OPENAI_API_KEY:'synthetic-test-key-never-real-0000',OPENAI_DAILY_MAX_CALLS:'3',
  PILOT_RATE_LIMIT:{limit:async()=>({success:true})},
  OPENAI_QUOTA:{idFromName:x=>x,get:()=>({fetch:async(u,o)=>{reservations.push(JSON.parse(o.body));return Response.json({reserved:true});}})}};
 const fetcher=async(u,o)=>{requests.push({u,o,body:JSON.parse(o.body)});return Response.json(response());};
 return {env,requests,reservations,fetcher};
}
test('official fixed endpoint, pinned model, no stored response or execution tools, image data passed',async()=>{
 const f=fixture(),image='data:image/png;base64,AAAA';
 assert.equal(await runOpenAI(f.env,messages,{image,fetcher:f.fetcher}),'Synthetic answer');
 assert.equal(f.requests[0].u,OPENAI_URL);
 assert.equal(f.requests[0].body.model,OPENAI_MODEL);
 assert.equal(f.requests[0].body.store,false);
 assert.equal(f.requests[0].body.input[0].role,'developer');
 assert.equal(f.requests[0].body.input[1].content[1].image_url,image);
 assert.equal(f.requests[0].body.tools,undefined);
 assert.deepEqual(f.reservations,[{limit:3}]);
});
test('disabled, unknown model, missing key, quota unavailable and oversize fail without provider request',async()=>{
 const f=fixture();
 for(const patch of [{OPENAI_ENABLED:'false'},{OPENAI_MODEL:'unapproved'},{OPENAI_API_KEY:''},{OPENAI_QUOTA:null},{OPENAI_DAILY_MAX_CALLS:'101'}])await assert.rejects(runOpenAI({...f.env,...patch},messages,{fetcher:f.fetcher}));
 await assert.rejects(runOpenAI(f.env,[messages[0],{role:'user',content:'a'.repeat(240001)}],{fetcher:f.fetcher}),/OPENAI_INPUT_LIMIT/);
 assert.equal(f.requests.length,0);
});
test('quota rejection prevents provider request',async()=>{
 const f=fixture();f.env.OPENAI_QUOTA.get=()=>({fetch:async()=>Response.json({reserved:false},{status:429})});
 await assert.rejects(runOpenAI(f.env,messages,{fetcher:f.fetcher}),/OPENAI_DAILY_QUOTA_REACHED/);assert.equal(f.requests.length,0);
});
test('incomplete, refusal, unexpected model and tool output never accepted',()=>{
 for(const data of [{...response(),status:'incomplete'},{...response(),model:'another-model'},{...response(),output:[{type:'function_call'}]},{...response(),output:[{type:'message',role:'assistant',status:'completed',content:[{type:'refusal',refusal:'withheld'}]}]}])assert.throws(()=>responseText(data));
});
test('authenticated protected route requires independent OpenAI consent and rejects disabled config',async()=>{
 const f=fixture(),worker=createWorker({authorize:async()=> 'synthetic-tester',openaiFetch:f.fetcher});
 const req=(consent=false)=>new Request(origin+'/private-api/analyze',{method:'POST',headers:{Origin:origin,'Content-Type':'application/json','X-WPA-Consent':'document-processing',...(consent?{'X-WPA-OpenAI-Consent':'synthetic-approved'}:{})},body:JSON.stringify({question:'Synthetic question',documents:[],lang:'en'})});
 assert.equal((await worker.fetch(req(),f.env)).status,403);
 assert.equal((await worker.fetch(req(true),{...f.env,OPENAI_ENABLED:'false'})).status,503);
 assert.equal(f.requests.length,0);
 const provider=async(u,o)=>{f.requests.push({u,o});return Response.json(response(JSON.stringify({blocks:[{kind:'draft',text:'Synthetic draft for review.',refs:[]}]})));};
 const result=await createWorker({authorize:async()=> 'synthetic-tester',openaiFetch:provider}).fetch(req(true),f.env);
 assert.equal(result.status,200);const body=await result.json();assert.equal(body.model_provider,'openai');assert.equal(body.model,OPENAI_MODEL);assert.equal(body.human_gate,'HOLD');
 assert.equal(body.semantic.independent_fact_verification,false);assert.equal(f.requests.length,1);
});
test('durable quota reserves only configured daily attempts',async()=>{
 const records=new Map(),storage={transaction:async fn=>fn({get:async k=>records.get(k),put:async(k,v)=>records.set(k,v)})};
 const quota=new OpenAIQuota({storage});
 const req=()=>new Request('https://quota.internal/reserve',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({limit:2})});
 assert.equal((await quota.fetch(req())).status,200);assert.equal((await quota.fetch(req())).status,200);assert.equal((await quota.fetch(req())).status,429);
 assert.equal(records.get('daily').count,2);
});

test('response model must match the literal configured alias or exact dated snapshot',()=>{
 for(const model of [OPENAI_MODEL,OPENAI_MODEL+'-2026-12-12']){
  assert.equal(responseText({...response(),model}),'Synthetic answer');
 }
 for(const model of [null,{},42,'gpt-6x2-sol','gpt-6x2-sol-2026-12-12',
  OPENAI_MODEL+'-2026-1-12',OPENAI_MODEL+'-2026-12-12\n',
  OPENAI_MODEL+'-2026-12-12\\',OPENAI_MODEL+'-2026-12-12-extra',
  ' '+OPENAI_MODEL,OPENAI_MODEL+'-２０２６-１２-１２',
  OPENAI_MODEL+'-2026-12-1\n',OPENAI_MODEL+'-2026-12-12\u0000']){
  assert.throws(()=>responseText({...response(),model}),/OPENAI_MODEL_MISMATCH/);
 }
});
