(function(root,factory){
  const api=factory();
  if(typeof module==='object'&&module.exports)module.exports=api;
  else {root.WPAASHR01=api;document.addEventListener('DOMContentLoaded',()=>api.bind(document));}
})(typeof globalThis!=='undefined'?globalThis:this,function(){
  'use strict';
  const CORE=Object.freeze(['OpenAlex','Crossref','Semantic Scholar','Zenodo','DOAJ','OpenAIRE','CORE','PubMed','BASE','ERIC']);
  const MAX=100,LIMIT=2*1024*1024;
  function text(v,n){if(v==null)return '';if(typeof v!=='string'||v.length>n||/[\x00-\x1f\x7f]/.test(v))throw Error('INVALID_OR_LONG_TEXT');return v.trim();}
  function doi(v){
    const x=text(v,500).replace(/^doi:\s*/i,'').replace(/^https:\/\/(?:dx\.)?doi\.org\//i,'').toLowerCase();
    if(!x)return null;
    if(!/^10\.\d{4,9}\/[-._;()/:a-z0-9%+]+$/i.test(x))throw Error('DOI_FORMAT_UNSUPPORTED');
    return x;
  }
  function url(v){
    const s=text(v,2000);if(!s)return null;
    const u=new URL(s);
    if(u.protocol!=='https:'||u.username||u.password||u.href.length>2000||u.pathname==='/')throw Error('RECORD_HTTPS_URL_REQUIRED');
    u.hash='';return u.href;
  }
  function normalize(r,yearNow=new Date().getFullYear()){
    if(!r||typeof r!=='object')throw Error('RECORD_REQUIRED');
    const title=text(r.title,500),authors=text(r.authors,500),source=text(r.source,200),locator=text(r.locator,500);
    if(!title||!source)throw Error('TITLE_AND_SOURCE_REQUIRED');
    const identifier=doi(r.doi),originalUrl=url(r.originalUrl??r.url);
    if(!identifier&&!originalUrl)throw Error('DOI_OR_RECORD_URL_REQUIRED');
    const y=r.year==null?'':String(r.year).trim();
    if(y&&(!/^\d{4}$/.test(y)||Number(y)<1000||Number(y)>yearNow+1))throw Error('INVALID_YEAR');
    const access=['open','restricted','unknown'].includes(r.access)?r.access:'unknown';
    const completed=[title,authors,source,y,identifier||originalUrl,locator,access!=='unknown'].filter(Boolean).length;
    return {title,authors,source,year:y?Number(y):null,doi:identifier,originalUrl,locator,access,completeness:{completed,total:7,basis:'FIELD_PRESENCE_NOT_VERIFICATION'},evidenceStatus:'USER_SUPPLIED_CANDIDATE',verified:false,ragInclude:false,humanGate:'HOLD'};
  }
  function add(rows,r){
    if(!Array.isArray(rows)||rows.length>=MAX)throw Error('SESSION_LIMIT_100');
    const n=normalize(r);
    if(rows.some(x=>(n.doi&&x.doi===n.doi)||(n.originalUrl&&x.originalUrl===n.originalUrl)))throw Error('POSSIBLE_DUPLICATE');
    return [...rows,n];
  }
  function crossref(input){
    if(typeof input!=='string'||input.length>131072)throw Error('CROSSREF_JSON_LIMIT');
    const obj=JSON.parse(input),m=obj?.message||obj;
    if(!m||!Array.isArray(m.title)||typeof m.DOI!=='string')throw Error('SINGLE_CROSSREF_RECORD_REQUIRED');
    const clean=(s,n)=>typeof s==='string'?s.replace(/[\x00-\x1f\x7f]/g,' ').trim().slice(0,n):'';
    const y=m.published?.['date-parts']?.[0]?.[0]??m.issued?.['date-parts']?.[0]?.[0];
    return {title:clean(m.title[0],500),authors:Array.isArray(m.author)?m.author.slice(0,30).filter(a=>a&&typeof a==='object').map(a=>[clean(a.given,100),clean(a.family,100)].filter(Boolean).join(' ')||clean(a.name,200)).filter(Boolean).join('; ').slice(0,500):'',source:'Crossref metadata (user supplied)',year:Number.isInteger(y)?String(y):'',doi:m.DOI,url:typeof m.URL==='string'&&m.URL.startsWith('https://')?m.URL:'',locator:'',access:'unknown'};
  }
  function pack(rows,query){
    return {schema:'wpa-academic-evidence-ledger/1.0',query:text(query,500),records:rows.map(normalizeSafe),status:'LOCAL_RESEARCH_DRAFT',verification:'NONE_BY_TOOL',humanGate:'HOLD',ragIngestion:false,automaticPublication:false,salesActive:false};
  }
  function normalizeSafe(r){return normalize(r);}
  function restore(input){
    if(typeof input!=='string'||input.length>LIMIT)throw Error('IMPORT_LIMIT');
    const p=JSON.parse(input);
    if(p?.schema!=='wpa-academic-evidence-ledger/1.0'||!Array.isArray(p.records)||p.records.length>MAX)throw Error('INVALID_LEDGER');
    let rows=[];for(const r of p.records)rows=add(rows,r);
    return {rows,query:text(p.query,500)};
  }
  function markdown(rows){
    const plain=x=>String(x).replace(/[<>\x00-\x1f]/g,' ').replace(/[\\*_[\]#|]/g,'\\$&').split(String.fromCharCode(96)).join('\\'+String.fromCharCode(96));
    return ['# WPA bibliography candidates - HUMAN GATE HOLD','User supplied metadata; verify original records independently. Not a certified bibliography.','',...rows.map(r=>'- '+[r.authors||'authors pending',r.year||'year pending',r.title,r.source,r.doi?'DOI: '+r.doi:r.originalUrl,r.locator?'locator: '+r.locator:'locator pending'].map(plain).join(' | '))].join('\n')+'\n';
  }
  function bind(doc){
    const q=id=>doc.getElementById(id),ids=['title','authors','source','year','doi','url','locator','access'];
    if(!q('ashAdd'))return;
    let rows=[],editIndex=null;
    const status=q('ashStatus'),results=q('ashRecords');
    const read=()=>Object.fromEntries(ids.map(k=>[k,q('ash-'+k).value]));
    function fill(r){for(const k of ids)q('ash-'+k).value=k==='url'?r.originalUrl||r.url||'':r[k]??(k==='access'?'unknown':'');}
    function clear(){editIndex=null;fill({});q('ashAdd').textContent='Add candidate / Додај кандидат';}
    const render=()=>{
      results.replaceChildren();
      for(const [i,r] of rows.entries()){
        const box=doc.createElement('div');box.className='card';
        const t=doc.createElement('strong');t.textContent=r.title;
        const meta=doc.createElement('p');meta.textContent=[r.authors||'Authors pending',r.year||'Year pending',r.source,r.doi||r.originalUrl,r.completeness.completed+'/7 fields - unverified'].join(' · ');
        const a=doc.createElement('a');a.className='btn secondary';a.textContent=r.doi?'Open DOI resolver':'Open candidate reference';a.target='_blank';a.rel='noopener noreferrer';a.href=r.doi?'https://doi.org/'+r.doi.split('/').map(encodeURIComponent).join('/'):r.originalUrl;
        const edit=doc.createElement('button');edit.type='button';edit.className='btn secondary';edit.textContent='Edit / Уреди';edit.addEventListener('click',()=>{editIndex=i;fill(r);q('ashAdd').textContent='Update candidate / Ажурирај';q('ash-title').focus();});
        const remove=doc.createElement('button');remove.type='button';remove.className='btn secondary';remove.textContent='Remove / Отстрани';remove.addEventListener('click',()=>{rows=rows.filter((_,j)=>j!==i);clear();render();});
        box.append(t,meta,a,doc.createTextNode(' '),edit,doc.createTextNode(' '),remove);results.appendChild(box);
      }
      status.textContent=rows.length+' / 100 local candidates · HUMAN GATE HOLD · no automatic RAG';
    };
    function guard(fn){return ()=>{try{fn();}catch(e){status.textContent='HOLD — '+String(e.message||e);}};}
    q('ashImport').addEventListener('click',guard(()=>{const m=crossref(q('ashCrossref').value);clear();fill(m);status.textContent='Metadata copied into form. Inspect before adding; authenticity not verified.';}));
    q('ashAdd').addEventListener('click',guard(()=>{
      if(editIndex===null)rows=add(rows,read());
      else{const candidate=add(rows.filter((_,i)=>i!==editIndex),read()).at(-1);rows=rows.map((x,i)=>i===editIndex?candidate:x);}
      clear();render();
    }));
    function exportFile(name,content,type){
      const u=URL.createObjectURL(new Blob([content],{type}));const a=doc.createElement('a');a.href=u;a.download=name;doc.body.append(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(u),1000);
    }
    q('ashExportJson').addEventListener('click',guard(()=>exportFile('wpa-academic-evidence-r01.json',JSON.stringify(pack(rows,q('wpaSearchQuery').value),null,2)+'\n','application/json')));
    q('ashExportMd').addEventListener('click',guard(()=>exportFile('wpa-bibliography-candidates-r01.md',markdown(rows),'text/markdown')));
    q('ashRestore').addEventListener('click',async()=>{
      const f=q('ashFile').files[0];
      if(!f||f.size>LIMIT){status.textContent='Select one JSON file (max 2 MiB).';return;}
      q('ashRestore').disabled=true;
      try{const p=restore(await f.text());if(rows.length&&!window.confirm('Replace current local candidate list?'))return;rows=p.rows;clear();if(p.query)q('wpaSearchQuery').value=p.query;q('searchBtn').click();render();}
      catch(e){status.textContent='HOLD — '+String(e.message||e);}
      finally{q('ashRestore').disabled=false;}
    });
    q('ashClear').addEventListener('click',()=>{if(window.confirm('Clear this in-memory candidate list? / Да се исчисти листата?')){rows=[];clear();render();}});
    q('ashCancel').addEventListener('click',clear);render();
  }
  return Object.freeze({CORE,MAX,doi,url,normalize,add,crossref,pack,restore,markdown,bind});
});
