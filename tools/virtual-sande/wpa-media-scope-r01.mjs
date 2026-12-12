// WPA-AV-002: conservative bilingual scope check, not a semantic or video engine.
export function unsupportedMediaIntent(question) {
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
export function mediaLimit(en) {
  return en?'Video/audio not analysed. This service does not process moving images or audio tracks. No model or corpus request was sent for this task. You may explicitly request analysis of a still frame or a supplied transcript in an appropriately configured workspace; neither represents full video analysis.':'Видеото/аудиозаписот не е анализиран. Овој сервис не обработува подвижна слика или звучни записи. За оваа задача не е испратено барање до ВИ-модел или корпус. Може изречно да побарате анализа на статичен кадар или доставен транскрипт во соодветно конфигуриран простор; ниту едното не претставува целосна анализа на видео.';
}
