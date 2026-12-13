import {PROVIDERS,MODES,mission,makePrompt,validateResponse,synthesize,exportSession,importSession,markdown,handoffDraft} from "./synthesis-r01.mjs";
const $=id=>document.getElementById(id),qsa=s=>[...document.querySelectorAll(s)];
let current=null,responses={},mode="balanced",active=null,epoch=0,pendingHandoff=null;
const say=(s)=>{$("status").textContent=s;};
function selected(){return qsa("#providerSelector input:checked").map(x=>x.value);}
function draft(){return mission({question:$("universalPrompt").value,mode,providers:selected(),issues:$("issues").value.split("\n").filter(x=>x.trim()),lang:$("language").value});}
function same(a,b){return a&&b&&a.question===b.question&&a.mode===b.mode&&a.lang===b.lang&&JSON.stringify(a.providers)===JSON.stringify(b.providers)&&JSON.stringify(a.issues)===JSON.stringify(b.issues);}
function lock(){epoch++;current=null;responses={};active=null;$("answer").value="";$("model").value="";$("positions").replaceChildren();$("promptPreview").value="";$("handoffPreview").textContent="";$("handoffPreviewBtn").disabled=true;$("handoffOpenBtn").disabled=true;pendingHandoff=null;$("entry").hidden=true;$("advisorCards").replaceChildren();$("report").textContent="";$("plan").textContent="";$("exportJson").disabled=true;$("exportMarkdownBtn").disabled=true;$("saveSessionBtn").disabled=true;$("generateConsensusBtn").disabled=true;say("Mission changed. Build the new plan before entering responses. / Мисијата е изменета.");}
function ensure(){if(!same(current,draft())){lock();throw Error("BUILD_CURRENT_MISSION_FIRST");}return current;}
function button(label,fn){let b=document.createElement("button");b.type="button";b.className="btn-secondary";b.textContent=label;b.addEventListener("click",guard(fn));return b;}
function guard(fn){return async()=>{try{await fn();}catch(e){say("HOLD — "+String(e.message||e));}};}
function showPlan(){
 const p=current.plan;
 $("plan").textContent=JSON.stringify({orchestrator:current.orchestrator_version,mode:p.mode,mission_class:p.mission_class,wpaws_agents:p.wpaws_agents,council_seats_planned:p.council_seats.length,connected_outputs:p.connected_outputs,required_gates:p.required_gates,release_status:p.release_status},null,2);
}
function drawCards(){
 $("advisorCards").replaceChildren();
 for(const [id,name] of Object.entries(PROVIDERS)){
  const card=document.createElement("section");card.className="ai-card";
  const h=document.createElement("h3");h.textContent=name;card.append(h);
  const p=document.createElement("p");p.textContent=!current.providers.includes(id)?"Not selected":responses[id]?"User-pasted response recorded · attribution unverified":"Awaiting manually supplied answer · no API connection";card.append(p);
  if(current.providers.includes(id)){
   card.append(button("Copy advisor prompt / Копирај задача",async()=>{const m=ensure(),prompt=makePrompt(m,id);$("promptPreview").value=prompt;if(navigator.clipboard?.writeText){try{await navigator.clipboard.writeText(prompt);say("Prompt copied. No request sent.");return;}catch{}}$("promptPreview").focus();$("promptPreview").select();say("Copy the selected prompt manually.");}),button("Enter / edit response · Внеси одговор",()=>edit(id)));
  }
  $("advisorCards").append(card);
 }
 $("generateConsensusBtn").disabled=!Object.keys(responses).length;
 $("handoffPreviewBtn").disabled=!Object.keys(responses).length;
 pendingHandoff=null;$("handoffOpenBtn").disabled=true;$("handoffPreview").textContent="";
 $("exportJson").disabled=false;$("exportMarkdownBtn").disabled=false;$("saveSessionBtn").disabled=false;
}
function build(){const m=draft();epoch++;current=m;responses={};active=null;$("entry").hidden=true;$("report").textContent="";$("promptPreview").value="";showPlan();drawCards();say("Local plan constructed from existing WPA orchestrator. No agent or provider was called.");}
function edit(id){
 const m=ensure();active=id;const r=responses[id];$("entry").hidden=false;$("entryTitle").textContent=PROVIDERS[id]+" — user-supplied response";
 $("answer").value=r?.text||"";$("model").value=r?.model||"";$("positions").replaceChildren();
 for(const i of m.issues){
  const field=document.createElement("fieldset");field.dataset.issue=i.id;
  const legend=document.createElement("legend");legend.textContent=i.id+" · "+i.statement;field.append(legend);
  const prev=r?.positions.find(p=>p.id===i.id);
  const controls=[["stance","Position / Став","select",0],["excerpt","Exact excerpt / Точен цитат","textarea",1000],["source","Original HTTPS source (optional)","input",2000],["locator","Precise locator","input",500],["limitation","Uncertainty / Ограничување","textarea",1000]];
  for(const [key,label,type,max] of controls){
   const l=document.createElement("label");l.textContent=label;const e=document.createElement(type);e.dataset.field=key;if(max)e.maxLength=max;
   if(type==="select"){for(const val of ["not_assessed","supports","opposes","unclear"]){const o=document.createElement("option");o.value=val;o.textContent=val;e.append(o);}}
   e.value=prev?.[key]??(key==="stance"?"not_assessed":"");l.append(e);field.append(l);
  }
  $("positions").append(field);
 }
 $("answer").focus();$("entry").scrollIntoView({block:"start"});
}
function saveResponse(){
 epoch++;
 const m=ensure();if(!active)throw Error("SELECT_ADVISOR");
 const raw={text:$("answer").value,model:$("model").value,received_at:new Date().toISOString(),positions:qsa("#positions fieldset").map(f=>({id:f.dataset.issue,...Object.fromEntries([...f.querySelectorAll("[data-field]")].map(e=>[e.dataset.field,e.value]))}))};
 validateResponse(m,active,raw);responses[active]=raw;active=null;$("entry").hidden=true;$("report").textContent="";drawCards();say("Response recorded locally. No provider identity or facts verified.");
}
function report(){const r=synthesize(ensure(),responses);$("report").textContent=markdown(r);say("Comparison ready for review: "+r.coverage.received+"/"+r.coverage.selected+" responses. Human Gate HOLD.");return r;}
function download(name,body,mime){const u=URL.createObjectURL(new Blob([body],{type:mime}));const a=document.createElement("a");a.href=u;a.download=name;document.body.append(a);a.click();a.remove();setTimeout(()=>URL.revokeObjectURL(u),1000);}
$("sendToAllBtn").addEventListener("click",guard(()=>{if(current&&Object.keys(responses).length&&!window.confirm("Replace the current mission and its responses? Export first."))return;build();}));
$("saveResponse").addEventListener("click",guard(saveResponse));
$("cancelResponse").addEventListener("click",()=>{active=null;$("entry").hidden=true;});
$("generateConsensusBtn").addEventListener("click",guard(report));
$("exportJson").addEventListener("click",guard(()=>download("wpa-multi-ai-review-r01.json",JSON.stringify(report(),null,2),"application/json")));
$("exportMarkdownBtn").addEventListener("click",guard(()=>download("wpa-multi-ai-review-r01.md",markdown(report()),"text/markdown")));
$("saveSessionBtn").addEventListener("click",guard(()=>download("wpa-multi-ai-session-r01.json",JSON.stringify(exportSession(ensure(),responses),null,2),"application/json")));
$("restoreSession").addEventListener("click",guard(async()=>{const f=$("sessionFile").files[0];if(!f||f.size>1500000)throw Error("SELECT_JSON_UNDER_1_5_MB");const ticket=++epoch;const r=importSession(await f.text());if(ticket!==epoch)return;if(current&&Object.keys(responses).length&&!window.confirm("Replace current session?"))return;current=r.mission;responses=r.responses;mode=current.mode;$("universalPrompt").value=current.question;$("issues").value=current.issues.map(x=>x.statement).join("\n");$("language").value=current.lang;for(const e of qsa("#providerSelector input"))e.checked=current.providers.includes(e.value);for(const b of qsa(".mode-btn"))b.setAttribute("aria-pressed",String(b.dataset.mode===mode));active=null;$("entry").hidden=true;$("promptPreview").value="";$("report").textContent="";showPlan();drawCards();say("Session restored; approval flags reconstructed as HOLD.");}));
$("clearAllBtn").addEventListener("click",()=>{if(window.confirm("Clear current mission and responses?")){lock();$("universalPrompt").value="";$("issues").value="";$("promptPreview").value="";$("answer").value="";$("model").value="";$("positions").replaceChildren();}});
for(const e of [$("universalPrompt"),$("issues"),$("language"),...qsa("#providerSelector input")])e.addEventListener("input",()=>{if(current)lock();else epoch++;});
for(const b of qsa(".mode-btn"))b.addEventListener("click",()=>{mode=b.dataset.mode;for(const x of qsa(".mode-btn"))x.setAttribute("aria-pressed",String(x===b));if(current)lock();else epoch++;});
$("legacyDelete").addEventListener("click",guard(()=>{if(window.confirm("Delete old simulation previews from this browser? This cannot be undone.")){localStorage.removeItem("wpa_sessions");say("Old simulation archive removed.");}}));
$("handoffTarget").addEventListener("change",()=>{pendingHandoff=null;$("handoffOpenBtn").disabled=true;$("handoffPreview").textContent="";});
$("handoffPreviewBtn").addEventListener("click",guard(()=>{
 const m=ensure();pendingHandoff=handoffDraft(m,responses,$("handoffTarget").value);
 $("handoffPreview").textContent=JSON.stringify(pendingHandoff.value,null,2);
 $("handoffOpenBtn").disabled=false;
 say("Review the exact summary before local transfer. No response text, evidence URLs or provider request will be sent.");
}));
$("handoffOpenBtn").addEventListener("click",guard(()=>{
 const m=ensure();if(!pendingHandoff)throw Error("PREVIEW_HANDOFF_FIRST");
 const fresh=handoffDraft(m,responses,$("handoffTarget").value,pendingHandoff.value.createdAt??Date.now());
 if(fresh.key!==pendingHandoff.key||JSON.stringify(fresh.value)!==JSON.stringify(pendingHandoff.value))throw Error("HANDOFF_CHANGED_PREVIEW_AGAIN");
 if(!window.confirm("Transfer this displayed summary locally to the selected WPA page? Save your session first; no AI call is authorized."))return;
 if(sessionStorage.getItem(fresh.key)!==null)throw Error("EXISTING_HANDOFF_PENDING_OPEN_TARGET_FIRST");
 sessionStorage.setItem(fresh.key,JSON.stringify(fresh.value));location.href=fresh.path;
}));
lock();
