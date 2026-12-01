'use strict';
const W=[30,25,20,15,10];
const paths=new Set(['/wpaws-overview.html','/wpaws/protocol-symbols/','/premium-reference-2026.html']);
const channels=new Set(['linkedin','youtube','instagram','facebook','x']);
const gateNames=['live_destination','source_review','rights_review','copy_approved','publication_approved'];
function rankCampaigns(rows){
  if(!Array.isArray(rows)) throw Error('INVALID_CAMPAIGNS');
  const ids=new Set();
  return rows.map(r=>{
    if(!r || !/^[A-Z]{2}-[0-9]{2}$/.test(r.id)||ids.has(r.id)||!paths.has(r.destination)||!channels.has(r.channel)||typeof r.mk!=='string'||!r.mk.trim()||typeof r.en!=='string'||!r.en.trim())throw Error('INVALID_CAMPAIGN');
    ids.add(r.id);
    if(!Array.isArray(r.scores)||r.scores.length!==5||!r.scores.every(n=>Number.isInteger(n)&&n>=0&&n<=5))throw Error('INVALID_SCORES');
    const gates=Object.fromEntries(gateNames.map(k=>[k,r.gates?.[k]===true]));
    const score=r.scores.reduce((sum,n,i)=>sum+n*W[i]/5,0);
    const u=new URL(r.destination,'https://worldprotocolacademy.mk');
    u.search=new URLSearchParams({utm_source:r.channel,utm_medium:'organic_social',utm_campaign:'wpa_workspace_growth_r01',utm_content:r.id.toLowerCase()}).toString();
    return {...r,score,score_basis:'EDITORIAL_ESTIMATE_NOT_MEASURED_DEMAND',gates,status:Object.values(gates).every(Boolean)?'HUMAN_APPROVED_DRAFT_ONLY':'HUMAN_GATE_HOLD',draft_url:u.href,metrics:{impressions:null,clicks:null,qualified_enquiries:null,paid_orders:null,net_revenue:null},auto_publish:false,auto_outreach:false,payment_active:false,additional_spend_usd:0};
  }).sort((a,b)=>b.score-a.score||a.id.localeCompare(b.id));
}
module.exports={rankCampaigns};
if(require.main===module){const fs=require('node:fs');const source=process.argv[2];if(!source)throw Error('Provide campaign input JSON');process.stdout.write(JSON.stringify({status:'DRAFT_ONLY',campaigns:rankCampaigns(JSON.parse(fs.readFileSync(source,'utf8')))},null,2)+'\n');}
