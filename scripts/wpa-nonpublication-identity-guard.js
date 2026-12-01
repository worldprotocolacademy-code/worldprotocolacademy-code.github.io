/* Non-publication safeguards extracted from August reconciliation; no bibliography rewrites. */
(function(){
  'use strict';
  if(window.__WPA_FINAL_RECONCILIATION_20260826__) return;
  window.__WPA_FINAL_RECONCILIATION_20260826__=true;

  var path=String(window.location.pathname||'/').toLowerCase().replace(/\/+$/,'')||'/';
  var busy=false;
  var replacements=[
    ['Assoc. Prof. Dr. Sande Smiljanov','Sande Smiljanov, Ph.D.'],
    ['Assoc. Prof. Dr Sande Smiljanov','Sande Smiljanov, Ph.D.'],
    ['Assoc. Prof. Sande Smiljanov','Sande Smiljanov, Ph.D.'],
    [' · Вонреден професор',''],
    ['Вонреден професор на International University Europa Prima.','Академска афилијација: International University Europa Prima.'],
    ['Associate Professor at International University Europa Prima.','Docent (Titular), International University Europa Prima – Skopje.'],
    ['Gemini, Claude/Opus,','AI models,'],
    ['Gemini Omni / Video Workflow','Video AI Workflow'],
    ['Claude / Opus Research Workflow','Research AI Workflow'],
    ['Посебна порта за универзитети, библиотеки, дипломатски академии и стратешки институционални партнери на WPA.','Посебна порта за универзитети, библиотеки, дипломатски академии и потенцијални стратешки институционални соработници на WPA.']
  ];
  function textFix(value){
    var out=String(value||'');
    replacements.forEach(function(pair){out=out.split(pair[0]).join(pair[1]);});
    return out;
  }
  function walk(root){
    if(!root||!document.createTreeWalker||typeof NodeFilter==='undefined') return;
    var walker=document.createTreeWalker(root,NodeFilter.SHOW_TEXT,{acceptNode:function(node){
      var p=node.parentNode,tag=p&&p.nodeName?String(p.nodeName).toUpperCase():'';
      return /^(SCRIPT|STYLE|NOSCRIPT|TEXTAREA)$/.test(tag)?NodeFilter.FILTER_REJECT:NodeFilter.FILTER_ACCEPT;
    }}),node;
    while((node=walker.nextNode())){var next=textFix(node.nodeValue);if(next!==node.nodeValue)node.nodeValue=next;}
  }
  function langIsMk(){return String(document.documentElement.lang||'').toLowerCase().indexOf('mk')===0;}
  function setText(sel,mk,en){var el=document.querySelector(sel);if(el){var v=langIsMk()?mk:en;if(el.textContent!==v)el.textContent=v;}}

  function fixHome(){
    if(path!=='/'&&path!=='/index.html') return;
    setText('[data-i18n="a_bibliography.2"]','Доц. д-р Санде Смиљанов · Автор · Истражувач · Креатор на платформата','Sande Smiljanov, Ph.D. · Docent (Titular) · Author · Researcher · Platform Creator');
    var partner=document.querySelector('[data-i18n="a_platform.16"]');
    if(partner){
      var pv=langIsMk()?'Посебна порта за универзитети, библиотеки, дипломатски академии и потенцијални стратешки институционални соработници на WPA.':'A dedicated gateway for universities, libraries, diplomatic academies and prospective institutional collaborators of WPA.';
      if(partner.textContent!==pv)partner.textContent=pv;
    }
  }

  function fixInstitute(){
    if(path!=='/institute.html'&&path!=='/institute') return;
    setText('[data-i18n="institute.tools_hub.ai.text"]','AI модели, аудио, видео, потекло на содржини, AI транспарентност и патоказ за човечка ревизија.','AI models, audio, video, content provenance, AI transparency and human-review workflows.');
    setText('[data-i18n="institute.ai.c1.title"]','Video AI Workflow','Video AI Workflow');
    setText('[data-i18n="institute.ai.c2.title"]','Research AI Workflow','Research AI Workflow');
    setText('[data-i18n="institute.opc.meta.date_value"]','Ќе биде потврдено','To be confirmed');
    setText('[data-i18n="institute.opc.meta.venue_value"]','Ќе биде потврдено','To be confirmed');
    setText('[data-i18n="institute.opc.meta.location_value"]','Охрид, Северна Македонија · предложено / ќе биде потврдено','Ohrid, North Macedonia · proposed / to be confirmed');
    setText('[data-i18n="institute.opc.meta.status_value"]','Регистар за интерес е отворен · датумот и местото не се потврдени','Interest register open · date and venue not confirmed');
  }

  function reconcile(){
    if(busy||!document.body)return;busy=true;
    try{walk(document.body);fixHome();fixInstitute();}finally{busy=false;}
  }
  function boot(){reconcile();if(!window.__WPA_FINAL_RECONCILIATION_OBSERVER__&&window.MutationObserver){window.__WPA_FINAL_RECONCILIATION_OBSERVER__=new MutationObserver(function(){window.clearTimeout(window.__wpaFinalReconcileTimer);window.__wpaFinalReconcileTimer=window.setTimeout(reconcile,25);});window.__WPA_FINAL_RECONCILIATION_OBSERVER__.observe(document.body,{childList:true,subtree:true,characterData:true});}}
  if(document.readyState==='loading')document.addEventListener('DOMContentLoaded',boot,{once:true});else boot();
  window.setTimeout(reconcile,400);window.setTimeout(reconcile,1200);
})();
