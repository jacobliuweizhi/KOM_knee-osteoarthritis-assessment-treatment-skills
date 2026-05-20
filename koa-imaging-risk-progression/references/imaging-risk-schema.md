# Imaging Risk Schema

## X-ray Core Fields

- `xray_date`
- `view`
- `side`
- `kl_grade`
- `medial_jsn`
- `lateral_jsn`
- `osteophytes`
- `subchondral_sclerosis`
- `cysts`
- `alignment`
- `patellofemoral_oa`
- `report_text`

## MRI Research Fields

- `mri_date`
- `cartilage_loss`
- `bone_marrow_lesions`
- `meniscal_damage`
- `synovitis_effusion`
- `osteophytes_mri`
- `ligament_status`
- `whole_organ_score`
- `segmentation_quality`

## Derived Buckets

- `radiographic_stage`: none / early / established / advanced / uncertain
- `structure_symptom_match`: concordant / pain_greater_than_imaging / imaging_greater_than_symptoms / uncertain
- `progression_risk`: low / moderate / high / uncertain
- `surgery_escalation_signal`: absent / possible / likely / urgent_clinician_review
