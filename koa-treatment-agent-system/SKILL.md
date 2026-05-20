---
name: koa-treatment-agent-system
description: Knee osteoarthritis treatment multi-agent skill for routing patient profiles to exercise/rehabilitation, pharmacologic/injection, nutrition/weight management, psychology/self-management, assistive support, and escalation/surgery agents using the local OA_KOA optimized evidence database, guideline anchors, MDT review schema, output schema, non-selection evidence logic, and domain-count files. Use when Codex needs to generate, justify, compare, or audit personalized KOA treatment recommendations.
---

# KOA Treatment Agent System

## Database Boundary

Use the local treatment evidence database as the primary internal asset:

The current workbook path is documented in `references/database-schema.md`.

Do not invent database fields. Inspect the workbook schema if a field is needed. Use current clinical guidelines for safety-critical or time-sensitive recommendations.

## Evidence Order

1. `07_Official_Guideline_Anchors`
2. `02_Primary_Direct_Use`
3. `03_Primary_Fulltext_Priority`
4. `04_Review_Guideline_Support`
5. `01_Master_Optimized`
6. `05_Null_Negative_Mixed`
7. `19_Nonselection_Review_Queue` for why-not-selected reasoning after manual-style evidence matching
8. `06_Web_Verification_Queue` when metadata or source verification is incomplete

## Treatment Agents

Exercise/Rehabilitation:
- Core responsibility: exercise type, supervision, dose, progression, adherence, flare adjustment.
- Key fields: `intervention_domain`, `intervention_subtype`, `frequency_per_week_refined`, `session_duration_min_refined`, `program_duration_weeks_refined`, `intensity_level`, `supervision_level`, `outcome_bucket_refined`.

Pharmacologic/Injection:
- Core responsibility: topical/oral NSAID suitability, gastroprotection, duloxetine context, intra-articular steroid short-term role, avoid unsupported treatments.
- Must check GI, renal, liver, cardiovascular, pregnancy, anticoagulant, age, polypharmacy, and prior response risks.

Nutrition/Weight:
- Core responsibility: weight-loss relevance, target framing, nutrition support, obesity comorbidity, protein and activity compatibility.

Psychology/Behavior/Self-management:
- Core responsibility: education, self-efficacy, pacing, coping, sleep/mood, health beliefs, readiness, digital/remote support.

Assistive Support:
- Core responsibility: walking aids, braces/taping/insoles only when instability or abnormal loading suggests benefit and exercise alone is insufficient/unsuitable.

Escalation/Surgery:
- Core responsibility: referral consideration when symptoms, deformity, function, and QoL remain substantially impacted despite non-surgical management.
- Do not exclude referral solely by age, sex/gender, smoking, comorbidities, or BMI.

## Recommendation Payload

For each selected treatment:
- `case_id`
- `treatment_domain`
- `treatment_subtype`
- `patient_match_summary`
- `dose_or_parameters`
- `evidence_tier`
- `database_sheet`
- `source_row_or_identifier`
- `expected_benefit`
- `risk_or_contraindication`
- `monitoring_plan`
- `alternatives_not_selected`
- `clinician_review_needed`

## Non-selection Logic

Use `17_Nonselect_Framework` and `19_Nonselection_Review_Queue` principles:
- Only matched guideline statements or matched direct comparative evidence may justify "A selected over B".
- If evidence is indirect, observational, incompletely matched, or manually unreviewed, say evidence is insufficient or not prioritized, not ineffective.
- Preserve uncertainty and do not overclaim negative evidence.

## References and Scripts

- `references/database-schema.md`
- `references/agent-routing.md`
- `references/treatment-guideline-anchors.md`
- `scripts/inspect_koa_treatment_database.py`
