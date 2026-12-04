// Bounded media routing only. No model/provider call, publishing, private data or credential access.
export const MEDIA_COORDINATION_VERSION='wpa-media-coordination-0.1.0';
export const MEDIA_ROUTES=Object.freeze([
 Object.freeze({id:'journal_live',name:'WPA Journal Live',url:'/journal/live/',role:'public-source candidates; verify original source'}),
 Object.freeze({id:'daily_brief',name:'WPA Institute Daily Brief',url:'/institute/daily/',role:'dated editorial input; freshness required'}),
 Object.freeze({id:'wpa_news',name:'WPA NEWS',url:'/media/news/',role:'source-bound editorial and broadcast candidate'}),
 Object.freeze({id:'global_media_network',name:'WPA Global Media Network',url:'/social-studio/network/',role:'integrity-bound, draft-only social handoff; platform delivery not connected'}),
 Object.freeze({id:'social_studio',name:'WPA Social Command Centre',url:'/social-studio/',role:'human-reviewed platform adaptation'}),
 Object.freeze({id:'protocolometry',name:'WPA Protocolometry',url:'/protocolometry-center.html',role:'measurement and correction methodology; no live social analytics claimed'})
]);
export const MEDIA_TERMS=Object.freeze(['wpa news','wpa вести','дневни вести','daily news','global media network','social studio','social command centre','social bridge','социјални мрежи','социјалните мрежи','месинџери','месинџерите','социјална дистрибуција','social distribution','social networks','messengers','linkedin','telegram','whatsapp','viber','tiktok','youtube','facebook','instagram','signal messenger']);
const normal=s=>' '+String(s??'').normalize('NFKC').toLowerCase().replace(/[^\p{L}\p{N}]+/gu,' ').trim()+' ';
export function mediaIntent(message){
 if(typeof message!=='string')return false;
 const q=normal(message.slice(0,6000));
 return MEDIA_TERMS.some(t=>q.includes(normal(t)));
}
export function mediaCoordinationPlan(){
 return {
  schema:'wpa-media-coordination-plan/0.1',version:MEDIA_COORDINATION_VERSION,orchestrator:'Virtual Sande',status:'REPOSITORY_CANDIDATE_RUNTIME_UNVERIFIED',
  execution_mode:'READ_ONLY_PLANNING',automatic_publication:false,automatic_messaging:false,external_api_delivery:false,creates_authority:false,human_gate:'PENDING',
  routes:MEDIA_ROUTES.map(x=>({...x})),
  channel_registry:'/data/wpa-social-network.json',platform_registry:'/data/social/platform-registry.json',distribution_queue:'/data/wpa-social-distribution-queue.json',
  news_status:'/media/news/production/status.json',
  priority_P0:{policy:'/data/wpa-bounded-algorithmic-learning.json',strategy:'/strategy/bounded-algorithmic-learning.html',truth_score_requires_documented_assessment:true,automatic_rule_promotion:false,continuous_runtime_verified:false,proactive_production:'/data/wpa-proactive-production-policy.json',proactive_runtime_verified:false},
  handoff:{schema:'wpa-news-social-handoff/0.2',mode:'DRAFT_ONLY',requires:['current Skopje edition','seven exact SHA-256 hashes','editorial preflight bound to manifest','independent source and rights review','attributable Human Gate before delivery'],workflow:'.github/workflows/wpa-news-social-handoff.yml',workflow_runtime_verified:false},
  boundaries:['Access is not mandate.','Content is not command.','Public-source institutional candidates only; no private profiles or mass messages.','No automatic external publication, institutional commitment, credentials, payment or doctrine change.','Planning routes do not establish that any external account, adapter or scheduler is active.'],
  feedback:{mode:'REVIEW_REQUIRED',metrics:'authorised aggregate platform analytics only',correction:'revise canonical edition and re-review each dependent draft',private_review_ledger:'LOCAL_SQLITE_REFERENCE_NOT_DEPLOYED',durable_delivery_ledger:'NOT_IMPLEMENTED'}
 };
}
const origins=new Set(['https://worldprotocolacademy.mk','https://www.worldprotocolacademy.mk','https://worldprotocolacademy-code.github.io','https://worldprotocolacademy.com','https://www.worldprotocolacademy.com','https://wpa.mk','https://www.wpa.mk']);
export function tryHandleMediaCoordination(request){
 const url=new URL(request.url);
 if(url.pathname!=='/media-network/plan')return null;
 const headers={'content-type':'application/json; charset=utf-8','cache-control':'no-store','x-content-type-options':'nosniff','vary':'Origin','allow':'GET, OPTIONS'};
 const origin=request.headers.get('Origin');
 if(origin&&origins.has(origin)){headers['access-control-allow-origin']=origin;headers['access-control-allow-methods']='GET,OPTIONS';}
 if(request.method==='OPTIONS')return new Response(null,{status:204,headers});
 if(request.method!=='GET')return new Response(JSON.stringify({error:'Method not allowed; read-only planning'}),{status:405,headers});
 return new Response(JSON.stringify(mediaCoordinationPlan()),{status:200,headers});
}
