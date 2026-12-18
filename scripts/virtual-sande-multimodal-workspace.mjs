import {createPrivateWorkspaceClient,planStartup} from './virtual-sande-private-workspace-client.mjs';
const abortError=()=>new DOMException('Aborted','AbortError');
export function mountMultimodalWorkspace(panel,preview){
 if(document.querySelector('meta[name="wpa-private-workspace-only"]')?.content!=='true'||!preview?.getFiles)return null;
 const client=createPrivateWorkspaceClient({configuredPath:document.querySelector('meta[name="wpa-private-workspace-api"]')?.content||''});
 const en=document.documentElement.lang.toLowerCase().startsWith('en');
 const t=en?{
 title:'Protected multimodal pilot',consent:'I consent to sending the question, selected synthetic files and recent conversation to the configured processing providers. No confidential data.',
 corpus:'Optional public WPA search topic (no private data)',corpusConsent:'Search the public WPA corpus using this separate query only.',note:'Images up to 5 MiB; other supported files up to 15 MiB. Video and audio file analysis is not supported. Still frames and supplied transcripts are separate inputs. Each question processes the selected files again. Stop cancels browser requests, not necessarily already running provider work.',
 progress:'Processing',synthesis:'Preparing evidence synthesis',coverage:'Evidence coverage',sources:'Retrieved WPA excerpts (not independently verified)',noSources:'No WPA verification performed: no matching excerpts or no search requested.',limit:'Visual reports and extracted text are not certified OCR or full page-level verification. Human review required.',complete:'Selected file processing completed.',error:'Processing stopped or failed. No public fallback.',method:{vision_observation_not_verified_ocr:'Model visual observations, unverified',provider_extraction_not_page_verified:'Extracted text, page coverage unverified',utf8_text:'UTF-8 text'}
 }:{
 title:'Заштитен мултимодален пилот',consent:'Се согласувам прашањето, избраните синтетички датотеки и последниот контекст да се испратат до конфигурираните сервиси за обработка. Без доверливи податоци.',
 corpus:'Изборна јавна тема за пребарување во WPA (без приватни податоци)',corpusConsent:'Пребарај го јавниот корпус на WPA само со ова одделно прашање.',note:'Слики до 5 MiB; други поддржани датотеки до 15 MiB. Анализа на видео и аудиодатотеки не е поддржана. Статичните кадри и доставените транскрипти се одделни влезови. Секое прашање повторно ги обработува избраните датотеки. Стоп ги прекинува барањата од прелистувачот, но не нужно започнатата серверска обработка.',
 progress:'Се обработува',synthesis:'Се подготвува синтеза на доказите',coverage:'Опфат на доказите',sources:'Пронајдени исечоци од WPA (без независна проверка)',noSources:'Нема WPA верификација: нема соодветни исечоци или не е побарано пребарување.',limit:'Визуелните извештаи и извлечениот текст не се сертифициран OCR ниту целосна проверка по страници. Потребна е човечка проверка.',complete:'Завршена обработка на избраните датотеки.',error:'Обработката е запрена или неуспешна. Нема пренасочување кон јавниот сервис.',method:{vision_observation_not_verified_ocr:'Моделски визуелни опсервации, непроверени',provider_extraction_not_page_verified:'Извлечен текст, непроверен опфат по страници',utf8_text:'UTF-8 текст'}
 };
 const el=(tag,value)=>{const e=document.createElement(tag);if(value!==undefined)e.textContent=value;return e;};
 const root=el('section');root.dataset.wpaMultimodal='rc3';root.style.cssText='padding:8px 10px;background:#f5f0e0;color:#132844;border-top:1px solid #bcae87;font:12px/1.5 system-ui,sans-serif;max-height:180px;overflow:auto;flex-shrink:0';
 const check=label=>{const box=el('input');box.type='checkbox';const wrap=el('label');wrap.style.display='block';wrap.append(box,document.createTextNode(' '+label));return [box,wrap];};
 const [consent,consentLabel]=check(t.consent),[corpusConsent,corpusLabel]=check(t.corpusConsent);
 const [openaiConsent,openaiLabel]=check(en?'I separately approve sending synthetic, non-confidential input and extracted excerpts to OpenAI for GPT processing.':'Одделно одобрувам испраќање синтетички, недоверливи влезови и извлечени извадоци до OpenAI за GPT-обработка.');
 const query=el('input');query.type='text';query.maxLength=250;query.placeholder=t.corpus;query.setAttribute('aria-label',t.corpus);query.style.cssText='width:100%;box-sizing:border-box;margin:5px 0;padding:5px';
 const mode=el('select');mode.setAttribute('aria-label',en?'Response mode':'Начин на одговор');
 for(const [value,label] of [['auto',en?'Automatic task routing':'Автоматски избор'],['conversation',en?'Natural conversation':'Природен разговор'],['schematic',en?'Structured / schematic':'Структуриран / шематски'],['synthesis',en?'Constructive synthesis':'Конструктивна синтеза'],['operations',en?'WPA operating review (one non-confidential packet)':'WPA мотори, синтеза и самоодржливост (еден недоверлив пакет)'],['comparison',en?'Compare two text versions (old, then new)':'Спореди две текстуални верзии (стара, па нова)'],['analysis',en?'Evidence analysis and synthesis':'Анализа и синтеза'],['authoring',en?'Authoring / substantive draft':'Авторска изработка'],['review',en?'Critical review and revision':'Критичка проверка и ревизија']]){const o=el('option',label);o.value=value;mode.append(o);}
 const status=el('div');status.setAttribute('role','status');
 const startup=el('details');startup.dataset.wpaStartup='r01';
 const startupStatus=el('div');startupStatus.setAttribute('role','status');
 const refresh=el('button',en?'Check engines':'Провери ги моторите');refresh.type='button';
 startup.append(el('summary',en?'Engine readiness':'Подготвеност на моторите'),startupStatus,refresh);
 const names=en?{conversation:'Conversation',text_file:'Text files',document:'Documents',vision:'Images',corpus:'WPA corpus',synthesis:'Synthesis'}:{conversation:'Разговор',text_file:'Текстуални датотеки',document:'Документи',vision:'Слики',corpus:'WPA корпус',synthesis:'Синтеза'};
 function showReport(report){
  startupStatus.replaceChildren();
  if(!report){startupStatus.textContent=en?'Not checked / unavailable. No provider probe.':'Непроверено / недостапно. Без повик кон ВИ-модел.';return;}
  startupStatus.append(el('div',(en?'Provider: ':'Давател: ')+report.provider+' — '+(en?'configuration only, no live test':'само конфигурација, без тест во живо')));
  for(const [key,label] of Object.entries(names)){
   const g=report.engines[key];startupStatus.append(el('div',label+': '+(g.state==='BLOCKED'?(en?'Blocked':'Блокирано')+' ['+g.reason+']':(en?'Configured':'Конфигурирано'))));
  }
 }
 showReport(null);
 refresh.onclick=async()=>{refresh.disabled=true;try{showReport(await client.readiness());}catch{showReport(null);}finally{refresh.disabled=false;}};
 root.append(el('strong',t.title),startup,mode,consentLabel,openaiLabel,el('div',t.note),query,corpusLabel,status);
 panel.querySelector('#wpaPublicVsForm').before(root);
 const changed=()=>{panel.dispatchEvent(new Event('wpa-private-input-changed'));};
 mode.onchange=()=>{consent.checked=false;changed();};consent.onchange=corpusConsent.onchange=openaiConsent.onchange=changed;query.oninput=()=>{corpusConsent.checked=false;changed();};
 const ready=()=>client.configured&&consent.checked&&(!query.value.trim()||corpusConsent.checked);
 let generation=0;
 function reset(){generation++;consent.checked=false;openaiConsent.checked=false;corpusConsent.checked=false;query.value='';mode.value='auto';status.textContent='';}
 panel.querySelector('#wpaPublicVsClear')?.addEventListener('click',reset);
 panel.addEventListener('wpa-private-input-changed',()=>{generation++;status.textContent='';});
 async function analyze({question,history,signal}){
  if(!ready())throw Error('CONSENT_REQUIRED');
  const gptApproved=openaiConsent.checked,files=preview.getFiles(),corpus=query.value.trim(),approved=corpusConsent.checked,taskMode=mode.value,run=++generation;
  const controller=new AbortController(),cancel=()=>controller.abort();
  if(signal?.aborted)cancel();else signal?.addEventListener('abort',cancel,{once:true});
  const timer=setTimeout(cancel,300000);
  function verify(){if(controller.signal.aborted||run!==generation||!ready())throw abortError();}
  const docs=[];
  try{
   if(taskMode==='comparison'&&(files.length!==2||files.some(f=>!/\.(txt|md|markdown|csv|json|pdf|docx)$/i.test(f.name))))throw Error('COMPARISON_REQUIRES_TWO_VERSIONS');
   if(taskMode==='operations'&&(files.length!==1||!files[0].name.endsWith('.json')||files[0].size>6000||corpus))throw Error('OPERATING_PACKET_REQUIRED');
   verify();status.textContent=en?'Checking engine configuration':'Проверка на конфигурацијата на моторите';
   const preflight=await client.readiness({signal:controller.signal});
   verify();showReport(preflight);
   const plan=planStartup(preflight,files,!!corpus);
   if(!plan.ready)throw Error(plan.reason);
   if(preflight.provider==='openai'&&!gptApproved)throw Error('OPENAI_CONSENT_REQUIRED');
   for(let i=0;i<files.length;i++){
    verify();status.textContent=t.progress+' '+(i+1)+'/'+files.length+' — '+files[i].name;
    docs.push(await client.convert(files[i],{question,signal:controller.signal,openaiConsent:gptApproved}));
   }
   verify();status.textContent=t.synthesis;
   const data=await client.analyze({question,documents:docs,history,lang:en?'en':'mk',signal:controller.signal,taskMode,publicCorpusQuery:corpus,corpusConsent:approved,openaiConsent:gptApproved});
   verify();
   if(data.coverage.length!==docs.length||docs.some(d=>!data.coverage.some(c=>c.id===d.id&&c.sha256===d.sha256)))throw Error('COVERAGE_MISMATCH');
   if(data.profile_version==='WPA_VS_HYBRID_PROFILE_1_0'&&data.presentation==='NATURAL_CONVERSATION'&&docs.length===0&&!corpus&&data.semantic?.status==='TRACE_CHECKED_NOT_FACT_VERIFIED'&&data.semantic.blocks?.length>0&&data.semantic.blocks.every(b=>b.kind==='conversation'&&b.refs?.length===0)){
    status.textContent=(en?'Conversation · provider: ':'Разговор · давател: ')+(data.model_provider||'unreported')+' · '+(data.model||'unreported')+' · '+(en?'Not independently fact-verified.':'Без независна фактографска проверка.');
    return {answer:data.answer,local:false,data};
   }
   const lines=[data.answer,'',(en?'Response provider: ':'Давател на одговорот: ')+(data.model_provider||'unreported')+' · '+(data.model||'unreported'),t.coverage+': '+docs.length+'/'+files.length];
   if(taskMode==='operations'){
    const o=data.operating_review;
    if(!o||o.version!=='WPA_VS_OPERATING_PACKET_R01'||o.human_gate!=='HOLD'||o.source_authenticated!==false||o.source_id!==docs[0].id||o.sha256!==docs[0].sha256||o.self_sustaining_proven!==false)throw Error('OPERATING_PACKET_RESPONSE_INVALID');
    lines.push('',(en?'Operating review: ':'Оперативен преглед: ')+o.status,(en?'Summary only; origin not authenticated. Private actuals excluded. Human Gate: HOLD.':'Само резиме; потеклото не е автентицирано. Приватните финансиски податоци не се вклучени. Човечка порта: HOLD.'));
   }
   if(taskMode==='comparison'){
    const c=data.comparison;
    if(!c||c.version!=='WPA_VS_TEXT_COMPARISON_R01'||c.old_id!==docs[0].id||c.new_id!==docs[1].id||c.extracted_text_roundtrip_verified!==true||c.automatic_merge!==false||c.human_gate!=='HOLD')throw Error('COMPARISON_REPORT_INVALID');
    lines.push('',en?'Deterministic version comparison (extracted text, not original file verification)':'Детерминистичка споредба (извлечен текст, не проверка на оригиналната датотека)',(en?'Changed ranges: ':'Променети опсези: ')+c.changed_ranges+'; '+(en?'old / new characters: ':'стара / нова верзија, знаци: ')+c.old_chars+'/'+c.new_chars+'; '+(en?'granularity: ':'грануларност: ')+c.granularity);
    for(const r of c.ranges.filter(r=>r.kind==='changed').slice(0,12))lines.push('• '+r.old_start+'–'+r.old_end+' → '+r.new_start+'–'+r.new_end);
    if(c.changed_ranges>12)lines.push(en?'First 12 changed ranges shown.':'Прикажани се првите 12 променети опсези.');
    lines.push(en?'No automatic merge; Human Gate required.':'Нема автоматско спојување; задолжителна Човечка порта.');
   }
   for(const c of data.coverage)lines.push('• ['+c.id+'] '+c.name+' — '+(t.method[c.method]||c.method)+'; '+c.selected_chars+'/'+c.chars+' '+(en?'extracted characters':'извлечени знаци')+'; SHA-256: '+c.sha256);
   if(Array.isArray(data.corpus)&&data.corpus.length){lines.push('',t.sources+':');for(const c of data.corpus)lines.push('• ['+c.id+'] '+(c.author||'')+' — '+(c.title||'')+(c.bibliography_id?' ('+c.bibliography_id+')':'')+'; '+(en?'file locator: ':'локатор на датотека: ')+c.source+' — '+c.excerpt);}
   else lines.push('',t.noSources);
   if(data.source_selection){const s=data.source_selection;lines.push('',(en?'Bounded corpus results; author excerpts / other library excerpts: ':'Ограничени резултати од корпусот; извадоци од авторот / од други автори: ')+s.author_excerpts+'/'+s.library_excerpts);}
   lines.push(en?'External search was not performed.':'Не е извршено пребарување надвор од WPA.','',t.limit);status.textContent=data.semantic?.status==='ABSTAINED_INVALID_MODEL_OUTPUT'?(en?'Answer withheld pending evidence/language review.':'Одговорот е задржан поради потреба од доказна или јазична проверка.'):t.complete;
   return {answer:lines.join('\n'),local:false,data};
  }catch(e){if(run===generation)status.textContent=t.error;throw e;}
  finally{clearTimeout(timer);signal?.removeEventListener('abort',cancel);if(run===generation){consent.checked=false;openaiConsent.checked=false;corpusConsent.checked=false;}}
 }
 return {ready,analyze,reset};
}
