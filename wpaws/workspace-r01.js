(function (root, factory) {
  const api = factory();
  if (typeof module === 'object' && module.exports) module.exports = api;
  else root.WPAWSR01 = api;
})(typeof globalThis !== 'undefined' ? globalThis : this, function () {
  'use strict';
  const TTL = 30 * 24 * 60 * 60 * 1000;
  const roles = ['architect','structure','book','analyze','semantic','ppp','protocol','diplomacy','security','stylist','citations','editor','reviewer','plagiat','press','sandeai','mentor'];
  const tasks = {
    architect:['Define a research question, contribution and feasible method.','Утврди истражувачко прашање, придонес и изводлива методологија.'],
    structure:['Map the argument, sections, evidence requirements and limitations.','Уреди аргументација, поглавја, потребни докази и ограничувања.'],
    book:['Prepare a chapter plan and identify evidence gaps; do not invent sources.','Подготви план на поглавјата и утврди празнини во доказите; без измислени извори.'],
    editor:['Check language, coherence and preservation of the author\'s meaning.','Провери јазик, кохерентност и зачувување на авторското значење.'],
    reviewer:['Assess methods, evidence, limitations and revision requirements.','Оцени методологија, докази, ограничувања и потребни ревизии.'],
    plagiat:['Check attribution and flag items for independent corpus comparison; no plagiarism verdict.','Провери атрибуција и означи потреба од независна корпусна проверка; без пресуда за плагијат.'],
    stylist:['Prepare style revisions without changing facts or authorship.','Подготви стилски ревизии без промена на фактите или авторството.'],
    citations:['Collect source identifiers and verify each bibliographic record independently.','Собери идентификатори и независно провери го секој библиографски запис.'],
    protocol:['Identify applicable public protocol rules, context and confirmation requirements.','Утврди применливи јавни протоколарни правила, контекст и потребни потврди.'],
    press:['Draft a communication outline with verified claims and approval requirements.','Подготви структура за комуникација со проверени тврдења и услови за одобрување.'],
    sandeai:['Frame the question using WPA methodology; do not impersonate the human author.','Формулирај го прашањето според WPA методологијата; без претставување како човечкиот автор.']
  };
  function pruneMemory(items, now = Date.now()) {
    if (!Array.isArray(items) || !Number.isFinite(now)) return [];
    return items.filter(m => m && Number.isSafeInteger(m.id) && m.id > 0 && m.id <= now && now - m.id < TTL && roles.includes(m.agent) && typeof m.content === 'string').slice(0,30);
  }
  async function runSequential(steps, seed, execute, progress = () => {}) {
    if (!Array.isArray(steps) || !steps.length || typeof execute !== 'function') throw new Error('INVALID_CHAIN');
    let previous = seed;
    const records = [];
    for (let i = 0; i < steps.length; i++) {
      const step = steps[i];
      if (!step || !roles.includes(step.agent)) throw new Error('INVALID_AGENT');
      progress({index:i,status:'RUNNING',step});
      const next = await execute(step, previous);
      if (!next || next.ok !== true || next.value == null) throw new Error('CHAIN_STEP_FAILED:' + step.agent);
      previous = next.value;
      records.push({agent:step.agent,action:step.action,value:previous});
      progress({index:i,status:'DONE',step});
    }
    return {status:'LOCAL_REVIEW_PLAN',records,value:previous,humanGate:'HOLD'};
  }
  function planStep(step, previous, lang = 'mk') {
    if (!previous || typeof previous.topic !== 'string' || !previous.topic.trim() || !Array.isArray(previous.checklist) || !tasks[step.agent]) return {ok:false};
    const item = {agent:step.agent,action:step.action,task:tasks[step.agent][lang === 'en' ? 0 : 1],state:'PENDING_HUMAN_REVIEW'};
    return {ok:true,value:{topic:previous.topic,checklist:previous.checklist.concat(item)}};
  }
  return Object.freeze({TTL,pruneMemory,runSequential,planStep});
});
