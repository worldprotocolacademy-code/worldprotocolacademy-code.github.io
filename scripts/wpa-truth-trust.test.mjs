import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync,existsSync} from 'node:fs';
import {execFileSync} from 'node:child_process';
import {fileURLToPath} from 'node:url';
import {POLICY_PATH,validateTruthPolicy,pendingQuality,evaluateQuality,evaluateRoutine,learningProposal} from './wpa-truth-trust.mjs';
const root=new URL('../',import.meta.url);
const read=p=>JSON.parse(readFileSync(new URL(p.replace(/^\//,''),root),'utf8'));
const policy=read(POLICY_PATH), clone=x=>structuredClone(x);
const keys=Object.keys(policy.truth_trust.weights);
const gates=policy.truth_trust.mandatory_gates;
const revision='a'.repeat(64);
function review(value=80){return {revision_sha256:revision,review_reference:'fixture review evidence only',gates:Object.fromEntries(gates.map(k=>[k,{state:'PASS',evidence_reference:'fixture gate evidence: '+k}])),criteria:Object.fromEntries(keys.map(k=>[k,{value,evidence_reference:'fixture assessment: '+k,...(k==='audience_engagement'?{evidence_type:'AUTHORISED_AGGREGATE'}:{})}]))};}
function routine(){return {action:'prepare_draft',procedure_sha256:revision,test_report_sha256:'b'.repeat(64),mandate_reference:'fixture bounded mandate',rollback_reference:'fixture rollback reference',independent_review_reference:'fixture reviewer reference',expires_at:'2026-12-01T00:00:00Z',regression_status:'PASS',unresolved_failures:0,requests_external_commitment:false,requests_rule_change:false,requests_mandate_change:false};}
const now=new Date('2026-11-30T12:00:00Z');
test('canonical P0 policy has exact weights and no self-expanded authority',()=>{
 assert.equal(validateTruthPolicy(policy),policy);
 assert.equal(Object.values(policy.truth_trust.weights).reduce((a,b)=>a+b,0),100);
 for(const key of ['automatic_publication','automatic_messaging','automatic_rule_promotion','automatic_weight_change','automatic_doctrine_mutation','automatic_mandate_expansion','psychological_profiling','engagement_is_evidence_of_truth']){const p=clone(policy);p.governance[key]=true;assert.throws(()=>validateTruthPolicy(p),/HOLD/);}
 const p=clone(policy);p.truth_trust.weights.factual_accuracy=29;p.truth_trust.weights.audience_engagement=4;assert.throws(()=>validateTruthPolicy(p),/HOLD/);
 const q=clone(policy);q.routine.allowed_candidate_actions.push('publish');assert.throws(()=>validateTruthPolicy(q),/HOLD/);
});
test('no score or release authority on new candidate; Python daily contract agrees',()=>{
 const pending=pendingQuality(policy);
 assert.equal(pending.status,'UNASSESSED');assert.equal(pending.score,null);assert.equal(pending.release_authorised,false);assert.equal(pending.independent_source_verification,false);
 const py=execFileSync('python3',['-c','import sys,json;sys.path.insert(0,"scripts");from generate_wpa_institute_daily import truth_trust_pending;print(json.dumps(truth_trust_pending()))'],{cwd:fileURLToPath(root),encoding:'utf8'});
 assert.deepEqual(JSON.parse(py),pending);
});
test('weighted score is advisory and engagement contributes at most three points',()=>{
 const r=review(80);r.criteria.audience_engagement.value=0;const a=evaluateQuality(policy,r);r.criteria.audience_engagement.value=100;const b=evaluateQuality(policy,r);
 assert.equal(a.score,77.6);assert.equal(b.score,80.6);assert.equal(Math.round((b.score-a.score)*100),300);
 assert.equal(b.status,'ATTESTED_ADVISORY_SCORE');assert.equal(b.release_authorised,false);assert.equal(b.reviewer_identity_verified,false);
 const c=evaluateQuality(policy,review(100));assert.equal(c.score,100);assert.equal(c.human_gate,'PENDING');assert.equal(c.release_authorised,false);
});
test('every failed, unknown or unevidenced gate blocks even maximum score',()=>{
 for(const gate of gates)for(const state of ['FAIL','UNKNOWN','PASS']){const r=review(100);r.gates[gate]={state,evidence_reference:state==='PASS'?'':'fixture missing support'};const o=evaluateQuality(policy,r);assert.equal(o.status,'HOLD',gate);assert.equal(o.score,null);assert.equal(o.release_authorised,false);}
});
test('unknown engagement, invalid criterion or missing revision cannot be imputed',()=>{
 for(const bad of [null,-1,101,NaN,'80']){const r=review();r.criteria.factual_accuracy.value=bad;assert.equal(evaluateQuality(policy,r).score,null);}
 const r=review();delete r.criteria.audience_engagement.evidence_type;assert.equal(evaluateQuality(policy,r).status,'UNASSESSED');
 const s=review();s.revision_sha256='missing';assert.equal(evaluateQuality(policy,s).status,'HOLD');
});
test('routine eligibility requires bounded action, expiry, tests, rollback and mandate; not execution authority',()=>{
 const ok=evaluateRoutine(policy,routine(),now);assert.equal(ok.status,'REVIEW_ELIGIBLE');assert.equal(ok.execution_authorised,false);assert.equal(ok.activation_authorised,false);assert.equal(ok.mandate_authenticated,false);
 for(const patch of [{action:'publish'},{expires_at:'2026-11-30T11:00:00Z'},{procedure_sha256:'bad'},{rollback_reference:''},{regression_status:'FAIL'},{unresolved_failures:1},{requests_rule_change:true},{requests_mandate_change:true},{requests_external_commitment:true}])assert.equal(evaluateRoutine(policy,{...routine(),...patch},now).status,'HOLD');
});
test('learning is a revision candidate with evidence, never a self-applied rule change',()=>{
 const obs={baseline_sha256:revision,proposed_sha256:'b'.repeat(64),outcome_status:'VERIFIED_BY_REVIEWER_ATTESTATION',outcome_evidence_reference:'fixture outcome evidence',test_report_reference:'fixture regression report',rollback_reference:'fixture rollback'};
 const o=learningProposal(policy,obs);assert.equal(o.status,'AMENDMENT_CANDIDATE');assert.equal(o.automatic_application,false);assert.equal(o.doctrine_or_mandate_change_requires_HG4,true);
 for(const patch of [{proposed_sha256:revision},{outcome_status:'UNVERIFIED'},{test_report_reference:''}])assert.equal(learningProposal(policy,{...obs,...patch}).status,'HOLD');
});
test('P0 connected-vessel references resolve and historical master is not replaced',()=>{
 const loop=read('/data/wpa-continuous-institutional-learning-loop.json'),iop=read('/data/wpa-institutional-operating-protocol.json'),cv=read('/data/wpa-connected-vessels-system.json'),growth=read('/media/data/growth-model.json');
 assert.equal(loop.wiie_learning_boundary.bounded_learning_policy,POLICY_PATH);assert.equal(iop.canonical_references.bounded_algorithmic_learning,POLICY_PATH);assert.equal(cv.priority_P0.policy,POLICY_PATH);assert.equal(growth.truth_trust_policy.reference,POLICY_PATH);
 assert.equal(cv.priority_P0.runtime_verified,false);assert.equal(growth.truth_trust_policy.automatic_weight_change,false);
 for(const path of Object.values(policy.links)){assert(existsSync(new URL(path.slice(1)+(path.endsWith('/')?'index.html':''),root)),path);}
 const strategy=readFileSync(new URL('strategy/index.html',root),'utf8');assert(strategy.includes('/strategy/bounded-algorithmic-learning.html'));
 const institute=readFileSync(new URL('institute.html',root),'utf8');assert(institute.includes('/strategy/bounded-algorithmic-learning.html'));
});
