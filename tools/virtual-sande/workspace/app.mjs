import {LIMITS,openEvidence,addEvidence,findEvidence,compareEvidence,makeNote,taskPlan,projectExport,projectImport,noteBinding} from './engine.mjs';
const $=id=>document.getElementById(id);
let docs=[],notes=[],generation=0;
const say=(id,msg)=>$(id).textContent=msg;
const safe=(id,fn)=>{try{fn()}catch(e){say(id,'HOLD: '+e.message)}};
const source=()=>docs.find(d=>d.id===$('source').value);
const fields=()=>({goal:$('goal').value,field:$('field').value,type:$('kind').value});
const show=(id,obj)=>say(id,JSON.stringify(obj,null,2));
function refreshNotes(){
 $('notes').replaceChildren();
 for(const [i,n] of notes.entries()){
  const li=document.createElement('li');li.textContent=n.name+' · L'+n.line+' · '+noteBinding(n,docs)+' · '+n.note+' ';
  const del=document.createElement('button');del.type='button';del.textContent='Отстрани';del.onclick=()=>{notes.splice(i,1);refreshNotes()};li.append(del);$('notes').append(li);
 }
}
function refreshDocs(){
 $('docs').replaceChildren();
 for(const id of ['source','compare']){
  const old=$(id).value;$(id).replaceChildren();
  for(const d of docs){const o=document.createElement('option');o.value=d.id;o.textContent=d.name+' · '+d.id.slice(0,10);$(id).append(o)}
  if(docs.some(d=>d.id===old))$(id).value=old;
 }
 if(docs.length>1&&$('source').value===$('compare').value)$('compare').value=docs.find(d=>d.id!==$('source').value).id;
 for(const d of docs){
  const li=document.createElement('li');li.textContent=d.name+' · '+d.lines.length+' редови · '+d.scope+' · SHA-256 '+d.id;
  const del=document.createElement('button');del.type='button';del.textContent='Отстрани';del.onclick=()=>{generation++;docs=docs.filter(x=>x.id!==d.id);refreshDocs();clearResults()};li.append(del);$('docs').append(li);
 }
 refreshNotes();
}
function clearResults(){for(const id of ['line-result','hits','diff-result'])say(id,'');}
$('files').onchange=async()=>{
 const chosen=Array.from($('files').files||[]);$('files').value='';
 const epoch=++generation;clearResults();say('status','Локална обработка…');
 try{
  if(chosen.length>LIMITS.files||chosen.reduce((n,f)=>n+f.size,0)>LIMITS.totalBytes)throw Error('Workspace limit exceeded');
  const next=[],errors=[];
  for(const f of chosen){try{next.push(await openEvidence(f))}catch(e){errors.push(f.name+': '+e.message)}if(epoch!==generation)return;}
  docs=addEvidence(docs,next);refreshDocs();say('status',docs.length+' извори. '+errors.join(' · '));
 }catch(e){if(epoch===generation)say('status','HOLD: '+e.message)}
};
$('clear-files').onclick=()=>{generation++;docs=[];refreshDocs();clearResults();say('status','Нема датотеки.')};
$('show-line').onclick=()=>safe('line-result',()=>{const d=source(),n=Number($('line').value);if(!d||!Number.isInteger(n)||n<1||n>d.lines.length)throw Error('Invalid line');say('line-result',d.name+' · L'+n+' · '+d.lines[n-1])});
$('search').onclick=()=>safe('hits',()=>show('hits',findEvidence(docs,$('query').value)));
$('diff').onclick=()=>safe('diff-result',()=>show('diff-result',compareEvidence(source(),docs.find(d=>d.id===$('compare').value))));
$('plan').onclick=()=>{ $('routes').replaceChildren();safe('plan-result',()=>{const p=taskPlan(fields());show('plan-result',p);for(const route of p.routes){const a=document.createElement('a');a.href=route;a.textContent=route+' ';$('routes').append(a)}})};
$('save-note').onclick=()=>safe('memory-status',()=>{if(notes.length>=LIMITS.notes)throw Error('Note limit');notes.push(makeNote(source(),Number($('line').value),$('note').value));$('note').value='';refreshNotes();say('memory-status','Белешка додадена.')});
$('export').onclick=()=>safe('memory-status',()=>{const p=projectExport({...fields(),notes});const url=URL.createObjectURL(new Blob([JSON.stringify(p,null,2)],{type:'application/json'}));const a=document.createElement('a');a.href=url;a.download='WPA_Virtual_Sande_Project.json';a.click();setTimeout(()=>URL.revokeObjectURL(url),1000);say('memory-status','Подготвен локален извоз; провери ја преземената датотека.')});
$('restore').onclick=async()=>{const f=$('import').files?.[0];const epoch=++generation;try{if(!f||f.size>LIMITS.projectBytes)throw Error('Select valid project file');const p=projectImport(await f.text());if(epoch!==generation)return;notes=p.notes;$('goal').value=p.goal;$('field').value=p.field;$('kind').value=p.type;$('note').value='';$('import').value='';say('plan-result','Подготви нов план.');$('routes').replaceChildren();refreshNotes();say('memory-status','Проект вратен. Референците се проверуваат само со повторно прикачени извори.')}catch(e){if(epoch===generation)say('memory-status','HOLD: '+e.message)}};
$('reset').onclick=()=>{generation++;docs=[];notes=[];for(const id of ['goal','note','query','files','import'])$(id).value='';$('line').value='1';$('routes').replaceChildren();say('plan-result','Нема план.');refreshDocs();clearResults();say('status','Нема датотеки.');say('memory-status','Проектот е исчистен од оваа сесија. Преземените датотеки не се бришат.')};
