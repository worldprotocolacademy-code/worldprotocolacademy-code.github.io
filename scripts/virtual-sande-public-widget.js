/* Virtual Sande AI — resilient universal public WPA widget — 2026-07-24 */
(function () {
  'use strict';

  if (window.__WPA_PUBLIC_VIRTUAL_SANDE_RECOVERY__) return;
  window.__WPA_PUBLIC_VIRTUAL_SANDE_RECOVERY__ = true;

  var currentPath = String(window.location.pathname || '/').toLowerCase();
  var excludedPrefixes = ['/wpaws/', '/student-desk/', '/diplomatic-analysis-lab/'];
  var excludedExact = ['/virtual-sande-ai.html'];
  // Canonical production endpoint. The retired legacy Worker is intentionally not
  // presented as failover because it does not accept the canonical production origin.
  var ENDPOINTS = [
    'https://wpa-virtual-sande-v35-1-production.worldprotocolacademy.workers.dev/ask'
  ];
  // Allow the existing retrieval + answer + bounded rescue path to finish; no retry.
  var PUBLIC_REQUEST_TIMEOUT_MS = 30000;
  var busy = false;
  var history = [];
  var requestVersion = 0; // Reject stale responses after edit or clear.
  var proactiveIntent = null;
  var publicVoice = null;
  var privateWorkspace = null;
  var localPreview = null; // Local-only; never serialize files into public /ask.
  var workspaceView = null; // Conversation first; tools have their own bounded view.
  function privateWorkspaceOnly(){return document.querySelector('meta[name="wpa-private-workspace-only"]')?.content==='true';}
  function privateReady(){if(!privateWorkspaceOnly()||privateWorkspace?.ready())return true;var s=document.getElementById('wpaPublicVsStatus');if(s)s.textContent=isEnglish()?'Protected analysis requires explicit consent and a configured service.':'За заштитена анализа е потребна изречна согласност и конфигуриран сервис.';return false;}
  var activeRequest = null;
  var activeWorking = null;
  function invalidateRequest(){
    requestVersion++;
    if(activeRequest)activeRequest.abort();
    activeRequest=null;
    if(activeWorking)activeWorking.remove();
    activeWorking=null;
    busy=false;
    var button=document.getElementById('wpaPublicVsSend');
    if(button)button.disabled=false;
    var stop=document.getElementById('wpaPublicVsStop');
    if(stop)stop.hidden=true;
  }
  function refreshProactive() { try { proactiveIntent?.refresh(); } catch (_) { /* Keep the core chat available. */ } }
  var protocolPractice = null; // WPA_PROTOCOL_PLANNER_RC1; locally computed and opt-in.

  function isExcluded() {
    if (excludedExact.indexOf(currentPath) !== -1) return true;
    for (var i = 0; i < excludedPrefixes.length; i += 1) {
      if (currentPath.indexOf(excludedPrefixes[i]) === 0) return true;
    }
    return false;
  }

  function isEnglish() {
    return String(document.documentElement.lang || '').toLowerCase().indexOf('en') === 0;
  }

  function copy() {
    if (isEnglish()) {
      return {
        title: 'Virtual Sande AI',
        subtitle: 'World Protocol Academy academic assistant',
        welcome: 'Welcome. I am Virtual Sande AI, the academic assistant of World Protocol Academy.',
        placeholder: 'Ask about protocol, diplomacy, communication or security...',
        send: 'Send',
        clear: 'Clear',
        connecting: 'Connecting...',
        offline: 'Local WPA answer — live service unavailable',
        localNotice: 'Local WPA reference answer. No live AI or corpus verification was completed for this response.',
        error: 'Virtual Sande is temporarily unable to reach the academic service. Please try again shortly.',
        label: 'Open Virtual Sande AI',
        close: 'Close'
      };
    }
    return {
      title: 'Virtual Sande AI',
      subtitle: 'Академски асистент на World Protocol Academy',
      welcome: 'Добредојдовте. Јас сум Virtual Sande AI, академски асистент на Светската академија за протокол.',
      placeholder: 'Поставете прашање за протокол, дипломатија, комуникација или безбедност...',
      send: 'Испрати',
      clear: 'Исчисти',
      connecting: 'Се поврзувам...',
      offline: 'Локален WPA одговор — сервисот во живо е недостапен',
      localNotice: 'Локален референтен одговор на WPA. За овој одговор не е извршена проверка преку ВИ или корпусот во живо.',
      error: 'Virtual Sande привремено не може да се поврзе со академскиот сервис. Обидете се повторно за кратко.',
      label: 'Отвори Virtual Sande AI',
      close: 'Затвори'
    };
  }

  var LOCAL_CORE = {
    security: {
      mk: 'Безбедноста е состојба и организиран систем на мерки, институции и постапки насочени кон заштита на луѓето, вредностите, институциите и општеството од закани, ризици и штетни дејства. Во академска смисла, безбедноста не е само отсуство на опасност, туку и способност за превенција, подготвеност, одговор, отпорност и закрепнување.\n\nКратка WPA формулација: безбедноста е организирана способност за заштита, превенција, отпорност и континуитет пред закани и ризици.\n\nИзворна основа: World Protocol Academy — безбедносни студии, одбранбена дипломатија, кризни процедури и јавни настани.',
      en: 'Security is a condition and organised system of measures, institutions and procedures aimed at protecting people, values, institutions and society from threats, risks and harmful acts. In academic terms, security is not merely the absence of danger; it also includes the capacity for prevention, preparedness, response, resilience and recovery.\n\nConcise WPA formulation: security is the organised capacity for protection, prevention, resilience and continuity in the face of threats and risks.\n\nSource basis: World Protocol Academy — security studies, defence diplomacy, crisis procedures and public events.'
    },
    communicology: {
      mk: 'Комуникологијата е интердисциплинарна научна област што ги проучува процесите на создавање, пренесување, примање и толкување на пораки меѓу поединци, групи, институции и јавности. Таа ги анализира комуникациските модели, медиумите, јазикот, односите меѓу испраќачот и примачот, ефектите на пораките и општествениот контекст на комуникацијата.\n\nКратка WPA формулација: комуникологијата научно ги проучува комуникациските процеси, пораки, медиуми, односи и ефекти.\n\nИзворна основа: World Protocol Academy — комуникологија, јавна комуникација, односи со јавност и институционална репрезентација.',
      en: 'Communicology is an interdisciplinary field of study that examines the creation, transmission, reception and interpretation of messages among individuals, groups, institutions and publics. It analyses communication models, media, language, sender-receiver relationships, message effects and the social context of communication.\n\nConcise WPA formulation: communicology studies communication processes, messages, media, relationships and effects.\n\nSource basis: World Protocol Academy — communicology, public communication, public relations and institutional representation.'
    },
    artificial_intelligence: {
      mk: 'Вештачката интелигенција е област на компјутерската наука и инженерството што развива системи способни да извршуваат задачи кои обично бараат човечки когнитивни способности, како препознавање обрасци, обработка на јазик, учење, заклучување и генерирање содржина. Во рамката на WPA и AI PROTOCOL, способноста на ВИ не е исто што и институционален мандат: ВИ може да подготвува, анализира и препорачува, додека легитимноста, правата и конечната институционална одговорност остануваат човечки.\n\nКратка WPA формулација: ВИ е машинска способност за обработка, учење, генерирање и поддршка на одлуки под јасен човечки мандат и одговорност.\n\nИзворна основа: World Protocol Academy · AI PROTOCOL.',
      en: 'Artificial intelligence is a field of computer science and engineering that develops systems able to perform tasks that ordinarily require human cognitive capabilities, such as pattern recognition, language processing, learning, reasoning and content generation. In the WPA and AI PROTOCOL framework, AI capability is not the same as institutional mandate: AI may prepare, analyse and recommend, while legitimacy, rights and final institutional responsibility remain human.\n\nConcise WPA formulation: AI is machine capability for processing, learning, generation and decision support under a clear human mandate and responsibility.\n\nSource basis: World Protocol Academy · AI PROTOCOL.'
    },
    public_relations: {
      mk: 'Односите со јавност се планска, стратешка и двонасочна комуникациска функција преку која институцијата или организацијата гради и одржува односи на доверба и заемно разбирање со своите јавности. Тие опфаќаат институционална комуникација, медиумски односи, репутација, јавна појава и кризно комуницирање. Во рамката на WPA, односите со јавност се дел од пошироката јавна и стратегиска комуникација и не се сведуваат само на публицитет или промоција.\n\nКратка WPA формулација: односите со јавност ја управуваат врската меѓу институцијата, нејзините пораки и нејзините јавности преку доверба, јасност и одговорна комуникација.\n\nИзворна основа: World Protocol Academy — домен јавна комуникација, односи со јавност и институционална репутација.',
      en: 'Public relations is a planned, strategic and two-way communication function through which an institution or organisation builds and maintains relationships of trust and mutual understanding with its publics. It includes institutional communication, media relations, reputation, public presence and crisis communication. In the WPA framework, public relations belongs to the broader field of public and strategic communication and is not reduced to publicity or promotion.\n\nConcise WPA formulation: public relations manages the relationship between an institution, its messages and its publics through trust, clarity and responsible communication.\n\nSource basis: World Protocol Academy — public communication, public relations and institutional reputation domain.'
    },
    diplomatic_protocol: {
      mk: 'Дипломатскиот протокол е систем на правила, норми и утврдени постапки што го уредуваат официјалното однесување и церемонијалните односи меѓу државите, дипломатските мисии и нивните претставници. Тој ги опфаќа акредитацијата на амбасадорите, предавањето акредитивни писма, редот на предимство, официјалните посети, обраќањето, седењето, знамињата, пречекот и испраќањето, како и формата на дипломатската кореспонденција. Неговата суштина е да обезбеди еднаквост, достоинство, предвидливост и почитување на државниот суверенитет.\n\nВо практична смисла, дипломатијата ја носи политичката содржина и интересот, а дипломатскиот протокол ја уредува формата во која тие односи се остваруваат.\n\nИзворна основа: публикации и наставни материјали на Санде Смиљанов и World Protocol Academy.',
      en: 'Diplomatic protocol is the system of rules, norms and established procedures governing official conduct and ceremonial relations between states, diplomatic missions and their representatives. It covers ambassadorial accreditation, presentation of credentials, order of precedence, official visits, forms of address, seating, flags, reception and departure ceremonies, and diplomatic correspondence. Its purpose is to secure equality, dignity, predictability and respect for state sovereignty.\n\nIn practical terms, diplomacy carries the political substance and interests, while diplomatic protocol regulates the form through which those relations are conducted.\n\nSource basis: publications and teaching materials by Sande Smiljanov and World Protocol Academy.'
    },
    diplomacy: {
      mk: 'Дипломатијата е уметност, професија и институционална практика на управување со односите меѓу државите, меѓународните организации и другите меѓународни субјекти преку претставување, комуникација, преговарање и мирно усогласување на интересите. Таа е еден од главните инструменти за остварување на надворешната политика.\n\nДипломатијата ја определува содржината на односот — целите, интересите и преговорите — додека протоколот го определува редот, формата и официјалниот начин на постапување.\n\nИзворна основа: публикации и наставни материјали на Санде Смиљанов и World Protocol Academy.',
      en: 'Diplomacy is the art, profession and institutional practice of managing relations among states, international organisations and other international actors through representation, communication, negotiation and the peaceful adjustment of interests. It is one of the principal instruments of foreign policy.\n\nDiplomacy defines the substance of the relationship — objectives, interests and negotiations — while protocol defines the order, form and official manner of conduct.\n\nSource basis: publications and teaching materials by Sande Smiljanov and World Protocol Academy.'
    },
    state_protocol: {
      mk: 'Државниот протокол е систем на правила и институционални постапки што го уредуваат официјалното и церемонијалното дејствување на државните органи и носителите на највисоките јавни функции. Тој ги опфаќа редот на предимство, државните и официјалните посети, државните церемонии, употребата на симболите, почестите, седењето, потпишувањето и официјалното претставување на државата.\n\nНеговата цел е државниот авторитет да биде изразен точно, достоинствено и без институционална двосмисленост.\n\nИзворна основа: публикации и наставни материјали на Санде Смиљанов и World Protocol Academy.',
      en: 'State protocol is the system of rules and institutional procedures governing the official and ceremonial activity of state bodies and holders of the highest public offices. It covers order of precedence, state and official visits, state ceremonies, use of symbols, honours, seating, signing arrangements and the official representation of the state.\n\nIts purpose is to express state authority accurately, with dignity and without institutional ambiguity.\n\nSource basis: publications and teaching materials by Sande Smiljanov and World Protocol Academy.'
    },
    protocol: {
      mk: 'Протоколот е систем на правила, норми и стандарди што го уредуваат формалното, официјалното и церемонијалното однесување во јавниот и институционалниот живот. Тој го определува редот, формата и начинот на постапување меѓу личности, институции и држави.\n\nВо официјален контекст протоколот не е декоративен додаток, туку механизам на институционална јасност, достоинство и предвидливост.\n\nИзворна основа: публикации и наставни материјали на Санде Смиљанов и World Protocol Academy.',
      en: 'Protocol is the system of rules, norms and standards governing formal, official and ceremonial conduct in public and institutional life. It determines the order, form and manner of conduct among individuals, institutions and states.\n\nIn an official context, protocol is not a decorative addition but a mechanism of institutional clarity, dignity and predictability.\n\nSource basis: publications and teaching materials by Sande Smiljanov and World Protocol Academy.'
    },
    etiquette: {
      mk: 'Етикецијата, односно бон-тонот, е систем на правила за пристојно, рафинирано и општествено прифатливо однесување. Таа се однесува на личното и социјалното однесување, додека протоколот првенствено го уредува официјалното и институционалното.\n\nИзворна основа: публикации и наставни материјали на Санде Смиљанов и World Protocol Academy.',
      en: 'Etiquette, or bon ton, is the system of rules for courteous, refined and socially acceptable conduct. It concerns personal and social behaviour, while protocol primarily governs official and institutional conduct.\n\nSource basis: publications and teaching materials by Sande Smiljanov and World Protocol Academy.'
    },
    precedence: {
      mk: 'Редот на предимство е официјално утврдена хиерархија според која носителите на функции, дипломатските претставници и другите учесници се распоредуваат при церемонии, седење, поздравување, говори и потпишувања. Тој не претставува лична вредносна оцена, туку институционален ред што спречува конфликт, двосмисленост и протоколарна повреда.\n\nИзворна основа: публикации и наставни материјали на Санде Смиљанов и World Protocol Academy.',
      en: 'Order of precedence is the officially established hierarchy used to arrange office-holders, diplomatic representatives and other participants during ceremonies, seating, greetings, speeches and signings. It is not a personal value judgement, but an institutional order designed to prevent conflict, ambiguity and protocol breaches.\n\nSource basis: publications and teaching materials by Sande Smiljanov and World Protocol Academy.'
    },
    agrement: {
      mk: 'Агреман е претходна согласност што државата примач ја дава за лицето предложено за шеф на дипломатска мисија. Државата испраќач не треба официјално да го именува кандидатот пред да го добие агреманот. Одбивањето не мора да биде образложено.\n\nИзворна основа: дипломатска практика и наставни материјали на World Protocol Academy.',
      en: 'Agrément is the prior consent granted by the receiving state to a person proposed as head of a diplomatic mission. The sending state should not formally appoint the candidate before obtaining agrément, and a refusal need not be explained.\n\nSource basis: diplomatic practice and World Protocol Academy teaching materials.'
    }
  };

  function normalizeQuestion(value) {
    return String(value || '')
      .toLowerCase()
      .normalize('NFD')
      .replace(/[\u0300-\u036f]/g, '')
      .replace(/[^a-zа-шѓќѕџјљњ0-9]+/gi, ' ')
      .trim();
  }

  function localCoreAnswer(question) {
    var q = normalizeQuestion(question);
    var lang = isEnglish() ? 'en' : 'mk';
    var key = '';

    if (/безбедност|безбедносни студии|security|security studies/.test(q)) key = 'security';
    else if (/комуникологија|communicology|communication science/.test(q)) key = 'communicology';
    else if (/вештачка интелигенција|(^| )аи( |$)|artificial intelligence/.test(q)) key = 'artificial_intelligence';
    else if (/(?:^| )(?:односи(?:те)? со јавност(?:а)?|јавни односи|public relations|pr)(?: |$)/.test(q)) {
      // Only a basic definition may use this static answer; no false case analysis.
      var mkDefinition = /^(?:(?:што (?:е|се|претставува|претставуваат)|што подразбираме под) )?(?:односи(?:те)? со јавност(?:а)?|јавни односи|пр)$/.test(q);
      var enDefinition = /^(?:(?:what (?:is|are)|what do we mean by|define) )?(?:public relations|pr)$/.test(q);
      if (!mkDefinition && !enDefinition) return '';
      key = 'public_relations';
    }
    else if (/дипломатски протокол|diplomatic protocol/.test(q)) key = 'diplomatic_protocol';
    else if (/државен протокол|state protocol/.test(q)) key = 'state_protocol';
    else if (/ред на предимство|редот на предимство|order of precedence|precedence/.test(q)) key = 'precedence';
    else if (/агреман|agrement|agrément/.test(q)) key = 'agrement';
    else if (/етикеција|бон тон|бон-тон|etiquette|bon ton/.test(q)) key = 'etiquette';
    else if (/дипломатија|diplomacy/.test(q)) key = 'diplomacy';
    else if (/протокол|protocol/.test(q)) key = 'protocol';

    return key && LOCAL_CORE[key] ? LOCAL_CORE[key][lang] : '';
  }

  function installStyles() {
    if (document.getElementById('wpa-public-vs-style')) return;
    var style = document.createElement('style');
    style.id = 'wpa-public-vs-style';
    style.textContent = [
      '.bot-wrap[data-wpa-legacy-bot="hidden"],.wpa2-bot-wrap[data-wpa-legacy-bot="hidden"]{display:none!important;visibility:hidden!important;pointer-events:none!important}',
      '.wpa-public-vs-fab{position:fixed!important;right:22px!important;bottom:22px!important;z-index:2147483600!important;width:64px!important;height:64px!important;border-radius:50%!important;border:2px solid #c9a84c!important;background:#0d1f3c!important;padding:0!important;overflow:hidden!important;cursor:pointer!important;box-shadow:0 12px 34px rgba(8,19,40,.36)!important;display:grid!important;place-items:center!important;visibility:visible!important;opacity:1!important;pointer-events:auto!important}',
      '.wpa-public-vs-fab img{width:100%!important;height:100%!important;object-fit:cover!important;display:block!important}',
      '.wpa-public-vs-panel{position:fixed!important;right:22px!important;bottom:98px!important;z-index:2147483599!important;width:min(520px,calc(100vw - 28px))!important;height:min(720px,calc(100vh - 130px))!important;background:#fbf8ee!important;border:1px solid rgba(201,168,76,.7)!important;border-radius:14px!important;box-shadow:0 22px 60px rgba(8,19,40,.32)!important;display:none!important;overflow:hidden!important;font-family:Inter,system-ui,sans-serif!important;visibility:visible!important;opacity:1!important;pointer-events:auto!important}',
      '.wpa-public-vs-panel.open{display:flex!important;flex-direction:column!important;overflow:hidden!important}',
      '.wpa-public-vs-panel [hidden]{display:none!important}',
      '.wpa-public-vs-panel>*,.wpa-public-vs-form,.wpa-public-vs-tools{flex-shrink:0;min-width:0}',
      '.wpa-public-vs-head{display:flex;align-items:center;gap:10px;padding:12px 14px;background:#0d1f3c;color:#fff;border-bottom:1px solid #c9a84c}',
      '.wpa-public-vs-mark{width:38px;height:38px;border-radius:50%;overflow:hidden;border:1px solid #c9a84c;flex:0 0 38px}',
      '.wpa-public-vs-mark img{width:100%;height:100%;object-fit:cover}',
      '.wpa-public-vs-copy{min-width:0;flex:1}.wpa-public-vs-title{font:700 16px/1.1 Georgia,serif;color:#e8d49a}.wpa-public-vs-sub{font-size:10.5px;color:rgba(255,255,255,.75);margin-top:3px}',
      '.wpa-public-vs-close{border:0;background:transparent;color:#fff;font-size:22px;cursor:pointer;padding:2px 5px}',
      '.wpa-public-vs-status{min-height:18px;padding:4px 12px 0;background:#fbf8ee;color:#6c5830;font-size:10.5px}',
      '.wpa-public-vs-status:empty{display:none}',
      '.wpa-public-vs-msgs,.wpa-public-vs-aux{flex:1 1 0!important;min-height:0!important;min-width:0;overflow:auto!important;overscroll-behavior:contain;overflow-anchor:none;scroll-behavior:auto;padding:12px;background:#fbf8ee}',
      '.wpa-public-vs-aux{padding:6px;scrollbar-gutter:stable}.wpa-public-vs-aux>*{max-height:none!important;overflow:visible!important;min-width:0;overflow-wrap:anywhere}',
      '.wpa-public-vs-view-toggle{border:1px solid #907536;border-radius:6px;background:#fff9e8;color:#1a2f4c;font:600 12px system-ui,sans-serif;cursor:pointer;padding:4px 10px;min-height:40px;margin-right:auto}',
      '.wpa-public-vs-view-toggle[aria-expanded="true"]{background:#0d1f3c;color:#fff}',
      '.wpa-public-vs-msgs:focus-visible,.wpa-public-vs-aux:focus-visible{outline:2px solid #987020;outline-offset:-2px}',
      '.wpa-public-vs-panel.wpa-vs-expanded{width:min(1100px,calc(100vw - 28px))!important;height:calc(100vh - 110px)!important}',
      '.wpa-public-vs-expand{border:1px solid #c9a84c;border-radius:6px;background:transparent;color:#fff;padding:4px 8px;cursor:pointer}',
      '.wpa-public-vs-row{display:flex;margin:0 0 10px}.wpa-public-vs-row.user{justify-content:flex-end}',
      '.wpa-public-vs-bubble{max-width:88%;overflow-wrap:anywhere;padding:10px 12px;border-radius:12px;background:#fff;border:1px solid #d8d2bc;color:#1a1a1a;font-size:13.5px;line-height:1.55;white-space:pre-wrap}',
      '.wpa-public-vs-row:not(.user) .wpa-public-vs-bubble{width:100%;max-width:100%}',
      '.wpa-public-vs-row.user .wpa-public-vs-bubble{background:#0d1f3c;color:#fff;border-color:#0d1f3c}',
      '.wpa-public-vs-form{display:flex;gap:8px;padding:10px;border-top:1px solid #d8d2bc;background:#f5f0e0}',
      '.wpa-public-vs-input,#botInput.bot-inp,.bot-inp,.wpa-inst-vs-input{flex:1;min-width:0;min-height:46px;max-height:110px;resize:vertical;border:1px solid #d7c485!important;border-radius:9px;padding:10px;font:13px/1.4 Inter,system-ui,sans-serif;outline:none!important;background:#fff;color:#1a1a1a;box-shadow:none!important;text-decoration:none!important;text-decoration-color:transparent!important;caret-color:#7b5f1f!important}',
      '.wpa-public-vs-input:focus,.wpa-public-vs-input:focus-visible,#botInput.bot-inp:focus,.bot-inp:focus,.wpa-inst-vs-input:focus,.wpa-inst-vs-input:focus-visible{border-color:#c9a84c!important;outline:2px solid rgba(201,168,76,.22)!important;outline-offset:1px!important;box-shadow:0 0 0 3px rgba(201,168,76,.12)!important;text-decoration:none!important;text-decoration-color:transparent!important}',
      '.wpa-public-vs-input:invalid,.wpa-public-vs-input:user-invalid,#botInput.bot-inp:invalid,.bot-inp:invalid,.wpa-inst-vs-input:invalid,.wpa-inst-vs-input:user-invalid{border-color:#d7c485!important;outline-color:rgba(201,168,76,.22)!important;box-shadow:none!important}',
      '.wpa-public-vs-send{border:0;border-radius:9px;background:#c9a84c;color:#081328;font-weight:800;padding:0 14px;cursor:pointer}',
      '.wpa-public-vs-send:disabled{opacity:.6;cursor:wait}',
      '.wpa-public-vs-tools{display:flex;flex-wrap:wrap;align-items:center;justify-content:flex-end;gap:2px;padding:0 8px 5px;background:#f5f0e0}',
      '.wpa-public-vs-clear{border:0;background:transparent;color:#5a4220;font-size:11px;cursor:pointer}',
      '.wpa-public-vs-working{display:flex;align-items:center;gap:9px;padding:9px 12px;color:#153050;font-size:12px}',
      '.wpa-public-vs-orbits{width:58px;height:58px;flex:0 0 58px;position:relative;display:grid;place-items:center;isolation:isolate}',
      '.wpa-public-vs-orbits img{width:34px;height:34px;border-radius:50%;object-fit:contain;display:block;background:#0d1f3c}',
      '.wpa-public-vs-ring{position:absolute;box-sizing:border-box;border-radius:50%;pointer-events:none;border:2px solid transparent;border-top-color:#b68c36;border-bottom-color:#b68c36;animation:wpa-vs-rotate 2.4s linear infinite}',
      '.wpa-public-vs-ring.outer{inset:0;border-left-color:#e8d49a;border-right-color:#e8d49a}',
      '.wpa-public-vs-ring.inner{inset:6px;border-top-color:#142b4a;border-bottom-color:#142b4a;border-left-color:#d8d2bc;border-right-color:#d8d2bc;animation-duration:1.8s;animation-direction:reverse}',
      '.wpa-public-vs-duration{margin-top:7px;font-size:11px;opacity:.72;font-weight:400}',
      '.wpa-public-vs-row.user{flex-direction:column;align-items:flex-end}',
      '.wpa-public-vs-edit-tools{display:flex;gap:6px;justify-content:flex-end;margin-top:5px}',
      '.wpa-public-vs-edit-tools button{font:11px system-ui,sans-serif;border:1px solid #907536;border-radius:6px;background:#fff9e8;color:#1a2f4c;padding:3px 8px;cursor:pointer}',
      '.wpa-public-vs-edit-field{display:block;width:100%;min-height:72px;max-height:180px;resize:vertical;border:1px solid #806820;border-radius:6px;padding:8px;font:13px/1.4 system-ui,sans-serif}',
      '@keyframes wpa-vs-rotate{to{transform:rotate(360deg)}}',
      '@media(prefers-reduced-motion:reduce){.wpa-public-vs-ring{animation:none}}',
      '.wpa-public-vs-panel,.wpa-public-vs-panel *{box-sizing:border-box}.wpa-public-vs-panel{max-width:calc(100vw - 28px)!important;overscroll-behavior:contain}.wpa-public-vs-panel button,.wpa-public-vs-panel summary{touch-action:manipulation}.wpa-public-vs-head button,.wpa-public-vs-send{min-width:44px;min-height:44px}.wpa-public-vs-panel button:focus-visible,.wpa-public-vs-panel summary:focus-visible,.wpa-public-vs-panel select:focus-visible{outline:2px solid #987020;outline-offset:2px}.wpa-public-vs-panel select,.wpa-public-vs-panel input{max-width:100%}.wpa-public-vs-form{align-items:stretch}.wpa-public-vs-msgs{min-width:0}.wpa-public-vs-bubble{min-width:0;overflow-wrap:anywhere}',
      '@supports(height:100dvh){.wpa-public-vs-panel{height:min(720px,calc(100dvh - 120px))!important}.wpa-public-vs-panel.wpa-vs-expanded{height:calc(100dvh - 110px)!important}}',
      '@media(max-width:600px){.wpa-public-vs-fab{right:max(12px,env(safe-area-inset-right))!important;bottom:max(12px,env(safe-area-inset-bottom))!important;width:56px!important;height:56px!important}.wpa-public-vs-panel,.wpa-public-vs-panel.wpa-vs-expanded{left:max(8px,env(safe-area-inset-left))!important;right:max(8px,env(safe-area-inset-right))!important;bottom:calc(76px + env(safe-area-inset-bottom,0px))!important;width:auto!important;max-width:none!important;height:calc(100vh - 92px)!important;height:calc(100dvh - 92px - env(safe-area-inset-bottom,0px))!important}.wpa-public-vs-head{padding:8px;gap:6px}.wpa-public-vs-mark{width:30px;height:30px;flex-basis:30px}.wpa-public-vs-title{font-size:15px}.wpa-public-vs-input{font-size:16px!important}.wpa-public-vs-form{gap:6px;padding:8px}.wpa-public-vs-send{padding:0 10px}.wpa-public-vs-bubble{max-width:96%}.wpa-public-vs-tools button{min-height:40px}}',
      '@media(max-height:500px) and (orientation:landscape){.wpa-public-vs-panel,.wpa-public-vs-panel.wpa-vs-expanded{top:6px!important;bottom:6px!important;right:76px!important;width:min(720px,calc(100vw - 90px))!important;height:auto!important;max-height:calc(100dvh - 12px)!important}.wpa-public-vs-fab{right:10px!important;bottom:10px!important;width:56px!important;height:56px!important}.wpa-public-vs-head{padding:4px 8px}.wpa-public-vs-msgs{padding:8px}.wpa-public-vs-status{padding:2px 8px 0}.wpa-public-vs-form{padding:4px 6px}.wpa-public-vs-input{max-height:56px!important}.wpa-public-vs-tools{padding:0 6px 3px}}'
    ].join('');
    document.head.appendChild(style);
  }

  function forceGoldInput(input) {
    if (!input || input.dataset.wpaGoldInputBound === '1') return;
    input.dataset.wpaGoldInputBound = '1';
    input.spellcheck = false;
    input.setAttribute('spellcheck', 'false');
    input.setAttribute('autocorrect', 'off');
    input.setAttribute('autocomplete', 'off');
    input.style.setProperty('border-color', '#d7c485', 'important');
    input.style.setProperty('outline', 'none', 'important');
    input.style.setProperty('box-shadow', 'none', 'important');
    input.style.setProperty('text-decoration', 'none', 'important');
    input.style.setProperty('text-decoration-color', 'transparent', 'important');
    input.addEventListener('focus', function () {
      input.style.setProperty('border-color', '#c9a84c', 'important');
      input.style.setProperty('outline', '2px solid rgba(201,168,76,.22)', 'important');
      input.style.setProperty('outline-offset', '1px', 'important');
      input.style.setProperty('box-shadow', '0 0 0 3px rgba(201,168,76,.12)', 'important');
    });
    input.addEventListener('blur', function () {
      input.style.setProperty('border-color', '#d7c485', 'important');
      input.style.setProperty('outline', 'none', 'important');
      input.style.setProperty('box-shadow', 'none', 'important');
    });
  }

  function protectAllInputs() {
    var inputs = document.querySelectorAll('#wpaPublicVsInput,#wpaInstVsInput,#botInput,.bot-inp,.wpa-public-vs-input,.wpa-inst-vs-input');
    Array.prototype.forEach.call(inputs, forceGoldInput);
  }

  function hideLegacyBots() {
    var legacy = document.querySelectorAll('.bot-wrap,.wpa2-bot-wrap');
    Array.prototype.forEach.call(legacy, function (node) {
      if (!node.closest('#wpaPublicVsPanel')) node.setAttribute('data-wpa-legacy-bot', 'hidden');
    });
  }

  // Scroll only the transcript, never the page or the whole widget.
  // A long answer starts at its FIRST line, rather than jumping to its end.
  function revealMessage(row) {
    var messages = document.getElementById('wpaPublicVsMsgs');
    if (!messages || !row || messages.hidden || !messages.clientHeight) return;
    var top = row.getBoundingClientRect().top - messages.getBoundingClientRect().top;
    var padding = parseFloat(getComputedStyle(messages).paddingTop) || 0;
    messages.scrollTop = Math.max(0, messages.scrollTop + top - messages.clientTop - padding);
  }

  function createWorkspaceView(panel) {
    var messages = panel.querySelector('#wpaPublicVsMsgs');
    var form = panel.querySelector('#wpaPublicVsForm');
    var aux = document.createElement('section');
    aux.id = 'wpaPublicVsAux';
    aux.className = 'wpa-public-vs-aux';
    aux.setAttribute('aria-label', isEnglish() ? 'Conversation tools' : 'Алатки за разговор');
    aux.tabIndex = 0;
    aux.hidden = true;
    form.before(aux);
    messages.setAttribute('role','log');
    messages.setAttribute('aria-label',isEnglish()?'Conversation':'Разговор');
    messages.setAttribute('aria-live','polite');
    messages.setAttribute('aria-relevant','additions');
    messages.tabIndex = 0;
    panel.dataset.wpaLayout = 'conversation-first-r03';
    panel.dataset.wpaView = 'chat';
    var toggle = document.createElement('button');
    toggle.type = 'button';
    toggle.id = 'wpaPublicVsViewToggle';
    toggle.className = 'wpa-public-vs-view-toggle';
    toggle.setAttribute('aria-controls',aux.id);
    var opened = false, savedScroll = 0;
    function updateLabel(){
      toggle.textContent = opened ? (isEnglish()?'← Conversation':'← Разговор') : (isEnglish()?'Tools':'Алатки');
      toggle.setAttribute('aria-expanded',String(opened));
    }
    function show(tools){
      tools=Boolean(tools);
      if(opened===tools)return;
      if(tools)savedScroll=messages.scrollTop;
      var focusWasInside = (tools?messages:aux).contains(document.activeElement);
      opened=tools;
      messages.hidden=tools;
      aux.hidden=!tools;
      panel.dataset.wpaView=tools?'tools':'chat';
      updateLabel();
      if(!tools)messages.scrollTop=savedScroll;
      if(focusWasInside && panel.classList.contains('open'))(tools?aux:messages).focus({preventScroll:true});
    }
    updateLabel();
    toggle.onclick=function(){show(!opened);};
    panel.querySelector('.wpa-public-vs-tools').append(toggle);
    // Preserve each existing tool's DOM nodes, listeners and session state.
    return {
      show:show,
      add:function(selector){var root=panel.querySelector(selector);if(root && root.parentNode!==aux)aux.append(root);},
      revealLatest:function(){
        show(false);
        var latest=messages.lastElementChild;
        if(latest)revealMessage(latest);
      }
    };
  }

  function elapsedSeconds(start) {
    var elapsed = Math.max(0, (performance.now() - start) / 1000);
    return elapsed.toLocaleString(document.documentElement.lang?.startsWith('en') ? 'en-GB' : 'mk-MK',
      {minimumFractionDigits:1,maximumFractionDigits:1});
  }

  function showWorking() {
    var messages = document.getElementById('wpaPublicVsMsgs');
    if (!messages) return null;
    var item = document.createElement('div');
    item.className = 'wpa-public-vs-working';
    item.setAttribute('role','status');
    item.setAttribute('aria-label',document.documentElement.lang?.startsWith('en') ? 'Preparing an answer' : 'Се подготвува одговор');
    var logo = document.createElement('img');
    logo.src = '/logo.webp';
    logo.alt = '';
    var label = document.createElement('span');
    label.textContent = document.documentElement.lang?.startsWith('en') ? 'Preparing an answer…' : 'Се подготвува одговор…';
    var orbits=document.createElement('span');
    orbits.className='wpa-public-vs-orbits';
    orbits.setAttribute('aria-hidden','true');
    var outer=document.createElement('span');
    outer.className='wpa-public-vs-ring outer';
    var inner=document.createElement('span');
    inner.className='wpa-public-vs-ring inner';
    orbits.append(outer,inner,logo);
    item.append(orbits,label);
    messages.appendChild(item);
    messages.scrollTop = messages.scrollHeight;
    return item;
  }

  function addMessage(text, who, seconds, historyIndex) {
    var messages = document.getElementById('wpaPublicVsMsgs');
    if (!messages) return;
    var row = document.createElement('div');
    row.className = 'wpa-public-vs-row' + (who === 'user' ? ' user' : '');
    row.dataset.wpaMessageRole = who;
    var bubble = document.createElement('div');
    bubble.className = 'wpa-public-vs-bubble';
    var messageText=document.createElement('span');
    messageText.className='wpa-public-vs-message-text';
    messageText.textContent=String(text||'');
    bubble.appendChild(messageText);
    if (who === 'user' && Number.isInteger(historyIndex)) {
      row.dataset.historyIndex = String(historyIndex);
      var buttons = document.createElement('div');
      buttons.className = 'wpa-public-vs-edit-tools';
      var edit = document.createElement('button');
      edit.type = 'button';
      edit.textContent = isEnglish() ? '✎ Edit' : '✎ Уреди';
      edit.setAttribute('aria-label',isEnglish() ? 'Edit your message' : 'Уреди ја пораката');
      edit.addEventListener('click', function () {
        if (row.querySelector('.wpa-public-vs-edit-field')) return;
        var original = history[historyIndex]?.content || text;
        var area = document.createElement('textarea');
        area.className = 'wpa-public-vs-edit-field';
        area.maxLength = privateWorkspaceOnly()?3000:700;
        area.value = original;
        var controls = document.createElement('div');
        controls.className = 'wpa-public-vs-edit-tools';
        var save = document.createElement('button');
        save.type = 'button'; save.textContent = isEnglish() ? 'Save and regenerate' : 'Зачувај и обнови';
        var cancel = document.createElement('button');
        cancel.type = 'button'; cancel.textContent = isEnglish() ? 'Cancel' : 'Откажи';
        controls.append(save,cancel);
        bubble.hidden = true;
        buttons.hidden = true;
        row.append(area,controls);
        area.focus();
        cancel.addEventListener('click',function () {
          area.remove(); controls.remove(); bubble.hidden = false; buttons.hidden = false;
        });
        save.addEventListener('click',function () {
          var revised = area.value.trim();
          if (!revised) { area.focus(); return; }
          if(!privateReady())return;
          // Invalidate the in-flight response. An older response must not alter
          // the revised conversation, even if the server finishes later.
          invalidateRequest();
          publicVoice?.stopVoice();
          if(window.speechSynthesis)window.speechSynthesis.cancel();
          var input = document.getElementById('wpaPublicVsInput');
          var all = document.getElementById('wpaPublicVsMsgs');
          var siblings = Array.from(all.children);
          var position = siblings.indexOf(row);
          siblings.slice(position).forEach(function (el) { el.remove(); });
          history = history.slice(0,historyIndex);
          if (input) {
            input.value = revised;
            send();
          }
        });
      });
      buttons.append(edit);
      row.append(buttons);
    }
    if (who === 'bot' && seconds !== undefined) {
      var actions=document.createElement('div');
      actions.className='wpa-public-vs-edit-tools';
      var cp=document.createElement('button');cp.type='button';cp.textContent=isEnglish()?'Copy answer':'Копирај одговор';
      cp.onclick=async function(){
        try{await navigator.clipboard.writeText(String(text||''));cp.textContent=isEnglish()?'Copied':'Копирано';}
        catch{cp.textContent=isEnglish()?'Copy unavailable':'Копирањето не е достапно';}
      };
      actions.append(cp);
      bubble.appendChild(actions);
    }
    if (seconds !== undefined) {
      var duration = document.createElement('div');
      duration.className = 'wpa-public-vs-duration';
      duration.textContent = (document.documentElement.lang?.startsWith('en') ?
        'Response time: ' : 'Време на одговор: ') + seconds + ' s';
      bubble.appendChild(duration);
    }
    row.appendChild(bubble);
    messages.appendChild(row);
    if (who === 'bot') revealMessage(row);
    else messages.scrollTop = messages.scrollHeight;
    return row;
  }

  function answerFrom(data) {
    if (!data) return '';
    return data.answer || data.response || data.reply || data.message || data.output || data.text ||
      (data.result && (data.result.answer || data.result.response || data.result.text)) || '';
  }

  async function fetchWithTimeout(url, options, timeoutMs) {
    var signal = options.signal;
    var controller = new AbortController();
    var abort = function () { controller.abort(); };
    if (signal?.aborted) abort();
    signal?.addEventListener('abort', abort, { once: true });
    var timer = window.setTimeout(abort, timeoutMs);
    try {
      var requestOptions = Object.assign({}, options, { signal: controller.signal });
      var response = await fetch(url, requestOptions);
      if (!response.ok) throw new Error('HTTP ' + response.status);
      // Retain the timeout until the JSON body has finished, not just headers.
      return await response.json();
    } finally {
      window.clearTimeout(timer);
      signal?.removeEventListener('abort', abort);
    }
  }

  function isNoContextAnswer(answer, data) {
    // Strategic formatting cannot promote an insufficient-evidence server response.
    var servedBy = String(data?.servedBy || '').toLowerCase();
    var mode = String(data?.mode || '').toLowerCase();
    if (data?.ok === false || /(?:^|[-_])(?:no[-_]context|insufficient[-_]evidence)$/.test(servedBy) ||
        servedBy === 'mk-purity-fallback' || ['no_context','no-context','topic_boundary'].includes(mode) ||
        (data?.hasContext === false && ['author','fallback','limited'].includes(mode))) return true;
    var q = normalizeQuestion(answer);
    return !q ||
      q.indexOf('нема доволно информации') !== -1 ||
      q.indexOf('не е доволно опфатено') !== -1 ||
      q.indexOf('нема доволно детали') !== -1 ||
      q.indexOf('консултирајте ја соодветната wpa публикација') !== -1 ||
      q.indexOf('insufficient information') !== -1 ||
      q.indexOf('not sufficiently covered') !== -1 ||
      q.indexOf('does not contain sufficient information') !== -1;
  }

  async function callEndpoint(endpoint, payload, signal) {
    var data = await fetchWithTimeout(endpoint, {
      method: 'POST',
      mode: 'cors',
      cache: 'no-store',
      credentials: 'omit',
      headers: { 'Content-Type': 'application/json', 'Accept': 'application/json' },
      body: JSON.stringify(payload),
      signal: signal
    }, PUBLIC_REQUEST_TIMEOUT_MS);
    var answer = answerFrom(data);
    if (!answer) throw new Error('Empty answer');
    return { answer: answer, data: data };
  }

  // WPA-AV-002: mirrored from the server guard; parity checked by tests.
  function unsupportedMediaIntent(question) {
    const q=String(question||'').normalize('NFKC').toLowerCase();
    const mkMedia=/(?:видеото|видеозаписот|видео-записот|снимката|клипот|аудиото|аудиозаписот|аудио-записот|звукот|(?:ова|оваа|овој|приложен\p{L}*|прикачен\p{L}*)\s+(?:видео\p{L}*|аудио\p{L}*|снимк\p{L}*|клип\p{L}*))/u;
    const mkTask=/(?:анализира|резимира|сумира|опиши|опишете|транскриб|преслуш|слушни|погледни|извлеч|преведи|прочита|главн\p{L}*\s+поент|што\s+(?:се\s+случува|се\s+слуша|се\s+гледа|има|пишува|гледаш|слушаш|содржи|прикажува|кажува))/u;
    const enMedia=/\b(?:(?:this|the|attached|uploaded|selected)\s+(?:(?:attached|uploaded|selected)\s+)?(?:video|clip|recording|audio|sound|footage|movie)|(?:video|audio)\s+(?:file|recording|clip))\b/i;
    const enTask=/\b(?:analy[sz]e|summari[sz]e|describe|transcribe|listen|watch|extract|translate|review|identify|read|what|key points|main points)\b/i;
    const direct=/(?:анализира\p{L}*|резимира\p{L}*|сумира\p{L}*|транскриб\p{L}*|преслуш\p{L}*|погледни|опиши)\s+(?:(?:го|ја|ги)\s+)?(?:видео\p{L}*|аудио\p{L}*|снимк\p{L}*|клип\p{L}*)|\b(?:analy[sz]e|summari[sz]e|transcribe|watch|listen to|describe)\s+(?:(?:this|the|attached|uploaded)\s+)*(?:video|audio|recording|clip|footage)\b/iu;
    if(direct.test(q))return true;
    // Explicit still-frame or transcript tasks are not whole audiovisual analysis.
    const derivative=/(?:анализира\p{L}*|опиши|прочита\p{L}*|резимира\p{L}*)\s+(?:(?:го|ја|ги|овој|оваа|ова)\s+)*(?:кадар\p{L}*|слик\p{L}*|фотограф\p{L}*|транскрипт\p{L}*)|\b(?:analy[sz]e|describe|read|summari[sz]e)\s+(?:(?:this|the|attached|uploaded|still)\s+)*(?:frame|image|photo|transcript)\b/iu;
    if(derivative.test(q))return false;
    return (mkMedia.test(q)&&mkTask.test(q))||(enMedia.test(q)&&enTask.test(q));
  }
  function mediaLimit(en) {
    return en?'Video/audio not analysed. This service does not process moving images or audio tracks. No model or corpus request was sent for this task. You may explicitly request analysis of a still frame or a supplied transcript in an appropriately configured workspace; neither represents full video analysis.':'Видеото/аудиозаписот не е анализиран. Овој сервис не обработува подвижна слика или звучни записи. За оваа задача не е испратено барање до ВИ-модел или корпус. Може изречно да побарате анализа на статичен кадар или доставен транскрипт во соодветно конфигуриран простор; ниту едното не претставува целосна анализа на видео.';
  }

  // WPA-VISION-001: an attachment request must not be answered by text retrieval.
  // This is a conservative input-scope guard, not a vision model or semantic classifier.
  function publicAttachmentScope(question) {
    var q=String(question||'').trim();
    var prefix=/^(?:само\s+текст|text\s+only)\s*:\s*/iu;
    var textOnly=prefix.test(q);
    var plain=q.replace(prefix,'').trim();
    var staged=Boolean(localPreview?.getCount()>0);
    var mkRef=/(?:сликата|фотографијата|плакатот|постерот|документот|датотеката|прилогот|(?:оваа|ова|овој|приложен\p{L}*|прикачен\p{L}*)\s+(?:слик\p{L}*|фотограф\p{L}*|плакат\p{L}*|постер\p{L}*|документ\p{L}*|датотек\p{L}*|pdf))/iu;
    var mkTask=/(?:анализира|прочита|опиши|опишете|препозна|извлеч|транскриб|преведи|провери|спореди|што\s+(?:има|пишува|гледаш|содржи|прикажува)|резимира|сумира)/iu;
    var enRef=/\b(?:(?:this|the|attached|uploaded|selected)\s+(?:(?:attached|uploaded|selected)\s+)?(?:image|photo(?:graph)?|picture|poster|file|document|attachment|pdf)|attachment)\b/i;
    var enTask=/\b(?:analy[sz]e|read|describe|identify|extract|transcribe|translate|review|summari[sz]e|compare|what|check)\b/i;
    var explicit=mkRef.test(plain)&&mkTask.test(plain)||enRef.test(plain)&&enTask.test(plain);
    return {blocked:explicit||(staged&&!textOnly)||(textOnly&&!plain),textOnly:textOnly,question:plain};
  }
  function attachmentLimit() {
    return isEnglish()
      ? 'Attachment not analysed. The public chat cannot read local images or documents. No AI or corpus request was sent for this turn. For a general text question, remove the local files or start with “Text only:”. Actual file analysis requires the separately configured protected pilot.'
      : 'Прилогот не е анализиран. Јавниот разговор не може да чита локални слики или документи. За ова прашање не е испратено барање до ВИ или корпусот. За општо текстуално прашање, отстранете ги локалните датотеки или почнете со „Само текст:“. За вистинска анализа е потребен посебно конфигуриран заштитен пилот.';
  }
  function textOnlyNotice() {
    return isEnglish()?'Text-only answer — local files were not read.':'Само текстуален одговор — локалните датотеки не се прочитани.';
  }

  async function requestAnswer(question, signal) {
    if(signal?.aborted)throw new DOMException('Aborted','AbortError');
    if(unsupportedMediaIntent(question))return {answer:mediaLimit(isEnglish()),local:false,attachmentBlocked:true};
    if(privateWorkspaceOnly()){
      if(!privateWorkspace?.ready())throw Error('CONSENT_REQUIRED');
      return privateWorkspace.analyze({question,history:history.slice(0,-1).filter(function(x){return !x.attachmentBlocked;}),signal});
    }
    if(signal?.aborted)throw new DOMException('Aborted','AbortError');
    var scope=publicAttachmentScope(question);
    if(scope.blocked)return {answer:attachmentLimit(),local:false,attachmentBlocked:true};
    question=scope.question;
    function scoped(answer){return scope.textOnly?textOnlyNotice()+'\n\n'+answer:answer;}
    var lang = String(document.documentElement.lang || 'mk').toLowerCase().slice(0, 2) || 'mk';
    var payload = {
      message: question,
      question: question,
      query: question,
      lang: lang,
      language: lang,
      history: history.filter(function(x){return !x.attachmentBlocked;}).slice(-6).map(function(x){return {role:x.role,content:x.content};}),
      quality: '3layer_academic',
      source_priority: 'sande_author_corpus_first',
      proactive_fallback: true,
      context: 'World Protocol Academy public page: ' + currentPath
    };
    var lastError = null;
    for (var i = 0; i < ENDPOINTS.length; i += 1) {
      try {
        if(signal?.aborted)throw new DOMException('Aborted','AbortError');
        var remote = await callEndpoint(ENDPOINTS[i], payload, signal);
        if(remote.data?.mode==='unsupported_media')return {answer:mediaLimit(isEnglish()),local:false,attachmentBlocked:true};
        if (!isNoContextAnswer(remote.answer, remote.data)) {
          return { answer: scoped(remote.answer), local: false, data: remote.data };
        }
        lastError = new Error('Academic backend returned no-context after retrieval/proactive path');
      } catch (error) {
        lastError = error;
      }
    }

    // Last-resort fail-safe only. It must never pre-empt the author corpus or proactive agent.
    if(signal?.aborted)throw new DOMException('Aborted','AbortError');
    var local = localCoreAnswer(question);
    if (local) return { answer: scoped(copy().localNotice + '\n\n' + local), local: true };
    throw lastError || new Error('All endpoints unavailable');
  }

  async function send() {
    if (busy) return;
    var input = document.getElementById('wpaPublicVsInput');
    var question = input ? input.value.trim() : '';
    if (!question) return;
    if(!privateReady()){workspaceView?.show(true);return;}
    workspaceView?.show(false);
    busy = true;
    var controller=new AbortController();
    activeRequest=controller;
    var myVersion = ++requestVersion;
    var startedAt = performance.now();
    input.value = '';
    addMessage(question, 'user', undefined, history.length);
    var working = showWorking();
    activeWorking=working;
    history.push({ role: 'user', content: question });
    refreshProactive();

    var button = document.getElementById('wpaPublicVsSend');
    var status = document.getElementById('wpaPublicVsStatus');
    if (button) button.disabled = true;
    var stopButton=document.getElementById('wpaPublicVsStop');
    if(stopButton)stopButton.hidden=false;
    if (status) status.textContent = copy().connecting;

    try {
      var result = await requestAnswer(question, controller.signal);
      if (myVersion !== requestVersion) return;
      if (working) working.remove();
      workspaceView?.show(false);
      addMessage(result.answer, 'bot', elapsedSeconds(startedAt));
      if(result.attachmentBlocked)history[history.length-1].attachmentBlocked=true;
      history.push({ role: 'assistant', content: result.answer, attachmentBlocked: Boolean(result.attachmentBlocked) });
      if(privateWorkspaceOnly()&&!result.attachmentBlocked)document.getElementById('wpaPublicVsMsgs').closest('.wpa-public-vs-panel')?.dispatchEvent(new CustomEvent('wpa-private-answer',{detail:{answer:result.data?.answer||result.answer}}));
      refreshProactive();
      if (status) status.textContent = result.local ? copy().offline : '';
      if (result.local) window.setTimeout(function () { if (status && status.textContent === copy().offline) status.textContent = ''; }, 2200);
    } catch (error) {
      if (myVersion !== requestVersion) return;
      if (working) working.remove();
      workspaceView?.show(false);
      var code=/^[A-Z0-9_]{1,80}$/.test(String(error?.message||''))?String(error.message):'';
      addMessage(privateWorkspaceOnly()?((isEnglish()?'Protected analysis failed. No public fallback.':'Заштитената анализа не успеа. Нема пренасочување кон јавниот сервис.')+(code?' ['+code+']':'')):copy().error, 'bot', elapsedSeconds(startedAt));
      if (status) status.textContent = '';
    } finally {
      if (myVersion !== requestVersion) return;
      if (working) working.remove();
      busy = false;
      activeRequest=null;activeWorking=null;
      if(stopButton)stopButton.hidden=true;
      if (button) button.disabled = false;
      // Do not steal focus or reopen the mobile keyboard after an answer.
    }
  }

  function mount() {
    installStyles();
    protectAllInputs();
    if (isExcluded() || document.getElementById('wpaPublicVsFab') || !document.body) return;

    hideLegacyBots();
    var text = copy();
    var panel = document.createElement('section');
    panel.id = 'wpaPublicVsPanel';
    panel.className = 'wpa-public-vs-panel';
    panel.setAttribute('role', 'dialog');
    panel.setAttribute('aria-label', text.title);
    panel.setAttribute('data-virtual-sande-widget', 'public-recovery');
    panel.setAttribute('data-wpa-public-release', 'phase1-20261124');
    panel.setAttribute('data-wpa-public-enhancement','local-preview-rings-v1');
    panel.innerHTML = '<div class="wpa-public-vs-head"><span class="wpa-public-vs-mark"><img src="/logo.webp" alt="World Protocol Academy logo" width="38" height="38"></span><div class="wpa-public-vs-copy"><div class="wpa-public-vs-title">' + text.title + '</div><div class="wpa-public-vs-sub">' + text.subtitle + '</div></div><button class="wpa-public-vs-close" type="button" aria-label="' + text.close + '">×</button></div><div class="wpa-public-vs-status" id="wpaPublicVsStatus" aria-live="polite"></div><div class="wpa-public-vs-msgs" id="wpaPublicVsMsgs"></div><form class="wpa-public-vs-form" id="wpaPublicVsForm" novalidate><textarea class="wpa-public-vs-input" id="wpaPublicVsInput" maxlength="700" spellcheck="false" autocorrect="off" autocomplete="off" placeholder="' + text.placeholder + '"></textarea><button class="wpa-public-vs-send" id="wpaPublicVsSend" type="submit">' + text.send + '</button></form><div class="wpa-public-vs-tools"><button class="wpa-public-vs-clear" id="wpaPublicVsClear" type="button">' + text.clear + '</button></div>';

    var fab = document.createElement('button');
    fab.id = 'wpaPublicVsFab';
    fab.className = 'wpa-public-vs-fab';
    fab.type = 'button';
    fab.setAttribute('aria-label', text.label);
    fab.setAttribute('aria-expanded', 'false');
    fab.setAttribute('data-virtual-sande-widget', 'launcher-recovery');
    fab.innerHTML = '<img src="/logo.webp" alt="" width="64" height="64">';

    document.body.appendChild(panel);
    document.body.appendChild(fab);
    workspaceView=createWorkspaceView(panel);
    protectAllInputs();
    addMessage(text.welcome, 'bot');

    // Self-contained local Protocol Planner; no OpenAI, files, browser sensors,
    // automatic sending or changes to the canonical production /ask endpoint.
    import('/scripts/virtual-sande-protocol-practice-ui.mjs?v=20261124-rc1')
      .then(function(mod){
        if(!document.getElementById('wpaPublicVsPanel'))return;
        protocolPractice=mod.createProtocolPracticeStudio(panel,{
          maxQuestionChars:680,
          onCompose:function(question){
            var input=document.getElementById('wpaPublicVsInput');
            if(!input)return;
            input.value=String(question||'').slice(0,690);
            refreshProactive();
            if(!panel.classList.contains('open')){
              panel.classList.add('open');
              fab.setAttribute('aria-expanded','true');
            }
            workspaceView?.show(false);
            input.focus({preventScroll:true});
          }
        });
        workspaceView?.add('[data-wpa-protocol-planner]');
      })
      .catch(function(){
        // The original academic chat stays operational if planner assets fail.
        protocolPractice=null;
      });

    // Local suggestions only; typing never sends a background request.
    import('/scripts/virtual-sande-proactive-intent.mjs?v=20261124-rc1')
      .then(function(mod){ proactiveIntent=mod.mountProactiveIntent(panel,{getHistory:function(){return history.slice();}}); workspaceView?.add('[data-wpa-proactive]'); })
      .catch(function(){ proactiveIntent=null; });

    // Progressive enhancement; protected voice is on-device only.
    if(privateWorkspaceOnly()){
      document.getElementById('wpaPublicVsInput').maxLength=3000;
      import('/scripts/virtual-sande-protected-voice-r01.mjs')
        .then(function(mod){publicVoice=mod.mountProtectedVoice(panel);workspaceView?.add('[data-wpa-protected-voice]');})
        .catch(function(){/* Voice optional; typing remains available. */});
    }
    if(!privateWorkspaceOnly())import('/scripts/virtual-sande-public-voice.mjs?v=20261124-phase1')
      .then(function(mod){publicVoice=mod.mountPublicVoice(panel);workspaceView?.add('[data-wpa-public-voice]');})
      .catch(function(){/* Keep baseline chat available if asset loading fails. */});

    // Local preview stays separate from the public AI transport. No file data
    // is passed to requestAnswer; users explicitly choose chat text themselves.
    import('/scripts/virtual-sande-local-preview.mjs?v=20261124-preview-v1')
      .then(function(mod){
        var preview=mod.mountLocalPreview(panel,{privateMode:privateWorkspaceOnly()});
        localPreview=preview;
        workspaceView?.add('[data-wpa-local-preview]');
        // A file drop is an explicit request to open the tools view; never send it.
        if(preview)panel.addEventListener('drop',function(event){
          if(event.dataTransfer?.files?.length)workspaceView?.show(true);
        });
        if(privateWorkspaceOnly())return import('/scripts/virtual-sande-multimodal-workspace.mjs?v=rc3').then(function(m){
          privateWorkspace=m.mountMultimodalWorkspace(panel,preview);
          workspaceView?.add('[data-wpa-multimodal]');
        });
      })
      .catch(function(){/* Existing public chat remains available. */});

    panel.addEventListener('wpa-private-input-changed',function(){if(!privateWorkspaceOnly())return;if(busy){invalidateRequest();var s=document.getElementById('wpaPublicVsStatus');if(s)s.textContent=isEnglish()?'Stopped: private inputs changed.':'Запрено: приватните влезни податоци се изменети.';}});
    var expand=document.createElement('button');expand.type='button';expand.className='wpa-public-vs-expand';expand.textContent='⛶';
    expand.setAttribute('aria-label',isEnglish()?'Expand conversation':'Прошири разговор');expand.setAttribute('aria-pressed','false');
    panel.querySelector('.wpa-public-vs-close').before(expand);
    expand.onclick=function(){var enabled=panel.classList.toggle('wpa-vs-expanded');expand.setAttribute('aria-pressed',String(enabled));};
    var chatTools=panel.querySelector('.wpa-public-vs-tools');
    function tool(label,fn,id){
      var b=document.createElement('button');b.type='button';b.className='wpa-public-vs-clear';b.textContent=label;if(id)b.id=id;b.onclick=fn;chatTools.prepend(b);return b;
    }
    var stop=tool(isEnglish()?'■ Stop':'■ Стоп',function(){
      invalidateRequest();
      var status=document.getElementById('wpaPublicVsStatus');
      if(status)status.textContent=isEnglish()?'Stopped displaying this response.':'Прикажувањето на одговорот е запрено.';
      publicVoice?.stopVoice();
      if(window.speechSynthesis)window.speechSynthesis.cancel();
    },'wpaPublicVsStop');
    stop.hidden=true;
    tool(isEnglish()?'Export chat':'Извези разговор',function(){
      if(privateWorkspaceOnly()&&!window.confirm(isEnglish()?'Export this protected conversation to a local file?':'Да се извезе овој заштитен разговор во локална датотека?'))return;
      var content=history.map(function(x){return (x.role==='user'?'USER':'VIRTUAL SANDE')+'\n'+x.content;}).join('\n\n---\n\n');
      if(!content)return;
      var url=URL.createObjectURL(new Blob([content],{type:'text/markdown;charset=utf-8'}));
      var a=document.createElement('a');a.href=url;a.download='virtual-sande-conversation.md';document.body.append(a);a.click();a.remove();setTimeout(function(){URL.revokeObjectURL(url);},1500);
    });
    fab.addEventListener('click', function () {
      var open = panel.classList.toggle('open');
      fab.setAttribute('aria-expanded', open ? 'true' : 'false');
      if (open) {
        workspaceView?.revealLatest();
        document.getElementById('wpaPublicVsMsgs').focus({preventScroll:true});
      }
      else publicVoice?.stopVoice();
    });

    panel.querySelector('.wpa-public-vs-close').addEventListener('click', function () {
      panel.classList.remove('open');
      fab.setAttribute('aria-expanded', 'false');
      publicVoice?.stopVoice();
    });

    document.getElementById('wpaPublicVsForm').addEventListener('submit', function (event) {
      event.preventDefault();
      send();
    });

    document.getElementById('wpaPublicVsInput').addEventListener('keydown', function (event) {
      if (event.key === 'Enter' && !event.shiftKey && !event.isComposing) {
        event.preventDefault();
        send();
      }
    });

    document.getElementById('wpaPublicVsClear').addEventListener('click', function () {
      invalidateRequest();
      history = [];
      workspaceView?.show(false);
      if(protocolPractice)protocolPractice.reset();
      document.getElementById('wpaPublicVsMsgs').innerHTML = '';
      var clearInput = document.getElementById('wpaPublicVsInput');
      var clearSend = document.getElementById('wpaPublicVsSend');
      var clearStatus = document.getElementById('wpaPublicVsStatus');
      if (clearInput) clearInput.value = '';
      if (clearSend) clearSend.disabled = false;
      if (clearStatus) clearStatus.textContent = '';
      addMessage(copy().welcome, 'bot');
      refreshProactive();
    });

    document.addEventListener('keydown', function (event) {
      if (event.key === 'Escape' && panel.classList.contains('open')) {
        panel.classList.remove('open');
        fab.setAttribute('aria-expanded', 'false');
        publicVoice?.stopVoice();
      }
    });
  }

  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', mount, { once: true });
  else mount();
  window.setTimeout(mount, 400);
  window.setTimeout(mount, 1600);
  window.setTimeout(protectAllInputs, 2500);
})();
