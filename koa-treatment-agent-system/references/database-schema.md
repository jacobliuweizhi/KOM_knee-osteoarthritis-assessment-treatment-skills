# KOA Treatment Database Schema

Observed on 2026-05-20.

## Workbook

`C:\OAI研究项目\pythonProject1\KOM返修修改\治疗智能体组\OA_KOA_Complete_Optimized_Database_v13_nonselection_upgrade.xlsx`

Sheets:
- `00_Readme`
- `00_Summary`
- `01_Master_Optimized`
- `02_Primary_Direct_Use`
- `03_Primary_Fulltext_Priority`
- `04_Review_Guideline_Support`
- `05_Null_Negative_Mixed`
- `06_Web_Verification_Queue`
- `07_Official_Guideline_Anchors`
- `08_Validation_Logic`
- `09_Local_Deployment_Workflow`
- `10_MDT_Review_Schema`
- `11_Output_Schema`
- `12_Field_Dictionary`
- `13_All_Screened`
- `14_Excluded_Audit`
- `15_Screening_Summary`
- `16_Excl_Cat_Dict`
- `17_Nonselect_Framework`
- `18_Nonselection_Summary`
- `19_Nonselection_Review_Queue`

## Core Record Fields

`01_Master_Optimized` has 3923 records and 80 fields. Important fields include:
- `specialty_domain`
- `source_file`
- `title_original`
- `title_refined`
- `year`
- `doi`
- `pmid`
- `journal`
- `study_design_tier`
- `reasoning_role`
- `body_site`
- `koa_relevance`
- `population_stage_refined`
- `baseline_pain_level`
- `baseline_function_level`
- `age_min`
- `age_max`
- `bmi_min`
- `bmi_max`
- `sex_standardized`
- `sample_size_extracted`
- `intervention_domain`
- `intervention_subtype`
- `frequency_per_week_refined`
- `session_duration_min_refined`
- `program_duration_weeks_refined`
- `intensity_level`
- `supervision_level`
- `outcome_metric_detected`
- `outcome_bucket_refined`
- `followup_time`
- `followup_numeric_weeks`
- `result_direction_signal`
- `negative_or_null_finding_flag`
- `parameter_ready_flag`
- `match_core_ready_flag`
- `source_url_primary`
- `abstract_excerpt`
- `brief_explanation`

## Domain Count Assets

Primary-domain CSV columns:
- `evidence_level_code`
- `exercise_rehabilitation`
- `surgery_or_escalation`
- `nutrition_weight_management`
- `psychology_behavior_selfmanagement`

All-domain multilabel CSV columns:
- `exercise_rehabilitation`
- `surgery_or_escalation`
- `nutrition_weight_management`
- `psychology_behavior_selfmanagement`
- `pharmacologic_or_injection`
- `assistive_support`

Use these count tables to understand evidence density, not to choose treatment by count alone.
