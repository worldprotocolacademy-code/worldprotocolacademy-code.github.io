import test from 'node:test';
import assert from 'node:assert/strict';
import { __test } from './wpa-protocol-bot-v35.1-multisystem-orchestrator.mjs';

test('routes institution IDs to dataset search',()=>assert.equal(__test.intent('Покажи ми го D001').type,'institutions'));
test('routes current diplomacy monitoring to Journal Live',()=>assert.equal(__test.intent('Кои се најновите дипломатски вести денес?').type,'live'));
test('routes WPAWS as governed handoff',()=>assert.deepEqual(__test.intent('Отвори WPAWS со 17 агенти'),{type:'tool',tool:'wpaws'}));
test('delegates ordinary knowledge questions',()=>assert.equal(__test.intent('Што е агреман?').type,'delegate'));
test('preserves prototype and Student Desk governance boundaries',()=>{
  assert.equal(__test.SYSTEMS.audio.status,'prototype_static_phase1');
  assert.equal(__test.SYSTEMS.student_desk.url,'/student-desk/');
  assert.equal(__test.SYSTEMS.student_desk.status,'governed_preview');
  assert.match(__test.SYSTEMS.student_desk.limit.join(' '),/Tier S practice bank is not a certification pool/i);
  assert.match(__test.SYSTEMS.student_desk.limit.join(' '),/no automatic enrolment, official grade or certificate issuance/i);
  assert.equal(__test.SYSTEMS.symbols.status,'verified_dataset_ui');
});

test('institution search is resolved through canonical status with REV7 fail-safe',()=>{
  assert.equal(__test.MASTER_STATUS_PATH,'/data/master-list-verification-status.json');
  assert.match(__test.MASTER_FALLBACK_PATH,/v1\.0-corrected-4f-rev7\/WPA_Global_Institutions_Master_v1\.0-CORRECTED-4F-REV7\.json$/);
  const status={canonical_sources:[
    '/MASTER-LIST-CANONICAL.md',
    '/data/global-institutions/v1.0-corrected-4f-rev7/WPA_Global_Institutions_Master_v1.0-CORRECTED-4F-REV7.json'
  ]};
  assert.equal(__test.canonicalSourcePathFromStatus(status),status.canonical_sources[1]);
  assert.equal(__test.canonicalSourcePathFromStatus({}),__test.MASTER_FALLBACK_PATH);
  assert.match(__test.SYSTEMS.institutions.can.join(' '),/current canonical master-list dataset/i);
  assert.doesNotMatch(__test.SYSTEMS.institutions.can.join(' '),/160 records/i);
});

import {isPlainAcademicDefinition,isDefinitionQuestion,isProceduralQuestion,detectSemanticMode} from './wpa-protocol-bot-v35-protocolometry-connector.mjs';

test('exact live security incident uses normal academic definition path',()=>{
 for(const q of [
  'Како го дефинираме поимот Безбедност?',
  'Што претставува безбедноста?',
  'Како се дефинира безбедноста?',
  'Дефинирај го поимот безбедност'.replace('Дефинирај го','Дефинирај'),
  'What is security?',
  'How do we define the concept of security?',
  'Define security.'
 ]){
  assert.equal(isPlainAcademicDefinition(q),true,q);
  assert.equal(isDefinitionQuestion(q),true,q);
  assert.equal(isProceduralQuestion(q),false,q);
  assert.equal(detectSemanticMode(q),'learn',q);
  assert.equal(__test.intent(q).type,'delegate',q);
 }
});
test('closed definitions for six core disciplines and ceremonial are academic, not operational',()=>{
 for(const term of ['протокол','дипломатија','односи со јавноста','комуникологија','вештачка интелигенција','безбедност','церемонијал','пресеанс']){
  const q='Како го дефинираме поимот '+term+'?';
  assert.equal(isPlainAcademicDefinition(q),true,q);
  assert.equal(isProceduralQuestion(q),false,q);
  assert.equal(detectSemanticMode(q),'learn',q);
 }
 for(const term of ['protocol','diplomacy','public relations','communicology','artificial intelligence','security','ceremonial','precedence']){
  const q='Define '+term;
  assert.equal(isPlainAcademicDefinition(q),true,q);
  assert.equal(isProceduralQuestion(q),false,q);
 }
});
test('preserve original procedural route for operational and mixed security questions',()=>{
 for(const q of [
  'Како се организира безбедноста на официјален пречек?',
  'Како го дефинираме поимот безбедност и кои се чекорите за обезбедување?',
  'Што е безбедност на аеродром и каков е редоследот на возилата?',
  'Што е безбедност? Наведи конкретни мерки за заштита.',
  'What is security and how should a reception be organised?',
  'Define security; provide the motorcade sequence.',
  'What is the security level for a state visit?',
  'Кој седи каде во делегацијата?',
  'Кој е редоследот на церемонијата?'
 ]){
  assert.equal(isPlainAcademicDefinition(q),false,q);
  assert.equal(isProceduralQuestion(q),true,q);
 }
});

import safeEntrypoint from './wpa-protocol-bot-v35.1-safe-entrypoint.mjs';
test('WPA-AV-002: canonical /ask abstains before dataset routing for MK and EN audiovisual requests',async()=>{
 for(const [message,lang,pattern] of [
  ['Анализирај го видеото и дај ми ги главните поенти од истото, однапред многу ти благодарам, Со почит Петар','mk',/Видеото\/аудиозаписот не е анализиран/],
  ['Analyse this video','en',/Video\/audio not analysed/]
 ]){
  const r=await safeEntrypoint.fetch(new Request('https://example.test/ask',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({message,lang})}),{});
  assert.equal(r.status,200);const d=await r.json();assert.equal(d.mode,'unsupported_media');assert.equal(d.hasContext,false);assert.deepEqual(d.sources,[]);assert.match(d.answer,pattern);
 }
});

import staging from '../../workers/virtual-sande-v35.1-staging/src/index.mjs';
import production from '../../workers/virtual-sande-v35.1-production/src/index.mjs';

test('WPA-AV-002: both Worker entrypoints abstain before symbol lookup or strategic refinement', async () => {
  const calls = [];
  const env = {
    WPA_PROMPT_ROUTING_MODE: 'enhance',
    AI: {
      run: async () => { calls.push('model'); return { response: 'unexpected refinement' }; },
      autorag: () => { calls.push('corpus'); throw Error('unexpected corpus search'); },
    },
  };
  const originalFetch = globalThis.fetch;
  globalThis.fetch = async () => { calls.push('network'); throw Error('unexpected fetch'); };
  try {
    for (const worker of [staging, production]) {
      for (const [message, lang] of [
        ['Анализирај го видеото и дај ми ги главните поенти од истото, однапред многу ти благодарам, Со почит Петар', 'mk'],
        ['Analyse the video and describe the flag of France', 'en'],
        ['Analyse this video and prepare a comprehensive audit for WPA', 'en'],
        ['SP08: Transcribe this audio recording', 'en'],
      ]) {
        for (const method of ['GET', 'POST']) {
          const url = new URL('https://example.test/ask');
          const options = { method, headers: { 'Content-Type': 'application/json' } };
          if (method === 'GET') url.search = new URLSearchParams({ message, lang });
          else options.body = JSON.stringify({ message, lang });
          const response = await worker.fetch(new Request(url, options), env, {});
          const data = await response.json();
          assert.deepEqual(calls, [], message);
          assert.equal(response.status, 200);
          assert.equal(data.mode, 'unsupported_media');
          assert.equal(data.hasContext, false);
          assert.equal(data.human_review_required, true);
          assert.deepEqual(data.sources, []);
          assert.match(data.answer, lang === 'mk' ? /^Видеото\/аудиозаписот не е анализиран/ : /^Video\/audio not analysed/);
        }
      }
    }
  } finally {
    globalThis.fetch = originalFetch;
  }
});
