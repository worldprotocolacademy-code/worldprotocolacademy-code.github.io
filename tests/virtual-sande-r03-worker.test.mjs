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
