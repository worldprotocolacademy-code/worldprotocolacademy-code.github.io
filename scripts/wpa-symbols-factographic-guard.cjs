#!/usr/bin/env node
'use strict';
/* Single-source projection: no network calls, no publication or paid actions. */
const fs=require('node:fs'), path=require('node:path'), assert=require('node:assert/strict'), vm=require('node:vm');
const root=path.resolve(__dirname,'..');
const file=p=>path.join(root,p);
const read=p=>fs.readFileSync(file(p),'utf8');
const json=p=>JSON.parse(read(p));
const save=(p,s)=>fs.writeFileSync(file(p),s,'utf8');
const H='wpaws/protocol-symbols/index.html', P='premium-reference-2026.html', D='wpaws/protocol-symbols/data/active-runtime-197.json', R='wpaws/protocol-symbols/data/factographic-register-v1.json';
const write=process.argv.includes('--write');
const reg=json(R), d=json(D);
let h=read(H), p=read(P);
assert.equal(reg.schema_version,1);
assert.equal(reg.commercial_activation,false);
assert.equal(reg.public_release_authorized,false);
assert.equal(reg.release_state,'REVIEW_CANDIDATE');
assert.equal(reg.book.application_state,'NOT_APPLIED_BY_THIS_WEB_CHANGE');
assert.equal(reg.audit_dispositions.length,26);
assert.equal(new Set(reg.audit_dispositions.map(x=>x.id)).size,26);
const requiredIds=[...Array.from({length:14},(_,i)=>'G'+String(i+1).padStart(2,'0')),...Array.from({length:3},(_,i)=>'Z'+String(i+1).padStart(2,'0')),...Array.from({length:9},(_,i)=>'S'+String(i+1).padStart(2,'0'))];
assert.deepEqual(reg.audit_dispositions.map(x=>x.id).sort(),requiredIds.sort());
for(const a of reg.audit_dispositions) assert.equal(a.book_application,'PENDING_EDITORIAL_APPLICATION');
for(const [id,s] of Object.entries(reg.sources)){
  assert.match(s.url,/^https:\/\//,id); assert.equal(s.checked_at,reg.checked_at,id); assert.ok(s.title,id);
}
function evidence(x){assert.ok(Array.isArray(x.evidence)&&x.evidence.length);for(const id of x.evidence)assert.ok(reg.sources[id],id);}
function uniqueReplace(s,re,v){
  const matches=[...s.matchAll(new RegExp(re.source,re.flags.includes('g')?re.flags:re.flags+'g'))];
  assert.equal(matches.length,1,re.source);return s.replace(re,()=>v);
}
function oneProfile(s,c){
  const re=new RegExp('^\\s*\\{id:"'+c.profile_id+'",n:.*$', 'm');
  const line=s.match(re)?.[0];assert.ok(line,c.profile_id);
  const field=new RegExp('([,{]'+c.html_field+':)("(?:[^"\\\\]|\\\\.)*")');
  const match=line.match(field);assert.ok(match,c.id);
  if(!write)assert.equal(JSON.parse(match[2]),c.value,c.id);
  return s.replace(line,line.replace(field,(_,prefix)=>prefix+JSON.stringify(c.value)));
}
for(const c of reg.profile_corrections){
  evidence(c);
  assert.ok(['gq','gd','et','ru'].includes(c.profile_id));assert.ok(['capital_mk','flag_summary_mk'].includes(c.field));
  assert.equal(c.html_field,c.field==='capital_mk'?'cap':'f');
  const row=d.records.find(x=>x.id===c.profile_id);assert.ok(row);
  if(!write)assert.equal(row[c.field],c.value,c.id);
  row[c.field]=c.value;h=oneProfile(h,c);
}
for(const [kind,aliases,count] of [['nato',['nato','нато'],32],['eu',['eu','ек'],27]]){
  const m=reg.memberships[kind];evidence(m);
  assert.equal(new Set(m.ids).size,count);
  assert.equal(m.ids.length,count);
  for(const alias of aliases){
    const re=new RegExp("'"+alias+"':\\[[^\\n]*?\\]");
    const old=h.match(re)?.[0];assert.ok(old,alias);
    const val="'"+alias+"':["+m.ids.map(x=>"'"+x+"'").join(',')+"]";
    if(!write)assert.deepEqual([...old.slice(old.indexOf('[')).matchAll(/'([a-z]{2})'/g)].map(x=>x[1]).sort(),[...m.ids].sort());
    // The older EU order is semantically identical; preserve on --check.
    if(write) h=uniqueReplace(h,re,val);
  }
}
for(const o of reg.organization_snapshots){
  evidence(o);const row=d.organizations.find(x=>x.id===o.id);assert.ok(row);
  const re=new RegExp("(^\\s*\\{ id:'"+o.id+"',.*?desc:')([^']*)(', founded:'[^']*', members:')([^']*)('.*$)",'m');
  const m=h.match(re);assert.ok(m,o.id);
  if(!write){assert.equal(row.desc,o.desc);assert.equal(row.members,o.members);assert.equal(m[2],o.desc);assert.equal(m[4],o.members)}
  row.desc=o.desc;row.members=o.members;
  if(write)h=uniqueReplace(h,re,m[1]+o.desc+m[3]+o.members+m[5]);
}
const start='<!-- WPA-FACTOGRAPHIC-SCOPE:BEGIN -->',end='<!-- WPA-FACTOGRAPHIC-SCOPE:END -->';
const markup=start+reg.scope.en+' / '+reg.scope.mk+' <a href="/'+R+'">Factographic register / Регистар на исправки</a>.'+end;
for(const text of [reg.scope.en,reg.scope.mk])assert.doesNotMatch(text,/[<>]/);
const scopeRe=/<!-- WPA-FACTOGRAPHIC-SCOPE:BEGIN -->[\s\S]*?<!-- WPA-FACTOGRAPHIC-SCOPE:END -->/;
for(const s of [h,p]){assert.ok(scopeRe.test(s));if(!write)assert.equal(s.match(scopeRe)[0],markup);}
if(write){h=uniqueReplace(h,scopeRe,markup);p=uniqueReplace(p,scopeRe,markup);}
assert.equal(reg.scope.profiles,197);assert.equal(reg.scope.un_members,193);
assert.equal(reg.scope.observer_profiles.length,2);assert.equal(reg.scope.additional_protocol_profiles.length,2);
assert.equal(reg.scope.un_members+reg.scope.observer_profiles.length+reg.scope.additional_protocol_profiles.length,reg.scope.profiles);
const arr=h.match(/const worldData = (\[[\s\S]*?\n\]);/);assert.ok(arr);
const world=vm.runInNewContext('('+arr[1]+')',{}, {timeout:1000});
const ids=Array.from(world,x=>x.id);
assert.equal(ids.length,197);assert.equal(new Set(ids).size,197);assert.deepEqual(d.records.map(x=>x.id),ids);
for(const id of [...reg.memberships.nato.ids,...reg.memberships.eu.ids,'va','ps','xk','tw'])assert.ok(ids.includes(id));
for(const c of world){const r=d.records.find(x=>x.id===c.id);assert.equal(c.cap,r.capital_mk,c.id);assert.equal(c.f,r.flag_summary_mk,c.id);assert.equal(c.g,r.coordinates_display,c.id);assert.doesNotMatch(c.g,/-\d+(?:\.\d+)?°\s*[SW]\b/);}
assert.equal(d.national_days.length,reg.scope.calendar_records);assert.equal(d.organizations.length,reg.scope.organizations);
assert.equal(d.counts.entities,reg.scope.profiles);
assert.doesNotMatch(h,/ntpmgc\?wanted=true/);assert.doesNotMatch(p,/ntpmgc\?wanted=true/);
assert.equal(d.governance.factographic_register_path,'/'+R);
if(!write)assert.deepEqual(d.factographic_register,reg,'embedded register differs from canonical registry; run --write then review the diff');
else{d.factographic_register=reg;save(H,h);save(P,p);save(D,JSON.stringify(d,null,2)+'\n');}
console.log('PASS WPA factographic register: 26 review dispositions; 197/95/9 structural counts; 32 NATO/27 EU; exact web/runtime field and register parity; book and sales HOLD');
