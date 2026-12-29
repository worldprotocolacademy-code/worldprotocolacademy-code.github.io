import { z } from 'zod';

export const ApplicationSchema = z.object({
  programmeId: z.string().min(2).max(120),
  consentVersion: z.string().min(1).max(80)
});

export const DecisionSchema = z.object({
  decision: z.enum(['admitted', 'rejected']),
  reason: z.string().min(5).max(2000)
});

export const AssessmentConfirmSchema = z.object({
  result: z.number().min(0).max(100),
  passed: z.boolean(),
  reason: z.string().min(5).max(2000)
});

export const ApprovalSchema = z.object({
  reason: z.string().min(5).max(2000)
});

