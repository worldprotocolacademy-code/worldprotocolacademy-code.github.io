import {STORAGE_KEY,ROUTES_KEY,validateRoutes,ZONE,CHANNELS,FIELDS,STATES,METRICS,createDraft,editDraft,approve,transitions,recordStatus,recordMetrics,validateStore,monthCells,shiftMonth,duplicate,summary,validMonth} from './model.mjs';
import {initialStore,reconcileInstagram} from './seed.mjs';
const $=id=>document.getElementById(id);
const now=()=>new Date().toISOString();
const today=()=>new Intl.DateTimeFormat('sv-SE',{timeZone:ZONE,year:'numeric',month:'2-digit',day:'2-digit'}).format(new Date());
function node(tag,text,cls){const e=document.createElement(tag);if(text!==undefined)e.textContent=text;if(cls)e.className=cls;return e;}
function message(text,error=false){$('message').textContent=text;$('message').className=error?'error':'';}
function options(el,items){el.replaceChildren();for(const [v,label] of items){const o=node('option',label);o.value=v;el.append(o);}}
let store,storageReadable=true,selectedId=null,editingId=null;
try{const raw=localStorage.getItem(STORAGE_KEY);store=raw?validateStore(JSON.parse(raw)):initialStore();}
catch(e){store={schema:'wpa-social-planner/1',records:[]};storageReadable=false;message('Локалната евиденција не може да се прочита. Не е препишана. Увези проверена резервна копија.',true);}
function save(next,allowRecovery=false){
 if(!storageReadable&&!allowRecovery)throw Error('Прво врати проверена резервна копија.');
 validateStore(next);localStorage.setItem(STORAGE_KEY,JSON.stringify(next));store=next;storageReadable=true;
}
function replace(r){save({...store,records:store.records.map(x=>x.id===r.id?r:x)});render();}
function current(){return store.records.find(x=>x.id===selectedId);}
function guarded(fn){return event=>{event.preventDefault();try{fn(event);}catch(e){message(e.message||'Неуспешна операција.',true);}};}
const channelEntries=Object.entries(CHANNELS);
options($('channel'),channelEntries.map(([k,v])=>[k,v.label]));
options($('filter'),[['','Сите'],...channelEntries.map(([k,v])=>[k,v.label])]);
options($('field'),FIELDS.map(x=>[x,x]));
let routes={facebook:'',metricool:''};
try{const raw=localStorage.getItem(ROUTES_KEY);if(raw)routes=validateRoutes(JSON.parse(raw));}catch{message('Поставките за линкови не се прочитани. Внеси ги повторно.',true);}
function link(label,url,id){const a=node('a',label);if(id)a.id=id;a.href=url;a.target='_blank';a.rel='noopener noreferrer';return a;}
function channelRoute(key){return key==='facebook'?routes.facebook:CHANNELS[key].route;}
function renderChannels(){
 $('channels').replaceChildren();
 for(const [key,ch] of channelEntries){
  const card=node('div',undefined,'channel');const href=channelRoute(key);
  if(href)card.append(link(ch.label,href,'channel-link-'+key));else{const b=node('button',ch.label+' · постави линк');b.type='button';b.id='channel-link-'+key;b.onclick=()=>{$('facebook-route').focus();};card.append(b);}
  card.append(node('small',key==='facebook'&&href?'WPA · локално внесена страница':ch.mode));
  if(ch.publicRoute)card.append(link('Јавна WPA страница',ch.publicRoute,key+'-public'));
  if(key==='facebook')card.append(link('Meta Business Suite','https://business.facebook.com/','facebook-meta'));
  $('channels').append(card);
 }
 const card=node('div',undefined,'channel');card.append(link('Metricool',routes.metricool||'https://app.metricool.com/','metricool-link'),node('small',routes.metricool?'WPA · локално внесена табла':'Планер · внеси ја WPA таблата'));$('channels').append(card);
}
$('facebook-route').value=routes.facebook;$('metricool-route').value=routes.metricool;
$('routes-form').onsubmit=guarded(()=>{
 const next=validateRoutes({facebook:$('facebook-route').value,metricool:$('metricool-route').value});
 localStorage.setItem(ROUTES_KEY,JSON.stringify(next));routes=next;
 $('facebook-route').value=routes.facebook;$('metricool-route').value=routes.metricool;
 renderChannels();if(current())renderDetail();message('Линковите се зачувани само во овој прелистувач.');
});
renderChannels();
for(const [key,label] of Object.entries(METRICS)){const l=node('label',label);const i=node('input');i.type='number';i.min='0';i.step='1';i.id='metric-'+key;l.append(i);$('metric-fields').append(l);}
function renderCalendar(){
 const month=$('month').value;if(!validMonth(month)){message('Избери валиден месец.',true);return;}
 const filter=$('filter').value;const list=store.records.filter(r=>!filter||r.channel===filter);
 const totals=summary(list,month);$('counts').replaceChildren();
 for(const [state,label] of Object.entries(STATES)){const d=node('div',undefined,'count');d.append(node('strong',String(totals[state])),node('small',label));$('counts').append(d);}
 const cal=$('calendar');cal.replaceChildren();
 for(const day of ['Пон','Вто','Сре','Чет','Пет','Саб','Нед'])cal.append(node('div',day,'weekday'));
 for(const date of monthCells(month)){
  if(!date){cal.append(node('div',undefined,'day blank'));continue;}
  const records=list.filter(r=>r.date===date).sort((a,b)=>a.time.localeCompare(b.time)||a.title.localeCompare(b.title));
  const cell=node('div',undefined,'day'+(records.length?'':' empty'));cell.append(node('strong',date.slice(8)));
  for(const r of records){const b=node('button',(r.time||'—')+' · '+CHANNELS[r.channel].label+' · '+r.title+' · '+STATES[r.status],'entry '+r.status);b.type='button';b.setAttribute('aria-pressed',String(r.id===selectedId));b.onclick=()=>{selectedId=r.id;render();$('detail').scrollIntoView({block:'start'});};cell.append(b);}
  cal.append(cell);
 }
 if(!list.some(r=>r.date.startsWith(month+'-')))cal.append(node('p','Нема записи за избраниот месец и канал.'));
}
function renderDetail(){
 const r=current();$('detail').hidden=!r;if(!r)return;
 $('detail-title').textContent=r.title;
 $('detail-meta').textContent=CHANNELS[r.channel].label+' · '+r.campaign+' · '+r.date+' '+(r.time||'—')+' · '+STATES[r.status];
 $('evidence').textContent=r.evidence?'Доказ: '+r.evidence.date+' · '+r.evidence.note+' (пријавено од оператор; нема независна API проверка).':r.approval?'Локално човечко одобрување: '+r.approval.at:'Сè уште нема одобрување или доказ.';
 $('copy-body').textContent=r.body;
 const route=channelRoute(r.channel);$('route').hidden=!route;if(route)$('route').href=route;else $('route').removeAttribute('href');
 $('route').textContent=r.channel==='linkedin'?'Отвори WPA LinkedIn табла':'Отвори канал';
 $('metricool-record').hidden=r.channel!=='facebook';$('metricool-record').href=routes.metricool||'https://app.metricool.com/';
 $('edit').hidden=!['draft','ready'].includes(r.status);$('delete').hidden=r.status!=='draft';
 $('gate').hidden=r.status!=='draft';$('gate').reset();
 const allowed=transitions(r.status);$('status-form').hidden=!allowed.length;options($('status-choice'),allowed.map(s=>[s,STATES[s]]));$('status-date').value=today();$('status-note').value='';
 $('metrics-form').hidden=r.status!=='published';for(const key of Object.keys(METRICS))$('metric-'+key).value=r.metrics[key]??'';$('metric-date').value=r.measurement?.date||today();$('metric-note').value=r.measurement?.note||'';
}
function render(){renderCalendar();renderDetail();}
function resetDraft(){editingId=null;$('draft-form').reset();$('date').value=today();$('edit-mode').textContent='Нов нацрт. Без лозинки, токени или лични податоци.';}
function populate(r,edit){editingId=edit?r.id:null;for(const k of ['channel','campaign','field','date','time','source','title','body'])$(k).value=r[k];$('edit-mode').textContent=edit?'Уредување: секоја промена го враќа записот во нацрт.':'Нова копија: промени го датумот или текстот за да избегнеш дупликат.';$('draft-form').scrollIntoView({block:'start'});$('title').focus();}
$('draft-form').onsubmit=guarded(()=>{
 const p=Object.fromEntries(['channel','campaign','field','date','time','source','title','body'].map(k=>[k,$(k).value]));
 const old=store.records.find(x=>x.id===editingId);if(editingId&&!old)throw Error('Записот не е достапен.');
 const r=old?editDraft(old,p,now()):createDraft(p,crypto.randomUUID(),now());
 if(duplicate(store.records,r,editingId||''))throw Error('Истиот запис веќе постои.');
 save({...store,records:old?store.records.map(x=>x.id===old.id?r:x):[...store.records,r]});
 selectedId=r.id;$('month').value=r.date.slice(0,7);$('filter').value='';resetDraft();render();message('Локалниот нацрт е зачуван. Ништо не е испратено.');
});
$('reset-draft').onclick=resetDraft;
$('edit').onclick=()=>{const r=current();if(r&&['draft','ready'].includes(r.status))populate(r,true);};
$('duplicate').onclick=()=>{const r=current();if(r)populate(r,false);};
$('delete').onclick=guarded(()=>{const r=current();if(!r||r.status!=='draft')throw Error('Само локален нацрт може да се избрише.');if(!confirm('Избриши го овој локален нацрт? Надворешни објави не се менуваат.'))return;save({...store,records:store.records.filter(x=>x.id!==r.id)});selectedId=null;resetDraft();render();message('Локалниот нацрт е избришан.');});
$('copy').onclick=async()=>{const r=current();if(!r)return;try{await navigator.clipboard.writeText(r.body);message('Текстот е копиран; објавување не е извршено.');}catch{message('Копирањето не е достапно. Означи го текстот во прегледот и користи Ctrl+C.',true);}};
$('gate').onsubmit=guarded(()=>{const r=current();if(!r)return;replace(approve(r,Object.fromEntries(['facts','rights','identity','human'].map(k=>[k,$(k).checked])),now()));message('Евидентирано е локално човечко одобрување. Нема автоматско објавување.');});
$('status-form').onsubmit=guarded(()=>{const r=current();if(!r)return;replace(recordStatus(r,$('status-choice').value,$('status-note').value,$('status-date').value,now()));message('Надворешниот статус е рачно евидентиран.');});
$('metrics-form').onsubmit=guarded(()=>{const r=current();if(!r)return;replace(recordMetrics(r,Object.fromEntries(Object.keys(METRICS).map(k=>[k,$('metric-'+k).value])),$('metric-note').value,$('metric-date').value,now()));message('Агрегатните резултати се зачувани.');});
$('reconcile-instagram').onclick=guarded(()=>{
 if(!storageReadable)throw Error('Прво врати проверена резервна копија.');
 const result=reconcileInstagram(store);
 if(result.action==='conflict')throw Error('Постои локален запис за Instagram/кампањата со различни податоци. Не е изменет. Провери го записот рачно.');
 if(result.action==='already-recorded'){message('PN-004 Instagram веќе е евидентирана. Нема дупликат или промена.');return;}
 if(!confirm('Додај само потврдена објава PN-004 на Instagram (6 декември 2026)? Другите записи и локални линкови остануваат непроменети.'))return;
 save(result.store);selectedId='reach001-instagram';$('month').value='2026-12';$('filter').value='';render();message('PN-004 Instagram е додадена во календарот како пријавена објава. Ништо не е објавено повторно.');
});
$('prev').onclick=guarded(()=>{$('month').value=shiftMonth($('month').value,-1);renderCalendar();});
$('next').onclick=guarded(()=>{$('month').value=shiftMonth($('month').value,1);renderCalendar();});
$('month').onchange=renderCalendar;$('filter').onchange=renderCalendar;
$('export').onclick=guarded(()=>{const url=URL.createObjectURL(new Blob([JSON.stringify(store,null,2)],{type:'application/json'}));const a=node('a');a.href=url;a.download='wpa-social-planner-'+today()+'.json';a.click();setTimeout(()=>URL.revokeObjectURL(url),1000);message('Резервната копија е подготвена. Чувај ја безбедно.');});
$('import').onchange=async()=>{try{const f=$('import').files[0];if(!f)return;if(f.size>10_000_000)throw Error('Датотеката е преголема (максимум 10 MB).');const candidate=validateStore(JSON.parse(await f.text()));if(!confirm('Замени ги сите локални записи со '+candidate.records.length+' записи од резервната копија? Прво извези копија ако е потребно.'))return;save(candidate,true);selectedId=null;resetDraft();render();message('Резервната копија е вратена.');}catch(e){message(e.message||'Невалидна резервна копија.',true);}finally{$('import').value='';}};
render();
