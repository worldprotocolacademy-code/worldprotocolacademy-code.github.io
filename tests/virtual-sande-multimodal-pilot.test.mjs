import test from 'node:test';
import assert from 'node:assert/strict';
import {createWorker,MAX_IMAGE_BYTES} from '../tools/virtual-sande/wpa-private-workspace-pilot.mjs';
import {createPrivateSite} from '../workers/virtual-sande-private-pilot/src/index.mjs';
import {createPrivateWorkspaceClient} from '../scripts/virtual-sande-private-workspace-client.mjs';
const origin='https://pilot.example.test', question='Compare flags', vision='@cf/meta/llama-3.2-11b-vision-instruct';
function fixture(){
 const calls=[];
 const reviewed={schema:'wpa-reviewed-corpus-source-map/1.0',entries:[{filename:'fixture.md',source_identity:'synthetic-fixture',provenance:'synthetic-test-only',author:'Sande Smiljanov',title:'Synthetic fixture, not an actual publication',bibliography_id:'AC-001',tier:'author',rights_status:'wpa_owned',rag_permission:true,retention_permission:true,public_or_licensed_status:true,reviewed_by:'fixture-reviewer',reviewed_at:'2026-11-01T00:00:00Z'}]};
 const env={PILOT_ENABLED:'true',PILOT_ORIGIN:origin,VISION_MODEL:vision,SYNTHESIS_MODEL:'fixture-model',EVIDENCE_RECEIPT_KEY:'synthetic-test-key-not-for-production-1234',PILOT_RATE_LIMIT:{limit:async()=>({success:true})},CORPUS_ENABLED:'true',AI_SEARCH_NAME:'protocol-ai-v4-final',WPA_CORPUS_SOURCE_MANIFEST:JSON.stringify(reviewed),
 FILE_SAFETY:{fetch:async()=>{calls.push(['scan']);return Response.json({clean:true,format_valid:true});}},
 AI:{run:async(model,input)=>{calls.push(['model',model,input]);return {response:model===vision?JSON.stringify({observations:['A striped flag on viewer left'],uncertainties:['Identity uncertain'],visible_text:[]}):JSON.stringify({blocks:[{kind:'draft',text:'Provisional synthesis of the evidence.',refs:[]}]})};},toMarkdown:async()=>{calls.push(['convert']);return {format:'markdown',data:'Fixture extracted text.'};},autorag:name=>({search:async args=>{calls.push(['corpus',name,args]);return {data:[{filename:'fixture.md',score:0.9,content:[{text:'Public protocol excerpt.'}]}]};}})}};
 return {env,calls,worker:createWorker({authorize:async()=> 'tester-A'})};
}
function request(path,body,consent=true,site=origin){
 const headers={Origin:site};if(consent)headers['X-WPA-Consent']='document-processing';
 if(!(body instanceof FormData)){headers['Content-Type']='application/json';body=JSON.stringify(body);}
 return new Request(origin+'/private-api/'+path,{method:'POST',headers,body});
}
async function convert(f,name,body,q=question){
 const form=new FormData();form.append('file',new File([body],name));form.append('question',q);
 const r=await f.worker.fetch(request('convert',form),f.env);const d=await r.json();assert.equal(r.status,200,JSON.stringify(d));return d.document;
}
async function analyze(f,docs,extra={}){return f.worker.fetch(request('analyze',{question,documents:docs,...extra}),f.env);}
const png=Uint8Array.from(atob('iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAIAAACQd1PeAAAADElEQVR4nGMQ0fYCAADgAIoJue1gAAAAAElFTkSuQmCC'),x=>x.charCodeAt(0));
test('disabled, unauthenticated, wrong origin, absent consent and absent rate limit fail closed',async()=>{
 const f=fixture(),r=()=>request('analyze',{question});
 assert.equal((await f.worker.fetch(r(),{...f.env,PILOT_ENABLED:'false'})).status,503);
 assert.equal((await createWorker({authorize:async()=>false}).fetch(r(),f.env)).status,401);
 assert.equal((await f.worker.fetch(request('analyze',{question},true,'https://other.test'),f.env)).status,403);
 assert.equal((await f.worker.fetch(request('analyze',{question},false),f.env)).status,403);
 assert.equal((await f.worker.fetch(r(),{...f.env,PILOT_RATE_LIMIT:null})).status,503);
 assert.equal((await f.worker.fetch(r(),{...f.env,PILOT_RATE_LIMIT:{limit:async()=>({success:false})}})).status,429);
 assert.equal(f.calls.length,0);
});
test('actual image data URI goes to vision adapter after scan, not markdown converter',async()=>{
 const f=fixture(),d=await convert(f,'flags.png',png);
 assert.equal(d.method,'vision_observation_not_verified_ocr');assert.equal(d.sha256.length,64);assert.ok(d.receipt);
 assert.equal(f.calls[0][0],'scan');assert.equal(f.calls[1][1],vision);
 assert.equal(f.calls[1][2].image,'data:image/png;base64,'+btoa(String.fromCharCode(...png)));
 const r=await analyze(f,[d]);assert.equal(r.status,200);const v=await r.json();
 assert.equal(v.coverage[0].sha256,d.sha256);assert.equal(v.coverage[0].selected_chars,d.text.length);
 assert.equal(v.corpus_status,'not_requested');
});
test('binary conversion requires scanner, and rejected file never calls model',async()=>{
 const f=fixture();f.env.FILE_SAFETY=null;
 const form=new FormData();form.append('file',new File([png],'flags.png'));form.append('question',question);
 assert.equal((await f.worker.fetch(request('convert',form),f.env)).status,503);
 assert.equal(f.calls.length,0);
});
test('PDF and DOCX use conversion after scan; text formats do not call provider',async()=>{
 const f=fixture();for(const [name,bytes] of [['a.pdf','%PDF-1.7 fixture'],['b.docx',new Uint8Array([80,75,3,4,1])]])assert.equal((await convert(f,name,bytes)).method,'provider_extraction_not_page_verified');
 for(const [name,body] of [['a.md','# test'],['a.csv','a,b\n1,2'],['a.json','{"a":1}'],['a.txt','test']])assert.equal((await convert(f,name,body)).method,'utf8_text');
 assert.deepEqual(f.calls.map(x=>x[0]),['scan','convert','scan','convert']);
});
test('tampered, expired, other principal and changed image question receipts rejected',async()=>{
 const f=fixture(),d=await convert(f,'flags.png',png);
 for(const changed of [{...d,text:'fabricated'},{...d,issued_at:Date.now()-3*3600000},{...d,sha256:'0'.repeat(64)}])assert.equal((await analyze(f,[changed])).status,422);
 assert.equal((await analyze(f,[d],{question:'Different question'})).status,422);
 const other={...f,worker:createWorker({authorize:async()=> 'tester-B'})};assert.equal((await analyze(other,[d])).status,422);
});
test('20 signed documents covered with bounded excerpts; 21 denied',async()=>{
 const f=fixture(),docs=[];
 for(let i=0;i<20;i++)docs.push(await convert(f,'doc'+i+'.md','Flag protocol evidence '.repeat(600)));
 const r=await analyze(f,docs);assert.equal(r.status,200);const data=await r.json();assert.equal(data.coverage.length,20);
 assert.ok(data.coverage.reduce((n,d)=>n+d.selected_chars,0)<=40000);assert.equal((await analyze(f,[...docs,docs[0]])).status,400);
});
test('corpus receives only separately consented public query',async()=>{
 const f=fixture(),d=await convert(f,'PRIVATE_NAME.md','PRIVATE_FIXTURE_CONTENT');
 assert.equal((await analyze(f,[d],{publicCorpusQuery:'public flag protocol'})).status,403);
 const r=await analyze(f,[d],{publicCorpusQuery:'public flag protocol',corpusConsent:true,history:[{role:'user',content:'PRIVATE_HISTORY'}]});assert.equal(r.status,200);
 const calls=f.calls.filter(x=>x[0]==='corpus');assert.equal(calls.length,1);assert.equal(calls[0][2].query,'public flag protocol');
 assert.doesNotMatch(JSON.stringify(calls),/PRIVATE_/);assert.equal((await r.json()).corpus[0].id,'WPA-1');
});
test('protected assets denied without auth, no-store and self-only connection policy',async()=>{
 const f=fixture(),req=new Request(origin+'/');
 assert.equal((await createPrivateSite({authorize:async()=>false}).fetch(req,f.env)).status,401);
 const site=createPrivateSite({authorize:async()=> 'tester-A'});
 const res=await site.fetch(req,{...f.env,ASSETS:{fetch:async r=>{assert.equal(r.headers.has('Cookie'),false);return new Response('fixture');}}});
 assert.equal(res.status,200);assert.match(res.headers.get('Cache-Control'),/no-store/);assert.match(res.headers.get('Content-Security-Policy'),/connect-src 'self'/);
});
test('client cannot route private requests off origin',async()=>{
 const c=createPrivateWorkspaceClient({origin,configuredPath:'https://other.test/private-api',fetcher:async()=>assert.fail('network')});
 assert.equal(c.configured,false);await assert.rejects(()=>c.analyze({question}),/NOT_CONFIGURED/);
});

test('explicit bounded authoring and review modes use same protected synthesis route',async()=>{
 const f=fixture();
 for(const mode of ['auto','analysis','authoring','review']){
  const r=await analyze(f,[],{question:'Write a substantive chapter on public diplomacy',taskMode:mode});
  assert.equal(r.status,200);const v=await r.json();assert.equal(v.task_mode,mode);assert.equal(v.human_gate,'HOLD');assert.ok(v.answer);
 }
 const calls=f.calls.filter(x=>x[0]==='model');assert.equal(calls.length,4);
 assert.match(calls[2][2].messages[0].content,/substantive prose, not just headings/);
 const n=f.calls.length;assert.equal((await analyze(f,[],{taskMode:'invented'})).status,400);assert.equal(f.calls.length,n);
});
test('protected voice asset allowed only after authentication, local media CSP',async()=>{
 const f=fixture(),req=new Request(origin+'/scripts/virtual-sande-protected-voice-r01.mjs');
 assert.equal((await createPrivateSite({authorize:async()=>false}).fetch(req,f.env)).status,401);
 const res=await createPrivateSite({authorize:async()=> 'tester-A'}).fetch(req,{...f.env,ASSETS:{fetch:async()=>new Response('synthetic module')}});
 assert.equal(res.status,200);assert.match(res.headers.get('Content-Security-Policy'),/media-src blob:/);
});

test('protected API checks exact selected excerpt and blocks unsupported source IDs',async()=>{
 const f=fixture(),d=await convert(f,'notes.txt','Protocol example: ceremonial order depends on the context.');
 f.env.AI.run=async()=>({response:JSON.stringify({blocks:[{kind:'excerpt',text:'ceremonial order depends on the context.',refs:[{ref:'D1-E1',quote:'ceremonial order depends on the context.'}]}]})});
 const r=await analyze(f,[d]),a=await r.json();assert.equal(r.status,200);assert.equal(a.semantic.status,'TRACE_CHECKED_NOT_FACT_VERIFIED');assert.equal(a.semantic.blocks[0].refs[0].source_id,d.id);assert.equal(a.semantic.blocks[0].refs[0].start,18);assert.equal(a.semantic.exact_reference_count,1);assert.equal(a.semantic.semantic_entailment_verified,false);
 f.env.AI.run=async()=>({response:JSON.stringify({blocks:[{kind:'analysis',text:'Invented authority',refs:[{ref:'WPA-999',quote:'fake'}]}]})});
 const blocked=await (await analyze(f,[d])).json();assert.equal(blocked.semantic.status,'ABSTAINED_INVALID_MODEL_OUTPUT');assert.doesNotMatch(blocked.answer,/Invented authority/);assert.deepEqual(blocked.semantic.blocks,[]);
});

test('corpus retrieval refuses absent rights mapping before provider call',async()=>{
 const f=fixture();delete f.env.WPA_CORPUS_SOURCE_MANIFEST;
 const r=await analyze(f,[],{publicCorpusQuery:'public flag protocol',corpusConsent:true});assert.equal(r.status,503);assert.equal(f.calls.length,0);
});
test('Macedonian language review withholds nonstandard generated wording but preserves exact quoted source',async()=>{
 const f=fixture(),d=await convert(f,'notes.txt','Original: министар.');
 f.env.AI.run=async()=>({response:JSON.stringify({blocks:[{kind:'draft',text:'Министарот говори. министар',refs:[]}]})});
 const r=await (await analyze(f,[d],{lang:'mk'})).json();assert.equal(r.semantic.status,'ABSTAINED_INVALID_MODEL_OUTPUT');assert.equal(r.semantic.reason,'MK_LANGUAGE_REVIEW_REQUIRED');assert.doesNotMatch(r.answer,/Министарот/);
 f.env.AI.run=async()=>({response:JSON.stringify({blocks:[{kind:'excerpt',text:'министар',refs:[{ref:'D1-E1',quote:'министар'}]}]})});
 const v=await (await analyze(f,[d],{lang:'mk'})).json();assert.equal(v.semantic.status,'TRACE_CHECKED_NOT_FACT_VERIFIED');assert.equal(v.semantic.blocks[0].text,'министар');
});

test('operating mode requires one signed bounded packet; no raw finance or public corpus',async()=>{
 const f=fixture();
 const packet={version:'WPA_VS_OPERATING_PACKET_R01',human_gate:'HOLD',release_authorised:false,live_verified:false,external_calls:false,paid_calls:0,summary_only:true,private_financial_data:'NOT_SHARED',self_sustaining_proven:false,status:'REVIEW_CANDIDATE',
 engines:Object.fromEntries([['institutional','WPA_SYNTHESIS_LOOP_R01'],['positive','WPA_POSITIVE_SYNTHESIS_R02'],['value','WPA_VALUE_LOOP_R01']].map(([k,algorithm])=>[k,{algorithm,status:'REVIEW_CANDIDATE',sha256:'a'.repeat(64)}])),
 task_counts:{P0:0,P1:0,P2:0,P3:0},priority_sample:[],candidate_count:0,critical_count:0,candidate_hold_count:0,portfolio_count:10,portfolio_source_hold_count:0,scenarios:['conservative','base','high'].map(name=>({name,basis:'ASSUMPTION',monthly_surplus_cents:0,break_even_units:1}))};
 const mode={taskMode:'operations'};
 assert.equal((await analyze(f,[],mode)).status,400);
 const d=await convert(f,'operating-packet.json',JSON.stringify(packet));
 assert.equal((await analyze(f,[d],{...mode,publicCorpusQuery:'public topic',corpusConsent:true})).status,400);
 assert.equal((await analyze(f,[{...d,text:'tampered'}],mode)).status,422);
 for(const patch of [{self_sustaining_proven:true},{private_financial_data:'SHARED'},{release_authorised:true},{actuals:123}]){
  const bad=await convert(f,'invalid.json',JSON.stringify({...packet,...patch}));
  assert.equal((await analyze(f,[bad],mode)).status,400);
 }
 assert.equal(f.calls.length,0);
 const r=await analyze(f,[d],mode);assert.equal(r.status,200);const data=await r.json();
 assert.equal(data.operating_review.source_authenticated,false);assert.equal(data.operating_review.self_sustaining_proven,false);
 assert.equal(data.operating_review.sha256,d.sha256);assert.equal(data.operating_review.human_gate,'HOLD');
 assert.equal(data.coverage[0].selected_chars,d.text.length);
 assert.match(f.calls[0][2].messages[0].content,/economic assumptions/);
});

test('WPA-AV-002: protected convert/analyze reject full video and audio even with a still frame; no model or scanner call',async()=>{
 const f=fixture();
 const q='Анализирај го видеото и дај ми ги главните поенти од истото, однапред многу ти благодарам, Со почит Петар';
 for(const question of [q,'Analyse this video','Transcribe this audio recording']){
  const r=await analyze(f,[],{question});assert.equal(r.status,415);assert.equal((await r.json()).error,'AUDIOVISUAL_ANALYSIS_UNSUPPORTED');
  const form=new FormData();form.append('file',new File([png],'frame.png'));form.append('question',question);
  const c=await f.worker.fetch(request('convert',form),f.env);assert.equal(c.status,415);assert.equal((await c.json()).error,'AUDIOVISUAL_ANALYSIS_UNSUPPORTED');
 }
 assert.equal(f.calls.length,0);
 const frameQuestion='Analyse this frame from the video';
 const doc=await convert(f,'frame.png',png,frameQuestion);
 const r=await analyze(f,[doc],{question:frameQuestion});assert.equal(r.status,200);
 assert.equal((await r.json()).coverage[0].method,'vision_observation_not_verified_ocr');
});
