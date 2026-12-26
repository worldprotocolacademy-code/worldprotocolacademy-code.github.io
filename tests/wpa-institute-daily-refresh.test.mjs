import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
import vm from 'node:vm';
import {test} from 'node:test';

const app=readFileSync(new URL('../institute/daily/app.js',import.meta.url),'utf8');
const identity=readFileSync(new URL('../scripts/wpa-intake-identity.js',import.meta.url),'utf8');
const clock = new Date('2026-12-21T22:50:00Z');
const ago = h => new Date(+clock-h*3600000).toISOString();
const sample = (packetDate=ago(1)) => ({
 generated_at:packetDate, items:[
  ['Alpha','https://a.example/story','protocol'],
  ['Beta','https://b.example/world','diplomacy'],
  ['Gamma','https://b.example/cyber','security']
 ].map(([title,original_url,primary_category])=>({title,original_url,primary_category,source:original_url,
  published_at:ago(2),relevance_score:90,source_confidence:90}))
});
const tick=()=>new Promise(resolve=>setImmediate(resolve));

function harness(f, now=clock){
 const nodes=new Map();const timers=new Map();let refresh;
 const doc={getElementById(id){
  if(!nodes.has(id))nodes.set(id,{id,hidden:false,disabled:false,textContent:'',innerHTML:'',onclick:null,
    addEventListener(event,fn){assert.equal(event,'click');refresh=fn;}});
  return nodes.get(id);
 }};
 class TestDate extends Date{constructor(...args){super(...(args.length?args:[+now]))}}
 let seq=0;
 const sandbox=vm.createContext({setInterval(){return 1},document:doc,URL,AbortController,Date:TestDate,Intl,fetch:f,
   setTimeout(fn){timers.set(++seq,fn);return seq},clearTimeout(id){timers.delete(id)}});
 sandbox.window=sandbox;
 vm.runInContext(identity,sandbox);
 vm.runInContext(app,sandbox);
 return {window:sandbox,get:doc.getElementById,refresh:()=>refresh(), expire:()=>{assert.equal(timers.size,1);timers.values().next().value();},timers};
}
const ok = packet => ({ok:true,json:async()=>packet});

test('fresh three-source packet renders and exposes only pending editorial draft',async()=>{
 const h=harness(async()=>ok(sample()));await tick();
 assert.equal(h.window.WPA_INSTITUTE_DAILY_PRODUCT.items.length,3);
 assert.equal(h.window.WPA_INSTITUTE_DAILY_PRODUCT.human_gate.state,'PENDING');
 assert.match(h.get('status').textContent,/ЧЕКА УРЕДНИЧКО/);
 assert.equal(h.get('downloadJson').disabled,false);
 assert.equal(h.timers.size,0);
});
test('stale packet clears current content and export actions',async()=>{
 let current=sample();const h=harness(async()=>ok(current)); await tick();
 assert.equal(typeof h.get('downloadJson').onclick,'function');
 current=sample(ago(9)); await h.refresh();
 assert.equal(h.window.WPA_INSTITUTE_DAILY_PRODUCT,undefined);
 assert.equal(h.get('downloadJson').disabled,true);
 assert.equal(h.get('downloadJson').onclick,null);
 assert.match(h.get('error').textContent,/стар/);
});
test('stalled response times out, never overlaps, and recovers on manual refresh',async()=>{
 let n=0,signal;let oldReply;const h=harness(async(_url,o)=>{
   n++;signal=o.signal;
   if(n===1)return new Promise(resolve=>{oldReply=resolve});
   return ok(sample());
 });
 await h.refresh();assert.equal(n,1);
 h.expire();await tick();assert.equal(signal.aborted,true);
 assert.equal(h.get('refresh').disabled,false);
 assert.equal(h.get('downloadMd').disabled,true);
 assert.match(h.get('error').textContent,/не одговори навреме/);
 await h.refresh();assert.equal(n,2);
 oldReply(ok(sample(ago(30))));await tick();
 assert.ok(h.window.WPA_INSTITUTE_DAILY_PRODUCT);
 assert.equal(h.timers.size,0);
});
test('bad HTTP status and unreadable upstream JSON fail without a draft',async()=>{
 const h=harness(async()=>({ok:false,status:503}));await tick();
 assert.match(h.get('error').textContent,/HTTP 503/);assert.equal(h.get('downloadJson').disabled,true);
 const k=harness(async()=>({ok:true,json:async()=>{throw Error('bad JSON')}}));await tick();
 assert.match(k.get('error').textContent,/не врати читлив/);
});
if(process.env.WPA_DAILY_PACKET)test('captured public bridge packet passes real selection logic (no live publish)',async()=>{
 const raw=JSON.parse(readFileSync(process.env.WPA_DAILY_PACKET,'utf8'));
 const now=new Date(+new Date(raw.generated_at)+60_000);
 const h=harness(async()=>ok(raw),now);await tick();
 const p=h.window.WPA_INSTITUTE_DAILY_PRODUCT;
 assert.ok(p,h.get('error').textContent);
 assert.equal(p.human_gate.state,'PENDING');
 console.log(JSON.stringify({input:raw.items.length,selected:p.items.length,domains:p.automation.domains_represented,sources:p.automation.unique_sources,status:p.status,packet:raw.generated_at}));
});
