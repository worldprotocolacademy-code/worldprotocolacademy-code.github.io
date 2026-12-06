// Public campaign copy supplied by operator; no live account data or tokens.
import {createDraft} from './model.mjs';
const shared = {
 campaign:'WPA GLOBAL REACH 001',field:'Протокол',title:'WHO OWNS THE VICTORY FRAME?',
 source:'https://doi.org/10.5281/zenodo.21469146'
};
const end = [
'SIX DISCIPLINES — ONE INTERDISCIPLINARY VISION',
'🤝 Protocol','🏛️ Diplomacy','📢 Public Relations','🛡️ Security','💬 Communicology','🧠 Artificial Intelligence',
'WORLD PROTOCOL ACADEMY','Independent digital educational, research and authorial platform.','Development, testing and pilot phase — 2026.'
].join('\n');
const title = 'MetLife 2026: Asymmetric Ceremonial Rupture — The Sovereignty of the Victory Frame under Test';
const intro='🏆 WHO OWNS THE VICTORY FRAME?\n\nWhen sport meets diplomacy, protocol becomes more than ceremony.\n\n';
const fb=intro+'World Protocol Academy presents:\n\n'+title+'\n\nAn independent research perspective exploring international protocol, sports diplomacy, ceremonial authority and symbolic communication.\n\n📖 Read the Protocol Note:\n'+shared.source+'\n\n🌐 Discover World Protocol Academy:\nhttps://worldprotocolacademy.mk\n\n'+end+'\n\n#WorldProtocolAcademy #DiplomaticProtocol #SportsDiplomacy #FIFAWorldCup #Protocolometry #Diplomacy #PublicRelations #Security #Communicology #ArtificialIntelligence';
const li=intro+'World Protocol Academy presents an independent Protocol Note:\n\n'+title+'\n\nThe research explores ceremonial authority, symbolic communication, sports diplomacy and the relationship between protocol, power and institutional legitimacy.\n\n📖 Read the Protocol Note:\n'+shared.source+'\n\nWe welcome professional and academic discussion among diplomats, protocol officers, researchers, communication specialists and sports diplomacy professionals worldwide.\n\n'+end+'\n\n🌐 https://worldprotocolacademy.mk\n\nKnowledge Beyond Borders. Responsibility Beyond Technology.\n\n#WorldProtocolAcademy #Protocolometry #Diplomacy #SportsDiplomacy #DiplomaticProtocol #FIFAWorldCup #AcademicResearch';
export function initialStore(){
 const stamp='2026-12-05';
 const record=(channel,date,time,body,status,note)=>({...createDraft({...shared,channel,date,time,body},'reach001-'+channel,stamp),status,evidence:{kind:'operator-reported',date:stamp,note}});
 return {schema:'wpa-social-planner/1',records:[
  record('linkedin','2026-12-05','',li,'published','Операторски екран LinkedIn → Published, 5 декември 2026; точниот час и јавниот permalink не се потврдени.'),
  record('facebook','2026-12-06','10:00',fb,'scheduled','Операторски екран Metricool → Pending, 6 декември 2026, 10:00 Europe/Skopje; фактичкото објавување не е потврдено.')
 ]};
}
