// WPA research answer quality R01 — bounded, curated starter + honest abstention.
// No network, provider, corpus, authorship claim, final manuscript or publication.
export const RESEARCH_QUALITY_VERSION='wpa-research-answer-quality-r01';
const clean=value=>String(value||'').normalize('NFKC').toLowerCase().replace(/[^\p{L}\p{N}]+/gu,' ').trim();
const isEnglish=(lang,message)=>lang==='en'||(lang!=='mk'&&!/[а-шѓќѕџјљњ]/iu.test(message));
const isWritingRequest=q=>/(?:^|\s)(?:труд\p{L}*|статиј\p{L}*|paper|article|manuscript)(?:\s|$)/u.test(q)&&/(нап[ртаи]\p{L}*|подготв\p{L}*|изработ\p{L}*|состав\p{L}*|дај|write|draft|prepare|develop|compose)/u.test(q)&&!/(не\s+(?:ми\s+)?(?:пишувај|пишув|подготвувај|напиши)|do not (?:write|draft|prepare)|don t (?:write|draft|prepare))/u.test(q);
const dressTopic=q=>/(облекув\p{L}*|дрес\s*код|attire|dress(?:\s+code)?|clothing)/u.test(q)&&/(дипломат\p{L}*|diplomat\p{L}*|амбасад\p{L}*|ambassador\p{L}*)/u.test(q);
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
 const q=clean(message); if(!isWritingRequest(q)||!dressTopic(q)||!['','mk','en'].includes(lang))return null;
 if(/(најнов|денес|latest|today|current law|нов закон|направи.*без извори|no sources)/u.test(q))return null;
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
