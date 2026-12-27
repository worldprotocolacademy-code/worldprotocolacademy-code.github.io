import test from 'node:test';
import assert from 'node:assert/strict';
import staging from '../workers/virtual-sande-v35.1-staging/src/index.mjs';
import production from '../workers/virtual-sande-v35.1-production/src/index.mjs';
test('R03: both Worker source entrypoints abstain before flags, corpus or model',async()=>{
 const calls=[];
 const env={WPA_PROMPT_ROUTING_MODE:'enhance',AI:{run:async()=>{calls.push('model');throw Error('unexpected');},autorag:()=>{calls.push('corpus');throw Error('unexpected');}}};
 const original=globalThis.fetch;
 globalThis.fetch=async()=>{calls.push('network');throw Error('unexpected');};
 try{
  for(const worker of [staging,production]){
   for(const [message,lang] of [['Анализирај го видеото и дај ми ги главните поенти од истото, однапред многу ти благодарам, Со почит Петар','mk'],['Analyse the video and describe the flag of France','en']]){
    for(const method of ['GET','POST']){
     const url=new URL('https://example.test/ask'),options={method,headers:{'Content-Type':'application/json'}};
     if(method==='GET')url.search=new URLSearchParams({message,lang});else options.body=JSON.stringify({message,lang});
     const response=await worker.fetch(new Request(url,options),env,{});
     const data=await response.json();
     assert.deepEqual(calls,[]);assert.equal(response.status,200);assert.equal(data.mode,'unsupported_media');
     assert.equal(data.hasContext,false);assert.equal(data.human_review_required,true);assert.deepEqual(data.sources,[]);
    }
   }
  }
 }finally{globalThis.fetch=original;}
});

import {diplomaticDressDraft,inadequateThirdPartyResponse} from '../tools/virtual-sande/wpa-research-answer-quality-r01.mjs';
test('Research output: exact reported Macedonian typo and English request get a labelled local draft, not fabricated retrieval',async()=>{
 const original=globalThis.fetch, calls=[];
 const env={WPA_PROMPT_ROUTING_MODE:'enhance', AI:{run:async()=>{calls.push('model');throw Error('unexpected');},autorag:()=>{calls.push('corpus');throw Error('unexpected');}}};
 globalThis.fetch=async()=>{calls.push('network');throw Error('unexpected');};
 try{
  for(const worker of [staging,production]){
   for(const [message,lang] of [['Да те замолам да ми наптавиш труд за Начинот за облекување во дипломатскиот свет.','mk'],['Write a research paper on diplomatic dress code and attire.','en']]){
    for(const method of ['GET','POST']){
     const url=new URL('https://example.test/ask'),options={method,headers:{'Content-Type':'application/json'}};
     if(method==='GET')url.search=new URLSearchParams({message,lang});else options.body=JSON.stringify({message,lang});
     const res=await worker.fetch(new Request(url,options),env,{});
     const data=await res.json();assert.equal(res.status,200);assert.equal(data.mode,'curated_research_draft');assert.equal(data.hasContext,false);
     assert.equal(data.human_review_required,true);assert.equal(data.reference_basis,'curated_public_references_not_live_retrieval');assert.deepEqual(data.sources,[]);
     assert.match(data.answer,/https:\/\/www\.un\.org/);assert.match(data.answer,/https:\/\/1997-2001\.state\.gov/);
     assert.match(data.answer,lang==='mk'?/РАБОТЕН НАЦРТ/:/WORKING RESEARCH DRAFT/);
    }
   }
  }
  assert.deepEqual(calls,[]);
 }finally{globalThis.fetch=original;}
});
test('Research output: narrow route excludes unrelated, negative, current and non-draft requests',()=>{
 for(const message of ['Кое е знамето на Франција?','Напиши труд за јавна дипломатија','Што е дипломатско облекување?','Do not write a paper on diplomatic dress','Write a paper on latest diplomatic clothing rules','Напиши труд за облека во секојдневниот живот'])assert.equal(diplomaticDressDraft(message),null,message);
});
test('Research output: generic third-party text is not evidence, real answer and unrelated modes untouched',()=>{
 const base={ok:true,mode:'third_party_reference',servedBy:'v33.9-third-party-safe',hasContext:true,sources:['unverified source'],sourceDetails:[{filename:'unverified'}],answer:'Според доставените извори, во доставениот извор, темата се однесува на: релевантен академски контекст и содржина.'};
 const result=inadequateThirdPartyResponse(base,'Напиши научен труд за тема','mk');
 assert.equal(result.hasContext,false);assert.equal(result.mode,'insufficient_evidence');assert.deepEqual(result.sources,[]);assert.deepEqual(result.sourceDetails,[]);assert.match(result.answer,/Не пронајдов доволно/);assert.match(result.answer,/методологија/);assert.equal(base.hasContext,true);
 const english=inadequateThirdPartyResponse({...base,answer:'According to the retrieved sources, in the retrieved source, the topic relates to: relevant academic context and content.'},'Write a paper about protocol','en');
 assert.match(english.answer,/did not find enough/);assert.equal(english.hasContext,false);
 assert.equal(inadequateThirdPartyResponse({...base,answer:'A substantive source-based answer.'},'question'),null);
 assert.equal(inadequateThirdPartyResponse({...base,mode:'greeting',servedBy:'greeting'},'hello'),null);
});

test('All six WPA disciplines fail closed on the same otherwise-empty academic summary',()=>{
 const cases=[
 ['протокол','Напиши труд за државен протокол'],
 ['дипломатија','Напиши труд за дипломатско преговарање'],
 ['односи со јавноста','Напиши труд за кризна комуникација во односи со јавноста'],
 ['безбедност','Напиши труд за институционална безбедност'],
 ['комуникологија','Напиши труд за комуникологија и медиумска писменост'],
 ['вештачка интелигенција','Напиши труд за човечки надзор над вештачка интелигенција']
 ];
 for(const [domain,message] of cases){
  const bad={ok:true,mode:'third_party_reference',hasContext:true,sources:[domain],sourceDetails:[{filename:domain}],answer:'Според доставените извори, во доставениот извор, темата се однесува на: релевантен академски контекст и содржина.'};
  const corrected=inadequateThirdPartyResponse(bad,message,'mk');
  assert.equal(corrected.mode,'insufficient_evidence',domain);
  assert.equal(corrected.hasContext,false,domain);assert.deepEqual(corrected.sources,[]);assert.deepEqual(corrected.sourceDetails,[]);
  assert.match(corrected.answer,/методологија/,domain);
  assert.equal(diplomaticDressDraft(message,'mk'),null,domain); // no topic-specific response leakage
 }
});

import {consularConventionReference,possiblyIncompleteResponse} from '../tools/virtual-sande/wpa-research-answer-quality-r01.mjs';
test('Consular treaty: reported prompt and English equivalent get complete primary-source article guide, zero external calls',async()=>{
 const original=globalThis.fetch,calls=[];
 const env={WPA_PROMPT_ROUTING_MODE:'enhance',AI:{run:async()=>{calls.push('model');throw Error('unexpected');},autorag:()=>{calls.push('corpus');throw Error('unexpected');}}};
 globalThis.fetch=async()=>{calls.push('network');throw Error('unexpected');};
 try{
  for(const worker of [staging,production])for(const [message,lang] of [['Да те замолам да ми ги цитираш најзначајните членови од Виенската конвенција за конзуларни работи','mk'],['What are the key articles of the Vienna Convention on Consular Relations?','en']])for(const method of ['GET','POST']){
   const url=new URL('https://example.test/ask'),options={method,headers:{'Content-Type':'application/json'}};
   if(method==='GET')url.search=new URLSearchParams({message,lang});else options.body=JSON.stringify({message,lang});
   const res=await worker.fetch(new Request(url,options),env,{}),data=await res.json();
   assert.equal(res.status,200);assert.equal(data.mode,'curated_legal_reference');assert.equal(data.hasContext,false);
   assert.equal(data.human_review_required,true);assert.equal(data.reference_basis,'official_treaty_text_1963_not_live_retrieval');
   assert.deepEqual(data.sources,[]);assert.match(data.answer,/https:\/\/legal\.un\.org\/ilc\/texts\/instruments\/english\/conventions\/9_2_1963\.pdf/);
   for(const a of [2,5,12,31,33,35,36,41,43,55,58])assert.match(data.answer,new RegExp('\\b'+a+'\\b'));
   assert.match(data.answer,lang==='mk'?/ако лицето го побара тоа/:/if the person requests it/);
   assert.doesNotMatch(data.answer,/Смиљанов|Smiljanov/);assert.match(data.answer,/\.$/);
  }
  assert.deepEqual(calls,[]);
 }finally{globalThis.fetch=original;}
});
test('Consular treaty: no overreach to diplomatic convention, current law, literal quote, individual case or individual article',()=>{
 for(const q of ['Key articles of the Vienna Convention on Diplomatic Relations','Compare key articles of the Vienna Convention on Consular Relations','Quote the exact text of key articles of the Vienna Convention on Consular Relations','What are the key articles of the Vienna Convention on Consular Relations in my case?','Виенска конвенција за конзуларни односи: член 36','Најважни членови од Виенска конвенција за конзуларни односи денес'])assert.equal(consularConventionReference(q),null,q);
});
test('Generated list cutoff is withheld explicitly, not represented as verified or retried; complete and unrelated responses unaffected',()=>{
 const a={ok:true,servedBy:'llm',mode:'author',hasContext:true,sources:['book'],sourceDetails:[{filename:'book'}],answer:'Според авторот Доц. д-р Санде Смиљанов, Најзначајните членови од Виенската конвенција за конзуларни работи се:  - Член 5: Определување на конзуларните функции, вклучувајќи ги заштитата на интересите на државата-испраќач и нејзините граѓани, промовирање на трговски, економски, културни и научни врски, информирање за состојбите во државата-примател, издавање пасоши и патни документи, пружање помош и поддршка на државјаните, дејствување како нотар, цив'};
 const r=possiblyIncompleteResponse(a,'Најзначајни членови','mk');
 assert.equal(r.mode,'incomplete_answer_review');assert.equal(r.hasContext,false);assert.deepEqual(r.sources,[]);assert.match(r.answer,/нецелосен/);assert.doesNotMatch(r.answer,/цив/);
 assert.equal(possiblyIncompleteResponse({...a,answer:a.answer+'илна функција.'},'question','mk'),null);
 assert.equal(possiblyIncompleteResponse({...a,servedBy:'third_party_reference'},'question','mk'),null);
 assert.equal(possiblyIncompleteResponse({...a,answer:'Short answer'},'question','mk'),null);
});

const rejectedDrafts=[
 'Не сакам да ми напишеш труд за дипломатско облекување. Само објасни го поимот.',
 'Не ми треба труд за дипломатско облекување, само објасни како да напишам покана.',
 'Write a paper on diplomatic dress in 2027 using new official guidance.',
 'I don’t want you to write a paper on diplomatic dress.',
 'How do I write a paper on diplomatic dress?',
 'Напиши труд за дипломатско облекување и состави покана.',
 'Write a paper on diplomatic dress and explain the invitation.',
 'Напиши труд за дипломатско облекување според актуелни научни извори.',
 'Write a paper on diplomatic dress using recent peer-reviewed studies.',
 'Напиши труд за дипломатско облекување во 2027 година.',
 'Write a paper on diplomatic dress using new official guidance.',
 'Write a paper on diplomatic dress in 2027.',
 'Write a paper on diplomatic addresses.'
];
for(const message of rejectedDrafts){
 test('R02 delegates: '+message,()=>assert.equal(diplomaticDressDraft(message),null));
}

for(const [mk,en] of [
 ['протокол','protocol'],['дипломатија','diplomacy'],['односи со јавноста','public relations'],
 ['безбедност','security'],['комуникологија','communication studies'],['вештачка интелигенција','artificial intelligence']
]){
 test('R02 preserves compound requests in '+en,()=>{
  assert.equal(diplomaticDressDraft('Напиши труд за дипломатско облекување и '+mk,'mk'),null);
  assert.equal(diplomaticDressDraft('Write a paper on diplomatic dress and '+en,'en'),null);
 });
}

test('R02 plain requests retain human review and disclose static references',()=>{
 for(const message of ['Напиши ми научен труд за дипломатско облекување.','Could you please draft an article about diplomatic attire?']){
  const result=diplomaticDressDraft(message);
  assert.equal(result.mode,'curated_research_draft');
  assert.equal(result.human_review_required,true);
  assert.equal(result.reference_basis,'curated_public_references_not_live_retrieval');
  assert.deepEqual(result.sources,[]);
 }
});

import {__test as strategicR03} from '../tools/virtual-sande/wpa-strategic-prompt-router.mjs';
test('R03 refinement requires evidence and leaves protected modes intact',()=>{
 const good={ok:true,mode:'author',answer:'Evidence',hasContext:true,sources:['book']};
 assert.equal(strategicR03.canRefine(good),true);
 for(const patch of [{hasContext:false},{sources:[]},{sources:[' ']},{mode:'insufficient_evidence'},{mode:'incomplete_answer_review'},{mode:'protected_doctrine_block'}]){
  assert.equal(strategicR03.canRefine({...good,...patch}),false);
 }
});

const fieldsR03=[
 ['протокол','protocol'],['дипломатија','diplomacy'],['односи со јавноста','public relations'],
 ['безбедност','security'],['комуникологија','communication studies'],['вештачка интелигенција','artificial intelligence']
];
for(const [mk,en] of fieldsR03)for(const lang of ['mk','en']){
 test('R03 offline staging / '+en+' / '+lang,async()=>{
  const original=globalThis.fetch;
  const message=lang==='mk'?'Напиши труд за '+mk+' според најновите научни извори од 2027 година.':
    'Write a paper on '+en+' using the latest scientific sources from 2027.';
  const item={title:lang==='mk'?en:mk,published_at:'2027-02-01',original_url:'https://example.test/source',source:'Fixture'};
  const wrong=[{...item,published_at:'2026-03-01',relevance_score:99},{...item,title:'Unrelated scientific sources 2027',relevance_score:100}];
  try{
   for(const method of ['GET','POST'])for(const scenario of ['match','unrelated','empty','503','invalid','offline','corpus']){
    const calls=[];
    globalThis.fetch=async url=>{
     calls.push(String(url));
     if(scenario==='offline')throw Error('offline');
     if(scenario==='503')return new Response(null,{status:503});
     if(scenario==='invalid')return Response.json({});
     return Response.json({items:scenario==='match'?[...wrong,item]:scenario==='empty'?[]:wrong});
    };
    const env={WPA_LIVE_API_ROOT:'https://fixture.test',WPA_PROMPT_ROUTING_MODE:'enhance',AI_SEARCH_NAME:'fixture',
     AI:{autorag:()=>({search:async()=>({data:[]})}),run:async()=>{calls.push('model');throw Error('blocked');}}};
    const input={message:scenario==='corpus'?(lang==='mk'?'Напиши научен труд за '+mk:'Write a research paper on '+en):message,lang};
    const url=new URL('https://local.test/ask'),options={method,headers:{'Content-Type':'application/json'}};
    if(method==='GET')url.search=new URLSearchParams(input);else options.body=JSON.stringify(input);
    const res=await staging.fetch(new Request(url,options),env,{});
    const data=await res.json();
    assert.equal(res.status,200);
    assert.equal(data.answerLang,lang);
    assert.deepEqual(calls,scenario==='corpus'?[]:['https://fixture.test/api/v1/live?limit=120']);
    if(scenario==='corpus'){assert.equal(data.hasContext,false);continue;}
    assert.equal(data.requestedLang,lang);
    assert.equal(data.human_review_required,true);
    assert.equal(data.mode,['503','invalid','offline'].includes(scenario)?'journal_live_unavailable':'journal_live_strict_search');
    assert.equal(data.hasContext,scenario==='match');
    assert.deepEqual(data.results,scenario==='match'?[item]:[]);
    if(scenario==='match')assert.ok(data.answer.includes(item.original_url));
    else assert.deepEqual(data.sources,[]);
   }
  }finally{globalThis.fetch=original;}
 });
}

test('R03 decline live search before downstream fallback',async()=>{
 const original=globalThis.fetch,calls=[];
 globalThis.fetch=async()=>{calls.push('network');throw Error('blocked');};
 try{
  for(const [lang,message] of [['mk','Не пребарувај најнови извори за дипломатија'],['en','Do not search for the latest sources on security']]){
   const url=new URL('https://local.test/ask');
   url.search=new URLSearchParams({message,lang});
   const data=await (await staging.fetch(new Request(url),{},{})).json();
   assert.equal(data.mode,'insufficient_evidence');
   assert.equal(data.answerLang,lang);
   assert.equal(data.human_review_required,true);
   assert.deepEqual(calls,[]);
  }
 }finally{globalThis.fetch=original;}
});
