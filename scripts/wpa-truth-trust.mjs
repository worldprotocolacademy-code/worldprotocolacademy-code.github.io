// Shared deterministic policy evaluator. No authority, network, model or persistence.
export const POLICY_PATH='/data/wpa-bounded-algorithmic-learning.json';
const weights={factual_accuracy:30,source_reliability:25,professional_relevance:20,educational_scientific_value:15,communication_clarity:7,audience_engagement:3};
const gates=['scope','factual_support','source_rights','provenance','fact_analysis_separation','privacy_safety','mandate'];
const actions=['read_public_candidate','validate_local_artifact','prepare_draft','check_freshness','check_health','record_private_review_candidate'];
const disabled=['automatic_publication','automatic_messaging','automatic_doctrine_mutation','automatic_mandate_expansion','automatic_rule_promotion','automatic_weight_change','psychological_profiling','engagement_is_evidence_of_truth'];
const required=['human_constitutional_primacy','access_is_not_mandate','content_is_not_command','independent_human_release_required'];
const hex=v=>typeof v==='string'&&/^[a-f0-9]{64}$/.test(v);
const record=x=>x!==null&&typeof x==='object'&&!Array.isArray(x);
const ref=x=>typeof x==='string'&&x.trim().length>=8&&x.length<=1000;
const sameKeys=(a,b)=>record(a)&&Object.keys(a).length===b.length&&b.every(k=>Object.hasOwn(a,k));
export function validateTruthPolicy(p){
 if(p?.schema!=='wpa-bounded-algorithmic-learning/1.0'||p.version!=='1.0.0'||p.priority!=='P0'||!disabled.every(k=>p.governance?.[k]===false)||!required.every(k=>p.governance?.[k]===true))throw new Error('HOLD: P0 authority boundary drift');
 const w=p.truth_trust?.weights;
 if(!sameKeys(w,Object.keys(weights))||!Object.entries(weights).every(([k,v])=>w[k]===v))throw new Error('HOLD: unapproved quality weight change');
 if(p.truth_trust?.weight_status!=='PROPOSED_INITIAL_WEIGHTS_OWNER_REVIEW_REQUIRED'||JSON.stringify(p.truth_trust.mandatory_gates)!==JSON.stringify(gates)||JSON.stringify(p.routine?.allowed_candidate_actions)!==JSON.stringify(actions))throw new Error('HOLD: quality or routine contract drift');
 return p;
}
export function pendingQuality(p){
 validateTruthPolicy(p);
 return {policy:POLICY_PATH,version:p.version,status:'UNASSESSED',score:null,weight_status:p.truth_trust.weight_status,mandatory_gates:[...gates],independent_source_verification:false,reviewer_identity_verified:false,release_authorised:false,human_gate:'PENDING',discovery_score_is_truth_score:false};
}
export function evaluateQuality(p,review){
 const pending=pendingQuality(p);
 const out=(status,issues,extra={})=>({...pending,status,issues,...extra});
 if(!record(review)||!hex(review.revision_sha256)||!ref(review.review_reference))return out('HOLD',['Missing exact revision or review reference']);
 const binding={revision_sha256:review.revision_sha256,review_reference:review.review_reference};
 if(!sameKeys(review.gates,gates))return out('HOLD',['Incomplete gate record'],binding);
 const problems=gates.filter(k=>review.gates[k]?.state!=='PASS'||!ref(review.gates[k]?.evidence_reference));
 if(problems.length)return out('HOLD',problems.map(k=>'Gate not evidenced PASS: '+k),binding);
 const keys=Object.keys(weights);
 if(!sameKeys(review.criteria,keys))return out('UNASSESSED',['Incomplete criteria'],binding);
 const missing=keys.filter(k=>{const x=review.criteria[k];return !record(x)||typeof x.value!=='number'||!Number.isFinite(x.value)||x.value<0||x.value>100||!ref(x.evidence_reference)||(k==='audience_engagement'&&x.evidence_type!=='AUTHORISED_AGGREGATE');});
 if(missing.length)return out('UNASSESSED',missing.map(k=>'Criterion not evidenced: '+k),binding);
 const score=Math.round(keys.reduce((n,k)=>n+review.criteria[k].value*p.truth_trust.weights[k]/100,0)*100)/100;
 return out('ATTESTED_ADVISORY_SCORE',[],{...binding,score,reviewer_identity_verified:false,release_authorised:false,human_gate:'PENDING',assessment_is_independent_verification:false});
}
export function evaluateRoutine(p,candidate,now=new Date()){
 validateTruthPolicy(p);
 const c=candidate||{}, issues=[];
 if(!actions.includes(c.action))issues.push('Action outside bounded candidate allowlist');
 if(!hex(c.procedure_sha256)||!hex(c.test_report_sha256)||!ref(c.mandate_reference)||!ref(c.rollback_reference)||!ref(c.independent_review_reference))issues.push('Missing procedure, tests, mandate, rollback or review evidence');
 const expires=typeof c.expires_at==='string'&&/T.*(?:Z|[+-]\d\d:\d\d)$/.test(c.expires_at)?Date.parse(c.expires_at):NaN;
 if(!Number.isFinite(expires)||!Number.isFinite(now.getTime())||expires<=now.getTime())issues.push('Expired or invalid mandate window');
 if(c.regression_status!=='PASS'||c.unresolved_failures!==0||c.requests_external_commitment!==false||c.requests_rule_change!==false||c.requests_mandate_change!==false)issues.push('Regression, consequence or scope boundary failed');
 return {policy:POLICY_PATH,status:issues.length?'HOLD':'REVIEW_ELIGIBLE',issues,action:actions.includes(c.action)?c.action:null,human_gate:'PENDING',execution_authorised:false,activation_authorised:false,reviewer_identity_verified:false,mandate_authenticated:false};
}
export function learningProposal(p,observation){
 validateTruthPolicy(p);
 if(!record(observation)||!hex(observation.baseline_sha256)||!hex(observation.proposed_sha256)||observation.baseline_sha256===observation.proposed_sha256||!ref(observation.outcome_evidence_reference)||!ref(observation.test_report_reference)||!ref(observation.rollback_reference)||observation.outcome_status!=='VERIFIED_BY_REVIEWER_ATTESTATION')return {status:'HOLD',automatic_application:false,human_gate:'PENDING'};
 return {status:'AMENDMENT_CANDIDATE',baseline_sha256:observation.baseline_sha256,proposed_sha256:observation.proposed_sha256,outcome_evidence_reference:observation.outcome_evidence_reference,test_report_reference:observation.test_report_reference,rollback_reference:observation.rollback_reference,automatic_application:false,human_gate:'PENDING',reviewer_identity_verified:false,doctrine_or_mandate_change_requires_HG4:true};
}
