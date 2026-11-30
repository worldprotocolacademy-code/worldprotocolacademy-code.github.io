import {channelMatrix,discoverInstitutions,newsReadiness,draftPackage} from './engine.mjs';
const $=id=>document.getElementById(id);
function element(tag,text='',cls=''){const el=document.createElement(tag);el.textContent=text;if(cls)el.className=cls;return el;}
async function read(path){const res=await fetch(path,{cache:'no-store',credentials:'same-origin'});if(!res.ok)throw new Error('Unavailable: '+path);return res.json();}
let policy,matrix,dataset,current=null;
function skopjeDate(){const parts=new Intl.DateTimeFormat('en-GB',{timeZone:'Europe/Skopje',year:'numeric',month:'2-digit',day:'2-digit'}).formatToParts(new Date());const get=t=>parts.find(p=>p.type===t).value;return get('year')+'-'+get('month')+'-'+get('day');}
function clearDraft(){current=null;$('export').disabled=true;$('copy').disabled=true;$('output').textContent='Нема подготвен пакет.';}
function renderChannels(){
  $('counts').textContent=matrix.length+' канали во обединетиот преглед · '+matrix.filter(c=>c.registered).length+' регистрирани јавни линкови · '+matrix.filter(c=>c.registry_difference).length+' разлики во регистрите. Нема активирано објавување.';
  for(const c of matrix){
    const card=element('div','','tile');card.append(element('strong',c.label),element('p',c.delivery,'muted'),element('p','Registry: '+c.registry_status+' / adapter: '+c.adapter,'muted'),element('p','Queue: '+c.queue_status+(c.registry_difference?' · REVIEW REQUIRED':''),'muted'));
    if(c.url){const a=element('a','Отвори регистриран канал');a.href=c.url;a.target='_blank';a.rel='noopener noreferrer';card.append(a);}
    $('matrix').append(card);
    const label=element('label'),check=document.createElement('input');check.type='checkbox';check.name='channel';check.value=c.id;check.checked=c.registered&&['linkedin','telegram'].includes(c.id);label.append(check,document.createTextNode(c.label+' · '+(c.registered?'manual draft':'verify account')));$('channels').append(label);
  }
}
function search(){try{const result=discoverInstitutions(dataset,policy,{topic:$('topic').value,query:$('query').value,limit:50});$('institutions').replaceChildren();$('results').textContent=result.total+' тематски кандидати; прикажани '+result.items.length+'. '+result.dataset_status;for(const r of result.items){const tr=element('tr');for(const val of [r.name,r.country+' / '+r.type,r.matches.map(t=>t.mk+': '+t.hits.join(', ')).join(' | '),r.verification+' · CANDIDATE ONLY'])tr.append(element('td',val));$('institutions').append(tr);}}catch(e){$('results').textContent=e.message;}}
$('draft').addEventListener('input',clearDraft);
$('draft').addEventListener('submit',e=>{e.preventDefault();clearDraft();try{const channels=[...$('channels').querySelectorAll('input:checked')].map(n=>n.value);current=draftPackage({title:$('title').value,core:$('core').value,source:$('source').value,language:$('language').value,channels},matrix,policy);$('output').textContent=JSON.stringify(current,null,2);$('draft-status').textContent='Нацрт: '+current.variants.length+' канали. HUMAN_REVIEW_PENDING.';$('export').disabled=false;$('copy').disabled=false;}catch(err){$('draft-status').textContent=err.message;}});
$('export').addEventListener('click',()=>{if(!current)return;const url=URL.createObjectURL(new Blob([JSON.stringify(current,null,2)+'\n'],{type:'application/json'}));const a=element('a');a.href=url;a.download='WPA_GLOBAL_MEDIA_DRAFT.json';a.click();setTimeout(()=>URL.revokeObjectURL(url),1000);});
$('copy').addEventListener('click',async()=>{if(!current)return;try{await navigator.clipboard.writeText(current.variants[0].draft_text);$('draft-status').textContent='Текстот е копиран за рачна уредничка проверка.';}catch{$('draft-status').textContent='Clipboard недостапен. Копирај од JSON или извези го.';}});
$('find').addEventListener('click',search);
try{
  policy=await read('/data/social/network-policy.json');
  const [platforms,bridge,queue]=await Promise.all([read(policy.sources.platforms),read(policy.sources.channels),read(policy.sources.queue)]);
  matrix=channelMatrix(platforms,bridge,queue,policy);renderChannels();
  for(const topic of policy.topics){const opt=element('option',topic.mk);opt.value=topic.id;$('topic').append(opt);}
  $('generate').disabled=false;$('load').textContent='Канонските регистри се прочитани. Режим: само нацрти.';
  try{dataset=await read(policy.sources.institutions);if(!Array.isArray(dataset.institutions))throw new Error('Invalid corpus');$('find').disabled=false;search();}catch{$('results').textContent='Институционалниот корпус е недостапен — HOLD.';}
  try{const s=newsReadiness(await read(policy.sources.news),skopjeDate());$('news').textContent=(s.date||'—')+' · '+s.state;}catch{$('news').textContent='HOLD — статусот на WPA NEWS е недостапен.';}
}catch(e){$('error').textContent='HOLD: '+e.message;$('load').textContent='Не е активирано генерирање.';}
