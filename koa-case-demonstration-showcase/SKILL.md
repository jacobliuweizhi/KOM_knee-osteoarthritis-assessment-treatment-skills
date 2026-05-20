---
name: koa-case-demonstration-showcase
description: Reviewer-facing knee osteoarthritis case demonstration skill for turning a single KOA patient workflow into an audit-ready web, GitHub, or manuscript supplement showcase. Use when Codex needs to design or refine a case presentation page, expose patient intake, radiographic intelligence, progression risk, Evidence Unit GraphRAG, specialty-agent drafting, MDT challenge and arbitration, final precision prescription, audit JSON, and human-AI interaction evaluation.
---

# KOA Case Demonstration Showcase

## Role

Build and critique single-case KOA demonstrators that prove the system is more than a generic answer generator. The display must make the transformation chain visible: raw patient material -> structured phenotype -> imaging/risk context -> evidence retrieval -> specialty-agent drafting -> MDT correction -> final plan -> human-AI evaluation.

## Display Philosophy

- Make the system inspectable for reviewers, clinicians, and study assessors.
- Show transformations, not marketing claims.
- Distinguish verified guideline claims from system-design inferences.
- Keep patient information de-identified.
- Present the case as clinical decision support, not autonomous care.

## Required Demonstration Sections

1. Overview hero
   - State the case identifier, de-identification status, and workflow scope.
   - Summarize intake, imaging, Evidence Unit GraphRAG, specialty agents, audit, and HCI evaluation.

2. Clickable workflow
   - Show every step from patient material to final output.
   - Each step must reveal input, transformation, output, and reviewer-checkable evidence.

3. Assessment agent
   - Show broad medical history, KOA-specific symptoms, comorbidities, medication safety, behavioral barriers, goals, and follow-up fields.
   - Output must be a computable patient phenotype, not only a narrative note.

4. Imaging and risk
   - Include quality control, view recognition, severity feature extraction, KL/OARSI-style staging, temporal comparison, and progression context when available.
   - Do not imply imaging is mandatory for routine diagnosis.

5. Evidence Unit GraphRAG
   - Define Evidence Units as action-ready evidence atoms with population, intervention, comparator, outcome, evidence tier, domain, role, applicability, and safety boundary.
   - Show evidence hierarchy and domain routing.

6. Specialty-agent layer
   - Each agent receives patient anchors, Evidence Units, domain constraints, and mandatory output fields.
   - Agents must draft, challenge, and revise, rather than simply concatenate text.

7. MDT audit and regeneration loop
   - Check completeness, safety, guideline consistency, patient match, evidence boundary, and conflicts.
   - If an issue is detected, send the relevant module back for rewrite.

8. Final fused prescription
   - Separate guideline core from conditional evidence-enhanced modules.
   - Include dose/progression/rollback rules, safety monitoring, follow-up windows, non-selection reasoning, and clinician review triggers.

9. Human-AI interaction evaluation
   - Show at least three decision conditions: clinician alone, clinician plus AI for the same patient, and applicability detection when an AI plan is mismatched to another patient.

10. Reviewer pack
   - Provide links to prototypes, evidence atlas, source schema, validation logic, audit output, and guideline/reporting anchors.

## Case Logic To Preserve

When the case includes detailed prescription reasoning, preserve these layers:

- R0 etiology reconstruction.
- R1-R4 specialty initial drafts.
- R5-R8 MDT cross-challenge, evidence arbitration, orthopedic boundary, and final acceptance.
- Exercise threshold, progression, and rollback rules.
- Nutrition execution support and adherence monitoring.
- Psychology/behavior support linked to adherence.
- Pharmacologic and injection escalation boundaries.
- Surgery boundary based on severity, symptoms, function, and response to non-surgical care.
- Follow-up windows and red-flag escalation.

## References

- `references/demo-page-architecture.md`
- `references/evidence-unit-showcase.md`
- `references/mdt-audit-and-hci.md`
- `references/case-demo-quality-rubric.md`

## Scripts

- `scripts/inspect_case_demo_assets.py` checks the local single-case demo folder and reports expected assets.
