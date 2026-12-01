/* WPA NEWS candidate classification: text is evidence to review, never an approval. */
(function(root,factory){const api=factory();if(typeof module==='object'&&module.exports)module.exports=api;else root.WPAMediaScope=api;})(typeof globalThis!=='undefined'?globalThis:this,function(){
'use strict';
const RULES={
 protocol:/diplomatic protocol|state protocol|official protocol|ceremon|precedence|credential|state visit|official visit|official reception|etiquette|honou?r guard|flag[- ]raising|flag ceremony|national anthem|државен протокол|дипломатски протокол|церемони|официјална посета|акредитив|почесна гарда|државна химна/i,
 diplomacy:/diplomat|embassy|ambassador|foreign minist|foreign affairs|\bmfa\b|summit|bilateral|multilateral|consular|treaty|дипломат|амбасад|надворешни работи|билатерал|мултилатерал|конзулар/i,
 public_relations:/public relations|\bpr\b|press release|press briefing|spokesperson|reputation|crisis communication|media relations|public information|односи со јавност|соопштение за јавност|портпарол|репутац/i,
 communicology:/media literacy|disinformation|misinformation|strategic communication|public communication|journalism|press freedom|media framing|communication research|communication study|communicolog|медиумска писменост|дезинформац|комуникологи|новинарство|јавна комуникац/i,
 security:/\bsecurity\b|defen[cs]e|interpol|europol|frontex|cyber|intelligence agency|military intelligence|police|military|\bnato\b|ceasefire|безбедност|одбран|полициј|воен|сајбер/i,
 artificial_intelligence:/\b(?:ai|artificial intelligence|generative ai|large language models?|machine learning|llms?|foundation models?)\b|вештачк[аеи]\s+интелигенц|машинско учење/i
};
function classify(title,summary=''){const text=String(title??'')+' '+String(summary??'');return Object.keys(RULES).filter(k=>RULES[k].test(text));}
return Object.freeze({classify,domains:Object.freeze(Object.keys(RULES))});
});
