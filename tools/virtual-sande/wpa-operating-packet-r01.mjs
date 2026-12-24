/* Receipt integrity does not authenticate the originating engine or its claims. */
const VERSION='WPA_VS_OPERATING_PACKET_R01';
const states=['BLOCKED','REVIEW_CANDIDATE'];
const priorities=['P0','P1','P2','P3'];
const keys=(o,n)=>o!==null&&typeof o==='object'&&!Array.isArray(o)&&Object.keys(o).length===n.length&&n.every(k=>Object.hasOwn(o,k));
const int=(v,min=0,max=100000000)=>Number.isSafeInteger(v)&&v>=min&&v<=max;
const id=v=>typeof v==='string'&&v.length>=1&&v.length<=96&&!/[^a-zA-Z0-9_.:-]/.test(v);
const sha=v=>typeof v==='string'&&v.length===64&&!/[^0-9a-f]/.test(v);
const invalid=()=>Object.assign(Error('OPERATING_PACKET_INVALID'),{status:400,code:'OPERATING_PACKET_INVALID'});
export function validateOperatingPacket(documents){
 if(!Array.isArray(documents)||documents.length!==1)throw invalid();
 const d=documents[0];
 if(d?.method!=='utf8_text'||typeof d.text!=='string'||d.text.length>6000||!d.name?.endsWith('.json'))throw invalid();
 const raw=d.text.trim();let p;
 try{p=JSON.parse(raw);}catch{throw invalid();}
 // Strict compact serialization excludes duplicate keys and hidden trailing fields.
 if(JSON.stringify(p)!==raw||!keys(p,['version','human_gate','release_authorised','live_verified','external_calls','paid_calls','summary_only','private_financial_data','self_sustaining_proven','status','engines','task_counts','priority_sample','candidate_count','critical_count','candidate_hold_count','portfolio_count','portfolio_source_hold_count','scenarios']))throw invalid();
 if(p.version!==VERSION||p.human_gate!=='HOLD'||p.release_authorised!==false||p.live_verified!==false||p.external_calls!==false||p.paid_calls!==0||p.summary_only!==true||p.private_financial_data!=='NOT_SHARED'||p.self_sustaining_proven!==false||!states.includes(p.status))throw invalid();
 const expected={institutional:'WPA_SYNTHESIS_LOOP_R01',positive:'WPA_POSITIVE_SYNTHESIS_R02',value:'WPA_VALUE_LOOP_R01'};
 if(!keys(p.engines,Object.keys(expected)))throw invalid();
 for(const [k,v] of Object.entries(expected)){
  const e=p.engines[k];if(!keys(e,['algorithm','status','sha256'])||e.algorithm!==v||!states.includes(e.status)||!sha(e.sha256))throw invalid();
 }
 if((p.status==='BLOCKED')!==Object.values(p.engines).some(e=>e.status==='BLOCKED'))throw invalid();
 if(!keys(p.task_counts,priorities)||!priorities.every(k=>int(p.task_counts[k],0,5000)))throw invalid();
 if((p.task_counts.P0>0)!==(p.engines.institutional.status==='BLOCKED'))throw invalid();
 if(!Array.isArray(p.priority_sample)||p.priority_sample.length>8||p.priority_sample.length>Object.values(p.task_counts).reduce((a,b)=>a+b,0))throw invalid();
 const seen=new Set();let last=-1;
 for(const t of p.priority_sample){
  if(!keys(t,['id','domain','priority','state'])||!id(t.id)||!id(t.domain)||!id(t.state)||!priorities.includes(t.priority)||seen.has(t.id)||priorities.indexOf(t.priority)<last)throw invalid();
  seen.add(t.id);last=priorities.indexOf(t.priority);
 }
 if(!int(p.candidate_count,0,100)||!int(p.critical_count,0,p.candidate_count)||!int(p.candidate_hold_count,0,p.candidate_count)||p.portfolio_count!==10||!int(p.portfolio_source_hold_count,0,10))throw invalid();
 if(!Array.isArray(p.scenarios)||p.scenarios.length!==3||new Set(p.scenarios.map(s=>s?.name)).size!==3)throw invalid();
 for(const s of p.scenarios){
  if(!keys(s,['name','basis','monthly_surplus_cents','break_even_units'])||!['conservative','base','high'].includes(s.name)||s.basis!=='ASSUMPTION'||!int(s.monthly_surplus_cents,-1000000000000,1000000000000)||(s.break_even_units!==null&&!int(s.break_even_units)))throw invalid();
 }
 return {version:VERSION,status:p.status,human_gate:'HOLD',source_authenticated:false,independent_fact_verification:false,summary_only:true,self_sustaining_proven:false,private_financial_data:'NOT_SHARED',source_id:d.id,sha256:d.sha256};
}
