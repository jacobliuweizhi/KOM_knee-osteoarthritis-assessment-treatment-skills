# KOA Assessment Schema

Use this schema as the normalized object for downstream agents.

## Required Fields

- `case_id`
- `age`
- `sex`
- `height_cm`
- `weight_kg`
- `bmi`
- `affected_knee`
- `symptom_duration`
- `activity_related_pain`
- `morning_stiffness_minutes`
- `pain_score`
- `functional_limitations`
- `prior_treatments`
- `comorbidities`
- `medication_risks`
- `red_flags`
- `patient_goals`

## Recommended Fields

- `womac`
- `koos`
- `oks`
- `vas_or_nrs_pain`
- `walking_distance`
- `stairs_limitation`
- `gait`
- `range_of_motion`
- `effusion`
- `malalignment`
- `crepitus`
- `instability`
- `sleep_impact`
- `mood`
- `health_literacy`
- `readiness_to_change`
- `social_support`

## Missingness Labels

- `present`
- `absent`
- `unknown`
- `not_applicable`
- `needs_clinician_review`

## Severity Buckets

- `mild_symptom_high_function`
- `moderate_symptom_function_limit`
- `severe_symptom_major_limit`
- `atypical_or_uncertain`
- `post_surgical_or_escalation_context`
