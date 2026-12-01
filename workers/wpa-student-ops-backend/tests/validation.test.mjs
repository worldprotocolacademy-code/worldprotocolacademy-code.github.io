import assert from 'node:assert/strict';
import { test } from 'node:test';
import { z } from 'zod';
import worker from '../src/index.mjs';
import {
  ApplicationSchema, DecisionSchema, AssessmentConfirmSchema, ApprovalSchema
} from '../src/validation.mjs';

const fixtures = [
  [ApplicationSchema, { programmeId: 'P1', consentVersion: 'v1' }, [
    { programmeId: 'x', consentVersion: 'v1' },
    { programmeId: 'P'.repeat(121), consentVersion: 'v1' },
    { programmeId: 'P1', consentVersion: '' },
    { programmeId: 'P1', consentVersion: 'v'.repeat(81) },
    { programmeId: ['P1'], consentVersion: 'v1' }
  ]],
  [DecisionSchema, { decision: 'admitted', reason: 'Valid reason' }, [
    { decision: 'automatic', reason: 'Valid reason' },
    { decision: 'rejected', reason: 'no' },
    { decision: 'admitted', reason: 'x'.repeat(2001) },
    { decision: ['admitted'], reason: 'Valid reason' }
  ]],
  [AssessmentConfirmSchema, { result: 100, passed: true, reason: 'Valid reason' }, [
    { result: -1, passed: true, reason: 'Valid reason' },
    { result: 101, passed: true, reason: 'Valid reason' },
    { result: '100', passed: true, reason: 'Valid reason' },
    { result: 80, passed: 'true', reason: 'Valid reason' },
    { result: 80, passed: true, reason: [] },
    { result: Infinity, passed: true, reason: 'Valid reason' }
  ]],
  [ApprovalSchema, { reason: 'Valid reason' }, [
    {}, { reason: null }, { reason: 'no' }, { reason: 'x'.repeat(2001) },
    { reason: ['Valid reason'] }
  ]]
];

for (const [index, [schema, valid, invalid]] of fixtures.entries()) {
  test('request schema ' + (index + 1) + ' retains validation contract', () => {
    assert.deepEqual(schema.parse(valid), valid);
    assert.deepEqual(schema.parse({ ...valid, role: 'admin', unexpected: true }), valid);
    for (const input of [...invalid, null, [], 'text', 42]) {
      const result = schema.safeParse(input);
      assert.equal(result.success, false);
      const errors = result.error.flatten();
      assert.ok(Array.isArray(errors.formErrors));
      assert.equal(typeof errors.fieldErrors, 'object');
      assert.ok(errors.formErrors.length || Object.keys(errors.fieldErrors).length);
    }
  });
}

test('valid boundary values and both human decisions remain accepted', () => {
  assert.equal(ApplicationSchema.safeParse({ programmeId: 'P'.repeat(120), consentVersion: 'v'.repeat(80) }).success, true);
  assert.equal(DecisionSchema.safeParse({ decision: 'rejected', reason: 'x'.repeat(2000) }).success, true);
  assert.equal(AssessmentConfirmSchema.safeParse({ result: 0, passed: false, reason: 'valid' }).success, true);
  assert.equal(ApprovalSchema.safeParse({ reason: 'x'.repeat(2000) }).success, true);
});

test('bounded collection rejects excess length before element refinement (GHSA-mrhx-c7xc-m3w5)', () => {
  let visits = 0;
  const element = z.string().superRefine(() => { visits += 1; });
  const schema = z.array(element).max(2);
  assert.equal(schema.safeParse(['a', 'b']).success, true);
  assert.equal(visits, 2);
  visits = 0;
  assert.equal(schema.safeParse(['a', 'b', 'c']).success, false);
  assert.equal(visits, 0);
});

test('disabled Worker remains closed without identity or D1', async () => {
  const env = { WPA_BACKEND_MODE: 'DISABLED' };
  const health = await worker.fetch(new Request('https://example.invalid/health'), env);
  assert.equal(health.status, 200);
  const state = await health.json();
  assert.equal(state.mode, 'DISABLED');
  assert.equal(state.mutationsEnabled, false);
  assert.equal(state.d1Configured, false);
  for (const route of ['/v1/applications', '/v1/applications/a/decision', '/v1/assessments/a/confirm', '/v1/certificates/a/authorise', '/v1/certificates/a/issue']) {
    const res = await worker.fetch(new Request('https://example.invalid' + route, {
      method: 'POST', headers: { 'content-type': 'application/json' }, body: '{}'
    }), env);
    assert.equal(res.status, 401);
    assert.equal((await res.json()).error, 'access_token_required');
  }
});
