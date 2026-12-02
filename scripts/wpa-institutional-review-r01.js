(function(root,factory){
  const api=factory();
  if(typeof module==='object'&&module.exports)module.exports=api;
  else root.WPAInstitutionalReviewR01=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(){
  'use strict';
  const VERSION='v1.0-CORRECTED-4F-REV7';
  const DATA_PATH='/data/global-institutions/v1.0-corrected-4f-rev7/WPA_Global_Institutions_Master_v1.0-CORRECTED-4F-REV7.json';
  const GROUPS=Object.freeze({A:87,B:35,C:25,D:34,G:25,H:38,I:5,R:1});
  const LEVELS=Object.freeze({A:95,B:133,C:22,D:0});
  const EXPECTED=Object.freeze({total_records:250,external_records:249,unique_external_institutions:241,records_with_website:243,records_without_website:7});
  const MAX_BATCH=25;
  const DISPOSITIONS=['pending','supports_specific_claim','correction_candidate','not_evidenced'];
  function requireOk(ok,msg){if(!ok)throw Error(msg);}
  function safeUrl(value){
    if(typeof value!=='string'||!value||value.length>2000||/[\x00-\x20\x7f]/.test(value))return null;
    try{
      const u=new URL(value);
      if(!['https:','http:'].includes(u.protocol)||!u.hostname||u.username||u.password)return null;
      return u.href;
    }catch(e){return null;}
  }
  function storedLabel(r){
    if(r.id==='R001')return 'INTERNAL_REFERENCE';
    const s=String(r.verification_status||'');
    if(/^VERIFIED(?:\s|$)/.test(s))return 'STORED_VERIFIED_LABEL';
    if(/^CORROBORATED(?:\s|$)/.test(s))return 'STORED_CORROBORATED_LABEL';
    if(s==='Verification pending')return 'STORED_PENDING_LABEL';
    return 'OTHER_STORED_LABEL';
  }
  function validateDataset(d){
    requireOk(d&&d.metadata&&d.metadata.version===VERSION&&Array.isArray(d.institutions),'DATASET_VERSION_OR_SCHEMA_MISMATCH');
    for(const [k,v] of Object.entries(EXPECTED))requireOk(d.metadata[k]===v,'CANONICAL_METADATA_MISMATCH_'+k);
    const rows=d.institutions;
    requireOk(rows.length===EXPECTED.total_records,'RECORD_COUNT_MISMATCH');
    const groups=Object.fromEntries(Object.keys(GROUPS).map(k=>[k,0]));
    const levels=Object.fromEntries(Object.keys(LEVELS).map(k=>[k,0]));
    const ids=new Set();
    let urls=0;
    for(const r of rows){
      requireOk(r&&typeof r==='object'&&/^[ABCDGHIR]\d{3}$/.test(r.id)&&!ids.has(r.id),'INVALID_OR_DUPLICATE_ID');
      requireOk(Object.hasOwn(GROUPS,r.group)&&r.id[0]===r.group&&Object.hasOwn(LEVELS,r.protocol_relevance_level),'INVALID_GROUP_OR_RELEVANCE');
      for(const k of ['name','country','institution_type','verification_status','established','notes','website','website_status'])requireOk(typeof r[k]==='string'&&r[k].length<=5000,'INVALID_RECORD_FIELD_'+k);
      requireOk(r.name.trim()&&r.country.trim(),'MISSING_NAME_OR_COUNTRY');
      ids.add(r.id);groups[r.group]++;levels[r.protocol_relevance_level]++;
      if(r.website.trim())urls++;
    }
    requireOk(ids.has('R001')&&groups.R===1,'INTERNAL_REFERENCE_MISMATCH');
    for(const [k,v] of Object.entries(GROUPS))requireOk(groups[k]===v,'GROUP_COUNT_MISMATCH_'+k);
    for(const [k,v] of Object.entries(LEVELS))requireOk(levels[k]===v,'LEVEL_COUNT_MISMATCH_'+k);
    requireOk(rows.length-groups.R===EXPECTED.external_records&&urls===EXPECTED.records_with_website&&rows.length-urls===EXPECTED.records_without_website,'URL_OR_EXTERNAL_RECORD_COUNT_MISMATCH');
    return rows;
  }
  function filterRecords(rows,f={}){
    const q=String(f.search||'').trim().toLocaleLowerCase();
    return rows.filter(r=>{
      const hay=[r.id,r.name,r.country,r.group,r.institution_type,r.protocol_relevance_level,r.verification_status,r.notes].join(' ').toLocaleLowerCase();
      return (!q||hay.includes(q))&&(!f.group||r.group===f.group)&&(!f.level||r.protocol_relevance_level===f.level)&&(!f.status||storedLabel(r)===f.status)&&(!f.website||(f.website==='missing'?!r.website.trim():f.website==='listed'?!!r.website.trim():f.website==='unsafe'?!!r.website.trim()&&!safeUrl(r.website):false));
    });
  }
  function sliceBatch(rows,page){
    requireOk(Number.isSafeInteger(page)&&page>=1&&page<=Math.ceil(rows.length/MAX_BATCH),'BATCH_OUT_OF_RANGE');
    return rows.slice((page-1)*MAX_BATCH,page*MAX_BATCH);
  }
  function reviewText(s,max){
    if(s==null)return '';
    requireOk(typeof s==='string'&&s.length<=max&&!/[\x00-\x08\x0b\x0c\x0e-\x1f\x7f]/.test(s),'INVALID_REVIEW_TEXT');
    return s.trim();
  }
  function reviewDraft(input={},today=new Date().toISOString().slice(0,10)){
    const disposition=input.disposition||'pending';
    requireOk(DISPOSITIONS.includes(disposition),'INVALID_DISPOSITION');
    const evidenceUrl=reviewText(input.evidenceUrl,2000),locator=reviewText(input.locator,500),claim=reviewText(input.claim,2000),limitation=reviewText(input.limitation,2000),observedOn=reviewText(input.observedOn,10);
    const parsed=evidenceUrl?safeUrl(evidenceUrl):null;
    requireOk(!evidenceUrl||parsed,'INVALID_EVIDENCE_URL');
    if(observedOn){
      requireOk(/^\d{4}-\d{2}-\d{2}$/.test(observedOn),'INVALID_OBSERVATION_DATE');
      const n=Date.parse(observedOn+'T00:00:00Z');
      requireOk(Number.isFinite(n)&&new Date(n).toISOString().slice(0,10)===observedOn&&observedOn<=today,'INVALID_OBSERVATION_DATE');
    }
    if(disposition!=='pending')requireOk(parsed&&locator&&claim&&limitation&&observedOn,'SOURCE_LOCATOR_DATE_CLAIM_AND_LIMITATION_REQUIRED');
    return {proposed_disposition:disposition,evidence_url:parsed,precise_locator:locator||null,observed_on:observedOn||null,claim_or_observation:claim||null,limitations:limitation||null,evidence_basis:'USER_SUPPLIED_NOT_INDEPENDENTLY_VERIFIED',human_gate:'HOLD',candidate_applied:false,verified:false};
  }
  function packet(records,{payloadSha256=null,reviewById={},entityResolution={},createdAt=new Date().toISOString()}={}){
    requireOk(Array.isArray(records)&&records.length>=1&&records.length<=MAX_BATCH,'PACKET_SIZE_OUT_OF_RANGE');
    requireOk(payloadSha256===null||/^[a-f0-9]{64}$/.test(payloadSha256),'INVALID_PAYLOAD_HASH');
    const ids=new Set();
    const tasks=records.map(r=>{
      requireOk(r&&/^[ABCDGHIR]\d{3}$/.test(r.id)&&!ids.has(r.id),'INVALID_OR_DUPLICATE_TASK');
      ids.add(r.id);
      const e=Object.hasOwn(entityResolution,r.id)?entityResolution[r.id]:null;
      return {id:r.id,name:r.name,country:r.country,group:r.group,recorded_type:r.institution_type,recorded_relevance:r.protocol_relevance_level,recorded_established:r.established||null,recorded_verification_status:r.verification_status,stored_label_category:storedLabel(r),recorded_website:r.website||null,website_reference:safeUrl(r.website),recorded_website_status:r.website_status,recorded_notes:r.notes,recorded_entity_resolution:e,display_policy:r.id==='R001'?'RAW_HISTORICAL_REFERENCE_DIFFERS_FROM_CURRENT_PUBLIC_LEGAL_POSITIONING':null,review:reviewDraft(Object.hasOwn(reviewById,r.id)?reviewById[r.id]:{})};
    });
    return {schema:'wpa-institutional-review-batch/1.0',created_at:createdAt,dataset_version:VERSION,dataset_path:DATA_PATH,payload_sha256:payloadSha256,hash_basis:payloadSha256?'SHA256_OF_FETCHED_BYTES_NOT_AUTHENTICATED_ORIGIN':'UNAVAILABLE',tasks,scope:'RECORD_LEVEL_REVIEW_DRAFT_NOT_INSTITUTIONAL_RANKING',boundaries:{independently_verified:false,official_verification_totals_published:false,canonical_mutation:false,ranking_release:false,automatic_outreach:false,sales_active:false,human_gate:'HOLD'}};
  }
  return Object.freeze({VERSION,DATA_PATH,GROUPS,LEVELS,EXPECTED,MAX_BATCH,safeUrl,storedLabel,validateDataset,filterRecords,sliceBatch,reviewDraft,packet});
});
