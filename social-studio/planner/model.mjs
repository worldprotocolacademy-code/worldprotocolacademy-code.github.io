// WPA Social Planner R03 — pure model, no network or publication adapters.
export const VERSION = '1.0.3';
export const ROUTES_KEY = 'wpa-social-planner-r02-routes';
export const STORAGE_KEY = 'wpa-social-planner-r01';
export const ZONE = 'Europe/Skopje';
export const CHANNELS = Object.freeze({
  linkedin: {label:'LinkedIn',route:'https://www.linkedin.com/company/144955033/admin/dashboard/',publicRoute:'https://www.linkedin.com/company/144955033/',mode:'WPA · административна табла'},
  facebook: {label:'Facebook',route:'',mode:'WPA · внеси директна адреса'},
  instagram: {label:'Instagram',route:'https://www.instagram.com/world.protocol.academy/',mode:'WPA · пристап блокиран; објава непотврдена'},
  youtube: {label:'YouTube',route:'https://studio.youtube.com/channel/UCf82uwq54yYdZY1X-uzqyMg',publicRoute:'https://www.youtube.com/@worldprotocolacademy',mode:'WPA · Studio; поврзување пријавено од оператор'},
  tiktok: {label:'TikTok',route:'https://www.tiktok.com/@world.protocol.academy',mode:'WPA · поврзување пријавено од оператор'},
  threads: {label:'Threads',route:'',mode:'WPA · рачно внесен доказ; профилот и метриките бараат проверка'},
  x: {label:'X (Twitter)',route:'https://x.com/WPA_Institute',mode:'WPA · рачно објавување; интеграција непотврдена'}
});
// Operator-only route preferences; no account identifiers embedded in the public source.
export function validateRoute(kind,raw){
 const input=String(raw??'').trim();
 if(!input)return '';
 let u;try{u=new URL(input)}catch{throw Error('Невалидна адреса.');}
 if(u.protocol!=='https:'||u.username||u.password||u.port||u.hash)throw Error('Потребна е HTTPS адреса без лозинки или фрагменти.');
 if(kind==='facebook'){
  if(!['facebook.com','www.facebook.com','m.facebook.com'].includes(u.hostname))throw Error('Внеси директна Facebook адреса.');
  const p=u.pathname.replace(/\/+$/,'');
  if(p==='/profile.php'&&/^\d+$/.test(u.searchParams.get('id')||'')){return 'https://www.facebook.com/profile.php?id='+u.searchParams.get('id');}
  if(/^\/[A-Za-z0-9.]+$/.test(p)&&!['/login','/home.php','/profile.php','/pages','/me','/share','/watch','/groups','/marketplace','/search','/help','/settings','/reel','/stories','/business'].includes(p.toLowerCase()))return 'https://www.facebook.com'+p+'/';
  throw Error('Копирај ја адресата на WPA страницата, не линк до објава или општа Facebook адреса.');
 }
 if(kind==='metricool'){
  if(u.hostname!=='app.metricool.com'||u.pathname!=='/evolution/facebookPage'||!/^\d+$/.test(u.searchParams.get('blogId')||'')||!/^\d+$/.test(u.searchParams.get('userId')||''))throw Error('Копирај ја WPA Facebook таблата од Metricool.');
  return 'https://app.metricool.com/evolution/facebookPage?blogId='+u.searchParams.get('blogId')+'&userId='+u.searchParams.get('userId');
 }
 throw Error('Непозната рута.');
}
export function validateRoutes(data){
 if(!data||typeof data!=='object'||Array.isArray(data))throw Error('Невалидни поставки.');
 return {facebook:validateRoute('facebook',data.facebook),metricool:validateRoute('metricool',data.metricool)};
}
export const FIELDS = ['Протокол','Дипломатија','Односи со јавноста','Безбедност','Комуникологија','Вештачка интелигенција'];
export const STATES = Object.freeze({draft:'Нацрт',ready:'Човечки одобрен · локално',scheduled:'Закажано · пријавено',published:'Објавено · пријавено',failed:'Неуспешно · пријавено',cancelled:'Откажано · пријавено'});
export const METRICS = Object.freeze({impressions:'Прикажувања',clicks:'Кликови на линк',reactions:'Реакции',comments:'Коментари',shares:'Споделувања',downloads:'Преземања (атрибуирани)'});
const own=(obj,k)=>Object.hasOwn(obj,k);
const str=(x,max,required=false)=>typeof x==='string'&&x.length<=max&&(!required||x.trim().length>0);
export function validDate(s) {
  if(typeof s!=='string'||!/^\d{4}-\d{2}-\d{2}$/.test(s))return false;
  const t=new Date(s+'T00:00:00Z');return !Number.isNaN(+t)&&t.toISOString().slice(0,10)===s;
}
export function validMonth(s){return typeof s==='string'&&/^\d{4}-(0[1-9]|1[0-2])$/.test(s)&&Number(s.slice(0,4))>=1900&&Number(s.slice(0,4))<=9998;}
export function validTime(s){return s===''||(typeof s==='string'&&/^([01]\d|2[0-3]):[0-5]\d$/.test(s));}
export function httpsUrl(s){try{const u=new URL(s);return u.protocol==='https:'&&!u.username&&!u.password&&!!u.hostname;}catch{return false;}}
export function emptyMetrics(){return Object.fromEntries(Object.keys(METRICS).map(k=>[k,null]));}
export function cleanPayload(p){
  const out={channel:p.channel,campaign:String(p.campaign??'').trim(),field:p.field,title:String(p.title??'').trim(),body:String(p.body??'').trim(),source:String(p.source??'').trim(),date:p.date,time:p.time||''};
  if(!own(CHANNELS,out.channel)||!FIELDS.includes(out.field)||!str(out.campaign,100,true)||!str(out.title,180,true)||!str(out.body,16000,true)||!str(out.source,2048,true)||!httpsUrl(out.source)||!validDate(out.date)||!validTime(out.time))throw Error('Провери ги насловот, кампањата, текстот, HTTPS изворот, датумот и времето.');
  return out;
}
export function createDraft(p,id,now) {
  if(!str(id,100,true)||!str(now,40,true))throw Error('Невалидна идентификација.');
  return {...cleanPayload(p),id,status:'draft',approval:null,evidence:null,metrics:emptyMetrics(),measurement:null,updatedAt:now};
}
export function editDraft(r,p,now) {
  if(!['draft','ready'].includes(r.status))throw Error('Надворешен запис не се препишува. Создај нов нацрт.');
  return createDraft(p,r.id,now);
}
export function approve(r,checks,now){
  if(r.status!=='draft'||!checks||!['facts','rights','identity','human'].every(k=>checks[k]===true))throw Error('Потребни се сите четири човечки проверки.');
  cleanPayload(r);return {...r,status:'ready',approval:{at:now,scope:'manual-only',facts:true,rights:true,identity:true,human:true},updatedAt:now};
}
export function transitions(status){return ({draft:[],ready:['scheduled','published','cancelled'],scheduled:['published','failed','cancelled'],published:[],failed:[],cancelled:[]})[status]||[];}
export function recordStatus(r,status,note,date,now){
  if(!transitions(r.status).includes(status))throw Error('Недозволена промена на статус.');
  if(status==='scheduled'&&!r.time)throw Error('За закажана објава мора да има време.');
  if(!str(note,1000,true)||!validDate(date))throw Error('Внеси датум и доказ од надворешниот планер.');
  return {...r,status,evidence:{kind:'operator-reported',note:note.trim(),date},updatedAt:now};
}
export function recordMetrics(r,raw,note,date,now){
  if(r.status!=='published')throw Error('Резултати се внесуваат само за пријавена објавена содржина.');
  if(!str(note,1000,true)||!validDate(date))throw Error('Внеси датум и извор на агрегатните резултати.');
  const metrics=emptyMetrics();
  for(const key of Object.keys(metrics)){
    const v=raw[key];if(v===null||v===undefined||v==='')continue;
    if(!/^\d+$/.test(String(v))||!Number.isSafeInteger(Number(v))||Number(v)<0)throw Error('Метриките мора да бидат ненегативни цели броеви или празни.');
    metrics[key]=Number(v);
  }
  if(Object.values(metrics).every(v=>v===null))throw Error('Внеси барем една измерена вредност.');
  return {...r,metrics,measurement:{note:note.trim(),date,kind:'operator-reported'},updatedAt:now};
}
export function validateRecord(r){
  if(!r||typeof r!=='object')throw Error('Невалиден запис.');
  cleanPayload(r);
  if(!str(r.id,100,true)||!own(STATES,r.status)||!str(r.updatedAt,40,true))throw Error('Невалиден статус или ID.');
  if(r.status==='scheduled'&&!r.time)throw Error('Недостига време.');
  if(r.approval!==null&&(!r.approval||r.approval.scope!=='manual-only'||!str(r.approval.at,40,true)||!['facts','rights','identity','human'].every(k=>r.approval[k]===true)))throw Error('Невалидно одобрување.');
  if(r.status==='ready'&&!r.approval)throw Error('Недостига одобрување.');
  if(r.status==='draft'&&(r.approval||r.evidence))throw Error('Нацрт со надворешен статус.');
  if(['scheduled','published','failed','cancelled'].includes(r.status)&&(!r.evidence||r.evidence.kind!=='operator-reported'||!str(r.evidence.note,1000,true)||!validDate(r.evidence.date)))throw Error('Недостига доказ за статус.');
  if(!r.metrics||Object.keys(r.metrics).length!==Object.keys(METRICS).length||!Object.keys(METRICS).every(k=>r.metrics[k]===null||(Number.isSafeInteger(r.metrics[k])&&r.metrics[k]>=0)))throw Error('Невалидни метрики.');
  if(Object.values(r.metrics).some(v=>v!==null)&&(r.status!=='published'||!r.measurement||r.measurement.kind!=='operator-reported'||!str(r.measurement.note,1000,true)||!validDate(r.measurement.date)))throw Error('Недостига доказ за метриките.');
  return r;
}
export function validateStore(data){
  if(!data||data.schema!=='wpa-social-planner/1'||!Array.isArray(data.records)||data.records.length>500)throw Error('Невалидна резервна копија.');
  const ids=new Set();for(const r of data.records){validateRecord(r);if(ids.has(r.id))throw Error('Дупликат ID.');ids.add(r.id);}
  return {schema:'wpa-social-planner/1',records:data.records};
}
export function monthCells(month){
  if(!validMonth(month))throw Error('Невалиден месец.');
  const first=new Date(month+'-01T00:00:00Z');const lead=(first.getUTCDay()+6)%7;
  const count=new Date(Date.UTC(first.getUTCFullYear(),first.getUTCMonth()+1,0)).getUTCDate();
  return [...Array(lead).fill(null),...Array.from({length:count},(_,i)=>month+'-'+String(i+1).padStart(2,'0')),...Array((7-(lead+count)%7)%7).fill(null)];
}
export function shiftMonth(month,delta){if(!validMonth(month)||![-1,1].includes(delta))throw Error('Невалиден месец.');const d=new Date(month+'-01T00:00:00Z');d.setUTCMonth(d.getUTCMonth()+delta);const next=d.toISOString().slice(0,7);return validMonth(next)?next:month;}
export function duplicate(records,p,ignoreId=''){return records.some(r=>r.id!==ignoreId&&r.channel===p.channel&&r.date===p.date&&r.time===p.time&&r.campaign===p.campaign&&r.body===p.body);}
export function summary(records,month){const counts=Object.fromEntries(Object.keys(STATES).map(k=>[k,0]));for(const r of records)if(r.date.startsWith(month+'-'))counts[r.status]++;return counts;}
