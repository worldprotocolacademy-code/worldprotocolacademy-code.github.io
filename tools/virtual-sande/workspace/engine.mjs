// Local evidence workspace. No fetch, provider, storage, execution or publication.
import {readPreview,extension} from '../../../scripts/virtual-sande-local-preview.mjs';
export const VERSION='1.0.0';
export const LIMITS=Object.freeze({files:20,bytes:2*1024*1024,totalBytes:12*1024*1024,lines:40000,notes:100,projectBytes:1024*1024});
const formats=new Set(['txt','md','markdown','csv','json','docx']);
const hex=s=>typeof s==='string'&&/^[a-f0-9]{64}$/.test(s);
const require=(v,m)=>{if(!v)throw Error(m)};
const enc=new TextEncoder();
const dec=new TextDecoder('utf-8',{fatal:true});
const record=x=>x!==null&&typeof x==='object'&&!Array.isArray(x);
export async function sha(bytes){
 const hash=await globalThis.crypto.subtle.digest('SHA-256',bytes);
 return Array.from(new Uint8Array(hash),x=>x.toString(16).padStart(2,'0')).join('');
}
function bounded(s,n,allowEmpty=false){
 require(typeof s==='string'&&s.length<=n&&(allowEmpty||s.trim()),'Missing or excessive text');
 return s;
}
function textLines(text){
 require(!text.includes('\0'),'Binary text is not supported');
 const lines=text.replace(/\r\n?/g,'\n').split('\n');
 require(lines.length<=LIMITS.lines,'Too many lines; split source into smaller files');
 return lines;
}
export async function openEvidence(file,{docxReader=readPreview}={}){
 const ext=extension(file.name);
 require(formats.has(ext),'Supported for analysis: TXT, MD, CSV, JSON, DOCX; PDF/images require an extraction adapter');
 require(Number.isInteger(file.size)&&file.size>0&&file.size<=LIMITS.bytes,'File size must be between 1 byte and 2 MiB');
 const bytes=new Uint8Array(await file.arrayBuffer());
 require(bytes.byteLength===file.size,'File size changed');
 let body,scope='COMPLETE_UTF8_TEXT';
 if(ext==='docx'){
  const preview=await docxReader(file);
  require(preview.kind==='text'&&preview.word===true&&typeof preview.text==='string'&&!preview.partial,'DOCX extraction incomplete; use smaller file or authorised plain-text export');
  body=preview.text;scope='DOCX_MAIN_BODY_PARAGRAPHS_ONLY';
 }else{
  body=dec.decode(bytes);
  if(ext==='json')JSON.parse(body); // Preserve original formatting and line numbering.
 }
 require(enc.encode(body).length<=LIMITS.bytes,'Extracted content exceeds limit');
 const lines=textLines(body);
 return {id:await sha(bytes),text_sha256:await sha(enc.encode(body)),name:bounded(file.name,255),bytes:file.size,scope,lines,text:body};
}
export function addEvidence(current,incoming){
 require(Array.isArray(current)&&Array.isArray(incoming),'Invalid evidence collection');
 const by=new Map(current.map(d=>[d.id,d]));
 for(const d of incoming)if(!by.has(d.id))by.set(d.id,d);
 const next=[...by.values()];
 require(next.length<=LIMITS.files&&next.reduce((n,d)=>n+Math.max(d.bytes,enc.encode(d.text).length),0)<=LIMITS.totalBytes,'Workspace limit exceeded');
 return next;
}
const words=s=>[...new Set(String(s).normalize('NFKC').toLowerCase().match(/[\p{L}\p{N}]{2,}/gu)||[])];
export function findEvidence(documents,query){
 bounded(query,500);const terms=words(query).slice(0,30);
 require(terms.length>0,'Enter a word or phrase to search');
 const hits=[];
 for(const d of documents)for(let i=0;i<d.lines.length;i++){
  const line=d.lines[i], tokens=new Set(words(line));
  const matched=terms.filter(t=>tokens.has(t));
  if(matched.length)hits.push({source_id:d.id,text_sha256:d.text_sha256,name:d.name,line:i+1,scope:d.scope,matched:matched.length,terms:matched,excerpt:line.slice(0,600),excerpt_truncated:line.length>600});
 }
 hits.sort((a,b)=>b.matched-a.matched||a.name.localeCompare(b.name)||a.line-b.line||a.source_id.localeCompare(b.source_id));
 return {mode:'LEXICAL_EVIDENCE_SEARCH_NOT_AI_ANALYSIS',query,terms,total_hits:hits.length,results:hits.slice(0,30),source_verification:false};
}
export function compareEvidence(a,b){
 require(a&&b&&a.id!==b.id,'Select two distinct sources');
 // Multiset line differences, explicitly not a semantic diff or a layout comparison.
 const counts=lines=>{const m=new Map();for(const s of lines)m.set(s,(m.get(s)||0)+1);return m};
 const difference=(left,right)=>{const m=counts(right),samples=[];let total=0;for(let i=0;i<left.length;i++){const s=left[i],n=m.get(s)||0;if(n)m.set(s,n-1);else{total++;if(samples.length<30)samples.push({line:i+1,text:s.slice(0,600),truncated:s.length>600});}}return {total,samples}};
 return {mode:'LINE_MULTISET_COMPARISON',before:{name:a.name,id:a.id,scope:a.scope},after:{name:b.name,id:b.id,scope:b.scope},identical_extracted_text:a.text_sha256===b.text_sha256,removed:difference(a.lines,b.lines),added:difference(b.lines,a.lines),limitations:['Line order changes alone may not appear as additions/removals','No semantic, layout or factual verification']};
}
export function makeNote(document,line,note){
 require(document&&Number.isInteger(line)&&line>=1&&line<=document.lines.length,'Select a valid source line');
 return {source_id:document.id,text_sha256:document.text_sha256,name:document.name,scope:document.scope,line,note:bounded(note,2000)};
}
const fields=['protocol','diplomacy','public_relations','communicology','security','artificial_intelligence'];
const types={
 research:['/tools/academic-search-hub/','/tools/research-output-builder/','/journal/'],
 book:['/wpaws/','/bibliography/','/tools/product-factory.html'],
 education:['/programmes.html','/student-desk/','/tools/product-factory.html'],
 conference:['/protocol-notes/','/tools/product-factory.html'],
 media:['/media/news/','/social-studio/network/'],
 software:['/protocolometry-center.html','/tools/product-factory.html']
};
export function taskPlan({goal,field,type}){
 bounded(goal,2000);
 require(fields.includes(field)&&Object.hasOwn(types,type),'Unknown field or product type');
 return {mode:'DETERMINISTIC_TASK_PLAN',goal,field,type,steps:['Define mandate, audience and scope','Inspect attached sources and record evidence','Verify original sources, rights and contradictions','Develop product with appropriate WPA specialist','Test against acceptance criteria and document limitations','Prepare exact revision for Human Gate'],routes:types[type].slice(),external_action:false,provider_called:false,human_gate:'PENDING'};
}
export function projectExport({goal,field,type,notes}){
 const plan=taskPlan({goal,field,type});
 require(Array.isArray(notes)&&notes.length<=LIMITS.notes,'Too many notes');
 const checked=notes.map(validateNote);
 return {schema:'wpa-virtual-sande-workspace/1.0',goal:plan.goal,field:plan.field,type:plan.type,notes:checked,source_contents_included:false,automatic_upload:false,human_gate:'PENDING'};
}
function validateNote(n){
 require(record(n)&&hex(n.source_id)&&hex(n.text_sha256)&&Number.isInteger(n.line)&&n.line>=1&&n.line<=LIMITS.lines&&['COMPLETE_UTF8_TEXT','DOCX_MAIN_BODY_PARAGRAPHS_ONLY'].includes(n.scope),'Invalid source note');
 return {source_id:n.source_id,text_sha256:n.text_sha256,name:bounded(n.name,255),scope:n.scope,line:n.line,note:bounded(n.note,2000)};
}
export function projectImport(raw){
 require(typeof raw==='string'&&enc.encode(raw).length<=LIMITS.projectBytes,'Project exceeds size limit');
 const p=JSON.parse(raw);
 require(record(p)&&p.schema==='wpa-virtual-sande-workspace/1.0'&&p.source_contents_included===false&&p.automatic_upload===false&&p.human_gate==='PENDING','Invalid or unauthorised project');
 return projectExport(p);
}
export function noteBinding(note,documents){
 return documents.some(d=>d.id===note.source_id&&d.text_sha256===note.text_sha256&&d.scope===note.scope&&note.line<=d.lines.length)?'SOURCE_REATTACHED_MATCH':'SOURCE_NOT_REATTACHED';
}
