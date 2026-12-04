import fs from 'node:fs/promises';
import path from 'node:path';
import {createHash} from 'node:crypto';
import {fileURLToPath} from 'node:url';
import {channelMatrix} from './engine.mjs';
import {buildNewsHandoff,inputNames} from './news-handoff.mjs';
const root=fileURLToPath(new URL('../../',import.meta.url));
const read=async p=>JSON.parse(await fs.readFile(path.join(root,p),'utf8'));
try{
 const [web,report,out,...extra]=process.argv.slice(2);
 if(!web||!report||!out||extra.length)throw new Error('Usage: node news-handoff-cli.mjs WEB_DIR EDITORIAL_REPORT OUTPUT_JSON');
 const destination=path.resolve(out), relative=path.relative(root,destination);
 if(!relative.startsWith('..'+path.sep)&&relative!=='..')throw new Error('Output must be outside repository');
 const [policy,platforms,bridge,queue,truthPolicy]=await Promise.all(['data/social/network-policy.json','data/social/platform-registry.json','data/wpa-social-network.json','data/wpa-social-distribution-queue.json','data/wpa-bounded-algorithmic-learning.json'].map(read));
 const files=new Map();
 for(const name of inputNames){const file=name==='editorial-report.json'?report:path.join(web,name);const st=await fs.stat(file);if(!st.isFile()||st.size>2*1024*1024)throw new Error('Invalid input file: '+name);files.set(name,await fs.readFile(file));}
 const result=await buildNewsHandoff(files,{policy,truthPolicy,matrix:channelMatrix(platforms,bridge,queue,policy),hash:async bytes=>createHash('sha256').update(bytes).digest('hex')});
 await fs.writeFile(destination,JSON.stringify(result,null,2)+'\n',{flag:'wx'});
 console.log('PASS: draft-only handoff '+result.product_date+'; '+result.stories.length+' stories; '+result.channel_drafts.length+' channel drafts; Human Gate pending.');
}catch(e){console.error('HOLD: '+e.message);process.exitCode=1;}
