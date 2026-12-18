/* WPA Media: versioned public shell only. Live/approval data is never cached. */
const CACHE='wpa-media-v20-rescue-20261218';
const SHELL=new Map([
 ['/media/','html'],
 ['/scripts/wpa-intake-identity.js?v=20261218-rescue-r01','js'],
 ['/media/app.css?v=20261203-offline-r01','css'],
 ['/media/scope.js?v=20261218-rescue-r01','js'],
 ['/media/app.js?v=20261218-rescue-r01','js'],
 ['/media/manifest.json','json'],
 ['/media/audio-library/','html'],
 ['/media/news/','html'],
 ['/media/news/app.js?v=20261129-recovery1','js'],
 ['/media/protocol-tv/','html'],
 ['/logo.png','png']
]);
const PAGES=new Map();
for(const [path,type] of SHELL)if(type==='html'){
 PAGES.set(path,path);
 PAGES.set(path+'index.html',path);
 PAGES.set(path.slice(0,-1),path);
}
const MIME={
 html:/^text\/html(?:;|$)/i,
 css:/^text\/css(?:;|$)/i,
 js:/^(?:text|application)\/(?:x-)?javascript(?:;|$)/i,
 json:/^application\/(?:manifest\+json|json)(?:;|$)/i,
 png:/^image\/png(?:;|$)/i
};
const absolute=path=>new URL(path,self.location.origin).href;
function valid(response,type,url){
 return response&&response.status===200&&!response.redirected&&
  response.type!=='opaque'&&response.type!=='opaqueredirect'&&
  (!response.url||response.url===url)&&
  MIME[type].test(response.headers.get('Content-Type')||'')&&
  !/(?:^|,)\s*(?:private|no-store)(?:\s*[,=]|\s*$)/i.test(response.headers.get('Cache-Control')||'');
}
async function installShell(){
 // Fetch and validate every entry before writing; an incomplete release must
 // never replace a working previous worker/cache.
 try{
  const assets=await Promise.all([...SHELL].map(async([path,type])=>{
   const url=absolute(path);
   const response=await fetch(url,{cache:'reload',credentials:'omit',redirect:'error'});
   if(!valid(response,type,url))throw Error('Invalid public shell asset: '+path);
   return [url,response];
  }));
  const cache=await caches.open(CACHE);
  await Promise.all(assets.map(([url,response])=>cache.put(url,response)));
 }catch(error){await caches.delete(CACHE);throw error;}
}
self.addEventListener('install',event=>event.waitUntil(installShell()));
// Do not skipWaiting: old open pages keep their matching shell until the new
// release activates normally. Only then remove old WPA Media caches.
self.addEventListener('activate',event=>event.waitUntil(
 caches.keys().then(keys=>Promise.all(keys.filter(key=>key.startsWith('wpa-media-')&&key!==CACHE).map(key=>caches.delete(key))))
 .then(()=>self.clients.claim())
));
function offlinePage(){
 return new Response('<!doctype html><html lang="mk"><meta charset="utf-8"><meta name="viewport" content="width=device-width"><title>WPA Media — Offline</title><h1>WPA Media · Офлајн</h1><p>Локалниот интерфејс не е достапен. Повторно поврзете се со интернет и отворете ја страницата.</p><p>Нема потврден свеж пакет.</p></html>',{status:503,headers:{'Content-Type':'text/html; charset=utf-8','Cache-Control':'no-store'}});
}
async function shellResponse(request,key){
 // Never search all caches: a retired shell or another WPA module must not
 // satisfy a request for this release. No arbitrary runtime cache writes.
 const url=absolute(key);
 try{
  const cached=await (await caches.open(CACHE)).match(url);
  if(valid(cached,SHELL.get(key),url))return cached;
 }catch{/* Storage disabled or evicted: try the network. */}
 try{return await fetch(request);}catch(error){
  if(request.mode==='navigate')return offlinePage();
  return Response.error();
 }
}
self.addEventListener('fetch',event=>{
 const request=event.request;
 if(request.method!=='GET'||request.cache==='no-store'||request.headers.has('Authorization')||request.headers.has('Range'))return;
 const url=new URL(request.url);
 if(url.origin!==self.location.origin)return;
 // Exact public allowlist: /media/data/, NEWS production, APIs, external
 // sources and arbitrary requests retain their normal network-only semantics.
 const key=request.mode==='navigate'?PAGES.get(url.pathname):url.pathname+url.search;
 if(!key||!SHELL.has(key))return;
 event.respondWith(shellResponse(request,key));
});
