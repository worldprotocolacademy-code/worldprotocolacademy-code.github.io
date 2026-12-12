/* Separate ceremonial procedures from facts about a named entity.
 * Source review: 2026-12-12. Educational guidance, not national legal authority.
 */
export const PROCEDURE_VERSION='WPA_SYMBOLS_PROCEDURE_R01';
const words=v=>String(v??'').normalize('NFKC').match(/[\p{L}\p{N}]+/gu)||[];
const norm=v=>words(v).map(w=>w.toLowerCase()).join(' ');
const has=(q,re)=>re.test(q);
const anthem=q=>has(q,/(?:^| )(?:химн[\p{L}]*|anthems?)(?: |$)/u);
const flag=q=>has(q,/(?:^| )(?:знам[еоињ][\p{L}]*|flags?)(?: |$)/u);
const guest=q=>has(q,/(?:^| )(?:гост[\p{L}]*|посетител[\p{L}]*|guest[\p{L}]*|visiting|visitor[\p{L}]*)(?: |$)/u);
const host=q=>has(q,/(?:^| )(?:домаќин[\p{L}]*|host[\p{L}]*|receiving)(?: |$)/u);
const sequence=q=>has(q,/(?:^| )(?:прво|прва|прв|редослед[\p{L}]*|по ред|која прва|first|order|sequence|before|after)(?: |$)/u);
const ceremony=q=>has(q,/(?:^| )(?:посет[\p{L}]*|пречек[\p{L}]*|церемони[\p{L}]*|протокол[\p{L}]*|настан[\p{L}]*|visit[\p{L}]*|ceremon[\p{L}]*|reception|protocol|event)(?: |$)/u);
const action=q=>has(q,/(?:^| )(?:интонир[\p{L}]*|пушта[\p{L}]*|извед[\p{L}]*|свир[\p{L}]*|постав[\p{L}]*|истакн[\p{L}]*|редослед[\p{L}]*|play[\p{L}]*|perform[\p{L}]*|display[\p{L}]*|arrang[\p{L}]*|position[\p{L}]*|order|sequence)(?: |$)/u);
const article28=q=>anthem(q)&&/(?:^| )(?:член(?:от)?|article) 28(?: |$)/u.test(q);
const domesticSequence=q=>anthem(q)&&!flag(q)&&sequence(q)&&/(?:^| )(?:во (?:република )?(?:северна )?македонија|in (?:the republic of )?(?:north )?macedonia)(?: |$)/u.test(q);
export function isProceduralSymbolQuestion(message){
 const q=norm(message);
 if(!(anthem(q)||flag(q)))return false;
 return article28(q)||domesticSequence(q)||(guest(q)&&host(q)&&(sequence(q)||action(q)))||
        (ceremony(q)&&action(q)&&(sequence(q)||guest(q)||host(q)||/(?:^| )(?:како|how|where|каде|дали|should)(?: |$)/u.test(q)));
}

const MK_LAW=Object.freeze({
 article:28,jurisdiction:'MK',gazette:'32/97; 110/08',checked_at:'2026-12-12',
 text_url:'https://ener.gov.mk/files/propisi_files/documents/284_%D0%97%D0%B0%D0%BA%D0%BE%D0%BD%20%D0%B7%D0%B0%20%D1%83%D0%BF%D0%BE%D1%82%D1%80%D0%B5%D0%B1%D0%B0%20%D0%BD%D0%B0%20%D0%B3%D1%80%D0%B1%D0%BE%D1%82%2C%20%D0%B7%D0%BD%D0%B0%D0%BC%D0%B5%D1%82%D0%BE%20%D0%B8%20%D1%85%D0%B8%D0%BC%D0%BD%D0%B0%D1%82%D0%B0%20%D0%BD%D0%B0%20%D0%A0.pdf#page=8',
 registry_url:'https://ldbis.pravda.gov.mk/PregledNaZakon.aspx?id=4515',
 amendment_registry_url:'https://ldbis.pravda.gov.mk/PregledNaZakon.aspx?id=15267',
 status:'ACTIVE_IN_LDBIS_AT_REVIEW',
 amendment_effect:'110/08 does not amend Article 28'
});
const REFERENCES=Object.freeze([
 'https://2021-2025.state.gov/protocol-reference/',
 'https://www.urm.lt/en/protocol-information/protocol-guide-for-diplomatic-missions-in-lithuania/visits-to-lithuania/965'
]);
export function anthemOrderReference(message,lang){
 const q=norm(message);
 const legalOnly=article28(q)||domesticSequence(q);
 const generic=anthem(q)&&!flag(q)&&guest(q)&&host(q)&&sequence(q)&&isProceduralSymbolQuestion(message);
 if(!legalOnly&&!generic)return null;
 if(!legalOnly&&/(?:^| )(?:повеќе|мултилатерал[\p{L}]*|спорт[\p{L}]*|погреб[\p{L}]*|вечера|банкет[\p{L}]*|multiple|multilateral|sports?|funeral|banquet|dinner)(?: |$)/u.test(q))return null;
 if(lang&&lang!=='mk'&&lang!=='en')return null;
 const en=lang==='en'||(!lang&&!/[\u0400-\u04ff]/u.test(message));
 const domestic=en
  ? 'Under Article 28 of the Law on the Use of the Coat of Arms, Flag and Anthem of the Republic of Macedonia (Official Gazette No. 32/97, amended by No. 110/08), where the Macedonian anthem is to be performed in North Macedonia together with a foreign state anthem or the ceremonial song of an international or other foreign organisation, the foreign anthem or ceremonial song is performed first, followed by the Macedonian anthem. Article 28 was not changed by the 2008 amendment. The law is listed as active in the Ministry of Justice register at the date of review (12 December 2026). The original statutory title is retained for citation.'
  : 'Согласно член 28 од Законот за употреба на грбот, знамето и химната на Република Македонија („Службен весник на Република Македонија“, бр. 32/97 и 110/08), кога македонската химна се изведува во Република Северна Македонија заедно со химна на странска држава или свечена песна на меѓународна или друга странска организација, прво се изведува странската химна или свечената песна, а потоа македонската химна. Измената од 2008 година не го менува член 28. Законот е означен како активен во регистарот на Министерството за правда при проверката на 12 декември 2026 година. При цитирањето е зачуван изворниот назив на законот.';
 const general=en
  ? 'For a conventional bilateral official welcome ceremony in which both national anthems are performed, the visiting country’s anthem is normally played first, followed by the host country’s anthem. This is also the practice in the published US and Lithuanian protocol guidance, not a universal legal rule.'
  : 'При вообичаена билатерална церемонија на официјален пречек, кога се предвидени двете државни химни, прво се интонира химната на државата гостин, а потоа химната на државата домаќин. Оваа практика е наведена и во протоколарните упатства на САД и Литванија, но не претставува универзално правно правило.';
 const boundary=en
  ? 'Article 28 governs the specified joint performance in North Macedonia. It does not determine the order among several foreign anthems or replace the applicable rules of another host state. For a specific ceremony, confirm the applicable law and approved programme with the competent host protocol service.'
  : 'Член 28 се однесува на наведениот случај на заедничко изведување во Република Северна Македонија. Тој не го определува меѓусебниот редослед на повеќе странски химни и не ги заменува прописите на друга држава домаќин. За конкретна церемонија, надлежната протоколарна служба треба да ги потврди применливите правила и одобрениот распоред.';
 const sources=[MK_LAW.text_url,MK_LAW.registry_url,MK_LAW.amendment_registry_url,...(legalOnly?[]:REFERENCES)];
 const answer=[domestic,...(legalOnly?[]:[general]),boundary,(en?'Sources: ':'Извори: ')+sources.join('\n')].join('\n\n');
 return {ok:true,mode:'ceremonial_reference',servedBy:PROCEDURE_VERSION,hasContext:true,
  human_review_required:true,requestedLang:en?'en':'mk',answerLang:en?'en':'mk',
  source:sources[0],sources,sourceDetails:[],reference_checked_at:MK_LAW.checked_at,
  legal_reference:{article:MK_LAW.article,jurisdiction:MK_LAW.jurisdiction,gazette:MK_LAW.gazette,status:MK_LAW.status,amendment_effect:MK_LAW.amendment_effect},answer};
}

// Match whole words/phrases, never a country code as a substring of another word.
// Short aliases are accepted only as an exact query, an uppercase token, or a
// trailing entity after an explicit relation. Prefer a containing full name over
// a nested name. Distinct non-overlapping entities are ambiguous.
export function findNamedEntity(records,message){
 const raw=words(message),tokens=raw.map(w=>w.toLowerCase()),hits=[];
 for(const r of records||[]){
  const names=[r.name_mk,r.name_en,r.id,...(Array.isArray(r.aliases)?r.aliases:[])];
  for(const name of names){
   if(typeof name!=='string'||!name.trim())continue;
   const n=words(name).map(w=>w.toLowerCase());
   if(!n.length)continue;
   for(let i=0;i+n.length<=tokens.length;i++){
    if(!n.every((w,j)=>tokens[i+j]===w))continue;
    if(n.length===1&&n[0].length<=3){
     const uppercase=raw[i]===raw[i].toUpperCase()&&raw[i]!==raw[i].toLowerCase();
     const exact=tokens.length===1;
     const explicit=i===tokens.length-1&&['of','на','за'].includes(tokens[i-1]);
     if(!uppercase&&!exact&&!explicit)continue;
    }
    hits.push({r,start:i,end:i+n.length});
   }
  }
 }
 const maximal=hits.filter(h=>!hits.some(k=>k.start<=h.start&&k.end>=h.end&&(k.start<h.start||k.end>h.end)));
 const unique=[...new Set(maximal.map(h=>h.r))];
 return unique.length===1?unique[0]:null;
}
export function presentAnthemTitle(value){
 return typeof value==='string'&&value.trim()&&!/^(?:null|undefined|n\/a|—|-)$/i.test(value.trim())?value.trim():null;
}
