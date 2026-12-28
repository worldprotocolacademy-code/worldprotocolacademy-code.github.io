export const HYPE='https://support.google.com/youtube/answer/15509925?hl=en-EN';
const H=3600000, iso=/^\d{4}-\d\d-\d\dT\d\d:\d\d(?::\d\d)?(?:Z|[+-]\d\d:\d\d)$/;
const ts=s=>typeof s==='string'&&iso.test(s)?Date.parse(s):NaN;
const filled=s=>typeof s==='string'&&!!s.trim();
const cnt=n=>Number.isSafeInteger(n)&&n>=0;
const pct=n=>Number.isFinite(n)&&n>=0&&n<=100;
export function validPublic(link,platform,format){
 try {
  const u=new URL(link);
  const hosts={instagram:['instagram.com','www.instagram.com'],facebook:['facebook.com','www.facebook.com'],tiktok:['tiktok.com','www.tiktok.com'],linkedin:['linkedin.com','www.linkedin.com'],x:['x.com','www.x.com']};
  if(u.protocol!=='https:'||u.username||u.password||u.port)return false;
  if(platform==='threads')return ['threads.net','www.threads.net','threads.com','www.threads.com'].includes(u.hostname)&&/^\/@[A-Za-z0-9_.]+\/post\/[A-Za-z0-9_-]+\/?$/.test(u.pathname);
  if(platform==='youtube'){
   const id=u.hostname==='youtu.be'?u.pathname.slice(1):['youtube.com','www.youtube.com','m.youtube.com'].includes(u.hostname)?(format==='short'?/^\/shorts\/([A-Za-z0-9_-]{11})\/?$/.exec(u.pathname)?.[1]:u.pathname==='/watch'?u.searchParams.get('v'):null):null;
   return /^[\w-]{11}$/.test(id??'');
  }
  return !!hosts[platform]?.includes(u.hostname)&&u.pathname.split('/').filter(Boolean).length>=2;
 }catch{return false}
}
export function readRadar(v,now=Date.now()){
 const r={version:'WPA-Social-Radar-R01',title:v.title,authority:'HUMAN_GATE_ONLY',status:'WAIT',hype:'HOLD',checks:[],positive:null,caution:null};
 const pub=ts(v.published),capture=ts(v.checked), age=(now-pub)/H;
 if(v.correction){r.status='CORRECTION';r.caution='Исправката останува отворена, без предлог за промоција.';return r;}
 if(v.demo){r.status='DEMO';return r;}
 if(!v.confirmed||!filled(v.proof)||!validPublic(v.url,v.channel,v.format)||!Number.isFinite(pub)||pub>now)return r;
 r.publication={url:v.url,at:v.published,verification:'OPERATOR_REPORTED',proof:v.proof};
 const good=Number.isFinite(capture)&&capture>=pub&&capture<=now&&filled(v.source);
 r.checks=[24,72,168].map(hour=>({hour,at:new Date(pub+hour*H).toISOString(),state:age<hour?'Следува':good&&capture>=pub+hour*H?'Има снимка на или по рокот':'Доспеана'}));
 const long=v.channel==='youtube'&&v.format==='long';
 if(!long)r.hype='NOT_APPLICABLE';
 else if(age>=168)r.hype='EXPIRED';
 else if([v.creatorCountry,v.ypp,v.studio].includes('no')||(cnt(v.subs)&&(v.subs<500||v.subs>500000)))r.hype='NOT_ELIGIBLE';
 else if([v.creatorCountry,v.ypp,v.studio].every(x=>x==='yes')&&cnt(v.subs)&&filled(v.hypeEvidence))r.hype='OPERATOR_ELIGIBLE';
 if(!good){r.status='NEEDS_SOURCE';return r;}
 r.snapshot={at:v.checked,source:v.source};
 if(age<24){r.status='EARLY';return r;}
 if(now-capture>48*H){r.status='STALE';return r;}
 if(!long){r.status='MANUAL';return r;}
 if(!cnt(v.impressions)||v.impressions<300||!cnt(v.views)||v.views<50){r.status='LOW_SAMPLE';return r;}
 if(!v.comparable||![v.ctr,v.hold,v.baseCtr,v.baseHold].every(pct)){r.status='BASELINE';return r;}
 const ctr=+(v.ctr-v.baseCtr).toFixed(2),hold=+(v.hold-v.baseHold).toFixed(2);
 r.change={ctr,hold};
 if(ctr<=-1)r.status='PACKAGING';else if(hold<=-10)r.status='INTRO';else r.status='KEEP';
 if(hold>=10)r.positive='Задржувањето на 30 секунди е повисоко во споредбата.';
 else if(ctr>=1)r.positive='CTR е повисок во споредбата; провери и задржување.';
 return r;
}
