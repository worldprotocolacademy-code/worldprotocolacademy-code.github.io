(function(root,factory){
  const api=factory();
  if(typeof module==='object'&&module.exports)module.exports=api;
  else {root.WPAAMER01=api;document.addEventListener('DOMContentLoaded',()=>api.bind(document));}
})(typeof globalThis!=='undefined'?globalThis:this,function(){
  'use strict';
  const MAX_BYTES=32*1024*1024;
  const GATES=['source','rights','voice','listening','transcript'];
  const WEIGHTS=[30,25,20,15,10];
  const CAMPAIGNS=[
    {id:'AM-01',channel:'youtube',tab:'studio',scores:[5,5,4,4,5],mk:'Од авторски текст до аудиолекција: како се подготвуваат скрипта и изговор?',en:'From authorial text to an audio lesson: preparing a script and pronunciation notes.',sq:'Nga teksti i autorit te mësimi audio: përgatitja e skenarit dhe e shqiptimit.'},
    {id:'AM-02',channel:'linkedin',tab:'production',scores:[5,5,5,4,5],mk:'Дали снимката е технички подготвена за човечки преглед? Демонстрација на локална WAV-проверка.',en:'Is a recording technically prepared for human review? A local WAV inspection demonstration.',sq:'A është regjistrimi teknikisht gati për shqyrtim njerëzor? Demonstrim i kontrollit lokal WAV.'},
    {id:'AM-03',channel:'instagram',tab:'viral',scores:[4,4,4,5,5],mk:'Една протоколарна лекција во 30 секунди — достоинствено, со проверен извор.',en:'One protocol lesson in 30 seconds: dignified and source-checked.',sq:'Një mësim protokolli në 30 sekonda: me dinjitet dhe burim të verifikuar.'},
    {id:'AM-04',channel:'linkedin',tab:'voice',scores:[5,4,4,3,4],mk:'Зошто согласноста и потеклото на гласот се неопходни за одговорна нарација?',en:'Why do consent and voice provenance matter for responsible narration?',sq:'Pse pëlqimi dhe origjina e zërit kanë rëndësi për narracionin e përgjegjshëm?'},
    {id:'AM-05',channel:'youtube',tab:'protocol',scores:[5,5,4,4,4],mk:'Протоколарен случај: од проверен факт до образовно сценарио.',en:'A protocol case: from verified fact to an educational scenario.',sq:'Një rast protokolli: nga fakti i verifikuar te skenari edukativ.'},
    {id:'AM-06',channel:'linkedin',tab:'room',scores:[4,4,4,3,5],mk:'Еден говорник, јасен ред: демонстрација на симулација за управување со зборот.',en:'One speaker, clear order: a simulated floor-control workflow.',sq:'Një folës, rend i qartë: simulim i administrimit të fjalës.'},
    {id:'AM-07',channel:'linkedin',tab:'delivery',scores:[5,4,4,4,4],mk:'Од скрипта до пакет за преглед: аудио, транскрипт, извори и права.',en:'From script to review package: audio, transcript, sources and rights.',sq:'Nga skenari te paketa për shqyrtim: audio, transkript, burime dhe të drejta.'},
    {id:'AM-08',channel:'facebook',tab:'content',scores:[4,4,4,4,5],mk:'Образовен медиумски пакет: како една тема се приспособува за различна публика?',en:'Educational media package: how can one topic serve different audiences?',sq:'Paketë mediatike edukative: si përshtatet një temë për audienca të ndryshme?'}
  ];
  function inspectWav(buffer){
    if(!(buffer instanceof ArrayBuffer)||buffer.byteLength<44||buffer.byteLength>MAX_BYTES)throw Error('WAV_SIZE_OR_TYPE');
    const d=new DataView(buffer),end=d.getUint32(4,true)+8;
    const str=(p,n)=>String.fromCharCode(...new Uint8Array(buffer,p,n));
    if(str(0,4)!=='RIFF'||str(8,4)!=='WAVE'||end!==buffer.byteLength)throw Error('INVALID_RIFF');
    let fmt=null,data=null,p=12;
    while(p+8<=end){
      const kind=str(p,4),size=d.getUint32(p+4,true),start=p+8,next=start+size+(size%2);
      if(next>end)throw Error('TRUNCATED_CHUNK');
      if(kind==='fmt '){
        if(fmt||size<16)throw Error('INVALID_FMT');
        fmt={code:d.getUint16(start,true),channels:d.getUint16(start+2,true),rate:d.getUint32(start+4,true),byteRate:d.getUint32(start+8,true),align:d.getUint16(start+12,true),bits:d.getUint16(start+14,true)};
      }
      if(kind==='data'){if(data)throw Error('MULTIPLE_DATA_CHUNKS');data={start,size};}
      p=next;
    }
    if(p!==end||!fmt||!data||fmt.code!==1||fmt.bits!==16||![1,2].includes(fmt.channels)||fmt.rate<8000||fmt.rate>192000||fmt.align!==2*fmt.channels||fmt.byteRate!==fmt.rate*fmt.align||data.size===0||data.size%fmt.align)throw Error('SUPPORTED_ONLY_PCM16_MONO_STEREO');
    const frames=data.size/fmt.align,channels=Array.from({length:fmt.channels},()=>({peak:0,sumSquares:0,nearFullScaleSamples:0}));
    for(let i=0;i<frames;i++){
      for(let c=0;c<fmt.channels;c++){
        const sample=d.getInt16(data.start+i*fmt.align+2*c,true)/32768,a=Math.abs(sample),m=channels[c];
        if(a>m.peak)m.peak=a;
        m.sumSquares+=sample*sample;
        if(a>=0.999)m.nearFullScaleSamples++;
      }
    }
    const db=n=>n===0?null:Number((20*Math.log10(n)).toFixed(2));
    return {format:'PCM WAV 16-bit',channels:fmt.channels,sampleRateHz:fmt.rate,frames,durationSeconds:Number((frames/fmt.rate).toFixed(4)),bytes:buffer.byteLength,measurements:channels.map((m,i)=>({channel:i+1,peakDbFS:db(m.peak),rmsDbFS:db(Math.sqrt(m.sumSquares/frames)),nearFullScaleSamples:m.nearFullScaleSamples,silent:m.peak===0})),limitations:'Sample peak and RMS only; not true peak, LUFS, clipping proof, mastering, intelligibility or a release decision.'};
  }
  function createManifest(input){
    if(!input||typeof input!=='object')throw Error('INVALID_MANIFEST');
    const attestations=Object.fromEntries(GATES.map(k=>[k,input.attestations?.[k]===true]));
    const source=typeof input.source==='string'?input.source.trim().slice(0,500):'';
    const audio=input.audio&&typeof input.audio==='object'?input.audio:null;
    const hash=typeof input.sha256==='string'&&/^[0-9a-f]{64}$/.test(input.sha256)?input.sha256:null;
    const ready=!!audio&&!!hash&&!!source&&Object.values(attestations).every(Boolean);
    return {schema:'wpa-ame-review/1.0',sourceReference:source||null,audioMetrics:audio,sha256:hash,attestations,attestationBasis:'USER_DECLARED_NOT_INDEPENDENTLY_VERIFIED',reviewState:ready?'REVIEW_CANDIDATE':'INCOMPLETE',humanGate:'HOLD',publicationApproved:false,salesActive:false,voiceModelActive:false,webRtcActive:false,rawAudioIncluded:false};
  }
  function rankCampaigns(rows=CAMPAIGNS){
    if(!Array.isArray(rows))throw Error('INVALID_CAMPAIGNS');
    const ids=new Set(),tabs=new Set(['studio','production','viral','voice','protocol','room','delivery','content']),channels=new Set(['youtube','linkedin','instagram','facebook']);
    return rows.map(r=>{
      if(!r||!/^AM-\d{2}$/.test(r.id)||ids.has(r.id)||!tabs.has(r.tab)||!channels.has(r.channel)||!['mk','en','sq'].every(k=>typeof r[k]==='string'&&r[k].trim())||!Array.isArray(r.scores)||r.scores.length!==5||!r.scores.every(x=>Number.isInteger(x)&&x>=0&&x<=5))throw Error('INVALID_CAMPAIGN');
      ids.add(r.id);
      const url=new URL('https://worldprotocolacademy.mk/audio-media-engine.html');
      url.search=new URLSearchParams({utm_source:r.channel,utm_medium:'organic_social',utm_campaign:'wpa_audio_media_growth_r01',utm_content:r.id.toLowerCase()});url.hash=r.tab;
      return {...r,score:r.scores.reduce((s,x,i)=>s+x*WEIGHTS[i]/5,0),scoreBasis:'EDITORIAL_ESTIMATE_NOT_MEASURED_DEMAND',draftUrl:url.href,state:'HUMAN_GATE_HOLD',gates:{source:false,rights:false,voiceConsent:false,copyApproved:false,destinationVerified:false,publicationApproved:false},metrics:{impressions:null,visits:null,qualifiedEnquiries:null,orders:null,netRevenue:null},autoPublish:false,autoOutreach:false,paidSpend:0,salesActive:false};
    }).sort((a,b)=>b.score-a.score||a.id.localeCompare(b.id));
  }
  function unitEconomics(input){
    const keys=['units','price','variableCost','feePercent','fixedFee','fixedCosts'];
    if(!input||!keys.every(k=>typeof input[k]==='number'&&Number.isFinite(input[k])&&input[k]>=0&&input[k]<=1e9)||!Number.isSafeInteger(input.units)||input.feePercent>100)throw Error('INVALID_ECONOMICS');
    const contribution=input.price*(1-input.feePercent/100)-input.variableCost-input.fixedFee;
    const round=x=>Math.round((x+Number.EPSILON)*100)/100;
    return {gross:round(input.units*input.price),contributionPerUnit:round(contribution),estimatedBalanceBeforeTax:round(input.units*contribution-input.fixedCosts),breakEvenUnits:contribution>0?Math.ceil(input.fixedCosts/contribution):null,currency:'EUR',basis:'HYPOTHETICAL_NOT_OFFER_OR_FORECAST',salesActive:false};
  }
  function bind(doc){
    const q=id=>doc.getElementById(id);
    const file=q('ameWavFile'),out=q('ameWavResult'),state=q('ameReviewResult');
    if(!file||!out||!state)return;
    let current=null,sha=null,revision=0,playUrl=null;
    const player=q('ameWavPlayer');
    function clearPlayer(){player.pause();player.removeAttribute('src');player.load();if(playUrl){URL.revokeObjectURL(playUrl);playUrl=null;}}
    function resetAttestations(){GATES.forEach(k=>{q('ameGate-'+k).checked=false;});}
    const download=(filename,obj)=>{
      const url=URL.createObjectURL(new Blob([JSON.stringify(obj,null,2)+'\n'],{type:'application/json'}));
      const a=doc.createElement('a');a.href=url;a.download=filename;a.click();setTimeout(()=>URL.revokeObjectURL(url),1000);
    };
    function clearReview(){state.textContent='HUMAN GATE HOLD';}
    function invalidate(){revision++;current=null;sha=null;clearPlayer();resetAttestations();q('ameSource').value='';out.textContent='Select a PCM WAV file / Изберете PCM WAV датотека / Zgjidhni një skedar PCM WAV';q('ameWavAnalyze').disabled=false;clearReview();}
    file.addEventListener('change',invalidate);
    q('ameWavAnalyze').addEventListener('click',async()=>{
      const chosen=file.files[0],run=++revision;current=null;sha=null;clearPlayer();resetAttestations();clearReview();
      if(!chosen||chosen.size>MAX_BYTES){out.textContent='Select one WAV file, maximum 32 MiB.';return;}
      q('ameWavAnalyze').disabled=true;out.textContent='Local inspection…';
      try{
        const bytes=await chosen.arrayBuffer();
        const metrics=inspectWav(bytes);
        const digest=globalThis.crypto?.subtle?await globalThis.crypto.subtle.digest('SHA-256',bytes).catch(()=>null):null;
        if(run!==revision)return;
        playUrl=URL.createObjectURL(chosen);player.src=playUrl;
        current=metrics;sha=digest?Array.from(new Uint8Array(digest),n=>n.toString(16).padStart(2,'0')).join(''):null;
        out.textContent=JSON.stringify({metrics,sha256:sha,hashStatus:sha?'COMPUTED_LOCALLY':'UNAVAILABLE'},null,2);
      }catch(e){if(run===revision)out.textContent='HOLD — '+String(e.message||e);}
      finally{if(run===revision)q('ameWavAnalyze').disabled=false;}
    });
    function manifest(){return createManifest({audio:current,sha256:sha,source:q('ameSource').value,attestations:Object.fromEntries(GATES.map(k=>[k,q('ameGate-'+k).checked]))});}
    q('ameSource').addEventListener('input',()=>{resetAttestations();clearReview();});
    GATES.forEach(k=>q('ameGate-'+k).addEventListener('change',clearReview));
    q('ameReview').addEventListener('click',()=>{state.textContent=JSON.stringify(manifest(),null,2);});
    q('ameManifestExport').addEventListener('click',()=>download('wpa-ame-review-r01.json',manifest()));
    const growth=q('ameGrowthOutput');
    function plan(){
      const ranked=rankCampaigns(),language=q('ameGrowthLang').value;
      growth.textContent=ranked.map(x=>x.score+'/100 · '+x.id+' · '+x.channel+' · '+x[language]+'\n'+x.draftUrl+'\n'+x.state).join('\n\n');
      return ranked;
    }
    q('ameRank').addEventListener('click',plan);
    q('ameGrowthLang').addEventListener('change',plan);
    q('ameGrowthExport').addEventListener('click',()=>download('wpa-ame-growth-r01.json',{schema:'wpa-audio-media-growth/1.0',state:'DRAFT_ONLY',weights:WEIGHTS,campaigns:plan()}));
    q('ameEconomics').addEventListener('click',()=>{
      try{
        const keys=['units','price','variableCost','feePercent','fixedFee','fixedCosts'];
        const input=Object.fromEntries(keys.map(k=>[k,q('ameE-'+k).value.trim()===''?NaN:Number(q('ameE-'+k).value)]));
        q('ameEconomicsOutput').textContent=JSON.stringify(unitEconomics(input),null,2);
      }catch(e){q('ameEconomicsOutput').textContent='Enter valid hypothetical numbers in every field / Внесете валидни хипотетички вредности.';}
    });
  }
  return Object.freeze({MAX_BYTES,inspectWav,createManifest,rankCampaigns,unitEconomics,bind});
});
