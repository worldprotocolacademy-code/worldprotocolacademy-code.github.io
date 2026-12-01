(function(root,factory){
  const api=factory();
  if(typeof module==='object'&&module.exports)module.exports=api;
  else root.WPAPMConnectorR01=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(){
  'use strict';
  const MAX_AGE=24*60*60*1000, FUTURE=5*60*1000;
  function requireOk(ok,msg){if(!ok)throw Error(msg);}
  function count(v){requireOk(Number.isSafeInteger(v)&&v>=0,'INVALID_REPORTED_COUNT');return v;}
  function time(v,now){
    requireOk(typeof v==='string'&&/T.*(?:Z|[+-]\d{2}:\d{2})$/.test(v),'MISSING_TIMESTAMP');
    const n=Date.parse(v);
    requireOk(Number.isFinite(n)&&n<=now+FUTURE,'INVALID_TIMESTAMP');
    return {iso:new Date(n).toISOString(),ageHours:Math.max(0,(now-n)/3600000),freshness:now-n>MAX_AGE?'OLDER_THAN_24H':'WITHIN_24H'};
  }
  function workerResponse(p,now=Date.now()){
    requireOk(p&&p.ok===true&&p.live&&typeof p.live==='object','UNEXPECTED_WORKER_SCHEMA');
    const t=time(p.generated_at,now),l=p.live,st=l.wpa_watch_status||{};
    requireOk(p.governance?.public_sources_only===true&&p.governance?.human_review_required===true&&p.governance?.no_automatic_journal_publication===true,'GOVERNANCE_UNCONFIRMED');
    let sources=null,total=null;
    if(st.sources_live!==undefined&&st.sources_total!==undefined){
      sources=count(st.sources_live);total=count(st.sources_total);requireOk(sources<=total,'INCONSISTENT_SOURCE_COUNTS');
    }
    return {origin:'WORKER_REPORTED_DIGEST',generatedAt:t.iso,responseFreshness:t.freshness,
      watch:count(l.wpa_watch_count),topics:count(l.journal_topic_count),queue:count(l.editorial_queue_count),sources,total,
      upstreamFreshness:'NOT_ESTABLISHED',verified:false,humanGate:'HOLD'};
  }
  function snapshot(w,q,now=Date.now()){
    requireOk(w&&q&&Array.isArray(q.queue),'INVALID_SNAPSHOT_SCHEMA');
    const wt=time(w.generated,now),qt=time(q.generated,now),up=time(q.upstream_watch_generated,now);
    const sources=count(w.sources_live),total=count(w.sources_total),items=count(w.items_total);
    requireOk(sources<=total&&up.iso===wt.iso&&count(q.upstream_watch_items_total)===items&&count(q.upstream_watch_sources_live)===sources&&Date.parse(qt.iso)>=Date.parse(wt.iso),'INCONSISTENT_SNAPSHOT');
    return {origin:'DATED_SAME_ORIGIN_REPORTED_SNAPSHOT',watchGeneratedAt:wt.iso,queueGeneratedAt:qt.iso,
      freshness:wt.freshness==='OLDER_THAN_24H'||qt.freshness==='OLDER_THAN_24H'?'OLDER_THAN_24H':'WITHIN_24H',
      watch:items,queue:count(q.queue.length),topics:null,sources,total,verified:false,humanGate:'HOLD'};
  }
  return Object.freeze({workerResponse,snapshot});
});
