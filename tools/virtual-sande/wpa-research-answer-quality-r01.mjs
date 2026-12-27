// WPA research answer quality R02 — bounded, curated starter + honest abstention.
// No network, provider, corpus, authorship claim, final manuscript or publication.
export const RESEARCH_QUALITY_VERSION='wpa-research-answer-quality-r02';
const clean=value=>String(value||'').normalize('NFKC').toLowerCase().replace(/[^\p{L}\p{N}]+/gu,' ').trim();
const isEnglish=(lang,message)=>lang==='en'||(lang!=='mk'&&!/[а-шѓќѕџјљњ]/iu.test(message));
// Match an affirmative action and its object together. Keep the remaining
// scope intact so dates, source requirements and second tasks go downstream.
const mkWriting=/^(?:(?:те молам|ве молам|да те замолам|може ли|можеш ли|сакам) )?(?:да )?(?:ми )?(?:напиши|напишеш|направи|направиш|наптавиш|подготви|подготвиш|изработи|изработиш|состави|составиш|дај) (?:ми )?(?:еден |една )?(?:научен |научна |истражувачки |академски )?(?:труд|статија|ракопис)(?: |$)/u;
const enWriting=/^(?:(?:can|could|would) you )?(?:please )?(?:write|draft|prepare|develop|compose) (?:me )?(?:a |an )?(?:research |scientific |academic )?(?:paper|article|manuscript)(?: |$)/u;
const isWritingRequest=q=>mkWriting.test(q)||enWriting.test(q);

// Only these complete topics fit the fixed bibliography. Preserve the
// reported MK typo and the original English "dress code and attire" case.
function matchesCuratedScope(q){
 const request=q.match(mkWriting)||q.match(enWriting);
 if(!request)return false;
 const topic=q.slice(request[0].length);
 return /^(?:за|на тема) (?:начинот на |начинот за )?(?:дипломатско(?:то)? облекување|дипломатска(?:та)? облека|дипломатски(?:от)? дрес ?код|облекување(?:то)? (?:во дипломатскиот свет|во дипломатијата|на дипломатите))$/u.test(topic)
  || /^(?:on|about|regarding) (?:the )?(?:diplomatic (?:dress(?: code)?(?: and attire)?|attire|clothing)|(?:dress code|attire|clothing) for diplomats)$/u.test(topic);
}
const REFERENCES=[
 'UN Protocol and Liaison Service, Manual of Protocol, presentation of credentials (official indexed passage; direct PDF not retrieved in this review): https://www.un.org/dgacm/en/content/protocol/manual-of-protocol',
 'US Department of State, Overseas Briefing Center, Protocol for the Modern Diplomat (1998), section V, Dress (archived guidance, not a universal current rule): https://1997-2001.state.gov/obc/pubs/protocol.html',
 'Hampshire County Council / Lieutenancy, Hosting a Royal visit, Dress (local practice): https://www.hants.gov.uk/aboutthecouncil/lieutenancy/royalvisits/hosting'
];
const MK_REFS=[
 'ОН, Служба за протокол и врски, Manual of Protocol, дел за предавање акредитиви (официјален индексиран пасус; PDF не е директно отворен при оваа проверка): https://www.un.org/dgacm/en/content/protocol/manual-of-protocol',
 'Стејт департмент на САД, Overseas Briefing Center, Protocol for the Modern Diplomat (1998), дел V, Dress (архивска насока): https://1997-2001.state.gov/obc/pubs/protocol.html',
 'Hampshire County Council / Lieutenancy, Hosting a Royal visit, Dress (локална практика): https://www.hants.gov.uk/aboutthecouncil/lieutenancy/royalvisits/hosting'
];
const MK=[
 'РАБОТЕН НАЦРТ ЗА НАУЧНО РАЗРАБОТУВАЊЕ — не е финален рецензиран труд.',
 'Дипломатското облекување како протоколарен код и средство за невербална комуникација',
 'Апстракт: Облекувањето во дипломатската практика не е само прашање на личен вкус. Во зависност од функцијата, поводот и културниот контекст, тоа учествува во претставувањето на институцијата, комуницирањето почит и обезбедувањето предвидливост на церемонијата. Предложениот труд го разгледува односот меѓу формалноста, локалните обичаи и институционалниот мандат. Се предлага компаративна анализа на официјални протоколарни упатства; нема нови емпириски резултати.',
 'Клучни зборови: дипломатски протокол, дрес-код, невербална комуникација, културна чувствителност, церемонијал.',
 '1. Вовед и истражувачко прашање: Како изборот на облека станува институционален сигнал? Тезата за проверка е дека соодветноста зависи од конкретниот настан, не од универзален каталог на облека.',
 '2. Нормативен и компаративен контекст: Индексираната насока на Службата за протокол на ОН за предавање акредитиви пред генералниот секретар препорачува темно деловно одело или национална носија [1]. Архивскиот американски прирачник разграничува формални, полуформални и неформални прилики [2]. Насоките за кралска посета во Hampshire бараат прецизен дрес-код во програмата и допускаат посебни исклучоци [3]. Овие три контексти не се идентични и не воспоставуваат единствено глобално право.',
 '3. Практична типологија: службен состанок — професионална деловна облека според поканата; свечена вечера — black tie или white tie кога е изречно означено; предавање акредитиви — проверка на протоколот на конкретниот домаќин; национална носија, униформа и одликувања — само кога се соодветни и дозволени. Не претпоставувајте правила врз основа на пол или националност.',
 '4. Методологија: предложена анализа на документи и компаративна матрица по настан, домаќин, степен на формалност, дозволени алтернативи и извор. За емпириски дел би биле потребни реални етички одобренија и податоци; тие не се спроведени.',
 '5. Заклучок: Протоколарната подготвеност се состои во проверка на поканата, локалниот обичај и насоката од надлежниот протокол. Кога дрес-кодот е неодреден, побарајте појаснување пред настанот. Дипломатското облекување треба да го поддржува достоинството на претставувањето, не да произведува непотребна исклученост.',
 'Почетни институционални извори (човечка проверка пред формално цитирање):',
 ...MK_REFS.map((s,i)=>'['+(i+1)+'] '+s),
 'Овој локално подготвен образовен нацрт користи наведени јавни референци, а не жива проверка на WPA корпусот или ново пребарување; содржината мора да се доразработи и авторски одобри пред поднесување.'
].join('\n\n');
const EN=[
 'WORKING RESEARCH DRAFT — not a completed peer-reviewed paper.',
 'Diplomatic dress as a protocol code and a form of non-verbal communication',
 'Abstract: Attire in diplomatic practice can contribute to institutional representation, mutual respect and predictable ceremonial conduct. This proposed study examines formality, local custom and institutional mandate through a comparative reading of official guidance. No empirical results are claimed.',
 'Keywords: diplomatic protocol, dress code, non-verbal communication, cultural sensitivity, ceremonial.',
 '1. Research question: How does attire operate as an institutional signal? The proposition to examine is that appropriate dress depends on the specific occasion rather than a universal catalogue.',
 '2. Comparative context: the indexed UN guidance for presentation of credentials to the Secretary-General recommends dark business dress or national attire [1]. The archived US handbook distinguishes formal, semi-formal and informal occasions [2]. Hampshire guidance asks the host to specify the dress code and recognises exceptions [3]. These distinct contexts do not establish a single global legal rule.',
 '3. Practice: distinguish professional meetings, evening ceremonies, credential presentation, national dress, uniforms and decorations. Verify the invitation and the host protocol; avoid assumptions based on gender or nationality.',
 '4. Proposed method: compare source documents, event type, host, degree of formality and permitted alternatives. Any empirical study requires real data and appropriate ethics review; none was conducted.',
 '5. Conclusion: confirm the invitation, local customs and host instructions. Ask the protocol officer when the required dress is unclear. Attire should support dignified representation, not unnecessary exclusion.',
 'Starting institutional references, for human verification before formal citation:',
 ...REFERENCES.map((s,i)=>'['+(i+1)+'] '+s),
 'This curated educational draft is not live WPA corpus retrieval or a new web search. Further research and author approval are required before submission.'
].join('\n\n');
export function diplomaticDressDraft(message='',lang=''){
 if(!['','mk','en'].includes(lang)||!matchesCuratedScope(clean(message)))return null;
 const en=isEnglish(lang,message);
 return {ok:true,mode:'curated_research_draft',servedBy:RESEARCH_QUALITY_VERSION,hasContext:false,sources:[],sourceDetails:[],human_review_required:true,reference_basis:'curated_public_references_not_live_retrieval',requestedLang:en?'en':'mk',answerLang:en?'en':'mk',answer:en?EN:MK};
}
export function inadequateThirdPartyResponse(data,message='',lang=''){
 if(!data||data.ok!==true||![data.mode,data.servedBy].some(x=>x==='third_party_reference'||x==='v33.9-third-party-safe'))return null;
 const ans=String(data.answer||'').trim();
 if(!/(?:релевантен академски контекст и содржина\.?|relevant academic context and content\.?)\s*$/iu.test(ans))return null;
 if(!/според доставените извори|according to the retrieved sources/iu.test(ans))return null;
 const en=isEnglish(lang,message);
 const writing=isWritingRequest(clean(message));
 const answer=en
  ? 'I did not find enough relevant material to substantiate an answer. The retrieved references do not establish a usable summary.'+(writing?' I can help develop a provisional research plan (question, literature, methodology, argument and limitations) once suitable sources are available.':'')
  : 'Не пронајдов доволно релевантен материјал за доказно поткрепен одговор. Пронајдените извори не даваат употреблива синтеза.'+(writing?' Можам да подготвам работна истражувачка рамка (прашање, литература, методологија, аргументација и ограничувања) кога ќе обезбедиме соодветни извори.':'');
 return {...data,mode:'insufficient_evidence',servedBy:RESEARCH_QUALITY_VERSION,hasContext:false,sources:[],sourceDetails:[],results:[],human_review_required:true,answer};
}

// Source: UN Treaty Series, Vienna Convention on Consular Relations (1963).
// Deliberately an article-indexed paraphrase, not a verbatim or authenticated translation.
const VCCR_URL='https://legal.un.org/ilc/texts/instruments/english/conventions/9_2_1963.pdf';
const VCCR_MK=[
 'Виенска конвенција за конзуларни односи (1963) — избор на клучни членови за академска ориентација.',
 'Член 2 — конзуларните односи се воспоставуваат со заемна согласност; прекинот на дипломатските односи сам по себе не ги прекинува конзуларните.',
 'Член 5 — конзуларни функции: заштита на интересите и помош на државјаните, развој на врските, издавање документи и други дозволени функции.',
 'Член 12 — шефот на конзуларното претставништво се прима со одобрение (егзекватура).',
 'Членови 31 и 33 — ограничена неповредливост на конзуларните простории; посебна неповредливост на архивите и документите. Член 31 предвидува исклучоци и услови.',
 'Член 35 — слобода на службена комуникација; за конзуларната торба постои посебна условна постапка при сериозно сомнение, различна од дипломатската торба.',
 'Член 36 — комуникација со државјани: задржаното лице се известува без одлагање за правата; конзуларното претставништво се известува без одлагање ако лицето го побара тоа. Предвидени се посети и правно застапување; изречното противење на лицето мора да се почитува.',
 'Член 41 — личната неповредливост на конзуларните службеници е ограничена: притвор пред судење е можен за тешко кривично дело со одлука на надлежен судски орган.',
 'Член 43 — функционален имунитет за службени дејствија; предвидени се исклучоци од граѓанска јурисдикција.',
 'Член 55 — обврска за почитување на законите на државата-примател и немешање во нејзините внатрешни работи.',
 'Член 58 — почесните конзуларни службеници имаат посебен режим; тој не е идентичен со режимот за кариерни конзуларни службеници.',
 'Извор: Обединети нации, оригинален текст на Конвенцијата, усвоена на 24 април 1963 година: '+VCCR_URL,
 'Ова е кратка парафраза, а не дословен цитат или заверен македонски превод. За конкретен случај проверете го целосниот текст и применливото право. Не е извршено ново пребарување во живо.'
].join('\n\n');
const VCCR_EN=[
 'Vienna Convention on Consular Relations (1963) — selected key articles for academic orientation.',
 'Article 2 — consular relations rest on mutual consent; severance of diplomatic relations does not by itself sever consular relations.',
 'Article 5 — consular functions include assisting nationals, protecting interests, developing relations and issuing documents.',
 'Article 12 — admission of the head of a consular post through the exequatur.',
 'Articles 31 and 33 — qualified protection of consular premises, and inviolability of consular archives and documents.',
 'Article 35 — official communications; the consular bag has a distinct conditional procedure where serious grounds for suspicion exist.',
 'Article 36 — detained persons must be informed of their rights without delay; notify the consular post without delay if the person requests it. Visits and arranging legal representation are provided for; express opposition must be respected.',
 'Article 41 — qualified personal inviolability: detention pending trial is possible for a grave crime following a competent judicial decision.',
 'Article 43 — functional immunity for official acts, subject to specified civil exceptions.',
 'Article 55 — respect host-state law and non-interference.',
 'Article 58 — separate regime for honorary consular officers, not identical to that for career officers.',
 'Source: United Nations, original Convention adopted 24 April 1963: '+VCCR_URL,
 'This is an article-indexed paraphrase, not a verbatim quotation or legal advice. Consult the complete treaty and applicable law for an individual case. No new live retrieval was performed.'
].join('\n\n');
export function consularConventionReference(message='',lang=''){
 const q=clean(message);
 if(!['','mk','en'].includes(lang)||!/(виенск\p{L}* конвенциј\p{L}* за конзуларн\p{L}* (?:односи|работи)|vienna convention on consular relations|vccr)/u.test(q))return null;
 if(!/(најзначајн\p{L}*|најважн\p{L}*|клучн\p{L}*|key|main|most important|principal)/u.test(q)||!/(член\p{L}*|articles)/u.test(q))return null;
 if(/\d|споредб\p{L}*|разлик\p{L}*|конкрет\p{L}*|мој\p{L}*|уапсен|притворен|денес|најнов|compare|difference|my |case|latest|today|verbatim|exact text|дословно|точен текст|не (?:ми )?цитирај/u.test(q))return null;
 const en=isEnglish(lang,message);
 return {ok:true,mode:'curated_legal_reference',servedBy:RESEARCH_QUALITY_VERSION,hasContext:false,sources:[],sourceDetails:[],human_review_required:true,reference_basis:'official_treaty_text_1963_not_live_retrieval',requestedLang:en?'en':'mk',answerLang:en?'en':'mk',answer:en?VCCR_EN:VCCR_MK};
}

// Conservative safeguard for likely incomplete generated list prose. Never invent a continuation,
// treat a heuristic as a provider stop reason, or retry a model automatically.
export function possiblyIncompleteResponse(data,message='',lang=''){
 if(!data||data.ok!==true||data.servedBy!=='llm'||!['','mk','en'].includes(lang))return null;
 const ans=String(data.answer||'').trim();
 if(ans.length<200||!/[\p{L}]$/u.test(ans)||!/(?:член\s+\d+|article\s+\d+|(?:^|\n)\s*[-•]\s+)/iu.test(ans.replace(/\s+-\s+/g,'\n- ')))return null;
 // Exclude URLs, fenced code and explicitly requested short fragments.
 if(/https?:\/\/|\x60\x60\x60/u.test(ans)||/\b(?:headline|keywords)\b|наслов|клучни зборови/iu.test(message))return null;
 const en=isEnglish(lang,message);
 return {...data,mode:'incomplete_answer_review',servedBy:RESEARCH_QUALITY_VERSION,hasContext:false,sources:[],sourceDetails:[],results:[],human_review_required:true,answer:en?'The generated answer appears incomplete and has been withheld rather than presented as a completed response. Please narrow the question or request one section at a time.':'Генерираниот одговор изгледа нецелосен и не е прикажан како завршен. Ве молам стеснете го прашањето или побарајте поединечен дел.'};
}
