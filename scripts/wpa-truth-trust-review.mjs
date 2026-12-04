import {POLICY_PATH,validateTruthPolicy,evaluateQuality,evaluateRoutine,learningProposal} from './wpa-truth-trust.mjs';
const $=id=>document.getElementById(id);
try{
 const response=await fetch(POLICY_PATH,{cache:'no-store',credentials:'same-origin'});
 if(!response.ok)throw new Error('Policy unavailable');
 const policy=validateTruthPolicy(await response.json());
 $('result').textContent='UNASSESSED · Human Gate PENDING';
 $('example').disabled=false;$('evaluate').disabled=false;
 $('example').addEventListener('click',()=>{
  const mode=$('review-mode').value;
  if(mode==='routine'){$('review').value=JSON.stringify({action:'prepare_draft',procedure_sha256:'',test_report_sha256:'',mandate_reference:'',rollback_reference:'',independent_review_reference:'',expires_at:'',regression_status:'UNKNOWN',unresolved_failures:null,requests_external_commitment:false,requests_rule_change:false,requests_mandate_change:false},null,2);$('result').textContent='HOLD · Empty routine form';return;}
  if(mode==='learning'){$('review').value=JSON.stringify({baseline_sha256:'',proposed_sha256:'',outcome_evidence_reference:'',test_report_reference:'',rollback_reference:'',outcome_status:'UNVERIFIED'},null,2);$('result').textContent='HOLD · Empty learning form';return;}
  $('review').value=JSON.stringify({revision_sha256:'',review_reference:'',gates:Object.fromEntries(policy.truth_trust.mandatory_gates.map(k=>[k,{state:'UNKNOWN',evidence_reference:''}])),criteria:Object.fromEntries(Object.keys(policy.truth_trust.weights).map(k=>[k,{value:null,evidence_reference:'',...(k==='audience_engagement'?{evidence_type:'AUTHORISED_AGGREGATE'}:{})}]))},null,2);
  $('result').textContent='UNASSESSED · Empty review form';
 });
 $('review-mode').addEventListener('change',()=>{$('review').value='';$('result').textContent='UNASSESSED · Review type changed';});
 $('review').addEventListener('input',()=>{$('result').textContent='UNASSESSED · Review changed';});
 $('evaluate').addEventListener('click',()=>{try{if($('review').value.length>100000)throw new Error('Input too large');$('result').textContent=JSON.stringify(({quality:evaluateQuality,routine:evaluateRoutine,learning:learningProposal}[$('review-mode').value])(policy,JSON.parse($('review').value)),null,2);}catch(e){$('result').textContent='HOLD: '+e.message;}});
}catch(e){$('result').textContent='HOLD: '+e.message;}
