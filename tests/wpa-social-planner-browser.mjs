// Browser acceptance for Social Planner; synthetic local data only.
import {createServer} from 'node:http';
import {readFile,mkdtemp,mkdir,rm} from 'node:fs/promises';
import {tmpdir} from 'node:os';
import {join,resolve} from 'node:path';
import {spawn} from 'node:child_process';
const temp=await mkdtemp(join(tmpdir(),'wpa-social-planner-browser-'));
const delay=ms=>new Promise(r=>setTimeout(r,ms));
const allowed=new Set(['/social-studio/planner/','/social-studio/planner/app.mjs','/social-studio/planner/model.mjs','/social-studio/planner/seed.mjs','/social-studio/planner/style.css']);
const server=createServer(async(req,res)=>{
 try{
  const path=new URL(req.url,'http://localhost').pathname;
  if(!allowed.has(path)){res.writeHead(404);return res.end();}
  const file=resolve(process.cwd(),'.'+path+(path.endsWith('/')?'index.html':''));
  const contents=await readFile(file);
  res.writeHead(200,{'Content-Type':path.endsWith('/')?'text/html; charset=utf-8':path.endsWith('.css')?'text/css; charset=utf-8':'text/javascript; charset=utf-8','Cache-Control':'no-store'});res.end(contents);
 }catch(e){console.error('Social Planner browser test server error:',e);res.writeHead(500,{'Content-Type':'text/plain; charset=utf-8','Cache-Control':'no-store'});res.end('Internal Server Error');}
});
async function suite(){
 const $=id=>document.getElementById(id), checks=[];
 const ok=(v,label)=>{if(!v)throw Error(label);checks.push(label)};
 const wait=async(fn)=>{for(let i=0;i<100;i++){if(fn())return;await new Promise(r=>setTimeout(r,50))}throw Error('UI timeout')};
 const key='wpa-social-planner-r01';
 const saved=()=>JSON.parse(localStorage.getItem(key));
 const entry=(text)=>[...document.querySelectorAll('.entry')].find(x=>x.textContent.includes(text));
 const submit=id=>$(id).requestSubmit();
 const choose=(id,v)=>{$(id).value=v;$(id).dispatchEvent(new Event('change'))};
 const importFile=(content)=>{const dt=new DataTransfer();dt.items.add(new File([content],'test.json',{type:'application/json'}));$('import').files=dt.files;$('import').dispatchEvent(new Event('change'));};
 try{
  await wait(()=>!!$('export')?.onclick);
  ok($('month').value==='2026-12'&&document.querySelectorAll('.entry').length===3,'seeded December calendar');
  ok($('channel-link-linkedin').href==='https://www.linkedin.com/company/144955033/admin/dashboard/'&&$('linkedin-public').href==='https://www.linkedin.com/company/144955033/','WPA LinkedIn admin and public links');
  ok($('channel-link-facebook').tagName==='BUTTON'&&$('metricool-link').href==='https://app.metricool.com/','Facebook and Metricool separate before configuration');
  ok($('channels').textContent.includes('WPA · објава потврдена од сопственикот')&&document.body.textContent.includes('поврзувањето со Metricool не се независно проверени')&&!document.body.textContent.includes('Instagram има нерешена безбедносна пречка'),'Instagram evidence status and integration caveat rendered');
  ok($('channel-link-x').href==='https://x.com/WPA_Institute'&&$('channel-link-instagram').href==='https://www.instagram.com/world.protocol.academy/'&&$('channel-link-tiktok').href==='https://www.tiktok.com/@world.protocol.academy'&&$('channel-link-youtube').href==='https://studio.youtube.com/channel/UCf82uwq54yYdZY1X-uzqyMg'&&$('youtube-public').href==='https://www.youtube.com/@worldprotocolacademy','exact WPA X Instagram TikTok YouTube routes');
  ok($('channel').options.length===6&&$('filter').options.length===7&&[...$('channel').options].some(o=>o.value==='x')&&[...$('filter').options].some(o=>o.value==='x'),'six channels in draft and filter');
  $('facebook-route').value='https://www.facebook.com/profile.php?id=123456';$('metricool-route').value='https://app.metricool.com/evolution/facebookPage?blogId=1&userId=2';submit('routes-form');
  ok($('channel-link-facebook').href==='https://www.facebook.com/profile.php?id=123456'&&$('metricool-link').href==='https://app.metricool.com/evolution/facebookPage?blogId=1&userId=2','separate configured destinations');
  ok(JSON.parse(localStorage.getItem('wpa-social-planner-r02-routes')).facebook.includes('123456'),'route preferences persist separately');
  $('facebook-route').value='https://example.org/wrong';submit('routes-form');ok($('message').classList.contains('error')&&$('channel-link-facebook').href==='https://www.facebook.com/profile.php?id=123456','wrong host blocked');$('facebook-route').value='https://www.facebook.com/profile.php?id=123456';
  ok(document.documentElement.scrollWidth<=innerWidth+1,'no horizontal page overflow');
  ok(entry('LinkedIn').closest('.day').firstChild.textContent==='05'&&entry('Facebook').closest('.day').firstChild.textContent==='06','correct calendar placement');
  choose('filter','facebook');ok(document.querySelectorAll('.entry').length===1&&!!entry('Facebook'),'channel filter');choose('filter','');
  $('next').click();ok($('month').value==='2027-01'&&document.querySelectorAll('.entry').length===0,'next month');$('prev').click();
  entry('LinkedIn').click();ok($('route').href==='https://www.linkedin.com/company/144955033/admin/dashboard/'&&!$('route').hidden,'LinkedIn record opens WPA admin, not personal feed');ok(!$('metrics-form').hidden&&$('metric-impressions').value==='','unknown metrics not fabricated');
  $('metric-impressions').value='0';$('metric-note').value='Synthetic native dashboard';$('metric-date').value='2026-12-06';submit('metrics-form');
  ok(saved().records[0].metrics.impressions===0&&saved().records[0].metrics.clicks===null,'zero and unknown preserved');
  entry('Instagram').click();ok($('detail-meta').textContent.includes('2026-12-06')&&$('detail-meta').textContent.includes('Објавено')&&$('evidence').textContent.includes('7 декември 2026')&&$('metric-impressions').value===''&&$('gate').hidden,'Instagram owner-reported publication and unknown metrics');
  const preReconcile=JSON.stringify(saved());$('reconcile-instagram').click();ok(JSON.stringify(saved())===preReconcile,'reconcile existing Instagram idempotent');
  const legacy=JSON.parse(preReconcile);legacy.records.pop();window.confirm=()=>true;importFile(JSON.stringify(legacy));await wait(()=>$('import').value===''&&saved().records.length===2);
  window.confirm=()=>false;$('reconcile-instagram').click();ok(saved().records.length===2,'cancel reconciliation preserves legacy');
  window.confirm=()=>true;$('reconcile-instagram').click();ok(saved().records.length===3&&saved().records[2].id==='reach001-instagram'&&JSON.stringify(saved().records.slice(0,2))===JSON.stringify(legacy.records),'legacy calendar additive reconciliation');
  ok(JSON.parse(localStorage.getItem('wpa-social-planner-r02-routes')).facebook.includes('123456'),'route preferences untouched');
  entry('Facebook').click();ok(!$('status-form').hidden&&$('status-choice').value==='published'&&$('detail-meta').textContent.includes('10:00'),'scheduled seed status');
  $('channel').value='x';$('campaign').value='Synthetic test';$('field').value='Протокол';$('date').value='2026-12-08';$('time').value='11:00';$('source').value='https://example.org/source';$('title').value='Synthetic draft';$('body').value='Literal <svg onload=alert(1)> text';submit('draft-form');
  ok(saved().records.length===4&&saved().records[3].channel==='x'&&saved().records[3].status==='draft'&&$('copy-body').textContent.includes('<svg')&&!$('copy-body').querySelector('svg'),'X draft persists and text inert');
  ok($('route').href==='https://x.com/WPA_Institute'&&!$('route').hidden,'X record opens exact WPA profile');
  choose('filter','x');ok(document.querySelectorAll('.entry').length===1&&!!entry('X (Twitter)'),'X calendar filter');choose('filter','');
  submit('gate');ok(saved().records[3].status==='draft'&&$('message').classList.contains('error'),'incomplete approval blocked');
  for(const id of ['facts','rights','identity','human'])$(id).checked=true;submit('gate');ok(saved().records[3].status==='ready','explicit four checks approve locally');
  $('edit').click();$('body').value='Edited synthetic draft';submit('draft-form');ok(saved().records[3].status==='draft'&&saved().records[3].approval===null,'editing resets approval');
  for(const id of ['facts','rights','identity','human'])$(id).checked=true;submit('gate');
  $('status-choice').value='scheduled';$('status-date').value='2026-12-06';$('status-note').value='Synthetic external Pending screen';submit('status-form');ok(saved().records[3].status==='scheduled'&&$('edit').hidden,'external status evidence and edit guard');
  const backup=JSON.stringify(saved());window.confirm=()=>false;importFile(backup);await wait(()=>$('import').value==='');ok(JSON.stringify(saved())===backup,'cancel import preserves state');
  window.confirm=()=>true;importFile('{"schema":"wrong","records":[]}');await wait(()=>$('message').classList.contains('error')&&$('import').value==='');ok(JSON.stringify(saved())===backup,'invalid import does not overwrite');
  const replacement=JSON.parse(backup);replacement.records.pop();importFile(JSON.stringify(replacement));await wait(()=>saved().records.length===3);ok(saved().records.length===3,'valid confirmed backup restores');
  let captured;const original=URL.createObjectURL;URL.createObjectURL=(blob)=>{captured=blob;return original(blob)};$('export').click();ok(captured&&JSON.parse(await captured.text()).records.length===3,'JSON backup export');
  let blocked=false;try{await fetch(location.href)}catch{blocked=true}ok(blocked,'CSP blocks network requests');
  ok(document.documentElement.scrollWidth<=innerWidth+1,'no overflow after interactions');
  return {pass:true,checks};
 }catch(e){return {pass:false,checks,error:String(e.stack||e)}}
}
async function runCase(width,height){
 const profile=join(temp,'chrome-'+width);
 await mkdir(profile,{recursive:true});
 const child=spawn(process.env.CHROME_BIN||'google-chrome',['--headless=new','--no-sandbox','--disable-dev-shm-usage','--disable-gpu','--disable-background-networking','--no-first-run','--no-default-browser-check','--remote-debugging-address=127.0.0.1','--remote-debugging-port=0','--user-data-dir='+profile,'about:blank'],{stdio:['ignore','ignore','pipe']});
 let ws,stderr='',spawnError=null;
 child.stderr.setEncoding('utf8');child.stderr.on('data',chunk=>{stderr=(stderr+chunk).slice(-16000)});child.on('error',e=>{spawnError=e});
 try{
  let port;for(let i=0;i<300;i++){if(spawnError)throw spawnError;try{port=(await readFile(join(profile,'DevToolsActivePort'),'utf8')).split('\n')[0];if(/^\d+$/.test(port))break;port=null}catch{}if(child.exitCode!==null||child.signalCode!==null)break;await delay(100)}
  if(!port)throw Error('Chrome DevTools startup failed ('+width+'px; exit='+child.exitCode+'; signal='+child.signalCode+'): '+stderr);
  let target;for(let i=0;i<100;i++){try{target=(await(await fetch('http://127.0.0.1:'+port+'/json/list')).json()).find(x=>x.type==='page');if(target)break}catch{}await delay(100)}
  ws=new WebSocket(target.webSocketDebuggerUrl);await new Promise((res,rej)=>{ws.addEventListener('open',res,{once:true});ws.addEventListener('error',rej,{once:true})});
  let seq=0;
  function cdp(method,params={}){const id=++seq;return new Promise((res,rej)=>{const timeout=setTimeout(()=>{ws.removeEventListener('message',handler);rej(Error('CDP timeout '+method))},25000);function handler(e){const d=JSON.parse(e.data);if(d.id!==id)return;clearTimeout(timeout);ws.removeEventListener('message',handler);d.error?rej(Error(JSON.stringify(d.error))):res(d.result)}ws.addEventListener('message',handler);ws.send(JSON.stringify({id,method,params}))})}
  await cdp('Emulation.setDeviceMetricsOverride',{width,height,deviceScaleFactor:1,mobile:width<500});
  await cdp('Page.navigate',{url:'http://127.0.0.1:'+server.address().port+'/social-studio/planner/?utm_source=chatgpt.com'});
  for(let i=0;i<100;i++){const r=await cdp('Runtime.evaluate',{expression:"Boolean(document.getElementById('export')?.onclick)",returnByValue:true});if(r.result?.value)break;await delay(100)}
  const r=await cdp('Runtime.evaluate',{expression:'('+suite.toString()+')()',awaitPromise:true,returnByValue:true});
  if(!r.result?.value?.pass)throw Error(JSON.stringify(r.result?.value||r.exceptionDetails));
  console.log('PASS Social Planner '+width+'px: '+r.result.value.checks.join('; '));
  await cdp('Page.reload',{ignoreCache:true});
  let restored=false;
  for(let i=0;i<100;i++){const q=await cdp('Runtime.evaluate',{expression:"Boolean(document.getElementById('export')?.onclick)&&JSON.parse(localStorage.getItem('wpa-social-planner-r01')).records[0].metrics.impressions===0&&document.querySelectorAll('.entry').length===3&&document.getElementById('channel-link-facebook')?.href==='https://www.facebook.com/profile.php?id=123456'",returnByValue:true});if(q.result?.value){restored=true;break}await delay(100)}
  if(!restored)throw Error('Local persistence after reload failed');
  console.log('PASS reload '+width+'px');
 }finally{ws?.close();child.kill('SIGTERM');await delay(200)}
}
try{await new Promise(r=>server.listen(0,'127.0.0.1',r));await runCase(1000,850);await runCase(390,740)}
finally{await new Promise(r=>server.close(r));await rm(temp,{recursive:true,force:true})}
