const test=require('node:test');
const assert=require('node:assert/strict');
const fs=require('node:fs');
const vm=require('node:vm');
const {spawnSync}=require('node:child_process');
const identity=require('../scripts/wpa-intake-identity.js');
const scope=require('../media/scope.js');
const now='2026-12-18T12:15:00Z';
const dw='https://www.dw.com/en/A-Unique-Article/a-12345';
const entries=[
 ['protocol','Official protocol and ceremony',dw+'?maca=top', 'DW - Top Stories'],
 ['protocol','Official protocol and ceremony',dw+'?maca=all','Deutsche Welle'],
 ['diplomacy','Embassy and diplomacy','https://b.example/Diplomacy?id=AbC','B'],
 ['public_relations','Public relations briefing','https://c.example/brief','C'],
 ['security','Security ministry statement','https://d.example/defence','D'],
 ['communicology','Communicology media literacy','https://e.example/Literacy','E'],
 ['artificial_intelligence','Artificial intelligence rules','https://f.example/AI','F'],
 ['diplomacy','Embassy and diplomacy','https://g.example/diplomacy?id=abc','G'],
 ['diplomacy','Embassy and diplomacy','https://b.example/Diplomacy?id=abc','B alias'],
];
const packet={generated_at:'2026-12-18T12:12:45Z',items:entries.map(([primary_category,title,original_url,source],i)=>({
 id:String(i),primary_category,title,summary:title,original_url,source,published_at:'2026-12-18T11:10:00Z',source_health_status:'live',relevance_score:90,source_confidence:95,verification_status:'candidate'}))};

test('strict URL identity: known DW aliases merge, distinct paths, languages and referral keys do not',()=>{
 assert.equal(identity.articleKey(dw+'?maca=top&lang=en#top'),identity.articleKey(dw+'?maca=all&lang=en'));
 for(const [a,b] of [[dw+'?lang=en',dw+'?lang=de'],['https://example.com/X','https://example.com/x'],['https://example.com/X?ref=a','https://example.com/X?ref=b'],['https://dw.com.example.com/X?maca=a','https://dw.com.example.com/X?maca=b']])assert.notEqual(identity.articleKey(a),identity.articleKey(b));
 for(const invalid of ['//dw.com/a','https://user:pass@www.dw.com/a','javascript:alert(1)','https://e.example/foo bar']) assert.equal(identity.articleKey(invalid),'');
});

test('aggregator preserves original URLs and aliases without transferring registry verification to a candidate',()=>{
 const result=scope.selectIntake(packet, +new Date(now));
 assert.equal(result.rawCount,9);
 assert.equal(result.items.length,8);
 const row=result.items.find(r=>r.source==='DW - Top Stories');
 assert.equal(row.original_url,dw+'?maca=top');
 assert.equal(row.duplicate_count,2);
 assert.deepEqual(row.source_aliases,['DW - Top Stories','Deutsche Welle']);
 assert.equal(row.verification_status,'candidate');
 const registry=[{id:'DW',official_url:'https://dw.com/',status:'VERIFIED_OFFICIAL'}];
 assert.equal(identity.catalogMatch(row.original_url,registry).id,'DW');
 assert.equal(identity.catalogMatch('https://dw.com.example.org/',registry),null);
 assert.equal(identity.catalogMatch(row.original_url,[...registry,{id:'another',official_url:'https://www.dw.com/en/'}]),null);
});

async function browserProduct(input){
 const nodes=new Map();
 const document={getElementById:id=>{if(!nodes.has(id)) nodes.set(id,{addEventListener(){},innerHTML:'',textContent:''});return nodes.get(id);}};
 class FixtureDate extends Date {constructor(...args){super(...(args.length?args:[now]));}}
 const window={WPAIntakeIdentity:identity,setInterval(){}};
 vm.runInNewContext(fs.readFileSync('institute/daily/app.js','utf8'),{window,document,Date:FixtureDate,Intl,URL,AbortController,setTimeout,clearTimeout,fetch:async()=>({ok:true,json:async()=>input}),console:{error(){}}});
 await new Promise(r=>setImmediate(r));
 return {product:window.WPA_INSTITUTE_DAILY_PRODUCT,nodes};
}
function pythonProduct(input){
 const code=`import importlib.util,json,sys
from argparse import Namespace
from datetime import datetime
spec=importlib.util.spec_from_file_location("daily","scripts/generate_wpa_institute_daily.py")
m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
p=json.load(sys.stdin); a=Namespace(include_ai=True,max_api_age_hours=8,max_age_hours=48,min_relevance=65,min_confidence=65,max_items=10,min_items=3,min_domains=2,api_root=m.API_DEFAULT)
n=datetime.fromisoformat("${now}".replace("Z","+00:00"))
print(json.dumps(m.product(p,m.build(p,a,n),a,n)))`;
 const result=spawnSync('python3',['-c',code],{input:JSON.stringify(input),encoding:'utf8'});
 if(result.status) return {error:result.stderr};
 return JSON.parse(result.stdout);
}
test('Daily Brief browser entry point and Python archive agree on all six domains, identities, source hosts and Human Gate',async()=>{
 const {product:p,nodes}=await browserProduct(packet), q=pythonProduct(packet);
 assert(p,q.error);
 assert.equal(p.automation.domains_represented,6);
 assert.equal(p.automation.unique_sources,7);
 assert.equal(p.automation.selected_items,8);
 assert.deepEqual(JSON.parse(JSON.stringify(p.automation.domain_counts)),q.automation.domain_counts);
 assert.deepEqual(Array.from(p.items,x=>x.original_url),q.items.map(x=>x.original_url));
 assert.equal(p.human_gate.state,'PENDING');assert.equal(q.human_gate.state,'PENDING');
 assert.equal(p.boundaries.automatic_external_publication,false);
 assert.equal(q.boundaries.automatic_external_publication,false);
 assert.match(nodes.get('items').innerHTML,/Вештачка интелигенција/);
});
test('empty disciplines are explicit, and stale data fails closed without an export',async()=>{
 const sparse={...packet,items:packet.items.filter(x=>['protocol','diplomacy','security'].includes(x.primary_category))};
 const {product:p}=await browserProduct(sparse);
 assert.equal(p.automation.domains_represented,3);
 assert.equal(p.automation.domain_counts.artificial_intelligence,0);
 assert.deepEqual(JSON.parse(JSON.stringify(p.automation.domain_counts)),pythonProduct(sparse).automation.domain_counts);
 const stale={...packet,generated_at:'2026-12-17T12:00:00Z'};
 const {product,nodes}=await browserProduct(stale);
 assert.equal(product,undefined);assert.equal(nodes.get('downloadJson').disabled,true);assert.match(nodes.get('status').textContent,/НЕМА ДОСТАПЕН ТЕКОВЕН БРИФ/);
 assert.match(pythonProduct(stale).error,/stale/);
});
test('Journal Live HTTP response drops DW alias but keeps two different originals with the same title',async()=>{
 const window={WPAIntakeIdentity:identity,setTimeout(){},fetch:async()=>new Response(JSON.stringify(packet))};
 class FixtureDate extends Date {static now(){return +new Date(now);}}
 vm.runInNewContext(fs.readFileSync('journal/live/config.js','utf8'),{window,location:{href:'https://wpa.test/journal/live/',protocol:'https:'},document:{readyState:'loading',addEventListener(){}},Date:FixtureDate,URL,Headers,Response,MutationObserver:class{}});
 const r=await window.fetch('https://api.example/api/v1/live');
 const data=await r.json();
 assert.equal(data.wpa_content_integrity.exact_duplicates_merged,1);
 assert.equal(data.items.filter(x=>x.title==='Embassy and diplomacy').length,3);
 assert.deepEqual(data.items.find(x=>x.original_url.startsWith(dw)).source_aliases,['DW - Top Stories','Deutsche Welle']);
});
