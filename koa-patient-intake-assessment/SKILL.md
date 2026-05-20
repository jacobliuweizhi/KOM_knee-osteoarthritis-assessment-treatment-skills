---
name: koa-patient-intake-assessment
description: Knee osteoarthritis patient intake and comprehensive assessment skill for extracting structured information from patient capture pages, forms, case text, EMR-like notes, questionnaires, and consultation records. Use when Codex needs to identify required KOA assessment fields, normalize patient data, detect missing information, flag atypical or urgent features, assess symptoms/function/psychosocial context, and prepare inputs for KOA imaging, risk prediction, and treatment agents.
---

# KOA Patient Intake Assessment

## Purpose

Convert patient-facing or clinician-facing KOA information into a structured, auditable assessment object.

## Assessment Principles

- Diagnose typical OA clinically when appropriate; do not require imaging for typical cases.
- Keep symptoms/function separate from radiographic severity.
- Include comorbidity and psychosocial context because they change treatment suitability and adherence.
- Make missingness visible; do not silently infer unavailable clinical facts.

## Minimum Field Groups

1. Identity and context
   - case_id, visit date, age, sex, height, weight, BMI, occupation/activity demands, care setting, patient goals.

2. Knee symptom profile
   - affected side, duration, onset, activity-related pain, rest/night pain, pain score, stiffness duration, swelling, locking/catching, instability, crepitus, flare pattern.

3. Functional status
   - walking distance, stairs, sit-to-stand, squatting/kneeling, ADL impact, work/leisure participation, gait aids, falls.

4. Physical examination
   - gait, ROM, effusion, joint line tenderness, bony enlargement, crepitus, deformity/malalignment, instability, muscle strength, balance, hip/spine clues.

5. Patient-reported outcomes
   - WOMAC, KOOS, Oxford Knee Score, VAS/NRS pain, EQ-5D or quality-of-life measure if available.

6. Comorbidities and contraindications
   - hypertension, diabetes, CVD, CKD, GI bleeding/ulcer, liver disease, anticoagulants, pregnancy, depression/anxiety, obesity, inflammatory arthritis, infection risk, malignancy history.

7. Previous and current treatments
   - education/self-management, exercise, PT, weight loss, topical/oral NSAIDs, gastroprotection, duloxetine, injections, braces/taping/insoles, walking aids, prior surgery, adherence and response.

8. Psychosocial and behavior
   - health literacy, beliefs/fears, readiness for self-management, sleep, mood, social support, economic/access barriers, cultural needs.

9. Atypical and urgent features
   - recent trauma, hot swollen joint, fever/systemic symptoms, prolonged morning stiffness, rapid worsening deformity, malignancy concern, infection concern, referred hip/spine pain, neurological deficit.

## Output Object

Return:
- `structured_patient_profile`
- `missing_required_fields`
- `red_flags`
- `atypical_features`
- `clinical_koa_likelihood`
- `functional_severity`
- `modifiable_risk_factors`
- `contraindication_profile`
- `treatment_history_response`
- `next_module_inputs`

## References

- `references/patient-page-field-map.md`: local mapping file for the uploaded patient capture page.
- `references/assessment-schema.md`: canonical extraction schema.
- `references/clinical-assessment-anchors.md`: guideline-derived assessment anchors.
