import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {MEDIA_ROUTES,mediaIntent,mediaCoordinationPlan,tryHandleMediaCoordination} from './wpa-media-coordination.mjs';
import {buildOrchestrationPlan} from './wpa-central-orchestrator.mjs';
import {__test} from './wpa-protocol-bot-v35.2-connected-vessels.mjs';
const read=p=>JSON.parse(fs.readFileSync(new URL('../../'+p,import.meta.url),'utf8'));
test('media intents in MK and EN route to all six bounded vessels',()=>{
 for(const msg of ['WPA NEWS','поврзи ги социјалните мрежи','месинџерите','LinkedIn','Global Media Network']){
  assert(mediaIntent(msg));
  const p=buildOrchestrationPlan(msg);
  for(const r of MEDIA_ROUTES){assert(p.connected_outputs.some(o=>o.id===r.id&&o.path===r.url),r.id);assert(__test.routeMessage(msg).some(x=>x.id===r.id),r.id);}
  assert.equal(p.governance.no_automatic_publication,true);assert.equal(p.release_status,'blocked_pending_mandatory_gates');
 }
 assert.equal(mediaIntent('protocol seating order'),false);assert.equal(mediaIntent('signals intelligence'),false);
});
test('plan is non-authorising and canonical registry is consistent',()=>{
 const plan=mediaCoordinationPlan(),v=read('data/wpa-connected-vessels-system.json'),r=read('data/wpa-module-registry.json');
 assert.equal(plan.execution_mode,'READ_ONLY_PLANNING');assert.equal(plan.automatic_publication,false);assert.equal(plan.automatic_messaging,false);assert.equal(plan.creates_authority,false);assert.equal(plan.external_api_delivery,false);assert.equal(plan.human_gate,'PENDING');assert.equal(plan.handoff.workflow_runtime_verified,false);
 assert.equal(v.social_integration.media_coordination.network,MEDIA_ROUTES.find(x=>x.id==='global_media_network').url);
 assert.equal(r.central_orchestration.media_coordination.version,plan.version);
 for(const id of ['global_media_network','wpa_news','social_studio'])assert(r.modules.some(x=>x.id===id));
 assert(v.vessels.find(x=>x.id==='V07').systems.includes('LinkedIn'));
 for(const route of plan.routes){assert(route.url.startsWith('/'));assert(fs.existsSync(new URL('../../'+route.url.slice(1)+(route.url.endsWith('/')?'index.html':''),import.meta.url)),route.url);}
});
test('read-only handler rejects writes and does not intercept existing ask or health',async()=>{
 for(const method of ['POST','PUT','PATCH','DELETE'])assert.equal(tryHandleMediaCoordination(new Request('https://example.org/media-network/plan',{method})).status,405);
 for(const path of ['/ask','/health','/symbols','/media-network/other'])assert.equal(tryHandleMediaCoordination(new Request('https://example.org'+path)),null);
 const r=tryHandleMediaCoordination(new Request('https://example.org/media-network/plan?publish=true&token=ignored',{headers:{Origin:'https://worldprotocolacademy.mk'}}));
 assert.equal(r.status,200);assert.equal(r.headers.get('access-control-allow-origin'),'https://worldprotocolacademy.mk');
 assert.equal((await r.json()).automatic_publication,false);
 const wrong=tryHandleMediaCoordination(new Request('https://example.org/media-network/plan',{headers:{Origin:'https://evil.example'}}));
 assert.equal(wrong.headers.get('access-control-allow-origin'),null);
});
test('production and staging entrypoints preserve the prior route chain',()=>{
 const prod=fs.readFileSync(new URL('../../workers/virtual-sande-v35.1-production/src/index.mjs',import.meta.url),'utf8');
 const staging=fs.readFileSync(new URL('../../workers/virtual-sande-v35.1-staging/src/index.mjs',import.meta.url),'utf8');
 assert.equal(prod,staging);assert(!prod.includes('tryHandleMediaCoordination(request)'));assert(prod.includes('tryHandleSymbols(request, env)'));assert(prod.includes('return routed.fetch(request, env, ctx)'));
 const html=fs.readFileSync(new URL('../../virtual-sande-ai.html',import.meta.url),'utf8');
 assert(html.includes("data-panel='media-coordination'"));assert(html.includes('/scripts/virtual-sande-media-coordination.mjs'));
});
