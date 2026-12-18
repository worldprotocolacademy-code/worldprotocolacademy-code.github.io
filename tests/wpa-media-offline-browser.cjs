// Real Chromium acceptance against the repository's public shell; no real external calls.
const {createServer}=require('node:http');
const {readFile,mkdtemp,rm}=require('node:fs/promises');
const {tmpdir}=require('node:os');
const {join}=require('node:path');
const {spawn}=require('node:child_process');
const assert=require('node:assert/strict');
const sleep=ms=>new Promise(r=>setTimeout(r,ms));
const routes=new Map([
 ['/media/',['media/index.html','text/html']],['/media/audio-library/',['media/audio-library/index.html','text/html']],
 ['/media/news/',['media/news/index.html','text/html']],['/media/protocol-tv/',['media/protocol-tv/index.html','text/html']],
 ['/media/app.css',['media/app.css','text/css']],['/media/app.js',['media/app.js','text/javascript']],
 ['/scripts/wpa-intake-identity.js',['scripts/wpa-intake-identity.js','text/javascript']],
 ['/media/scope.js',['media/scope.js','text/javascript']],['/media/sw.js',['media/sw.js','text/javascript']],
 ['/media/news/app.js',['media/news/app.js','text/javascript']],['/media/manifest.json',['media/manifest.json','application/json']],
 ['/logo.png',['logo.png','image/png']],
 ...['source-catalog','language-audio-policy','community-support-policy','visual-rights-policy','morning-launch','audio-library-policy','audio-library-catalog'].map(n=>['/media/data/'+n+'.json',['media/data/'+n+'.json','application/json']]),
 ['/media/news/production/latest.json',['media/news/production/latest.json','application/json']],
 ['/media/news/production/status.json',['media/news/production/status.json','application/json']]
]);
let requests=[],serverOnline=true;
const server=createServer(async(req,res)=>{
 const path=new URL(req.url,'http://localhost').pathname;
 requests.push(path);
 if(!serverOnline){res.writeHead(503,{'Cache-Control':'no-store'});res.end('Fixture offline');return;}
 const route=routes.get(path);if(!route){res.writeHead(404);res.end('Not found');return;}
 try{
  const bytes=await readFile(route[0]);
  res.writeHead(200,{'Content-Type':route[1],'Cache-Control':'public, max-age=0'});res.end(bytes);
 }catch(error){console.error(error);res.writeHead(500,{'Content-Type':'text/plain'});res.end('Internal Server Error');}
});
(async()=>{
 const profile=await mkdtemp(join(tmpdir(),'wpa-media-offline-'));
 let child,input,output,diagnostics='',failure,seq=0,buffer='',session,liveCalls=0;
 const pending=new Map();
 const rejectAll=e=>{failure=e;for(const p of pending.values()){clearTimeout(p.timer);p.reject(e);}pending.clear();};
 // Chromium can discard a paused request while we switch to offline and
 // navigate the same target. UI/cache assertions still have to pass.
 const interceptionError=e=>{if(serverOnline||!/Invalid InterceptionId/.test(String(e)))rejectAll(e);};
 function cdp(method,params={},target=null,timeout=12000){
  if(failure)return Promise.reject(failure);
  const id=++seq;
  return new Promise((resolve,reject)=>{
   const timer=setTimeout(()=>{pending.delete(id);reject(Error('CDP timeout '+method));},timeout);
   pending.set(id,{resolve,reject,timer,method});
   input.write(JSON.stringify({id,method,params,...(target?{sessionId:target}:{})})+'\0',e=>{if(e)rejectAll(e);});
  });
 }
 try{
  await new Promise(r=>server.listen(0,'127.0.0.1',r));
  const origin='http://127.0.0.1:'+server.address().port;
  child=spawn(process.env.CHROME_BIN||'google-chrome',['--headless','--no-sandbox','--disable-dev-shm-usage','--disable-background-networking','--no-first-run','--no-default-browser-check','--host-resolver-rules=MAP * ~NOTFOUND, EXCLUDE 127.0.0.1','--remote-debugging-pipe','--user-data-dir='+profile,'about:blank'],{stdio:['ignore','ignore','pipe','pipe','pipe']});
  input=child.stdio[3];output=child.stdio[4];
  child.stderr.setEncoding('utf8');child.stderr.on('data',s=>diagnostics=(diagnostics+s).slice(-8000));
  child.on('error',rejectAll);child.once('exit',(code,signal)=>rejectAll(Error('Chrome exited '+code+' '+signal)));
  input.on('error',rejectAll);output.on('error',rejectAll);output.setEncoding('utf8');
  output.on('data',chunk=>{
   buffer+=chunk;let end;
   while((end=buffer.indexOf('\0'))!==-1){
    const frame=buffer.slice(0,end);buffer=buffer.slice(end+1);if(!frame)continue;
    let m;try{m=JSON.parse(frame);}catch(e){rejectAll(e);return;}
    const p=pending.get(m.id);
    if(p){pending.delete(m.id);clearTimeout(p.timer);m.error?p.reject(Error(p.method+' '+JSON.stringify(m.error))):p.resolve(m.result);continue;}
    if(m.method==='Fetch.requestPaused'){
     const u=new URL(m.params.request.url);
     if(u.origin===origin){cdp('Fetch.continueRequest',{requestId:m.params.requestId},m.sessionId).catch(interceptionError);continue;}
     if(u.origin==='https://wpa-live-production-bridge.worldprotocolacademy.workers.dev'&&u.pathname==='/api/v1/live'){
      liveCalls++;
      const now=new Date().toISOString();
      const packet={generated_at:now,items:[{title:'Diplomatic protocol fixture',summary:'Official visit',source:'Offline acceptance fixture',published_at:now,original_url:'https://example.invalid/fixture'}]};
      cdp('Fetch.fulfillRequest',{requestId:m.params.requestId,responseCode:200,responseHeaders:[{name:'Content-Type',value:'application/json'},{name:'Access-Control-Allow-Origin',value:'*'},{name:'Cache-Control',value:'no-store'}],body:Buffer.from(JSON.stringify(packet)).toString('base64')},m.sessionId).catch(interceptionError);
     }else cdp('Fetch.failRequest',{requestId:m.params.requestId,errorReason:'BlockedByClient'},m.sessionId).catch(interceptionError);
    }
   }
  });
  console.log('Chrome '+(await cdp('Browser.getVersion',{},null,30000)).product);
  const target=await cdp('Target.createTarget',{url:'about:blank'});
  session=(await cdp('Target.attachToTarget',{targetId:target.targetId,flatten:true})).sessionId;
  await cdp('Network.enable',{},session);
  await cdp('Fetch.enable',{patterns:[{urlPattern:'http*'}]},session);
  async function evaluate(expression){const r=await cdp('Runtime.evaluate',{expression,awaitPromise:true,returnByValue:true},session);if(r.exceptionDetails)throw Error('Evaluation '+JSON.stringify(r.exceptionDetails));return r.result.value;}
  async function wait(label,expression){
   for(let i=0;i<200;i++){if(await evaluate(expression))return;await sleep(100);}
   throw Error('Timed out: '+label);
  }
  async function navigate(path){
   const r=await cdp('Page.navigate',{url:origin+path},session);
   if(r.errorText)throw Error('Navigation '+path+': '+r.errorText);
   await wait('document '+path,'location.href==='+JSON.stringify(origin+path)+'&&document.readyState==="complete"');
  }
  await navigate('/media/');
  await wait('controlled shell','Boolean(navigator.serviceWorker.controller)');
  await wait('fresh candidate','document.querySelector("#liveStatus")?.textContent.startsWith("LIVE INTAKE")&&document.querySelectorAll("#feed .item").length===1');
  const keys=await evaluate('(async()=> (await (await caches.open("wpa-media-v20-rescue-20261218")).keys()).map(x=>new URL(x.url).pathname+new URL(x.url).search).sort())()');
  assert.equal(keys.length,11);assert(keys.includes('/scripts/wpa-intake-identity.js?v=20261218-rescue-r01'));assert(keys.includes('/media/app.js?v=20261218-rescue-r01'));assert(keys.includes('/media/scope.js?v=20261218-rescue-r01'));assert(keys.includes('/media/app.css?v=20261203-offline-r01'));
  assert(!keys.some(x=>x.includes('/data/')||x.includes('/production/')));
  const liveBefore=liveCalls;
  serverOnline=false;
  await cdp('Network.emulateNetworkConditions',{offline:true,latency:0,downloadThroughput:0,uploadThroughput:0},session);
  await wait('offline transition','navigator.onLine===false&&document.querySelector("#liveStatus").textContent.startsWith("HOLD · OFFLINE")&&document.querySelectorAll("#feed .item").length===0');
  assert.equal(await evaluate('(()=>{const q=document.querySelector("#q");q.value="fixture";q.dispatchEvent(new Event("input"));return document.querySelector("#feed").textContent.includes("Нема потврден свеж пакет");})()'),true);
  console.log('PASS offline transition hides previous candidates and preserves HOLD under filtering');
  await cdp('Page.reload',{ignoreCache:false},session);
  await wait('offline reload','Boolean(window.WPAMediaScope)&&document.querySelector("#liveStatus")?.textContent.startsWith("HOLD · OFFLINE")&&Array.from(document.styleSheets).some(s=>s.href?.includes("/media/app.css?v=20261203-offline-r01"))');
  assert.equal(await evaluate('fetch("/media/data/source-catalog.json",{cache:"no-store"}).then(r=>r.ok).catch(()=>false)'),false);
  assert.equal(await evaluate('fetch("/media/news/production/latest.json",{cache:"no-store"}).then(r=>r.ok).catch(()=>false)'),false);
  console.log('PASS offline reload with versioned JS and CSS; policies and production remain network-only');
  serverOnline=true;
  await cdp('Network.emulateNetworkConditions',{offline:false,latency:0,downloadThroughput:-1,uploadThroughput:-1},session);
  await wait('reconnection','navigator.onLine&&document.querySelector("#liveStatus")?.textContent.startsWith("LIVE INTAKE")&&document.querySelectorAll("#feed .item").length===1');
  assert(liveCalls>liveBefore,'Reconnection must fetch a new packet');
  console.log('PASS reconnect requests new live packet');
  serverOnline=false;
  await cdp('Network.emulateNetworkConditions',{offline:true,latency:0,downloadThroughput:0,uploadThroughput:0},session);
  await navigate('/media/audio-library/?work_id=OFFLINE-TEST');
  assert.equal(await evaluate('document.querySelector("#workId").textContent'),'OFFLINE-TEST');
  await wait('audio unavailable','document.querySelector("#status").textContent.includes("PENDING")');
  await navigate('/media/news/');
  await wait('news unverified','document.querySelector("#latestEdition").textContent.includes("Нема потврден продукциски пакет")');
  await navigate('/media/protocol-tv/');
  assert.equal(await evaluate('document.querySelector("h1").textContent'),'WPA Protocol TV');
  console.log('PASS offline Audio Library, NEWS and Protocol TV shells; no stale READY/live edition');
  console.log('PASS real Chromium WPA Media offline acceptance; external requests mocked or blocked; no deployment');
 }catch(e){console.error(diagnostics);throw e;}
 finally{
  input?.destroy();output?.destroy();if(child&&child.exitCode===null&&child.signalCode===null){const done=new Promise(r=>child.once('close',r));child.kill('SIGTERM');await Promise.race([done,sleep(2000)]);if(child.exitCode===null&&child.signalCode===null){child.kill('SIGKILL');await Promise.race([done,sleep(2000)]);}}
  server.closeAllConnections();await new Promise(r=>server.close(r));await rm(profile,{recursive:true,force:true});
 }
})().catch(e=>{console.error(e);process.exitCode=1;});
