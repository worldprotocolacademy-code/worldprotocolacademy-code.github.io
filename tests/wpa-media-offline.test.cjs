const test=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const vm=require('node:vm');
const origin='https://wpa.test';
const source=fs.readFileSync('media/sw.js','utf8');
const expected=[
 '/media/','/scripts/wpa-intake-identity.js?v=20261218-rescue-r01','/media/app.css?v=20261203-offline-r01',
 '/media/scope.js?v=20261218-rescue-r01','/media/app.js?v=20261218-rescue-r01',
 '/media/manifest.json','/media/audio-library/','/media/news/',
 '/media/news/app.js?v=20261129-recovery1','/media/protocol-tv/','/logo.png'
];
const types={'/media/':'text/html','/media/audio-library/':'text/html','/media/news/':'text/html','/media/protocol-tv/':'text/html','/logo.png':'image/png','/media/manifest.json':'application/manifest+json'};
function mime(p){return types[p]||(p.includes('.css?')?'text/css':'text/javascript');}
const url=p=>new URL(p,origin).href;
function setup(){
 const events=new Map(),storage=new Map(),network=[],deleted=[];
 let fail=null,offline=false,claimed=false;
 const cacheStorage={
  async open(key){if(!storage.has(key))storage.set(key,new Map());const map=storage.get(key);return {async put(k,v){map.set(k,v.clone());},async match(k){return map.get(k)?.clone();}};},
  async keys(){return [...storage.keys()];},async delete(key){deleted.push(key);return storage.delete(key);}
 };
 const self={location:{origin},clients:{async claim(){claimed=true;}},addEventListener(n,f){events.set(n,f);}};
 const fetch=async(req,opts)=>{const href=typeof req==='string'?req:req.url;network.push({href,opts});if(offline)throw Error('network unavailable');const u=new URL(href),p=u.pathname+u.search;return fail?.(p)||new Response('fixture '+p,{headers:{'Content-Type':mime(p)}});};
 vm.runInNewContext(source,{self,caches:cacheStorage,fetch,URL,Response,Map});
 function lifecycle(n){let work;events.get(n)({waitUntil(p){work=p;}});return work;}
 function request(p,options={}){let response;events.get('fetch')({request:{url:url(p),method:'GET',mode:'same-origin',cache:'default',headers:new Headers(),...options},respondWith(p){response=p;}});return response;}
 return {storage,network,deleted,cacheStorage,lifecycle,request,setFail(fn){fail=fn;},setOffline(value){offline=value;},get claimed(){return claimed;},key:'wpa-media-v20-rescue-20261218'};
}
test('precache exact HTML-dependent script and stylesheet URLs',async()=>{
 const x=setup();await x.lifecycle('install');
 assert.deepEqual([...x.storage.get(x.key).keys()].sort(),expected.map(url).sort());
 for(const {href,opts} of x.network){assert.equal(opts.credentials,'omit');assert.equal(opts.cache,'reload');assert.equal(opts.redirect,'error');assert(expected.some(p=>url(p)===href));}
 for(const file of ['media/index.html','media/news/index.html']){
  const html=fs.readFileSync(file,'utf8');
  const refs=[...html.matchAll(/(?:src|href)="([^"]+)"/g)].map(m=>m[1]).filter(p=>/\.(?:js|css)(?:\?|$)/.test(p));
  for(const p of refs)assert(expected.includes(p),'Missing shell asset '+p);
 }
 x.setOffline(true);const before=x.network.length;
 for(const p of expected)assert.equal((await x.request(p)).status,200);
 for(const [route,canonical] of [['/media/index.html','/media/'],['/media','/media/'],['/media/audio-library/?work_id=one','/media/audio-library/'],['/media/news/index.html','/media/news/']]){
  assert.equal(await (await x.request(route,{mode:'navigate'})).text(),'fixture '+canonical);
 }
 assert.equal(x.network.length,before,'Offline shell must not need the network');
});
test('failed install preserves prior release and never activates partial shell',async()=>{
 for(const response of [new Response('oops',{status:503}),new Response('<html>wrong</html>',{headers:{'Content-Type':'text/html'}}),new Response('js',{headers:{'Content-Type':'text/javascript','Cache-Control':'no-store'}}),new Response('js',{headers:{'Content-Type':'text/javascript','Cache-Control':'public, private'}})]){
  const x=setup();await x.cacheStorage.open('wpa-media-old');x.setFail(p=>p.includes('/media/app.js?')?response:null);
  await assert.rejects(x.lifecycle('install'),/Invalid public shell asset/);
  assert(x.storage.has('wpa-media-old'));assert(!x.storage.has(x.key));assert.equal(x.claimed,false);
 }
});
test('activation cleans only retired WPA Media caches',async()=>{
 const x=setup();await x.lifecycle('install');await x.cacheStorage.open('wpa-media-old');await x.cacheStorage.open('wpa-other');
 await x.lifecycle('activate');assert(x.claimed);assert.deepEqual([...x.storage.keys()].sort(),[x.key,'wpa-other'].sort());
});
test('live data, policies, production, requests with credentials/range and unknown versions bypass cache',async()=>{
 const x=setup();await x.lifecycle('install');const before=x.network.length;
 for(const p of ['/media/data/source-catalog.json','/media/data/visual-rights-policy.json','/media/news/production/latest.json','/media/news/production/status.json','/api/v1/live?limit=120','/account','https://live.example/api/v1/live','/media/app.js?v=unknown']){
  assert.equal(x.request(p),undefined,p);
 }
 for(const options of [{cache:'no-store'},{method:'POST'},{headers:new Headers({Authorization:'fixture'})},{headers:new Headers({Range:'bytes=0-1'})}])assert.equal(x.request('/media/',options),undefined);
 assert.equal(x.network.length,before);assert.deepEqual([...x.storage.get(x.key).keys()].sort(),expected.map(url).sort());
});
test('evicted shell does not borrow from another release and has an honest 503 fallback',async()=>{
 const x=setup();await x.lifecycle('install');
 const stale=await x.cacheStorage.open('wpa-media-old');await stale.put(url('/media/'),new Response('old shell',{headers:{'Content-Type':'text/html'}}));
 x.storage.get(x.key).delete(url('/media/'));x.setOffline(true);
 const response=await x.request('/media/',{mode:'navigate'});assert.equal(response.status,503);assert.match(await response.text(),/Нема потврден свеж пакет/);
 assert.equal(x.storage.get(x.key).has(url('/media/')),false);
});
test('HTTP failure and cache miss never poison the installed release',async()=>{
 const x=setup();await x.lifecycle('install');const path='/media/app.css?v=20261203-offline-r01';x.storage.get(x.key).delete(url(path));
 x.setFail(p=>p===path?new Response('error',{status:500}):null);
 assert.equal((await x.request(path)).status,500);assert(!x.storage.get(x.key).has(url(path)));
});
