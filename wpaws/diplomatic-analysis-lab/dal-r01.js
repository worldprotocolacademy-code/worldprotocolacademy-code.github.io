(function(root,factory){
  const api=factory();
  if(typeof module==='object'&&module.exports)module.exports=api;
  else root.WPADALR01=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(){
  'use strict';
  const DAY=86400000, MAX=200;
  const SIGNALS=['pr','interview','protocol','security','economic'];
  const FIELDS=['fieldSpeaker','fieldMessage','fieldAudience','fieldTone','fieldProtocol','fieldRisk','fieldCorrection','fieldLesson','fieldEvidence','fieldLimitation'];
  const ENDPOINT='https://wpa-live-production-bridge.worldprotocolacademy.workers.dev/api/v1/lab-cache?limit=150';
  const text=(x,n)=>typeof x==='string'?x.trim().slice(0,n):'';
  function safeUrl(value){
    try{const u=new URL(value);return ['https:','http:'].includes(u.protocol)&&!u.username&&!u.password?u.href:null;}catch(e){return null;}
  }
  function time(value,now=Date.now()){
    if(typeof value!=='string'||!value.trim())return null;
    const n=Date.parse(value);
    return Number.isFinite(n)&&n<=now+6*3600000?new Date(n).toISOString():null;
  }
  function fields(x){
    return Object.fromEntries(FIELDS.map(k=>[k,text(x?.[k],2000)]));
  }
  function normalize(row,now=Date.now()){
    if(!row||typeof row!=='object')return null;
    const id=text(row.id,100),title=text(row.title,500),source=text(row.source,200),url=safeUrl(row.url);
    if(!/^[A-Za-z0-9_-]{1,100}$/.test(id)||!title||!source||!url||!SIGNALS.includes(row.signal))return null;
    const date=time(row.date,now),article=new URL(url).pathname!=='/';
    return {id,title,source,url,signal:row.signal,type:text(row.type,80)||'Other',region:text(row.region,80)||'Unknown',date:date?date.slice(0,10):'',desc:text(row.desc,1000),origin:'PUBLIC_SOURCE_CANDIDATE',linkBasis:article?'ARTICLE_URL_CANDIDATE':'SOURCE_HOME_ONLY',dateStatus:date?(now-Date.parse(date)>30*DAY?'OLDER_THAN_30_DAYS':'DATE_PRESENT_UNVERIFIED'):'DATE_UNKNOWN',notes:fields(row.notes)};
  }
  function normalizeList(rows,now=Date.now()){
    if(!Array.isArray(rows))return [];
    const ids=new Set(),links=new Set(),out=[];
    for(const row of rows.slice(0,MAX)){
      const x=normalize(row,now);
      if(!x||/^n[1-8]$/.test(x.id)||ids.has(x.id)||(x.linkBasis==='ARTICLE_URL_CANDIDATE'&&links.has(x.url)))continue;
      ids.add(x.id);if(x.linkBasis==='ARTICLE_URL_CANDIDATE')links.add(x.url);out.push(x);
    }
    return out;
  }
  const EXERCISES=[
    ['n1','Exercise · Preparing bilateral consultations','protocol','МНР','Балкан','https://www.mfa.gov.mk/'],
    ['n2','Exercise · Humanitarian diplomacy and public messaging','security','NATO/EU/ОН','Глобал','https://news.un.org/'],
    ['n3','Exercise · Public language on resilience','security','NATO/EU/ОН','Глобал','https://www.nato.int/'],
    ['n4','Exercise · Institutional communication on enlargement','protocol','NATO/EU/ОН','Европа','https://www.eeas.europa.eu/'],
    ['n5','Exercise · Interview and public trust','interview','Медиуми','Америка','https://www.diplomaticourier.com/'],
    ['n6','Exercise · Development finance communication','economic','Economic Diplomacy','Глобал','https://www.worldbank.org/'],
    ['n7','Exercise · Crisis communication and interpretation','pr','Think Tank','Европа','https://www.chathamhouse.org/'],
    ['n8','Exercise · Legal-diplomatic language','protocol','Правда','Глобал','https://www.icj-cij.org/']
  ];
  function exercises(){
    return EXERCISES.map(([id,title,signal,type,region,url])=>({id,title,signal,type,region,url,source:'WPA fictional teaching exercise',date:'',desc:'Hypothetical educational exercise. The institution homepage is a research starting point, not evidence of an event or an attributed statement.',origin:'TEACHING_EXERCISE',linkBasis:'REFERENCE_HOME_ONLY',dateStatus:'NOT_APPLICABLE',notes:fields()}));
  }
  function classify(payload,origin,now=Date.now()){
    if(!payload||!Array.isArray(payload.items))return null;
    const rows=normalizeList(payload.items,now);
    const generatedAt=time(payload.generated_at,now);
    return {items:rows,generatedAt,origin,cacheFreshness:!generatedAt?'UNKNOWN':now-Date.parse(generatedAt)>DAY?'STALE_OVER_24H':'GENERATED_WITHIN_24H',rejectedCount:payload.items.length-rows.length};
  }
  function restoreQueue(rows,now=Date.now()){
    if(!Array.isArray(rows))return [];
    const examples=new Map(exercises().map(x=>[x.id,x])),seen=new Set(),out=[];
    for(const row of rows.slice(0,MAX)){
      const example=examples.get(row?.id);
      const n=example?{...example,notes:fields(row.notes)}:normalize(row,now);
      if(!n||seen.has(n.id))continue;
      seen.add(n.id);out.push(n);
    }
    return out;
  }
  function exactTarget(items,id){
    return typeof id==='string'&&/^[A-Za-z0-9_-]{1,100}$/.test(id)?items.find(x=>x.id===id&&x.origin!=='TEACHING_EXERCISE')||null:null;
  }
  function upsert(queue,item,notes){
    if(!item||!item.id)throw Error('NO_ITEM');
    const old=queue.find(x=>x.id===item.id);
    const next={...item,notes:fields(notes===undefined?old?.notes:notes)};
    return [next,...queue.filter(x=>x.id!==item.id)].slice(0,MAX);
  }
  function completeness(notes){const n=fields(notes);return {completed:FIELDS.filter(k=>n[k]).length,total:FIELDS.length,state:'COMPLETENESS_ONLY_NOT_VERIFICATION'};}
  const CAMPAIGNS=[
    ['DAL-01','linkedin','protocol',[5,5,4,4,5],'Како од јавен дипломатски извор да се подготви проверлива студентска анализа?','How can a public diplomatic source become a traceable student analysis?'],
    ['DAL-02','youtube','interview',[5,5,4,4,4],'Интервју: порака, публика, тон и јавен настап.','Interview practicum: message, audience, tone and public presence.'],
    ['DAL-03','linkedin','pr',[4,5,4,4,5],'Факт наспроти интерпретација во јавната комуникација.','Fact versus interpretation in public communication.'],
    ['DAL-04','linkedin','economic',[5,4,4,3,4],'Економска дипломатија: проверка на јавен извор и институционална порака.','Economic diplomacy: checking a public source and institutional message.'],
    ['DAL-05','youtube','security',[4,4,4,3,4],'Образовна анализа на јавно хуманитарно соопштение, без оперативни процени.','Educational analysis of a public humanitarian statement, without operational assessments.'],
    ['DAL-06','linkedin','practicum',[5,5,5,4,4],'Од јавен извор до аргументирана семинарска задача со човечка проверка.','From public source to a reasoned seminar assignment with human review.']
  ];
  function rankCampaigns(){
    return CAMPAIGNS.map(([id,channel,topic,scores,mk,en])=>{
      const url=new URL('https://worldprotocolacademy.mk/diplomatic-analysis-lab/');
      url.search=new URLSearchParams({utm_source:channel,utm_medium:'organic_social',utm_campaign:'wpa_dal_growth_r01',utm_content:id.toLowerCase()});
      return {id,channel,topic,mk,en,score:scores.reduce((s,n,i)=>s+n*[30,25,20,15,10][i]/5,0),scoreBasis:'EDITORIAL_ESTIMATE',draftUrl:url.href,state:'HUMAN_GATE_HOLD',gates:{source:false,rights:false,copy:false,destination:false,publication:false},metrics:{impressions:null,visits:null,qualifiedEnquiries:null,orders:null,netRevenue:null},autoPublish:false,autoOutreach:false,paidSpend:0,salesActive:false};
    }).sort((a,b)=>b.score-a.score||a.id.localeCompare(b.id));
  }
  return Object.freeze({DAY,MAX,FIELDS,ENDPOINT,safeUrl,time,fields,normalize,normalizeList,exercises,classify,restoreQueue,exactTarget,upsert,completeness,rankCampaigns});
});
