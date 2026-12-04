import test from 'node:test';
import assert from 'node:assert/strict';
import {createHash} from 'node:crypto';
import {readFileSync,existsSync} from 'node:fs';
import {LIMITS,openEvidence,addEvidence,findEvidence,compareEvidence,makeNote,taskPlan,projectExport,projectImport,noteBinding} from './engine.mjs';
const file=(name,body)=>new File([body],name);
const sample='Протокол и дипломатија\r\nEvidence and AI governance\r\nEvidence and AI governance';
test('original line references and exact byte hashes',async()=>{
 const d=await openEvidence(file('source.txt',sample));
 assert.equal(d.id,createHash('sha256').update(sample).digest('hex'));
 assert.equal(d.scope,'COMPLETE_UTF8_TEXT');assert.equal(d.lines.length,3);
 assert.equal(d.lines[0],'Протокол и дипломатија');
 const h=findEvidence([d],'дипломатија');
 assert.equal(h.results[0].line,1);assert.equal(h.results[0].excerpt,d.lines[0]);assert.equal(h.source_verification,false);
 assert.equal(findEvidence([d],'nonexistent').total_hits,0);
});
test('JSON preserves source line layout and invalid input fails closed',async()=>{
 const d=await openEvidence(file('source.json','{\n "x": 1\n}'));assert.equal(d.lines[1],' "x": 1');
 for(const f of [file('bad.json','{'),file('bad.pdf','%PDF-1.7'),file('bad.txt',new Uint8Array([255,0])),file('bad.txt','\0'),file('large.txt','x'.repeat(LIMITS.bytes+1)),file('empty.txt','')])await assert.rejects(openEvidence(f));
});
test('DOCX extraction scope is limited and partial data never presented as complete',async()=>{
 const f=file('sample.docx','fixture');
 const d=await openEvidence(f,{docxReader:async()=>({kind:'text',word:true,text:'One paragraph\nSecond paragraph\n',partial:false})});
 assert.equal(d.scope,'DOCX_MAIN_BODY_PARAGRAPHS_ONLY');
 await assert.rejects(openEvidence(f,{docxReader:async()=>({kind:'text',word:true,text:'truncated',partial:true})}),/incomplete/);
});
test('duplicate hashes and bounded collections',async()=>{
 const a=await openEvidence(file('a.txt','A')),b=await openEvidence(file('b.txt','A'));
 assert.equal(addEvidence([a],[b]).length,1);
 assert.throws(()=>addEvidence([],Array.from({length:21},(_,i)=>({...a,id:String(i)}))),/limit/);
});
test('line multiset comparison detects changed duplicate lines and reports limitations',async()=>{
 const a=await openEvidence(file('a.txt','same\nsame\nold')),b=await openEvidence(file('b.txt','same\nnew'));
 const diff=compareEvidence(a,b);assert.equal(diff.removed.total,2);assert.equal(diff.added.total,1);
 assert.equal(diff.mode,'LINE_MULTISET_COMPARISON');assert.equal(diff.identical_extracted_text,false);
 assert.throws(()=>compareEvidence(a,a));
});
test('portable notes must bind to reattached exact sources; no automatic ingestion',async()=>{
 const a=await openEvidence(file('a.txt','A\nB')),b=await openEvidence(file('a.txt','A\nChanged'));
 const note=makeNote(a,2,'User review note');
 const p=projectExport({goal:'Review evidence',field:'protocol',type:'research',notes:[note]});
 const restored=projectImport(JSON.stringify(p));
 assert.deepEqual(p,restored);assert.equal(restored.source_contents_included,false);
 assert.equal(noteBinding(restored.notes[0],[]),'SOURCE_NOT_REATTACHED');
 assert.equal(noteBinding(restored.notes[0],[b]),'SOURCE_NOT_REATTACHED');
 assert.equal(noteBinding(restored.notes[0],[a]),'SOURCE_REATTACHED_MATCH');
 assert.throws(()=>makeNote(a,3,'x'));
 assert.throws(()=>projectImport(JSON.stringify({...p,human_gate:'APPROVED'})));
 assert.throws(()=>projectImport(JSON.stringify({...p,notes:[{...note,source_id:'fake'}]})));
});
test('six-field task plans only route to existing WPA files and never execute',()=>{
 const fields=['protocol','diplomacy','public_relations','communicology','security','artificial_intelligence'];
 for(const field of fields)for(const type of ['research','book','education','conference','media','software']){
  const p=taskPlan({goal:'Prepare a candidate',field,type});assert.equal(p.provider_called,false);assert.equal(p.external_action,false);assert.equal(p.human_gate,'PENDING');
  for(const route of p.routes)assert(existsSync(new URL('../../..'+route+(route.endsWith('/')?'index.html':''),import.meta.url)),route);
 }
 assert.throws(()=>taskPlan({goal:'Publish',field:'protocol',type:'publish'}));
 const html=readFileSync(new URL('./index.html',import.meta.url),'utf8');
 assert(html.includes("connect-src 'none'"));assert(html.includes('DOCX'));assert(!html.includes('https://'));
});
