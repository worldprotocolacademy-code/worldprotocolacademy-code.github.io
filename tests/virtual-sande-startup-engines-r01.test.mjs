import test from 'node:test';
import assert from 'node:assert/strict';
import {startupReport,requireEngine,fileEngine,TASK_GUIDANCE,HYBRID_PROFILE} from '../tools/virtual-sande/wpa-startup-engine-r01.mjs';
import {compareTextVersions} from '../tools/virtual-sande/wpa-text-comparison-engine-r01.mjs';
import {createWorker} from '../tools/virtual-sande/wpa-private-workspace-pilot.mjs';
import {createPrivateWorkspaceClient,planStartup,validateStartupReport} from '../scripts/virtual-sande-private-workspace-client.mjs';
const origin='https://pilot.example.test';
const env=()=>({PILOT_ENABLED:'true',PILOT_ORIGIN:origin,PILOT_RATE_LIMIT:{limit:async()=>({success:true})},SYNTHESIS_MODEL:'fixture',EVIDENCE_RECEIPT_KEY:'test-only-012345678901234567890123456789',AI:{run:async()=>assert.fail('Unexpected provider call')}});
const doc=(id,text,method='utf8_text')=>({id,text,method});
test('readiness is configuration only, per-engine and without provider calls',()=>{
 const r=startupReport(env());
 assert.equal(r.status,'CONFIGURED_NOT_LIVE_TESTED');
 assert.equal(r.engines.text_file.state,r.status);
 assert.equal(r.engines.document.reason,'BINARY_SAFETY_SERVICE_REQUIRED');
 assert.equal(r.engines.vision.state,'BLOCKED');
 assert.equal(r.engines.corpus.state,'BLOCKED');
 assert.equal(r.paid_calls,0);assert.equal(r.live_verified,false);
 assert.throws(()=>requireEngine(env(),'document'),/BINARY_SAFETY_SERVICE_REQUIRED/);
 assert.equal(startupReport({...env(),PILOT_ENABLED:'false'}).status,'BLOCKED');
 assert.equal(startupReport({...env(),SYNTHESIS_PROVIDER:'openai'}).status,'BLOCKED');
 assert.equal(fileEngine('a.DOCX'),'document');
 assert.equal(fileEngine('a.exe'),null);
 assert.match(HYBRID_PROFILE,/not Sande Smiljanov/);
 assert.ok(TASK_GUIDANCE.conversation&&TASK_GUIDANCE.schematic&&TASK_GUIDANCE.synthesis&&TASK_GUIDANCE.comparison);
});
test('readiness route requires authentication, exact origin, no quota charge or secret exposure',async()=>{
 const e=env();e.PILOT_RATE_LIMIT.limit=async()=>assert.fail('Rate limit charge on readiness');
 const req=(o=origin)=>new Request(origin+'/private-api/readiness',{method:'POST',headers:{Origin:o}});
 assert.equal((await createWorker({authorize:async()=>false}).fetch(req(),e)).status,401);
 const w=createWorker({authorize:async()=> 'synthetic'});
 assert.equal((await w.fetch(req('https://other.test'),e)).status,403);
 assert.equal((await w.fetch(req(),{...e,PILOT_ENABLED:'false'})).status,503);
 const r=await w.fetch(req(),e);assert.equal(r.status,200);
 const raw=await r.text();assert.doesNotMatch(raw,/test-only-012345/);assert.equal(JSON.parse(raw).paid_calls,0);
});
test('client preflight blocks unavailable requested dependency before uploads',async()=>{
 const r=startupReport(env());
 assert.equal(planStartup(r,[]).ready,true);
 assert.equal(planStartup(r,[{name:'a.pdf'}]).ready,false);
 assert.equal(planStartup(r,[{name:'a.txt'}]).ready,true);
 assert.equal(planStartup(r,[],true).ready,false);
 assert.throws(()=>validateStartupReport({...r,live_verified:true}),/INVALID_STARTUP_REPORT/);
 const c=createPrivateWorkspaceClient({origin,configuredPath:'/private-api',fetcher:async(url)=>{assert.equal(url,origin+'/private-api/readiness');return Response.json(r);}});
 assert.deepEqual(await c.readiness(),r);
});
test('deterministic comparison retains both versions, identifies separate changes, no automatic merge',async()=>{
 const a=doc('old','a\nold\nstable\nx\nend\n'),b=doc('new','a\nnew\nstable\ny\nend\n');
 const r=await compareTextVersions(a,b);
 assert.equal(r.changed_ranges,2);assert.equal(r.granularity,'line');assert.equal(r.extracted_text_roundtrip_verified,true);
 assert.equal(r.original_file_fidelity_verified,false);assert.equal(r.automatic_merge,false);
 assert.equal(r.ranges.map(x=>a.text.slice(x.old_start,x.old_end)).join(''),a.text);
 assert.equal(r.ranges.map(x=>b.text.slice(x.new_start,x.new_end)).join(''),b.text);
 assert.deepEqual(r,await compareTextVersions(a,b));
});
test('identical, added, removed, CRLF, unicode and bounded coarse comparison',async()=>{
 for(const [a,b] of [['same','same'],['a\n','a\nb\n'],['a\nb\n','a\n'],['a\r\n','a\n'],['😀 x','😀 y'],['x\n'.repeat(500)+'😀','x\n'.repeat(500)+'😁']]){
  const r=await compareTextVersions(doc('a',a),doc('b',b));
  assert.equal(r.extracted_text_roundtrip_verified,true);
  assert.equal(r.changed_ranges===0,a===b);
  assert.equal(r.ranges.map(x=>a.slice(x.old_start,x.old_end)).join(''),a);
  assert.equal(r.ranges.map(x=>b.slice(x.new_start,x.new_end)).join(''),b);
 }
 await assert.rejects(compareTextVersions(doc('a','x','vision_observation_not_verified_ocr'),doc('b','y')),/COMPARISON_INPUT_INVALID/);
 await assert.rejects(compareTextVersions(doc('a','x'),doc('a','y')),/COMPARISON_INPUT_INVALID/);
});
test('existing protected route actually invokes comparison after signed text conversion',async()=>{
 const e=env();let calls=0;
 e.AI.run=async(model,input)=>{calls++;assert.match(input.messages[0].content,/deterministic comparison/);assert.equal(JSON.parse(input.messages[1].content).comparison.changed_ranges,1);return {response:JSON.stringify({blocks:[{kind:'draft',text:'Provisional comparison.',refs:[]}]})};};
 const w=createWorker({authorize:async()=> 'synthetic'});
 const request=(path,body)=>new Request(origin+'/private-api/'+path,{method:'POST',headers:{Origin:origin,'X-WPA-Consent':'document-processing',...(body instanceof FormData?{}:{'Content-Type':'application/json'})},body:body instanceof FormData?body:JSON.stringify(body)});
 const docs=[];
 for(const [name,text] of [['old.txt','original'],['new.txt','revised']]){
  const f=new FormData();f.append('file',new File([text],name));f.append('question','Compare versions');
  const r=await w.fetch(request('convert',f),e);assert.equal(r.status,200);docs.push((await r.json()).document);
 }
 const payload={question:'Compare versions',lang:'en',taskMode:'comparison',documents:docs};
 const bad=await w.fetch(request('analyze',{...payload,documents:docs.slice(0,1)}),e);assert.equal(bad.status,400);assert.equal(calls,0);
 const r=await w.fetch(request('analyze',payload),e);assert.equal(r.status,200);const data=await r.json();assert.equal(data.comparison.changed_ranges,1);assert.equal(data.human_gate,'HOLD');assert.equal(calls,1);
});

test('canonical hybrid profile preserves validated evidence and abstentions, simplifies only plain conversation',async()=>{
 const {PROFILE_VERSION,presentHybridAnswer}=await import('../tools/virtual-sande/wpa-hybrid-profile-v1.mjs');
 const {evaluateModelOutput}=await import('../tools/virtual-sande/wpa-semantic-evidence-r01.mjs');
 assert.equal(PROFILE_VERSION,'WPA_VS_HYBRID_PROFILE_1_0');
 const dialog=evaluateModelOutput(JSON.stringify({blocks:[{kind:'conversation',text:'Hello! How can I help?',refs:[]}]}),new Map(),'en');
 assert.deepEqual(presentHybridAnswer(dialog),{answer:'Hello! How can I help?',presentation:'NATURAL_CONVERSATION'});
 assert.equal(presentHybridAnswer(dialog,{hasEvidence:true}).answer,dialog.answer);
 assert.equal(presentHybridAnswer(dialog,{mode:'schematic'}).answer,dialog.answer);
 const rejected=evaluateModelOutput('not JSON',new Map(),'en');
 assert.equal(presentHybridAnswer(rejected).answer,rejected.answer);
 const mixed=evaluateModelOutput(JSON.stringify({blocks:[{kind:'conversation',text:'Hello.',refs:[]},{kind:'analysis',text:'Provisional interpretation.',refs:[]}]}),new Map(),'en');
 assert.equal(presentHybridAnswer(mixed).presentation,'EVIDENCE_LABELLED');
});
