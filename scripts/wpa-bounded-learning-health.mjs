import {readFileSync} from 'node:fs';
import {createHash} from 'node:crypto';
import {POLICY_PATH,validateTruthPolicy,pendingQuality} from './wpa-truth-trust.mjs';
const bytes=readFileSync(new URL('..'+POLICY_PATH,import.meta.url));
const p=validateTruthPolicy(JSON.parse(bytes));
console.log(JSON.stringify({schema:'wpa-p0-health/1.0',checked_at:new Date().toISOString(),revision:process.env.GITHUB_SHA||null,workflow_run_id:process.env.GITHUB_RUN_ID||null,policy_sha256:createHash('sha256').update(bytes).digest('hex'),status:'POLICY_CONTRACT_PASS',quality:pendingQuality(p),runtime_24_7_verified:false,platform_delivery_verified:false,automatic_publication:false,automatic_rule_promotion:false},null,2));
