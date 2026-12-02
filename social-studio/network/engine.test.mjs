import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {safeHttps,classify,channelMatrix,discoverInstitutions,newsReadiness,draftPackage} from './engine.mjs';
const read=p=>JSON.parse(fs.readFileSync(new URL('../../'+p,import.meta.url),'utf8'));
const policy=read('data/social/network-policy.json'), platforms=read('data/social/platform-registry.json'), bridge=read('data/wpa-social-network.json'), queue=read('data/wpa-social-distribution-queue.json');
const matrix=channelMatrix(platforms,bridge,queue,policy);
test('exactly six domains and AI matches in MK and EN',()=>{
 assert.equal(policy.topics.length,6);assert.equal(new Set(policy.topics.map(t=>t.id)).size,6);
 for(const s of ['Artificial intelligence','Вештачка интелигенција','AI governance'])assert.equal(classify(s,policy)[0].id,'artificial_intelligence');
 assert.equal(classify('unrelated content',policy).length,0);
});
test('all six distinct professional domains',()=>{for(const t of policy.topics)assert(classify(t.terms[0],policy).some(m=>m.id===t.id));});
test('unions actual registries and preserves LinkedIn priority, Signal and mismatches',()=>{
 const ids=new Set([...platforms.platforms.map(p=>p.id),...Object.keys(bridge.channels)]);
 assert.equal(matrix.length,ids.size);assert.equal(matrix[0].id,'linkedin');assert(matrix.some(c=>c.id==='signal'));
 assert(matrix.find(c=>c.id==='telegram').registry_difference);assert(matrix.find(c=>c.id==='linkedin').registry_difference);
 assert(matrix.every(c=>c.delivery!=='PUBLISHED'));assert(matrix.filter(c=>c.registered).every(c=>c.adapter==='NOT_CONNECTED'));
});
test('fails closed on governance changes',()=>{assert.throws(()=>channelMatrix({...platforms,mode:'live'},bridge,queue,policy));assert.throws(()=>channelMatrix(platforms,{...bridge,governance:{automatic_posting:true}},queue,policy));});
test('HTTPS only and no credentials',()=>{for(const s of ['javascript:alert(1)','http://a.example','https://a:b@a.example','not a URL'])assert.equal(safeHttps(s),null);assert.equal(safeHttps('https://example.org/'),'https://example.org/');});
test('institutional corpus remains candidate-only and contains topical results',()=>{
 const dataset=read('tools/data/institutions-master-rev7.json');assert.equal(dataset.institutions.length,250);
 const r=discoverInstitutions(dataset,policy,{topic:'diplomacy',limit:10});assert(r.total>0);assert(r.items.length<=10);assert(r.items.every(x=>x.status==='CANDIDATE_ONLY' && !('notes' in x) && !('email' in x)));
 assert.equal(discoverInstitutions(dataset,policy,{query:'impossible-search-string-zxy987'}).total,0);
});
test('internal records and duplicate IDs excluded; matching uses word boundaries',()=>{
 const d={institutions:[{id:'1',name:'AI governance institute',group:'R'},{id:'2',name:'AI governance institute',group:'D'},{id:'2',name:'AI governance institute',group:'D'},{id:'3',name:'protocolology',group:'D'}]};
 assert.equal(discoverInstitutions(d,policy).total,1);assert.equal(classify('protocolology',policy).length,0);
});
test('NEWS stale, invalid and current candidates all HOLD',()=>{
 assert.equal(newsReadiness({},'2026-11-30').state,'HOLD_INVALID');
 const s={schema:'wpa-news-web-production-status/1.0',product_date:'2026-11-12',release_state:'PUBLISHED'};
 assert.equal(newsReadiness(s,'2026-11-30').state,'HOLD_NOT_CURRENT');
 assert.equal(newsReadiness(s,'2026-11-12').state,'HOLD_EDITORIAL_AND_HUMAN_GATE');
});
const input={title:'Protocol and diplomacy',core:'Protocol research and responsible artificial intelligence.',source:'https://worldprotocolacademy.mk/institute/',language:'en',channels:['linkedin','signal','youtube','researchgate']};
test('draft retains exact core, source and language and flags all review',()=>{
 const p=draftPackage(input,matrix,policy);assert.equal(p.factual_core,input.core);assert.equal(p.language,'en');assert.equal(p.variants.length,4);
 const expectedText=[input.title,input.core,new URL(input.source).href].join('\n\n');
 for(const variant of p.variants){assert.equal(variant.draft_text,expectedText);assert.equal(variant.review_required,true);}
 assert(p.variants.some(v=>v.format_review.startsWith('OPT_IN_CHANNEL')));assert(p.variants.some(v=>v.format_review.startsWith('MEDIA_REVIEW')));
 assert.equal(p.state,'HUMAN_REVIEW_PENDING');assert.equal(p.automatic_publication,false);assert.equal(p.automatic_messaging,false);
});
test('draft refuses external canonical spoof, unknown targets, no relevance and empty core',()=>{
 for(const bad of [{source:'https://worldprotocolacademy.mk.evil.example/'},{source:'https://worldprotocolacademy.mk:8443/'},{channels:['unknown']},{channels:[]},{title:'unrelated',core:'other'},{core:''},{language:'not a language'}])assert.throws(()=>draftPackage({...input,...bad},matrix,policy));
});
test('unregistered channels stay account verification required',()=>{const p=draftPackage({...input,channels:['rumble']},matrix,policy);assert.equal(p.variants[0].delivery,'ACCOUNT_VERIFICATION_REQUIRED');});
