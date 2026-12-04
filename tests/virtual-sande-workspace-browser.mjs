// Browser-only acceptance on the actual workspace page, no remote model calls.
import {createServer} from 'node:http';
import {readFile,mkdtemp,rm} from 'node:fs/promises';
import {tmpdir} from 'node:os';
import {join,resolve} from 'node:path';
import {spawn} from 'node:child_process';
const temp=await mkdtemp(join(tmpdir(),'wpa-workspace-browser-'));
const delay=ms=>new Promise(r=>setTimeout(r,ms));
const allowed=new Set(['/tools/virtual-sande/workspace/','/tools/virtual-sande/workspace/app.mjs','/tools/virtual-sande/workspace/engine.mjs','/scripts/virtual-sande-local-preview.mjs']);
const server=createServer(async(req,res)=>{
 try{
  const path=new URL(req.url,'http://localhost').pathname;
  if(!allowed.has(path)){res.writeHead(404);return res.end();}
  const file=resolve(process.cwd(),'.'+path+(path.endsWith('/')?'index.html':''));
  const contents=await readFile(file);
  res.writeHead(200,{'Content-Type':path.endsWith('/')?'text/html; charset=utf-8':'text/javascript; charset=utf-8','Cache-Control':'no-store'});res.end(contents);
 }catch(e){console.error('Workspace browser test server error:',e);res.writeHead(500,{'Content-Type':'text/plain; charset=utf-8','Cache-Control':'no-store'});res.end('Internal Server Error');}
});
async function suite(){
 const $=id=>document.getElementById(id);
 const checks=[];
 const ok=(v,label)=>{if(!v)throw Error(label);checks.push(label)};
 const wait=async(fn)=>{for(let i=0;i<100;i++){if(fn())return;await new Promise(r=>setTimeout(r,50))}throw Error('UI timeout')};
 function choose(id,files){const dt=new DataTransfer();for(const f of files)dt.items.add(f);$(id).files=dt.files;$(id).dispatchEvent(new Event('change'))}
 function docx(){
  const name=new TextEncoder().encode('word/document.xml'),raw=new TextEncoder().encode('<w:document xmlns:w="http://schemas.openxmlformats.org/wordprocessingml/2006/main"><w:body><w:p><w:r><w:t>DOCX evidence fixture</w:t></w:r></w:p></w:body></w:document>');
  const l=new Uint8Array(30),c=new Uint8Array(46),e=new Uint8Array(22);
  const put=(b,p,x,n=4)=>{const v=new DataView(b.buffer);n===2?v.setUint16(p,x,true):v.setUint32(p,x,true)};
  put(l,0,0x04034b50);put(l,18,raw.length);put(l,22,raw.length);put(l,26,name.length,2);
  put(c,0,0x02014b50);put(c,20,raw.length);put(c,24,raw.length);put(c,28,name.length,2);
  put(e,0,0x06054b50);put(e,8,1,2);put(e,10,1,2);put(e,12,c.length+name.length);put(e,16,l.length+name.length+raw.length);
  return new File([l,name,raw,c,name,e],'fixture.docx');
 }
 try{
  await wait(()=>$('files')?.onchange);
  const a=new File(['Evidence source\n<svg onload=alert(1)>'],'before.txt'),b=new File(['Evidence source\nChanged'],'after.txt');
  choose('files',[a,b,docx()]);
  await wait(()=>$('docs').children.length===3);
  ok($('docs').textContent.includes('DOCX_MAIN_BODY_PARAGRAPHS_ONLY'),'actual DOCX body extraction');
  $('query').value='Evidence';$('search').click();
  ok(JSON.parse($('hits').textContent).total_hits===3,'three source-bound lexical matches');
  ok(!$('hits').querySelector('svg'),'no active markup in result');
  $('source').selectedIndex=0;$('compare').selectedIndex=1;$('diff').click();
  ok(JSON.parse($('diff-result').textContent).added.total===1,'revision comparison');
  $('line').value='2';$('show-line').click();
  ok($('line-result').textContent.includes('<svg')&&!$('line-result').querySelector('svg'),'literal source text remains inert');
  $('goal').value='Prepare six-field research';$('field').value='artificial_intelligence';$('plan').click();
  ok(JSON.parse($('plan-result').textContent).provider_called===false,'task routing without provider call');
  $('note').value='Check source';$('save-note').click();
  ok($('notes').textContent.includes('SOURCE_REATTACHED_MATCH'),'note bound to source');
  const mod=await import('/tools/virtual-sande/workspace/engine.mjs');
  const d=await mod.openEvidence(a),note=mod.makeNote(d,2,'Restored note');
  const project=mod.projectExport({goal:'Restored goal',field:'protocol',type:'research',notes:[note]});
  $('clear-files').click();ok($('notes').textContent.includes('SOURCE_NOT_REATTACHED'),'missing source disclosed');
  choose('import',[new File([JSON.stringify(project)],'project.json')]);$('restore').click();
  await wait(()=>$('goal').value==='Restored goal');
  ok($('notes').textContent.includes('Restored note'),'portable project restored');
  choose('files',[a]);await wait(()=>$('notes').textContent.includes('SOURCE_REATTACHED_MATCH'));
  $('reset').click();ok($('notes').children.length===0&&$('docs').children.length===0&&$('goal').value==='','clear local workspace');
  let blocked=false;try{await fetch(location.href)}catch{blocked=true}ok(blocked,'CSP blocks network connections');
  return {pass:true,checks};
 }catch(e){return {pass:false,checks,error:String(e.stack||e)}}
}
async function runCase(width,height){
 const profile=join(temp,'chrome-'+width);
 const child=spawn(process.env.CHROME_BIN||'google-chrome',['--headless','--no-sandbox','--disable-dev-shm-usage','--disable-background-networking','--no-first-run','--remote-debugging-port=0','--user-data-dir='+profile,'about:blank'],{stdio:'ignore'});
 let ws;
 try{
  let port;for(let i=0;i<100;i++){try{port=(await readFile(join(profile,'DevToolsActivePort'),'utf8')).split('\n')[0];if(port)break}catch{}await delay(100)}
  if(!port)throw Error('Chrome port missing');
  let target;for(let i=0;i<100;i++){try{target=(await(await fetch('http://127.0.0.1:'+port+'/json/list')).json()).find(x=>x.type==='page');if(target)break}catch{}await delay(100)}
  ws=new WebSocket(target.webSocketDebuggerUrl);await new Promise((res,rej)=>{ws.addEventListener('open',res,{once:true});ws.addEventListener('error',rej,{once:true})});
  let seq=0;
  function cdp(method,params={}){const id=++seq;return new Promise((res,rej)=>{const timeout=setTimeout(()=>{ws.removeEventListener('message',handler);rej(Error('CDP timeout '+method))},25000);function handler(e){const d=JSON.parse(e.data);if(d.id!==id)return;clearTimeout(timeout);ws.removeEventListener('message',handler);d.error?rej(Error(JSON.stringify(d.error))):res(d.result)}ws.addEventListener('message',handler);ws.send(JSON.stringify({id,method,params}))})}
  await cdp('Emulation.setDeviceMetricsOverride',{width,height,deviceScaleFactor:1,mobile:width<500});
  await cdp('Page.navigate',{url:'http://127.0.0.1:'+server.address().port+'/tools/virtual-sande/workspace/'});
  for(let i=0;i<100;i++){const r=await cdp('Runtime.evaluate',{expression:"Boolean(document.getElementById('files')?.onchange)",returnByValue:true});if(r.result?.value)break;await delay(100)}
  const r=await cdp('Runtime.evaluate',{expression:'('+suite.toString()+')()',awaitPromise:true,returnByValue:true});
  if(!r.result?.value?.pass)throw Error(JSON.stringify(r.result?.value||r.exceptionDetails));
  console.log('PASS workspace '+width+'px: '+r.result.value.checks.join('; '));
 }finally{ws?.close();child.kill('SIGTERM');await delay(200)}
}
try{await new Promise(r=>server.listen(0,'127.0.0.1',r));await runCase(1000,850);await runCase(390,740)}
finally{await new Promise(r=>server.close(r));await rm(temp,{recursive:true,force:true})}
