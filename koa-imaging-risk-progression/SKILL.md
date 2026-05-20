---
name: koa-imaging-risk-progression
description: Knee osteoarthritis imaging, structural severity, risk stratification, and progression prediction skill for X-ray, MRI summaries, radiology reports, KL/OARSI grading, joint space narrowing, alignment, symptoms-imaging discordance, future progression risk, and surgical escalation risk. Use when Codex needs to decide whether imaging is appropriate, interpret available KOA imaging fields, integrate imaging with symptoms/function, estimate progression risk, or produce inputs for treatment planning.
---

# KOA Imaging Risk Progression

## Imaging Appropriateness

Do not treat imaging as mandatory for typical clinical KOA diagnosis. Imaging is most useful when:
- atypical features exist
- alternative diagnosis must be excluded
- baseline severity is needed for research or longitudinal monitoring
- surgery or escalation is being considered
- progression prediction requires structural inputs

Prefer X-ray first when imaging is clinically warranted for suspected KOA. MRI is not routine for initial diagnosis, but can support research-grade structural phenotyping and progression models.

## Imaging Inputs

Capture:
- modality: X-ray, MRI, CT, ultrasound
- date
- view/protocol
- side
- KL grade
- OARSI features
- joint space narrowing
- osteophytes
- sclerosis/cysts
- alignment or deformity
- patellofemoral involvement
- effusion/synovitis
- bone marrow lesions
- meniscal pathology
- cartilage thickness/defect
- radiologist impression
- image quality and missing views

## Risk and Progression Features

Combine imaging with:
- age, sex, BMI
- pain and function baseline
- symptom duration and flare pattern
- malalignment/deformity
- prior injury or surgery
- comorbidities and activity constraints
- baseline KL/JSN/OARSI severity
- MRI biomarkers if available
- treatment adherence and response

## Output

Return:
- imaging appropriateness
- imaging severity summary
- symptom-imaging concordance
- structural progression risk: low/moderate/high/uncertain
- pain/function progression risk: low/moderate/high/uncertain
- escalation/surgery consideration: no/monitor/consider referral/urgent review
- uncertainty drivers
- recommended follow-up measurements

## Prediction Guardrails

- Do not claim deterministic progression.
- State time horizon if predicting progression.
- Distinguish structural progression from symptom progression.
- Do not overrule current clinical function with imaging alone.
- Mark model-based prediction as research support unless validated for the local patient population.

## References

- `references/imaging-risk-schema.md`
- `references/progression-evidence-map.md`
