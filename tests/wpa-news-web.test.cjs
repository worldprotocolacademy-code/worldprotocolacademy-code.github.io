const test = require('node:test');
const assert = require('node:assert/strict');
const {createHash} = require('node:crypto');
const {localDate, classify, verifyOutputs, render, outputs} = require('../media/news/app.js');
const day = '2026-11-29';
const female = '\u0414\u0438\u043f\u043b\u043e\u043c\u0430\u0442\u043a\u0430', male = '\u0414\u0438\u043f\u043b\u043e\u043c\u0430\u0442';
const hash = bytes => createHash('sha256').update(bytes).digest('hex');
const bytes = Buffer.from('fixture');
function fixture() {
  const common = {programme_id:'WPA-NEWS-DAILY-v1',product_date:day,generated_at:day+'T05:45:00Z',word_count:4,runtime_estimate_minutes:0.1,boundaries:{automatic_external_publication:false,human_gate_required:true}};
  const status = {...common,schema:'wpa-news-web-production-status/1.0',release_state:'PENDING_HUMAN_GATE',source_count:1,presenters:{female,male},outputs:Object.fromEntries(Object.entries(outputs).map(([k,v])=>[k,'/media/news/production/'+v])),integrity:{algorithm:'sha256',files:Object.fromEntries(Object.values(outputs).map(v=>[v,hash(bytes)]))}};
  const pack = {...common,schema:'wpa-news-daily-production-pack/1.0',title:'WPA NEWS',presenters:{female:{public_alias:female},male:{public_alias:male}},script_lines:[{kind:'source_report',source_url:'https://example.org',text:'<script>bad()</script>'}],shorts:[{}]};
  return {status,pack};
}
test('Skopje date at UTC midnight boundary',()=>assert.equal(localDate(new Date('2026-11-28T23:30:00Z')),day));
test('today, stale and legacy edition states',()=>{const {status,pack}=fixture();assert.equal(classify(status,pack,day).state,'current');assert.equal(classify(status,pack,'2026-11-30').state,'archive');delete status.integrity;assert.equal(classify(status,pack,day).state,'unverified');});
test('future or mixed cache editions fail closed',()=>{const {status,pack}=fixture();assert.throws(()=>classify(status,pack,'2026-11-28'));pack.generated_at='2026-11-29T06:00:00Z';assert.throws(()=>classify(status,pack,day),/mismatch/);});
test('unsafe route or weakened gate rejected',()=>{let {status,pack}=fixture();status.outputs.transcript='javascript:alert(1)';assert.throws(()=>classify(status,pack,day),/route/);({status,pack}=fixture());status.boundaries.automatic_external_publication=true;assert.throws(()=>classify(status,pack,day),/boundary/);});
test('escaped source text and exact short count',()=>{const {status,pack}=fixture();const html=render(status,pack,classify(status,pack,day));assert.ok(html.includes('&lt;script&gt;'));assert.ok(!html.includes('<script>'));assert.ok(html.includes('1 Shorts'));});
test('all seven files verified; changed file rejected',async()=>{const {status}=fixture();await verifyOutputs(status.integrity.files,bytes,async()=>bytes,async b=>hash(b));await assert.rejects(verifyOutputs(status.integrity.files,bytes,async url=>url.endsWith('transcript.md')?Buffer.from('wrong'):bytes,async b=>hash(b)),/integrity mismatch/);});
test('shows only the lead editorial source; blocks fake links and placeholders',()=>{
  const {status,pack}=fixture();
  pack.editorial_review={product_date:day,items:[{disposition:'KEEP',source_url:'https://example.org',evidence_url:'https://official.example/notice?q=1&x=2'}]};
  const html=()=>render(status,pack,classify(status,pack,day));
  assert.match(html(),/official\.example\/notice\?q=1&amp;x=2/);
  assert.doesNotMatch(html(),/href="https:\/\/example\.org"/);
  pack.script_lines[0].editorial_placeholder=true;
  assert.doesNotMatch(html(),/Извор за главната вест/);
  pack.script_lines[0].editorial_placeholder=false;
  for (const bad of ['javascript:bad','https://a:b@example.org','http://example.org']) {
    pack.editorial_review.items[0].evidence_url=bad;
    assert.doesNotMatch(html(),/Извор за главната вест/);
  }
});
