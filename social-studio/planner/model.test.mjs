import test from 'node:test';
import assert from 'node:assert/strict';
import {createDraft,editDraft,approve,recordStatus,recordMetrics,validateStore,monthCells,shiftMonth,duplicate,summary,validDate,httpsUrl,emptyMetrics} from './model.mjs';
import {initialStore,instagramPublication,reconcileInstagram} from './seed.mjs';
const stamp='2026-12-05T21:00:00Z',p={channel:'facebook',campaign:'Test',field:'Протокол',title:'Test',body:'Test',source:'https://doi.org/10.5281/example',date:'2026-12-06',time:'10:00'};
const draft=()=>createDraft(p,'test',stamp);
const approved=()=>approve(draft(),{facts:true,rights:true,identity:true,human:true},stamp);
test('seed is valid, evidence-labelled and not a live API result',()=>{const s=validateStore(initialStore());assert.equal(s.records.length,3);assert.equal(s.records[0].status,'published');assert.equal(s.records[0].time,'');assert.equal(s.records[1].status,'scheduled');assert.equal(s.records[1].time,'10:00');assert.deepEqual(s.records[0].metrics,emptyMetrics());assert.equal(s.records[1].approval,null);});
test('December 2026 calendar has Sunday 6 December in Sunday slot',()=>{const c=monthCells('2026-12');assert.equal(c.indexOf('2026-12-06')%7,6);assert.equal(c.filter(Boolean).length,31);assert.equal(monthCells('2028-02').filter(Boolean).length,29);assert.equal(shiftMonth('2026-12',1),'2027-01');assert.equal(shiftMonth('2026-01',-1),'2025-12');});
test('validation rejects malformed dates, unsafe sources and unsupported channels',()=>{assert.equal(validDate('2026-02-29'),false);assert.equal(httpsUrl('javascript:alert(1)'),false);assert.equal(httpsUrl('https://user:pass@example.org'),false);assert.throws(()=>createDraft({...p,source:'http://example.org'},'x',stamp));assert.throws(()=>createDraft({...p,channel:'other'},'x',stamp));assert.throws(()=>createDraft({...p,time:'24:00'},'x',stamp));});
test('approval requires four checks and editing invalidates it',()=>{assert.throws(()=>approve(draft(),{facts:true,rights:true},stamp));const r=approved();assert.equal(r.status,'ready');assert.equal(editDraft(r,{...p,body:'Changed'},stamp).approval,null);});
test('external status is evidence-only and cannot be assigned directly from a draft',()=>{assert.throws(()=>recordStatus(draft(),'published','screen','2026-12-06',stamp));assert.throws(()=>recordStatus(approved(),'scheduled','','2026-12-05',stamp));const r=recordStatus(approved(),'scheduled','Pending','2026-12-05',stamp);assert.throws(()=>editDraft(r,p,stamp));assert.equal(recordStatus(r,'published','Published','2026-12-06',stamp).status,'published');assert.throws(()=>recordStatus(r,'ready','screen','2026-12-06',stamp));});
test('scheduled time required',()=>{const r=approve(createDraft({...p,time:''},'x',stamp),{facts:true,rights:true,identity:true,human:true},stamp);assert.throws(()=>recordStatus(r,'scheduled','Pending','2026-12-05',stamp));});
test('unknown metrics stay null; zero is measured; noninteger/negative rejected',()=>{const r=recordStatus(approved(),'published','Published','2026-12-06',stamp);assert.throws(()=>recordMetrics(draft(),{clicks:1},'source','2026-12-06',stamp));const m=recordMetrics(r,{impressions:'0',clicks:''},'native dashboard','2026-12-06',stamp);assert.equal(m.metrics.impressions,0);assert.equal(m.metrics.clicks,null);assert.throws(()=>recordMetrics(r,{clicks:-1},'source','2026-12-06',stamp));assert.throws(()=>recordMetrics(r,{clicks:1.5},'source','2026-12-06',stamp));});
test('backup schema, evidence, duplicate identity and counts',()=>{const s=initialStore();assert.deepEqual(validateStore(JSON.parse(JSON.stringify(s))),s);assert.throws(()=>validateStore({schema:s.schema,records:[s.records[0],s.records[0]]}));assert.throws(()=>validateStore({schema:s.schema,records:[{...s.records[1],evidence:null}]}));assert.equal(duplicate([draft()],p),true);assert.equal(duplicate([draft()],p,'test'),false);assert.equal(summary(s.records,'2026-12').scheduled,1);assert.equal(summary(s.records,'2026-12').published,2);});

test('WPA route identity and private per-browser route settings',async()=>{
 const {CHANNELS,validateRoutes,validateRoute}=await import('./model.mjs');
 assert.equal(CHANNELS.linkedin.route,'https://www.linkedin.com/company/144955033/admin/dashboard/');
 assert.equal(CHANNELS.linkedin.publicRoute,'https://www.linkedin.com/company/144955033/');
 assert.equal(CHANNELS.facebook.route,'');
 assert.deepEqual(validateRoutes({facebook:'https://www.facebook.com/profile.php?id=123456&ref=example',metricool:'https://app.metricool.com/evolution/facebookPage?blogId=1&userId=2&extra=3'}),{facebook:'https://www.facebook.com/profile.php?id=123456',metricool:'https://app.metricool.com/evolution/facebookPage?blogId=1&userId=2'});
 for(const u of ['https://facebook.com/','https://facebook.com/me','https://facebook.com/share/p/abc','https://evil.example/facebook.com','javascript:alert(1)','https://user:secret@facebook.com/WPA'])assert.throws(()=>validateRoute('facebook',u));
 assert.throws(()=>validateRoute('metricool','https://app.metricool.com/'));
 assert.throws(()=>validateRoute('metricool','https://evil.example/evolution/facebookPage?blogId=1&userId=2'));
});

test('R03 six exact WPA channels and X round trip',async()=>{
 const {CHANNELS}=await import('./model.mjs');
 assert.deepEqual(Object.keys(CHANNELS),['linkedin','facebook','instagram','youtube','tiktok','x']);
 assert.equal(CHANNELS.instagram.route,'https://www.instagram.com/world.protocol.academy/');
 assert.equal(CHANNELS.instagram.mode,'WPA · објава потврдена од сопственикот');
 assert.equal(CHANNELS.youtube.route,'https://studio.youtube.com/channel/UCf82uwq54yYdZY1X-uzqyMg');
 assert.equal(CHANNELS.youtube.publicRoute,'https://www.youtube.com/@worldprotocolacademy');
 assert.equal(CHANNELS.tiktok.route,'https://www.tiktok.com/@world.protocol.academy');
 assert.equal(CHANNELS.x.route,'https://x.com/WPA_Institute');
 const r=createDraft({...p,channel:'x'},'x-r03',stamp);
 assert.equal(r.status,'draft');assert.equal(r.approval,null);assert.equal(r.evidence,null);
 assert.deepEqual(validateStore({schema:'wpa-social-planner/1',records:[r]}).records,[r]);
});


test('R03.2 Instagram retrospective publication and non-destructive reconciliation',()=>{
 const incoming=instagramPublication(),fresh=validateStore(initialStore());
 assert.equal(incoming.id,'reach001-instagram');assert.equal(incoming.date,'2026-12-06');assert.equal(incoming.time,'');
 assert.equal(incoming.status,'published');assert.equal(incoming.approval,null);assert.deepEqual(incoming.metrics,emptyMetrics());assert.equal(incoming.evidence.date,'2026-12-07');
 assert.equal(fresh.records[2].id,incoming.id);
 const legacy={schema:fresh.schema,records:fresh.records.slice(0,2)};
 const preserved=JSON.stringify(legacy);const added=reconcileInstagram(legacy);
 assert.equal(added.action,'added');assert.equal(added.store.records.length,3);
 assert.equal(JSON.stringify(legacy),preserved);assert.deepEqual(added.store.records.slice(0,2),legacy.records);
 const again=reconcileInstagram(added.store);assert.equal(again.action,'already-recorded');assert.equal(again.store,added.store);
 const duplicate={...legacy,records:[...legacy.records,{...incoming,id:'other-instagram'}]};
 assert.equal(reconcileInstagram(duplicate).action,'already-recorded');
 const conflict={...legacy,records:[...legacy.records,createDraft({...incoming,body:'Local draft'},'local-draft',stamp)]};
 assert.equal(reconcileInstagram(conflict).action,'conflict');assert.equal(reconcileInstagram(conflict).store,conflict);
 const conflictingID={...legacy,records:[...legacy.records,createDraft({...p,body:'Other channel'},incoming.id,stamp)]};
 assert.equal(reconcileInstagram(conflictingID).action,'conflict');
 assert.throws(()=>reconcileInstagram({schema:'invalid',records:[]}));
});
