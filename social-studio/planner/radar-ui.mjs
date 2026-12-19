import {readRadar,HYPE} from './radar.mjs';
const root=document.querySelector('#social-radar');
const s={WAIT:'Се чека потврдена јавна објава.',CORRECTION:'Стоп: отворена исправка.',DEMO:'Примерни податоци, не се резултати.',NEEDS_SOURCE:'Недостига проверлива снимка со период и извор.',EARLY:'Почекај најмалку 24 часа.',STALE:'Снимката е постара од 48 часа.',MANUAL:'Рачна проверка за овој формат или канал.',LOW_SAMPLE:'Премал примерок. Без промена наслепо.',BASELINE:'Недостига споредлива основа.',PACKAGING:'Провери еден наслов или насловна слика.',INTRO:'Провери го воведот.',KEEP:'Задржи ја верзијата и провери повторно.'};
const h={HOLD:'непотврдено',NOT_APPLICABLE:'не важи за форматот',EXPIRED:'истечени 7 дена',NOT_ELIGIBLE:'условите не се исполнети',OPERATOR_ELIGIBLE:'потврдено од оператор, не е активирано'};
if(root){
 const form=root.querySelector('form'),out=root.querySelector('output'),download=root.querySelector('[data-download]');
 const dt=new Intl.DateTimeFormat('mk-MK',{timeZone:'Europe/Skopje',dateStyle:'medium',timeStyle:'short'});
 let input,r;
 function render(){
  if(!input)return;r=readRadar(input);out.replaceChildren();
  const lines=[s[r.status],'Hype: '+h[r.hype],...r.checks.map(x=>x.hour+' ч. · '+dt.format(new Date(x.at))+' · '+x.state),r.positive,r.caution];
  for(const x of lines.filter(Boolean)){const p=document.createElement('p');p.textContent=x;out.append(p);}
  download.disabled=false;
 }
 root.querySelector('[data-hype]').href=HYPE;
 form.addEventListener('submit',e=>{
  e.preventDefault();const f=new FormData(form);input=Object.fromEntries(f);
  for(const k of ['subs','impressions','views','ctr','hold','baseCtr','baseHold'])input[k]=f.get(k)===''?null:Number(f.get(k));
  for(const k of ['confirmed','comparable','correction','demo'])input[k]=f.has(k);
  render();
 });
 download.addEventListener('click',()=>{
  if(!r)return;
  const url=URL.createObjectURL(new Blob([JSON.stringify(r,null,2)],{type:'application/json'}));
  const a=document.createElement('a');a.href=url;a.download='wpa-social-radar.json';a.click();setTimeout(()=>URL.revokeObjectURL(url),600);
 });
 setInterval(()=>{if(!document.hidden)render()},60000);
}
