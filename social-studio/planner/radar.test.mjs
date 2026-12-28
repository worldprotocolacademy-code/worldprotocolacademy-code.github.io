import test from 'node:test';
import a from 'node:assert/strict';
import {readRadar,validPublic} from './radar.mjs';
const now=Date.parse('2026-12-22T18:00Z'), v={title:'fixture',channel:'youtube',format:'long',url:'https://www.youtube.com/watch?v=Abc123_0-De',published:'2026-12-20T19:00+01:00',checked:'2026-12-22T18:00Z',proof:'operator',confirmed:true,source:'Studio',creatorCountry:'yes',ypp:'yes',studio:'yes',subs:600,hypeEvidence:'checked'};
test('no timeline without public proof',()=>a.deepEqual(readRadar({...v,confirmed:false},now).checks,[]));
test('reject impostor and restrict Shorts',()=>{a.equal(validPublic('https://youtube.com.evil/watch?v=Abc123_0-De','youtube','long'),false);a.equal(validPublic('https://youtube.com/shorts/Abc123_0-De','youtube','short'),true);});
test('24/72/168 hours anchored to actual publication',()=>a.deepEqual(readRadar(v,now).checks.map(x=>x.hour),[24,72,168]));
test('Hype needs evidence, eligibility and active window',()=>{a.equal(readRadar(v,now).hype,'OPERATOR_ELIGIBLE');a.equal(readRadar({...v,hypeEvidence:''},now).hype,'HOLD');a.equal(readRadar({...v,subs:1},now).hype,'NOT_ELIGIBLE');a.equal(readRadar(v,Date.parse('2026-12-27T18:00Z')).hype,'EXPIRED');});
test('critical correction and demo block promotion',()=>{a.equal(readRadar({...v,correction:true},now).status,'CORRECTION');a.equal(readRadar({...v,demo:true},now).hype,'HOLD');});
test('future, missing and stale evidence',()=>{a.equal(readRadar({...v,source:''},now).status,'NEEDS_SOURCE');a.equal(readRadar({...v,checked:'2026-12-29T18:00Z'},now).status,'NEEDS_SOURCE');a.equal(readRadar(v,now+49*3600000).status,'STALE');});
test('unknown and small samples require waiting',()=>a.equal(readRadar(v,now).status,'LOW_SAMPLE'));
test('baseline and constructive recommendation are independent',()=>{const p={...v,impressions:400,views:75,ctr:3,baseCtr:5,hold:71,baseHold:60};a.equal(readRadar(p,now).status,'BASELINE');const r=readRadar({...p,comparable:true},now);a.equal(r.status,'PACKAGING');a.ok(r.positive);a.equal(r.authority,'HUMAN_GATE_ONLY');});
test('another app never inherits YouTube Hype or metrics',()=>{const r=readRadar({...v,channel:'instagram',url:'https://www.instagram.com/p/ABCD/'},now);a.equal(r.hype,'NOT_APPLICABLE');a.equal(r.status,'MANUAL');});

test('Threads accepts explicit post only, never YouTube Hype',()=>{const post='https://www.threads.com/@wpa/post/ABCD';a.equal(validPublic(post,'threads','short'),true);a.equal(validPublic('https://threads.com.evil/@wpa/post/ABCD','threads','short'),false);a.equal(validPublic('https://threads.com/@wpa','threads','short'),false);const r=readRadar({...v,channel:'threads',url:post},now);a.equal(r.hype,'NOT_APPLICABLE');a.equal(r.status,'MANUAL');});
