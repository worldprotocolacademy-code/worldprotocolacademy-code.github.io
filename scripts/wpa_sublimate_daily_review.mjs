// No network, providers, or publishing. Run the exact extracted #863 engine.
import {readFileSync} from 'node:fs';
import {createHash} from 'node:crypto';
import {prepareLiveRecords,validateLiveEnvelope} from '../workers/wpa-sublimate-engine-v0.3.0/extracted/wpa-sublimate-engine/src/intake.js';
import {enrichAndScore,SCORING_VERSION} from '../workers/wpa-sublimate-engine-v0.3.0/extracted/wpa-sublimate-engine/src/scoring.js';
import {buildSnapshot} from '../workers/wpa-sublimate-engine-v0.3.0/extracted/wpa-sublimate-engine/src/snapshot.js';
import {generateMarkdown} from '../workers/wpa-sublimate-engine-v0.3.0/extracted/wpa-sublimate-engine/src/output.js';
import {TEMPLATE_VERSION} from '../workers/wpa-sublimate-engine-v0.3.0/extracted/wpa-sublimate-engine/src/templates.js';
const sha=x=>createHash('sha256').update(x).digest('hex');
const domains={protocol:'protocol',diplomacy:'diplomacy',public_relations:'pr',security:'security',communicology:'communication',artificial_intelligence:'artificial_intelligence'};
const input=JSON.parse(readFileSync(0,'utf8'));
const {items,generated_at,as_of,input_sha256,fixture}=input;
if(!Array.isArray(items)||items.length>10||typeof fixture!=='boolean'||!/^[a-f0-9]{64}$/.test(input_sha256)||!Number.isFinite(Date.parse(as_of))||Date.parse(generated_at)>Date.parse(as_of))throw Error('Invalid bounded review intake');
validateLiveEnvelope({items,generated_at},Date.parse(as_of));
const {records,intake}=prepareLiveRecords(items,as_of);
const snapshot={...await buildSnapshot(items,generated_at,as_of),type:'selected_daily_brief_review_subset',completeness:'selected_subset_not_full_live_window'};
const results=[];
for(const [domain,lens] of Object.entries(domains)){
  const chosen=records.filter(r=>r.domain===domain).map(r=>enrichAndScore(r,as_of));
  if(!chosen.length){results.push({domain,status:'HOLD_NO_EVIDENCE',documents:{}});continue;}
  const documents={};
  for(const lang of ['mk','en']){
    const meta={lang,template:lens,lens,engine_version:'0.3.1',template_version:TEMPLATE_VERSION,scoring_version:SCORING_VERSION,snapshot,filter_hash:sha(domain),generated_at:as_of,as_of,request_id:sha(input_sha256+domain+lang).slice(0,24),records_matched:chosen.length,records_included:chosen.length,author:'World Protocol Academy',title:fixture?'WPA Sublimate — SYNTHETIC FIXTURE / ТЕСТ':'WPA Sublimate — Human Gate'};
    documents[lang]=generateMarkdown(chosen,meta);
  }
  results.push({domain,status:'DRAFT_HUMAN_GATE',source_urls:chosen.map(r=>r.original_url),documents});
}
process.stdout.write(JSON.stringify({schema:'wpa-sublimate-daily-review/1.0',input_sha256,fixture,snapshot,intake,results,human_gate:'PENDING',automatic_publication:false,provider_calls:0}));
