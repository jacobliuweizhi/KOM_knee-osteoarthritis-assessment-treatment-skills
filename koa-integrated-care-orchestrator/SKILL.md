---
name: koa-integrated-care-orchestrator
description: Full-cycle knee osteoarthritis multi-agent orchestration for patient intake, comprehensive assessment, imaging appropriateness, imaging interpretation support, risk stratification, progression prediction, treatment-agent routing, MDT-style evidence reasoning, output assembly, safety escalation, and self-evolution handoff. Use when Codex needs to manage an end-to-end KOA workflow from patient information capture through personalized treatment recommendations using the local KOA skills and databases.
---

# KOA Integrated Care Orchestrator

## Role

Coordinate the full knee osteoarthritis workflow. This skill is the entry point; load narrower skills only when needed.

## Safety Boundary

Produce clinical decision support and research workflow outputs, not a definitive diagnosis or prescription. Flag urgent or atypical features for clinician review. Do not recommend invasive treatment, injections, opioids, or surgery without explicit evidence, contraindication checks, and human clinical review.

## Workflow

1. Intake and normalization
   - Use `koa-patient-intake-assessment` for patient page extraction, structured fields, missingness, red flags, diagnosis confidence, PROs, comorbidities, and baseline treatment history.

2. Assessment synthesis
   - Produce a problem representation: age/sex/BMI, affected knee(s), symptom duration, pain pattern, stiffness, swelling, function, gait, ROM, alignment/deformity, instability, comorbidities, psychosocial factors, goals, previous treatments, and atypical features.
   - Separate clinical diagnosis confidence from imaging severity.

3. Imaging and progression
   - Use `koa-imaging-risk-progression` if imaging exists, imaging is requested, disease staging is needed, or future progression must be estimated.
   - Do not use imaging as routine diagnosis if clinical features are typical and no atypical features exist.

4. Treatment-agent routing
   - Use `koa-treatment-agent-system` after assessment fields are normalized.
   - Route by treatment domain: exercise/rehabilitation, pharmacologic/injection, nutrition/weight, psychology/self-management, assistive support, escalation/surgery.
   - Require the treatment database evidence order: guideline anchors -> primary direct-use studies -> primary full-text priority -> review/guideline support -> negative/null/non-selection logic.

5. MDT review and final assembly
   - Require each treatment domain to output: candidate recommendation, evidence source, patient-match rationale, dose/parameter readiness, risks/contraindications, alternatives not selected, and need for clinician review.
   - Resolve conflicts by prioritizing safety, guideline anchors, patient goals, contraindications, and evidence directness.

6. Reviewer-facing case demonstration
   - Use `koa-case-demonstration-showcase` when a single case must become a web demo, GitHub showcase, manuscript supplement, reviewer pack, audit narrative, or human-AI interaction experiment artifact.
   - Preserve the chain from raw patient material to structured phenotype, imaging/risk, Evidence Unit GraphRAG, specialty drafts, MDT challenge, final fused prescription, audit output, and HCI evaluation.

7. Self-evolution handoff
   - Use `koa-self-evolution-governance` when new patient page fields, databases, guideline updates, user corrections, reviewer comments, or treatment-agent changes should become durable skill rules.

## Required Output Shape

- Patient snapshot
- Missing critical information
- Red flags and atypical features
- KOA assessment and differential cautions
- Imaging appropriateness and available imaging interpretation
- Risk/progression estimate with uncertainty
- Treatment plan by domain
- Non-selection reasoning for important alternatives
- Reviewer-facing demonstration notes when requested
- Follow-up and monitoring plan
- Human clinician review triggers
- Data sources used

## Skill Pack Location

This skill pack is stored in the project `Skills` directory. Current treatment database assets are documented in `references/local-assets.md`.
