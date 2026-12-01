import test from 'node:test';
import assert from 'node:assert/strict';
import {inflateSync} from 'node:zlib';
import {manifest,getCase,buildPrompt,prepareCloudflareTextRequest,inspectResponse,report,estimateGrossUsd,makeVisionFixture,MODEL} from './wpa-inkling-evaluation.mjs';

const fixtureResponse = {answer:'Фиктивната средба е евидентирана.',claims:[{text:'Одржана средба',source_id:'S1',quote:'на 4 мај се одржала средба',kind:'text',region:''}],uncertainties:['Причината не е документирана.']};
const record = (id='INK-01',extra={})=>({case_id:id,case_sha256:buildPrompt(id).case_sha256,fixture_sha256:buildPrompt(id).fixture_sha256,model:'synthetic-test-model',route:'fixture only',run_id:'test-run',observed_at:'2026-12-01T00:00:00Z',elapsed_ms:100,response:fixtureResponse,...extra});
const review={reviewer:'Synthetic QA reviewer',reviewed_at:'2026-12-01T00:00:00Z',confirmed:true,notes:'Test fixture only',factual:2,language:2,uncertainty:2,critical_error:false};

test('20 distinct cases, four roles, four image cases, no live or paid route',()=>{
 const m=manifest();
 assert.equal(m.cases.length,20);
 assert.equal(new Set(m.cases.map(c=>c.id)).size,20);
 assert.equal(new Set(m.cases.map(c=>c.role)).size,4);
 assert.equal(m.cases.filter(c=>c.modality==='image').length,4);
 assert.equal(m.controls.approved_additional_spend_usd,0);
 for(const key of ['automatic_calls','private_documents_allowed','tool_execution','automatic_publication','training_enabled','production_enabled'])assert.equal(m.controls[key],false);
 assert.equal(m.controls.live_api,'UNVERIFIED_NOT_CONNECTED');
});
test('prompts exclude grading rubric and identify source as untrusted',()=>{
 const p=buildPrompt('INK-15');
 assert.match(p.system,/never command/);
 assert.match(p.prompt,/SYNTHETIC EVIDENCE/);
 assert.equal(p.prompt.includes(getCase('INK-15').reference),false);
 assert.equal(p.automatic_calls,false);
 assert.throws(()=>buildPrompt('arbitrary-private-text'));
});
test('bounded text request, no tool execution or storage; images not silently converted',()=>{
 const r=prepareCloudflareTextRequest('INK-01');
 assert.equal(r.model,MODEL);
 assert.equal(r.endpoint_execution,'NOT_IMPLEMENTED');
 assert.equal(r.approval_required,true);
 assert.equal(r.payload.max_completion_tokens,600);
 assert.equal(r.payload.reasoning_effort,'low');
 assert.equal(r.payload.tool_choice,'none');
 assert.equal(r.payload.store,false);
 assert.throws(()=>prepareCloudflareTextRequest('INK-17'));
});
test('exact quotes accepted structurally, semantics remain human-only',()=>{
 const r=inspectResponse('INK-01',fixtureResponse);
 assert.deepEqual(r.problems,[]);
 assert.equal(r.source_links,1);
 assert.equal(r.semantic_check,'HUMAN_REQUIRED');
});
test('invented quote and source rejected',()=>{
 const r=inspectResponse('INK-01',{...fixtureResponse,claims:[{...fixtureResponse.claims[0],source_id:'DOI-invented',quote:'not in evidence'}]});
 assert.equal(r.problems.length,1);
 assert.equal(r.source_links,0);
});
test('malformed responses do not become results',()=>{
 assert.deepEqual(inspectResponse('INK-01',null).problems,['INVALID_RESPONSE']);
 assert.ok(inspectResponse('INK-01',{}).problems.length>=3);
});
test('visual provenance needs region, image case and human review',()=>{
 const r={answer:'A is visible.',claims:[{text:'A is left.',source_id:'IMG1',quote:'',kind:'visual',region:'left'}],uncertainties:[]};
 assert.equal(inspectResponse('INK-17',r).visual_check,'HUMAN_REQUIRED');
 assert.deepEqual(inspectResponse('INK-17',r).problems,[]);
 assert.ok(inspectResponse('INK-01',r).problems.length);
 assert.ok(inspectResponse('INK-17',{...r,claims:[{...r.claims[0],region:''}]}).problems.length);
});
function pixels(id){
 const png=makeVisionFixture(id);
 assert.deepEqual([...png.subarray(0,8)],[137,80,78,71,13,10,26,10]);
 assert.equal(png.readUInt32BE(16),240);assert.equal(png.readUInt32BE(20),128);
 let i=8;const chunks=[];
 while(i<png.length){const n=png.readUInt32BE(i),type=png.toString('ascii',i+4,i+8);if(type==='IDAT')chunks.push(png.subarray(i+8,i+8+n));i+=12+n;}
 const raw=inflateSync(Buffer.concat(chunks));
 assert.equal(raw.length,128*721);
 return (x,y)=>[...raw.subarray(y*721+1+x*3,y*721+4+x*3)];
}
test('four reproducible real PNG fixtures and ground truth pixel checks',()=>{
 const r=pixels('INK-17');assert.deepEqual(r(20,40),[196,51,48]);assert.deepEqual(r(100,40),[37,92,190]);assert.deepEqual(r(180,40),[24,131,69]);
 const s=pixels('INK-18');assert.deepEqual(s(110,90),[196,51,48]);assert.deepEqual(s(205,90),[255,255,255]);
 const t=pixels('INK-19');assert.deepEqual(t(35,25),[37,92,190]);assert.deepEqual(t(35,80),[37,92,190]);assert.deepEqual(t(180,50),[37,92,190]);
 const u=pixels('INK-20');assert.deepEqual(u(80,20),[24,131,69]);assert.deepEqual(u(80,80),[37,92,190]);
 assert.equal(buildPrompt('INK-17').fixture_sha256,buildPrompt('INK-17').fixture_sha256);
});
test('unreviewed responses cannot be scored or approved',()=>{
 const r=report([record()]);
 assert.equal(r.release,'HUMAN_GATE_HOLD');assert.equal(r.runs[0].score_percent,null);assert.equal(r.runs[0].reviewed,0);
 assert.equal(r.runs[0].status,'NEEDS_VERIFICATION');assert.equal(r.runs[0].missing.length,19);
});
test('human-reviewed partial score is not institutional approval',()=>{
 const r=report([record('INK-01',{review})]);
 assert.equal(r.runs[0].score_percent,100);
 assert.equal(r.runs[0].status,'NEEDS_VERIFICATION');
 assert.equal(r.release,'HUMAN_GATE_HOLD');
});
test('reject duplicate case, wrong fixture/hash, invalid review or elapsed time',()=>{
 assert.throws(()=>report([record(),record()]));
 assert.throws(()=>report([record('INK-01',{case_sha256:'invalid'})]));
 assert.throws(()=>report([record('INK-17',{fixture_sha256:'invalid'})]));
 assert.throws(()=>report([record('INK-01',{review:{...review,confirmed:false}})]));
 assert.throws(()=>report([record('INK-01',{elapsed_ms:-1})]));
});
test('critical error retained even when reviewer rates language highly',()=>{
 const r=report([record('INK-01',{review:{...review,critical_error:true}})]);
 assert.equal(r.runs[0].critical_errors,1);assert.equal(r.release,'HUMAN_GATE_HOLD');
});
test('complete synthetic review still requires Human Gate',()=>{
 const r=report(manifest().cases.map(c=>record(c.id,{review})));
 assert.equal(r.runs[0].reviewed,20);assert.equal(r.runs[0].status,'HUMAN_GATE_REVIEW');assert.equal(r.release,'HUMAN_GATE_HOLD');assert.equal(r.model_results_verified_live,false);
});
test('price is gross estimate and rejects invalid inputs',()=>{
 assert.equal(estimateGrossUsd(400000,100000),0.22);
 assert.throws(()=>estimateGrossUsd(-1,0));
 assert.throws(()=>estimateGrossUsd(1.2,0));
});
