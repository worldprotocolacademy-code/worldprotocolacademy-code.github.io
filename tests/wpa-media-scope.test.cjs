const test=require('node:test');const assert=require('node:assert/strict');const {classify,domains}=require('../media/scope.js');
test('six candidate domains',()=>assert.equal(domains.length,6));
test('AI in English',()=>assert.ok(classify('New artificial intelligence governance guidance').includes('artificial_intelligence')));
test('AI in Macedonian',()=>assert.ok(classify('Нови правила за вештачка интелигенција').includes('artificial_intelligence')));
test('AI false substrings',()=>assert.ok(!classify('Train said to be delayed').includes('artificial_intelligence')));
test('AI alone is not security',()=>assert.deepEqual(classify('Artificial intelligence model research'),['artificial_intelligence']));
test('maritime flag not protocol',()=>assert.ok(!classify('Tanker Kairos Is Without Flag and Insurance').includes('protocol')));
test('network protocol not ceremonial protocol',()=>assert.ok(!classify('A new network protocol released').includes('protocol')));
test('official visit qualifies',()=>assert.ok(classify('Official visit protocol update').includes('protocol')));
test('flag ceremony qualifies',()=>assert.ok(classify('National flag-raising ceremony').includes('protocol')));
test('embassy statement',()=>assert.ok(classify('Embassy issues statement').includes('diplomacy')));
test('multi-field item',()=>assert.ok(['diplomacy','security','artificial_intelligence'].every(d=>classify('Foreign ministers discuss AI and cybersecurity').includes(d))));
test('no unrelated sport result',()=>assert.deepEqual(classify('Football club wins league game'),[]));

const {selectIntake}=require('../media/scope.js');
test('canonical intake: fresh candidates only, no duplicates or unsafe links',()=>{
 const now=Date.parse('2026-12-02T09:00:00Z');
 const x={title:'Foreign ministers discuss GPT-6.2 and cybersecurity',summary:'',source:'Fixture source',published_at:'2026-12-02T08:00:00Z',original_url:'https://example.org/story'};
 const result=selectIntake({generated_at:'2026-12-02T08:55:00Z',items:[x,{...x,original_url:x.original_url+'#duplicate'},{...x,original_url:'javascript:alert(1)'},{...x,original_url:'https://example.org/stale',published_at:'2026-11-28T08:00:00Z'},{...x,original_url:'https://example.org/unhealthy',source_health_status:'down'},null]},now);
 assert.equal(result.rawCount,6);assert.equal(result.items.length,1);
 assert.ok(classify(x.title).includes('artificial_intelligence'));
});
test('invalid and stale canonical packets fail closed; valid empty is distinct',()=>{
 const now=Date.parse('2026-12-02T09:00:00Z');
 for(const p of [null,{}, {generated_at:'invalid',items:[]},{generated_at:'2026-12-01T08:00:00Z',items:[]},{generated_at:'2026-12-02T10:00:00Z',items:[]}])assert.throws(()=>selectIntake(p,now));
 assert.equal(selectIntake({generated_at:'2026-12-02T08:55:00Z',items:[]},now).rawCount,0);
});
