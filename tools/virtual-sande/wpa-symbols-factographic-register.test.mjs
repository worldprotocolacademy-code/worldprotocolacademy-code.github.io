import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import {tryHandleSymbols} from './wpa-symbols-active-router-v1.mjs';
const root=new URL('../../',import.meta.url);
const runtime=JSON.parse(readFileSync(new URL('wpaws/protocol-symbols/data/active-runtime-197.json',root),'utf8'));
const verified=JSON.parse(readFileSync(new URL('wpaws/protocol-symbols/data/countries.json',root),'utf8'));
const reg=runtime.factographic_register;
const env={WPA_PUBLIC_ROOT:'https://example.test'};
async function ask(message,lang='en',mutate=null){
 const active=structuredClone(runtime); if(mutate)mutate(active);
 const old=globalThis.fetch; let calls=0;
 globalThis.fetch=async u=>{calls++; const url=String(u); assert.match(url,/^https:\/\/example\.test\/wpaws\/protocol-symbols\/data\/(?:active-runtime-197|countries)\.json$/);return new Response(JSON.stringify(url.includes('active-runtime')?active:verified),{headers:{'content-type':'application/json'}});};
 try{
  const r=await tryHandleSymbols(new Request('https://example.test/ask?'+new URLSearchParams({message,lang})),env);
  if(!r){assert.equal(calls,0);return null}
  assert.equal(calls,2);return await r.json();
 }finally{globalThis.fetch=old;}
}
test('actual runtime register answers capital in both languages with provenance',async()=>{
 for(const [question,lang,expected] of [['What is the capital of Equatorial Guinea?','en',/Ciudad de la Paz/],['Кој е главен град на Екваторска Гвинеја?','mk',/Сиудад де ла Пас/]]){
  const r=await ask(question,lang);assert.match(r.answer,expected);assert.equal(r.correction_id,'Z03');assert.ok(r.sources.includes(reg.sources.GQ.url));assert.equal(r.checked_at,reg.checked_at);
 }
});
test('targeted flag corrections are sourced and language-specific',async()=>{
 const g=await ask('What is the flag ratio of Grenada?');assert.match(g.answer,/3:5 on land and 1:2 at sea/);assert.equal(g.correction_id,'G02');
 const r=await ask('What is the flag of Russia?');assert.match(r.answer,/without a coat of arms/);
 const e=await ask('Знаме на Етиопија','mk');assert.match(e.answer,/национален амблем/);
});
test('institutional counts and scope stay distinct',async()=>{
 assert.match((await ask('How many NATO members?')).answer,/32/);
 assert.match((await ask('Колку членки има ЕУ?','mk')).answer,/27/);
 const s=await ask('How many WPA profiles and calendar records?');assert.match(s.answer,/193 UN Member States/);assert.match(s.answer,/95 selected calendar records/);
});
test('WHO and UNESCO remain qualified dated reference',async()=>{
 const w=await ask('How many WHO member states?');assert.match(w.answer,/194/);assert.match(w.answer,/not a final legal determination/);
 assert.match((await ask('How many UNESCO members?')).answer,/31 December 2026/);
});
test('fail closed if register absent or corrected field drifts',async()=>{
 const a=await ask('Capital of Equatorial Guinea','en',d=>delete d.factographic_register);assert.equal(a.factographic_status,'VERIFICATION_REQUIRED');
 const b=await ask('Capital of Equatorial Guinea','en',d=>d.records.find(x=>x.id==='gq').capital_mk='Malabo');assert.equal(b.factographic_status,'VERIFICATION_REQUIRED');assert.doesNotMatch(b.answer,/Malabo/);
});
test('ordinary unrelated question is not intercepted',async()=>{assert.equal(await ask('Tell me a joke'),null);});
