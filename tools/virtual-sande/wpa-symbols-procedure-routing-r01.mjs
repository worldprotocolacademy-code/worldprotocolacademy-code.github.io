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
export function isProceduralSymbolQuestion(message){
 const q=norm(message);
 if(!(anthem(q)||flag(q)))return false;
 return (guest(q)&&host(q)&&(sequence(q)||action(q)))||
        (ceremony(q)&&action(q)&&(sequence(q)||guest(q)||host(q)||/(?:^| )(?:како|how|where|каде|дали|should)(?: |$)/u.test(q)));
}

const REFERENCES=Object.freeze([
 'https://2021-2025.state.gov/protocol-reference/',
 'https://www.urm.lt/en/protocol-information/protocol-guide-for-diplomatic-missions-in-lithuania/visits-to-lithuania/965'
]);
export function anthemOrderReference(message,lang){
 const q=norm(message);
 // Answer the bounded general guest/host sequence only, not a local legal ruling,
 // a different type of ceremony, a multi-country arrangement, or a mixed flag task.
 if(!anthem(q)||flag(q)||!guest(q)||!host(q)||!sequence(q)||!isProceduralSymbolQuestion(message))return null;
 if(/(?:^| )(?:повеќе|мултилатерал[\p{L}]*|спорт[\p{L}]*|погреб[\p{L}]*|вечера|банкет[\p{L}]*|multiple|multilateral|sports?|funeral|banquet|dinner)(?: |$)/u.test(q))return null;
 if(lang&&lang!=='mk'&&lang!=='en')return null;
 const en=lang==='en'||(!lang&&!/[\u0400-\u04ff]/u.test(message));
 const answer=en
  ? 'For a conventional bilateral official welcome ceremony in which both national anthems are performed, the visiting country’s anthem is normally played first, followed by the host country’s anthem.\n\n1. Guest country.\n2. Host country.\n\nThis is established practice in the published US and Lithuanian protocol guidance, not a universal legal rule. For a particular visit, the competent host protocol service must confirm the approved ceremonial programme and the versions of both anthems. The order may differ in other ceremonial settings.\n\nSources: US Department of State, Protocol Reference (National Anthem); Lithuanian Ministry of Foreign Affairs, Visits to Lithuania (official welcoming ceremony).\n'+REFERENCES.join('\n')
  : 'При вообичаена билатерална церемонија на официјален пречек, кога се предвидени двете државни химни, прво се интонира химната на државата гостин, а потоа химната на државата домаќин.\n\n1. Химната на гостинот.\n2. Химната на домаќинот.\n\nОваа практика е наведена во објавените протоколарни упатства на САД и Литванија, но не претставува универзално правно правило. За конкретна посета надлежната протоколарна служба на домаќинот треба да го потврди одобрениот церемонијален распоред и верзиите на двете химни. За други видови церемонии редоследот може да се разликува.\n\nИзвори: Стејт департмент на САД, Protocol Reference (National Anthem); Министерство за надворешни работи на Литванија, Visits to Lithuania (официјален пречек).\n'+REFERENCES.join('\n');
 return {ok:true,mode:'ceremonial_reference',servedBy:PROCEDURE_VERSION,hasContext:true,
  human_review_required:true,requestedLang:en?'en':'mk',answerLang:en?'en':'mk',
  source:REFERENCES[0],sources:[...REFERENCES],sourceDetails:[],reference_checked_at:'2026-12-12',answer};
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
