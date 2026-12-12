import test from 'node:test';
import assert from 'node:assert/strict';
// Exercise the actual checked-in public transport, without mounting the UI or
// making network requests. The probe exists only in this test VM.
async function loadPublicTransport(fetcher,lang='mk'){
 const {readFile}=await import('node:fs/promises');
 const {runInNewContext}=await import('node:vm');
 const source=await readFile(new URL('../scripts/virtual-sande-public-widget.js',import.meta.url),'utf8');
 const anchor="  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', mount, { once: true });";
 assert.ok(source.includes(anchor),'public transport probe anchor');
 const timers=new Map();let seq=0;
 const window={location:{pathname:'/'},setTimeout:(fn,ms)=>{const id=++seq;timers.set(id,{fn,ms});return id;},clearTimeout:id=>timers.delete(id)};
 const sandbox={window,document:{readyState:'loading',documentElement:{lang},querySelector:()=>null,addEventListener(){}},AbortController,DOMException,fetch:fetcher};
 runInNewContext(source.replace(anchor,'  globalThis.__transportProbe = {callEndpoint,requestAnswer,setFileCount:n=>{localPreview={getCount:()=>n};}};\n'+anchor),sandbox);
 return {...sandbox.__transportProbe,timers};
}
test('public transport retains the bounded 30-second deadline and cleans up after success',async()=>{
 let requestSignal;let deadlineSeen=false;
 const transport=await loadPublicTransport(async(_url,opts)=>{
  requestSignal=opts.signal;
  deadlineSeen=[...transport.timers.values()].some(t=>t.ms===30000);
  return {ok:true,json:async()=>({answer:'ok'})};
 });
 const response=await transport.callEndpoint('https://example.invalid/ask',{message:'test'},new AbortController().signal);
 assert.equal(response.answer,'ok');
 assert.equal(deadlineSeen,true);
 assert.equal(requestSignal.aborted,false);
 assert.equal([...transport.timers.values()].some(t=>t.ms===30000),false);
});
for(const mode of ['deadline','user-abort']){
 test('public transport '+mode+' cancels a pending JSON body and clears its timer',async()=>{
  const user=new AbortController();let bodyStarted;
  const ready=new Promise(resolve=>{bodyStarted=resolve;});
  const transport=await loadPublicTransport(async(_url,opts)=>({
   ok:true,json:()=>new Promise((_resolve,reject)=>{
    opts.signal.addEventListener('abort',()=>reject(new Error('aborted')),{once:true});
    bodyStarted();
   })
  }));
  const request=transport.callEndpoint('https://example.invalid/ask',{message:'test'},user.signal);
  const rejection=assert.rejects(request,/aborted/);
  await ready;
  const timer=[...transport.timers.values()].find(t=>t.ms===30000);
  assert.ok(timer,'deadline must remain active while JSON is pending');
  if(mode==='deadline')timer.fn();else user.abort();
  await rejection;
  assert.equal([...transport.timers.values()].some(t=>t.ms===30000),false);
 });
}



test('actual reported Macedonian wording and common variants use labelled local fallback only after remote failure',async()=>{
 const questions=['Што претставуваат Односите со јавноста?','Што се односите со јавноста?','Што се односи со јавност?','Што подразбираме под односи со јавност?'];
 for(const question of questions){
  let calls=0;
  const transport=await loadPublicTransport(async()=>{calls++;throw Error('fixture network unavailable');});
  const result=await transport.requestAnswer(question,new AbortController().signal);
  assert.equal(calls,1);
  assert.equal(result.local,true);
  assert.match(result.answer,/Локален референтен одговор/);
  assert.match(result.answer,/Односите со јавност се планска/);
 }
 const english=await loadPublicTransport(async()=>{throw Error('fixture unavailable');},'en');
 const r=await english.requestAnswer('What is public relations?',new AbortController().signal);
 assert.equal(r.local,true);assert.match(r.answer,/No live AI or corpus verification/);
});
test('reported question recovers after real deadline fixture, not on explicit cancellation',async()=>{
 const user=new AbortController();
 let begin;
 const started=new Promise(resolve=>{begin=resolve;});
 const transport=await loadPublicTransport(async(_url,opts)=>new Promise((_resolve,reject)=>{
  opts.signal.addEventListener('abort',()=>reject(new DOMException('Aborted','AbortError')),{once:true});
  begin();
 }));
 const pending=transport.requestAnswer('Што претставуваат Односите со јавноста?',user.signal);
 await started;
 const deadline=[...transport.timers.values()].find(x=>x.ms===30000);
 assert.ok(deadline);
 deadline.fn();
 assert.equal((await pending).local,true);
 assert.equal(user.signal.aborted,false);
 const stopped=new AbortController();stopped.abort();
 await assert.rejects(transport.requestAnswer('Што претставуваат Односите со јавноста?',stopped.signal),/Aborted/);
});
test('remote success takes precedence and non-definition PR requests are not replaced by a static definition',async()=>{
 const ok=await loadPublicTransport(async()=>({ok:true,json:async()=>({answer:'Remote verified-source response fixture'})}));
 const r=await ok.requestAnswer('Што претставуваат Односите со јавноста?',new AbortController().signal);
 assert.equal(r.local,false);assert.equal(r.answer,'Remote verified-source response fixture');
 const bad=await loadPublicTransport(async()=>{throw Error('fixture unavailable');});
 for(const q of ['Анализирај конкретен случај на односи со јавност','Напиши план за односи со јавноста','A completely unrelated question']){
  await assert.rejects(bad.requestAnswer(q,new AbortController().signal),/fixture unavailable/);
 }
});

test('strategically reformatted no-context responses cannot be promoted to live verified answers',async()=>{
 const answer='Цел: Да се објасни концептот на Односите со јавноста. Факти: Односите со јавноста се комуникациска функција.';
 for(const data of [
  {ok:true,mode:'author',servedBy:'llm-no-context',answer},
  {ok:true,mode:'author',servedBy:'timeout-no-context',answer},
  {ok:true,mode:'author',hasContext:false,answer},
  {ok:false,answer}
 ]){
  const t=await loadPublicTransport(async()=>({ok:true,json:async()=>data}));
  const r=await t.requestAnswer('Што претставуваат Односите со јавноста?',new AbortController().signal);
  assert.equal(r.local,true);assert.match(r.answer,/Локален референтен одговор/);
  assert.doesNotMatch(r.answer,/Цел: Да се објасни/);
 }
 const greeting=await loadPublicTransport(async()=>({ok:true,json:async()=>({ok:true,mode:'greeting',hasContext:false,answer:'Здраво!'})}));
 assert.equal((await greeting.requestAnswer('Здраво',new AbortController().signal)).local,false);
});

// WPA-VISION-001: exact reported request and bounded public attachment policy.
test('WPA-VISION-001: public attachment analysis never calls text corpus',async()=>{
 let calls=0;
 const t=await loadPublicTransport(async()=>{calls++;return {ok:true,json:async()=>({answer:'Unrelated Paraguay flag question'})};});
 for(const count of [0,1]){
  t.setFileCount(count);
  const r=await t.requestAnswer('Анализирај ја сликата и дај ми сеопфатен одговор, однапред многу ти благодарам, твојот пријател Сашо',new AbortController().signal);
  assert.equal(r.attachmentBlocked,true);assert.match(r.answer,/Прилогот не е анализиран/);assert.doesNotMatch(r.answer,/Paraguay/);
 }
 for(const q of ['Што пишува на плакатот?','Прочитај го документот','Само текст: Анализирај ја сликата','Што е протокол?']){
  const r=await t.requestAnswer(q,new AbortController().signal);assert.equal(r.attachmentBlocked,true);
 }
 assert.equal(calls,0);
 const e=await loadPublicTransport(async()=>{throw Error('must not call');},'en');
 assert.match((await e.requestAnswer('Analyse this attached image',new AbortController().signal)).answer,/Attachment not analysed/);
});
test('explicit text-only scope permits unrelated general questions with staged files',async()=>{
 let payload;
 const t=await loadPublicTransport(async(_url,options)=>{payload=JSON.parse(options.body);return {ok:true,json:async()=>({answer:'General definition'})};});
 t.setFileCount(1);
 const r=await t.requestAnswer('Само текст: Што е протокол?',new AbortController().signal);
 assert.match(r.answer,/Само текстуален одговор/);assert.equal(payload.question,'Што е протокол?');assert.equal('files' in payload,false);
 t.setFileCount(0);
 assert.equal((await t.requestAnswer('Што е протокол?',new AbortController().signal)).answer,'General definition');
});

test('WPA-AV-002: exact MK video request and EN audiovisual variants never reach text retrieval',async()=>{
 const {unsupportedMediaIntent}=await import('../tools/virtual-sande/wpa-media-scope-r01.mjs');
 let calls=0;
 const t=await loadPublicTransport(async()=>{calls++;return {ok:true,json:async()=>({answer:'Ordinary academic definition'})};});
 const blocked=['Анализирај го видеото и дај ми ги главните поенти од истото, однапред многу ти благодарам, Со почит Петар','Кои се главните поенти од видеото?','Што се слуша во аудиозаписот?','Само текст: Анализирај го видеото','Analyse the video and give me its main points','Transcribe this audio recording','What happens in the attached clip?'];
 for(const q of blocked){
  assert.equal(unsupportedMediaIntent(q),true,q);
  const result=await t.requestAnswer(q,new AbortController().signal);
  assert.equal(result.attachmentBlocked,true,q);assert.match(result.answer,/Видеото\/аудиозаписот не е анализиран/);
 }
 assert.equal(calls,0);
 for(const q of ['Што е аудиовизуелна комуникација?','Explain video editing','Анализирај го кадарот од видеото','Analyse this frame from the video','Summarise the transcript of the video']){
  assert.equal(unsupportedMediaIntent(q),false,q);
 }
 const e=await loadPublicTransport(async()=>{throw Error('must not call');},'en');
 assert.match((await e.requestAnswer('Analyse this video',new AbortController().signal)).answer,/Video\/audio not analysed/);
 assert.equal((await t.requestAnswer('Што е аудиовизуелна комуникација?',new AbortController().signal)).answer,'Ordinary academic definition');assert.equal(calls,1);
});
