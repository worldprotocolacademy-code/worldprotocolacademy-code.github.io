import test from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import {createHash} from 'node:crypto';
import {channelMatrix} from './engine.mjs';
import {buildNewsHandoff,outputNames,skopjeDay} from './news-handoff.mjs';
const read=p=>JSON.parse(fs.readFileSync(new URL('../../'+p,import.meta.url),'utf8'));
const policy=read('data/social/network-policy.json'),matrix=channelMatrix(read('data/social/platform-registry.json'),read('data/wpa-social-network.json'),read('data/wpa-social-distribution-queue.json'),policy);
const now=new Date('2026-11-30T08:00:00Z'),day=skopjeDay(now);
const sha=b=>createHash('sha256').update(b).digest('hex'), opts={matrix,policy,truthPolicy:read('data/wpa-bounded-algorithmic-learning.json'),now,hash:async b=>sha(b)};
const fact='Во соопштението се наведува дека дипломатската средба е одржана за разгледување на вештачката интелигенција.',analysis='Од аспект на дипломатијата, институционалната одговорност треба јасно да се разграничи од технолошката способност.';
const original='https://example.org/statement';
function fixture(){
 const boundaries={human_gate_required:true,automatic_external_publication:false,source_facts_and_wpa_analysis_separated:true,canonical_presenter_faces_locked:true,macedonian_editorial_review_required_before_on_air:true};
 const pack={schema:'wpa-news-daily-production-pack/1.0',programme_id:'WPA-NEWS-DAILY-v1',product_date:day,generated_at:'2026-11-30T06:45:00Z',boundaries,word_count:24,runtime_estimate_minutes:0.2,presenters:{female:{public_alias:'Дипломатка'},male:{public_alias:'Дипломат'}},canonical_input:{system:'WPA Journal Live',original_sources_authoritative:true},source_items:[{original_url:original,source:'Fixture source',domain:'diplomacy'}],script_lines:[{kind:'source_report',text:fact,source:'Fixture source',source_url:original,domain:'diplomacy'},{kind:'wpa_analysis',text:analysis,source:'Fixture source',source_url:original,domain:'diplomacy'}],shorts:[{id:'SHORT-01',script:fact+' '+analysis,source_url:original}],editorial_review:{schema:'wpa-news-editorial-input/1.0',product_date:day,source_verification:'REVIEWER_ATTESTED_NOT_MACHINE_VERIFIED',human_gate:'PENDING',draft_sha256:'a'.repeat(64),items:[{source_url:original,disposition:'KEEP',evidence_url:original,source_type:'official_statement',evidence_note:'Synthetic fixture; not real source verification.',checked_at:'2026-11-30T07:00:00Z',facts_sha256:sha(fact),analysis_sha256:sha(analysis)}]}};
 const status={schema:'wpa-news-web-production-status/1.0',product_date:day,generated_at:pack.generated_at,programme_id:pack.programme_id,word_count:24,runtime_estimate_minutes:0.2,source_count:1,release_state:'PENDING_HUMAN_GATE',boundaries};
 const report={status:'PREFLIGHT_PASS',issues:[],warnings:[],product_date:day,source_verification:'NOT_PROVEN_BY_PREFLIGHT',human_gate:'PENDING',external_release:false};
 return {pack,status,report};
}
function encode({pack,status,report}){
 const files=new Map(outputNames.map(n=>[n,Buffer.from(n==='latest.json'?JSON.stringify(pack):n==='shorts.json'?JSON.stringify(pack.shorts):n==='captions.vtt'?'WEBVTT\n\n':n+' fixture')]));
 status.integrity={algorithm:'sha256',files:Object.fromEntries([...files].map(([n,b])=>[n,sha(b)]))};
 report.draft_sha256=status.integrity.files['latest.json'];
 files.set('status.json',Buffer.from(JSON.stringify(status)));files.set('editorial-report.json',Buffer.from(JSON.stringify(report)));
 return files;
}
test('exact hash-bound candidate produces ten registered channel drafts, not publication',async()=>{
 const result=await buildNewsHandoff(encode(fixture()),opts);
 assert.equal(result.channel_drafts.length,10);assert.equal(result.state,'HUMAN_REVIEW_PENDING');assert.equal(result.automatic_publication,false);assert.equal(result.automatic_messaging,false);
 assert.equal(result.stories[0].facts_mk,fact);assert.equal(result.stories[0].wpa_analysis_mk,analysis);assert(result.stories[0].topic_candidates.includes('artificial_intelligence'));
 const expectedText=['ФАКТИ — Fixture source',fact,'WPA АНАЛИЗА',analysis,'Оригинален извор: '+original,'Извор за проверка: '+original].join('\n');
 assert.equal(result.channel_drafts[0].channel,'linkedin');
 for(const draft of result.channel_drafts){assert.equal(draft.text_blocks.length,1);assert.equal(draft.text_blocks[0].text,expectedText);}
 assert(result.channel_drafts.some(x=>x.channel==='signal'&&x.format==='MANUAL_GROUP'));assert(result.unregistered_channels.some(x=>x.id==='rumble'));
});
test('stable daily delivery keys, distinct revision hashes, no durable delivery claim',async()=>{const a=await buildNewsHandoff(encode(fixture()),opts);const f=fixture();f.pack.title='Revised title';const b=await buildNewsHandoff(encode(f),opts);assert.deepEqual(a.channel_drafts.map(d=>d.delivery_key),b.channel_drafts.map(d=>d.delivery_key));assert.notEqual(a.manifest_sha256,b.manifest_sha256);});
test('reject missing, extra or corrupted files and mismatched report hash',async()=>{
 for(const name of outputNames){const f=encode(fixture());f.set(name,Buffer.from('corrupt'));await assert.rejects(buildNewsHandoff(f,opts),/HOLD/);}
 const missing=encode(fixture());missing.delete('transcript.md');await assert.rejects(buildNewsHandoff(missing,opts),/nine/);
 const extra=encode(fixture());extra.set('extra',Buffer.from('x'));await assert.rejects(buildNewsHandoff(extra,opts),/nine/);
 const f=encode(fixture());const r=JSON.parse(f.get('editorial-report.json'));r.draft_sha256='b'.repeat(64);f.set('editorial-report.json',Buffer.from(JSON.stringify(r)));await assert.rejects(buildNewsHandoff(f,opts),/preflight/);
});
test('reject stale day, future generation, review HOLD and REVISE',async()=>{
 await assert.rejects(buildNewsHandoff(encode(fixture()),{...opts,now:new Date('2026-12-01T00:00:00Z')}),/current/);
 for(const s of ['HOLD','REVISE']){const f=fixture();f.report.status=s;await assert.rejects(buildNewsHandoff(encode(f),opts),/preflight/);}
 const f=fixture();f.pack.generated_at=f.status.generated_at='2026-11-30T09:00:00Z';await assert.rejects(buildNewsHandoff(encode(f),opts),/current/);
});
test('reject altered fact, analysis, source, consent boundary and unverified disposition',async()=>{
 for(const mutate of [
  f=>f.pack.script_lines[0].text+=' altered',
  f=>f.pack.script_lines[1].text+=' altered',
  f=>f.pack.script_lines[0].source='Wrong source',
  f=>f.pack.boundaries.automatic_external_publication=true,
  f=>f.report.human_gate='APPROVED',
  f=>f.pack.editorial_review.items[0].disposition='DROP',
  f=>f.pack.editorial_review.items[0].evidence_url='javascript:alert(1)',
  f=>f.status.release_state='PUBLISHED',
  f=>f.pack.presenters.female.public_alias='Other'
 ]){const f=fixture();mutate(f);await assert.rejects(buildNewsHandoff(encode(f),opts),/HOLD/);}
});
test('Skopje date handles winter and summer offsets',()=>{assert.equal(skopjeDay(new Date('2026-11-30T23:30:00Z')),'2026-12-01');assert.equal(skopjeDay(new Date('2026-07-01T22:30:00Z')),'2026-07-02');});

test('NEWS handoff validates P0 policy and never invents a Truth & Trust score',async()=>{const result=await buildNewsHandoff(encode(fixture()),opts);assert.equal(result.truth_trust.status,'UNASSESSED');assert.equal(result.truth_trust.score,null);assert.equal(result.truth_trust.release_authorised,false);await assert.rejects(buildNewsHandoff(encode(fixture()),{...opts,truthPolicy:null}),/HOLD/);});
