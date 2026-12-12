import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {isProceduralSymbolQuestion,anthemOrderReference,findNamedEntity,presentAnthemTitle} from './wpa-symbols-procedure-routing-r01.mjs';
import {tryHandleSymbols,__test as active} from './wpa-symbols-active-router-v1.mjs';
import production from '../../workers/virtual-sande-v35.1-production/src/index.mjs';

const mk='Добра вечер, почитуван професоре. При официјална посета на странски државник, дали прво се интонира химната на гостинот или на домаќинот? Ви благодарам.';
const en='During an official visit, which national anthem is played first, the guest or the host anthem?';
const query=(message,lang,origin='https://worldprotocolacademy.mk')=>new Request('https://worker.example/ask',{method:'POST',headers:{Origin:origin,'Content-Type':'application/json'},body:JSON.stringify({message,lang})});
test('full polite question, typo variants and English classify as procedure',()=>{
 for(const q of [mk,mk.replace('странски државник','странскидржавник').replace('дали прво','дал иможете да кажете дали прво'),en,'Химната на гостинот или домаќинот: која се интонира прва?','Which flag is displayed first at an official visit, guest or host?']){
  assert.equal(isProceduralSymbolQuestion(q),true,q);
 }
 for(const q of ['Химната на ОН','Која е химната на Франција?','What is the anthem of France?','Which countries have instrumental anthems?','Capital of Equatorial Guinea','What is the flag of Russia?']){
  assert.equal(isProceduralSymbolQuestion(q),false,q);
 }
 assert.equal(anthemOrderReference('Кој е редоследот на химните на гостинот и домаќинот на мултилатерален настан?','mk'),null);
 assert.equal(anthemOrderReference('Химна на ОН','mk'),null);
});
test('names match whole phrases, short aliases do not match within words',()=>{
 const un={id:'UN',name_mk:'Обединети нации',name_en:'United Nations',aliases:['ОН','UN']};
 const india={id:'IN',name_mk:'Индија',name_en:'India'};
 const guinea={id:'GN',name_en:'Guinea'},eg={id:'GQ',name_en:'Equatorial Guinea'};
 const rs=[un,india,guinea,eg];
 assert.equal(findNamedEntity(rs,mk),null);
 assert.equal(findNamedEntity(rs,'During an official visit in London'),null);
 assert.equal(findNamedEntity(rs,'Химната на ОН?'),un);
 assert.equal(findNamedEntity(rs,'What is the anthem of UN?'),un);
 assert.equal(findNamedEntity(rs,'What is the capital of India?'),india);
 assert.equal(findNamedEntity(rs,'What is the capital of Equatorial Guinea?'),eg);
 assert.equal(findNamedEntity(rs,'Compare India and Guinea'),null);
 assert.equal(active.findRecord(rs,mk),null);
 for(const x of [null,undefined,'null','undefined','  ','—'])assert.equal(presentAnthemTitle(x),null);
});
test('actual production entrypoint returns sourced sequence, no symbol lookup, no AI calls',async()=>{
 const old=globalThis.fetch;
 let calls=0;
 globalThis.fetch=async()=>{calls++;throw Error('No external calls in procedural fixture');};
 try{
  for(const [q,lang,re] of [[mk,'mk',/прво се интонира химната на државата гостин/],[en,'en',/visiting country’s anthem is normally played first/]]){
   assert.equal(await tryHandleSymbols(query(q,lang),{}),null);
   const r=await production.fetch(query(q,lang),{AI:{run:async()=>{calls++;throw Error('No model call');}}});
   assert.equal(r.status,200);
   const d=await r.json();
   assert.equal(d.mode,'ceremonial_reference');assert.equal(d.human_review_required,true);
   assert.equal(d.version,'v35.1.1');assert.match(d.answer,re);
   assert.equal(d.sources.length,5);assert.equal(d.hasContext,true);
   assert.equal(d.legal_reference.article,28);assert.equal(d.legal_reference.jurisdiction,'MK');assert.match(d.answer,/32\/97/);assert.match(d.answer,/110\/08/);assert.match(d.sources[0],/#page=8$/);
   assert.doesNotMatch(d.answer,/\*\*null\*\*|Државната химна на Обединети нации/);
   assert.match(d.answer,lang==='mk'?/не претставува универзално правно правило/:/not a universal legal rule/);
  }
  assert.equal((await production.fetch(query(mk,'mk','https://evil.example'),{})).status,403);
  assert.equal((await production.fetch(query(mk+' '+ 'x'.repeat(701),'mk'),{})).status,400);
  assert.equal(calls,0);
 }finally{globalThis.fetch=old;}
});
test('existing active data keeps explicit fact lookup and no accidental short-code match',()=>{
 const runtime=JSON.parse(readFileSync(new URL('../../wpaws/protocol-symbols/data/active-runtime-197.json',import.meta.url),'utf8'));
 const verified=JSON.parse(readFileSync(new URL('../../wpaws/protocol-symbols/data/countries.json',import.meta.url),'utf8'));
 assert.equal(findNamedEntity(runtime.records,mk),null);
 assert.equal(findNamedEntity(verified.records,mk),null);
 assert.equal(active.findRecord(runtime.records,'What is the capital of France?',verified.records)?.id.toLowerCase(),'fr');
 assert.equal(active.findRecord(runtime.records,mk,verified.records),null);
 assert.equal(active.findRecord(runtime.records,'Кој е главниот град на Франција?',verified.records)?.id.toLowerCase(),'fr');
});

test('Article 28 and explicit Macedonian venue route to the national law, not the UN or general practice',async()=>{
 const old=globalThis.fetch;let calls=0;
 globalThis.fetch=async()=>{calls++;throw Error('Reference requires no remote lookup');};
 try{
  for(const [q,lang] of [
   ['Што предвидува член 28 од Законот за употреба на грбот, знамето и химната?','mk'],
   ['Кој е редоследот на химните во Македонија?','mk'],
   ['Which anthem is played first in North Macedonia?','en'],
   ['Article 28 of the law on the use of the coat of arms, flag and anthem','en']
  ]){
   assert.equal(await tryHandleSymbols(query(q,lang),{}),null);
   const r=await production.fetch(query(q,lang),{});assert.equal(r.status,200);
   const d=await r.json();assert.equal(d.mode,'ceremonial_reference');
   assert.equal(d.legal_reference.article,28);assert.equal(d.sources.length,3);
   assert.match(d.answer,lang==='mk'?/прво се изведува странската химна или свечената песна, а потоа македонската химна/:/foreign anthem or ceremonial song is performed first, followed by the Macedonian anthem/);
   assert.match(d.answer,lang==='mk'?/не го определува меѓусебниот редослед на повеќе странски химни/:/does not determine the order among several foreign anthems/);
  }
  assert.equal(anthemOrderReference('Член 28 од Законот за облигационите односи','mk'),null);
  assert.equal(anthemOrderReference('Член 28','mk'),null);
  assert.equal(calls,0);
 }finally{globalThis.fetch=old;}
});
