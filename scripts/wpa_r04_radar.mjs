// Offline adapter: existing Social Radar R01 algorithm. Never fetch or post.
import {readFileSync} from 'node:fs';
import {readRadar,validPublic} from '../social-studio/planner/radar.mjs';
const payload=JSON.parse(readFileSync(0,'utf8'));
const now=Date.parse(payload.as_of);
if(!Number.isFinite(now)||!Array.isArray(payload.rows)||payload.rows.length>100)throw Error('Invalid radar intake');
const seen=new Set();
const results=payload.rows.map(({id,record})=>{
  if(!validPublic(record.url,record.channel,record.format))throw Error('Unsupported public post URL');
  const url=new URL(record.url);
  const key=record.channel==='youtube'?'youtube:'+ (url.searchParams.get('v')||url.pathname.split('/').filter(Boolean).at(-1)):record.channel+':'+url.pathname.replace(/\/+$/,'');
  if(seen.has(key))throw Error('Duplicate post identity; reconcile first');seen.add(key);
  const r=readRadar(record,now);
  // Only aggregate decision data; no local receipt paths, title or raw source.
  return {id,channel:record.channel,status:r.status,hype:r.hype,checks:r.checks,change:r.change??null,positive:r.positive??null,caution:r.caution??null,publication_at:r.publication?.at??null,snapshot_at:r.snapshot?.at??null};
});
process.stdout.write(JSON.stringify(results));
