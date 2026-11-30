import {POLICY_PATH,validateTruthPolicy,evaluateQuality} from './wpa-truth-trust.mjs';
const $=id=>document.getElementById(id);
try{
 const response=await fetch(POLICY_PATH,{cache:'no-store',credentials:'same-origin'});
 if(!response.ok)throw new Error('Policy unavailable');
 const policy=validateTruthPolicy(await response.json());
 $('result').textContent='UNASSESSED · Human Gate PENDING';
 $('example').disabled=false;$('evaluate').disabled=false;
 $('example').addEventListener('click',()=>{
  $('review').value=JSON.stringify({revision_sha256:'',review_reference:'',gates:Object.fromEntries(policy.truth_trust.mandatory_gates.map(k=>[k,{state:'UNKNOWN',evidence_reference:''}])),criteria:Object.fromEntries(Object.keys(policy.truth_trust.weights).map(k=>[k,{value:null,evidence_reference:'',...(k==='audience_engagement'?{evidence_type:'AUTHORISED_AGGREGATE'}:{})}]))},null,2);
  $('result').textContent='UNASSESSED · Empty review form';
 });
 $('review').addEventListener('input',()=>{$('result').textContent='UNASSESSED · Review changed';});
 $('evaluate').addEventListener('click',()=>{try{if($('review').value.length>100000)throw new Error('Input too large');$('result').textContent=JSON.stringify(evaluateQuality(policy,JSON.parse($('review').value)),null,2);}catch(e){$('result').textContent='HOLD: '+e.message;}});
}catch(e){$('result').textContent='HOLD: '+e.message;}
