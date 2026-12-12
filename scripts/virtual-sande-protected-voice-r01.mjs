/* Protected pilot: explicit on-device speech only; no audio upload or automatic send. */
export const MAX_RECORD_MS=120000,MAX_RECORD_BYTES=8*1024*1024;
export function chooseLocalVoice(voices,lang){
 const base=lang.toLowerCase().split('-')[0],v=Array.from(voices||[]).filter(x=>x?.localService===true&&typeof x.lang==='string');
 return v.find(x=>x.lang.toLowerCase()===lang.toLowerCase())||v.find(x=>x.lang.toLowerCase().split('-')[0]===base)||null;
}
export function speechParts(text,max=800){
 if(typeof text!=='string'||!Number.isInteger(max)||max<100||max>1000)throw Error('INVALID_SPEECH_TEXT');
 const a=Array.from(text);let result=[];for(let i=0;i<a.length;){let end=Math.min(a.length,i+max);if(end<a.length){let j=end;while(j>i+Math.floor(max/2)&&!/\s/u.test(a[j-1]))j--;if(j>i+Math.floor(max/2))end=j;}result.push(a.slice(i,end).join(''));i=end;}return result;
}
export async function localRecognitionAvailable(R,lang){
 if(typeof R!=='function'||typeof R.available!=='function')return false;
 try{return (await R.available({langs:[lang],processLocally:true}))==='available';}catch{return false;}
}
export function recordingWithinLimit(bytes,elapsed){return Number.isFinite(bytes)&&bytes>=0&&bytes<=MAX_RECORD_BYTES&&Number.isFinite(elapsed)&&elapsed>=0&&elapsed<=MAX_RECORD_MS;}
export function mountProtectedVoice(panel){
 if(!panel||panel.querySelector('[data-wpa-protected-voice]'))return null;
 const input=panel.querySelector('#wpaPublicVsInput'),form=panel.querySelector('#wpaPublicVsForm');
 if(!input||!form)return null;
 const en=document.documentElement.lang.toLowerCase().startsWith('en'),lang=en?'en-GB':'mk-MK',tr=(a,b)=>en?b:a;
 const root=document.createElement('section');root.dataset.wpaProtectedVoice='r01';
 root.style.cssText='padding:8px 10px;background:#f5f0e0;color:#132844;border-top:1px solid #bcae87;font:12px/1.5 system-ui,sans-serif;flex-shrink:0;max-height:150px;overflow:auto';
 const p=document.createElement('p');p.textContent=tr('Гласовен пилот: само локално препознавање и локален глас ако се достапни. Диктатот не се испраќа автоматски. Снимката не се испраќа до ВИ.','Voice pilot: on-device recognition and local voice only, when available. Dictation is not sent automatically. Recordings are never uploaded.');p.style.margin='0 0 5px';
 const status=document.createElement('div');status.setAttribute('role','status');status.setAttribute('aria-live','polite');
 const row=document.createElement('div');row.style.cssText='display:flex;gap:6px;flex-wrap:wrap';
 function button(label,action){const b=document.createElement('button');b.type='button';b.textContent=label;b.dataset.wpaAction=action;b.style.cssText='border:1px solid #bcae87;border-radius:6px;background:white;color:#132844;padding:5px 8px;cursor:pointer';row.append(b);return b;}
 const mic=button(tr('Диктирај','Dictate'),'protected-dictate'),speak=button(tr('Читај ги одговорите','Read replies'),'protected-read'),record=button(tr('Сними аудио','Record audio'),'protected-record'),stop=button(tr('Стоп глас','Stop voice'),'protected-stop'),discard=button(tr('Избриши снимка','Discard recording'),'protected-discard');
 speak.setAttribute('aria-pressed','false');discard.disabled=true;
 const audio=document.createElement('audio');audio.controls=true;audio.preload='none';audio.hidden=true;audio.style.cssText='width:100%;max-width:360px';
 const link=document.createElement('a');link.hidden=true;link.textContent=tr('Зачувај локална снимка','Save local recording');
 root.append(p,row,status,audio,link);form.before(root);
 let generation=0,recognizer=null,reading=false,latest='',recording=null,media=null,blobUrl=null,timer=null,pending=false;
 const R=window.SpeechRecognition||window.webkitSpeechRecognition,synth=window.speechSynthesis;
 const say=x=>{status.textContent=x;};
 function releaseMedia(){if(media){for(const t of media.getTracks())t.stop();media=null;}}
 function stopRecognition(){const r=recognizer;recognizer=null;try{r?.abort();}catch{}mic.disabled=false;mic.textContent=tr('Диктирај','Dictate');}
 function stopReading(){reading=false;speak.setAttribute('aria-pressed','false');synth?.cancel();}
 function deleteRecording(){if(blobUrl){URL.revokeObjectURL(blobUrl);blobUrl=null;}audio.pause();audio.removeAttribute('src');audio.load();audio.hidden=true;link.removeAttribute('href');link.hidden=true;discard.disabled=true;}
 function finishRecord(keep=true){
  if(recording){const r=recording;recording=null;r.keep=keep;try{if(r.rec.state!=='inactive')r.rec.stop();}catch{r.keep=false;releaseMedia();} }
  clearTimeout(timer);timer=null;releaseMedia();record.textContent=tr('Сними аудио','Record audio');record.disabled=false;
 }
 function stopVoice(){generation++;pending=false;stopRecognition();stopReading();finishRecord(false);audio.pause();}
 function speakText(text){
  if(!synth||!text||recognizer||recording||pending)return;
  const v=chooseLocalVoice(synth.getVoices(),lang);
  if(!v){stopReading();say(tr('Нема соодветен локален македонски глас. Одговорот останува текстуален.','No matching local English voice. The text reply remains available.'));return;}
  synth.cancel();
  for(const part of speechParts(text)){const u=new SpeechSynthesisUtterance(part);u.lang=lang;u.voice=v;u.onerror=()=>{stopReading();say(tr('Локалниот говор не успеа.','Local speech failed.'));};synth.speak(u);}
 }
 mic.onclick=async()=>{
  if(recognizer){stopRecognition();return;}
  if(pending||recording)return;
  stopReading();const run=++generation;pending=true;mic.disabled=true;
  try{
   if(!await localRecognitionAvailable(R,lang)){if(run===generation)say(tr('Локалното препознавање не е достапно за овој јазик. Користете тастатура.','On-device recognition unavailable for this language. Type instead.'));return;}
   if(run!==generation)return;
   const r=new R();if(!('processLocally' in r))throw Error('LOCAL_RECOGNITION_UNAVAILABLE');
   r.processLocally=true;if(r.processLocally!==true)throw Error('LOCAL_RECOGNITION_UNAVAILABLE');
   r.lang=lang;r.interimResults=false;r.continuous=false;recognizer=r;mic.textContent=tr('Стоп диктат','Stop dictation');
   r.onresult=e=>{if(run!==generation||recognizer!==r)return;const transcript=Array.from(e.results).filter(x=>x.isFinal!==false).map(x=>x[0]?.transcript||'').join(' '),next=(input.value+' '+transcript).trim();if(next.length>input.maxLength){say(tr('Диктатот е предолг.','Dictation exceeds input limit.'));return;}input.value=next;input.dispatchEvent(new Event('input',{bubbles:true}));input.focus();say(tr('Проверете го текстот и притиснете Испрати кога сте подготвени.','Review the text and press Send when ready.'));};
   r.onerror=()=>{if(run===generation)say(tr('Препознавањето е прекинато.','Recognition stopped.'));};
   r.onend=()=>{if(recognizer===r){recognizer=null;mic.textContent=tr('Диктирај','Dictate');}};
   r.start();
  }catch{if(run===generation){stopRecognition();say(tr('Локалниот микрофон не е достапен.','On-device microphone unavailable.'));}}
  finally{if(run===generation){pending=false;mic.disabled=false;}}
 };
 speak.onclick=()=>{if(reading){stopReading();return;}if(!synth||!chooseLocalVoice(synth.getVoices(),lang)){say(tr('Нема соодветен локален глас.','No matching local voice.'));return;}if(recording||pending)return;stopRecognition();reading=true;speak.setAttribute('aria-pressed','true');if(latest)speakText(latest);};
 record.onclick=async()=>{
  if(recording){finishRecord(true);return;}
  if(pending)return;
  if(!navigator.mediaDevices?.getUserMedia||typeof MediaRecorder!=='function'){say(tr('Локалното снимање не е достапно.','Local recording unavailable.'));return;}
  if(blobUrl&&!window.confirm(tr('Да се замени постојната локална снимка?','Replace the current local recording?')))return;
  stopVoice();const run=++generation;pending=true;record.disabled=true;
  try{
   const stream=await navigator.mediaDevices.getUserMedia({audio:true,video:false});if(run!==generation){stream.getTracks().forEach(t=>t.stop());return;}
   media=stream;const rec=new MediaRecorder(stream),state={rec,keep:true,parts:[],bytes:0,started:Date.now()};
   recording=state;
   rec.ondataavailable=e=>{if(!state.keep||run!==generation)return;state.bytes+=e.data.size;if(state.bytes>MAX_RECORD_BYTES){state.keep=false;finishRecord(false);say(tr('Снимката го надмина ограничувањето од 8 MiB.','Recording exceeded 8 MiB and was discarded.'));return;}if(e.data.size)state.parts.push(e.data);};
   rec.onerror=()=>{if(run===generation){state.keep=false;finishRecord(false);say(tr('Снимањето не успеа.','Recording failed.'));}};
   rec.onstop=()=>{if(run!==generation||!state.keep||!state.bytes)return;deleteRecording();const mime=rec.mimeType||state.parts[0]?.type||'application/octet-stream';const blob=new Blob(state.parts,{type:mime});if(blob.size>MAX_RECORD_BYTES)return;blobUrl=URL.createObjectURL(blob);audio.src=blobUrl;audio.hidden=false;link.href=blobUrl;link.download='virtual-sande-local-recording.'+(mime.includes('mp4')?'m4a':mime.includes('ogg')?'ogg':mime.includes('webm')?'webm':'audio');link.hidden=false;discard.disabled=false;say(tr('Снимката е локална. Преслушајте ја или зачувајте ја.','Recording is local. Listen or save it.'));};
   rec.start(500);record.textContent=tr('Заврши снимање','Finish recording');timer=setTimeout(()=>{if(recording===state)finishRecord(true);},MAX_RECORD_MS);say(tr('Се снима локално: до 120 секунди и 8 MiB.','Recording locally: up to 120 seconds and 8 MiB.'));
  }catch{if(run===generation){finishRecord(false);say(tr('Микрофонот или снимањето не се достапни.','Microphone or recording unavailable.'));}}
  finally{if(run===generation){pending=false;record.disabled=false;}}
 };
 stop.onclick=()=>{stopVoice();say(tr('Гласот е запрен.','Voice stopped.'));};
 discard.onclick=()=>{stopVoice();deleteRecording();say(tr('Локалната снимка е отстранета.','Local recording removed.'));};
 panel.addEventListener('wpa-private-answer',e=>{if(typeof e.detail?.answer==='string'){latest=e.detail.answer;if(reading)speakText(latest);}});
 panel.querySelector('#wpaPublicVsClear')?.addEventListener('click',()=>{stopVoice();deleteRecording();latest='';say('');});
 window.addEventListener('pagehide',()=>{stopVoice();deleteRecording();latest='';});
 return {stopVoice};
}
