# Data Assets

This repository documents the current local data assets used by the KOM treatment-agent system. Large or sensitive files should not be uploaded to GitHub unless sharing rights, privacy, and licensing have been checked.

## Current Local Assets

### Optimized KOA Treatment Database

Local path:

`C:\OAI研究项目\pythonProject1\KOM返修修改\治疗智能体组\OA_KOA_Complete_Optimized_Database_v13_nonselection_upgrade.xlsx`

Observed structure:

- 20 sheets
- `01_Master_Optimized`: 3923 records, 80 fields
- `02_Primary_Direct_Use`: 578 records
- `03_Primary_Fulltext_Priority`: 655 records
- `04_Review_Guideline_Support`: 1082 records
- `05_Null_Negative_Mixed`: 1552 records
- `06_Web_Verification_Queue`: 3818 records
- `07_Official_Guideline_Anchors`: 5 guideline-anchor records
- `10_MDT_Review_Schema`: 6 treatment review blocks
- `11_Output_Schema`: recommendation and reasoning payload structure
- `12_Field_Dictionary`: field dictionary
- `19_Nonselection_Review_Queue`: 1093 rows for non-selection review

### Domain Count Tables

Primary-domain count table:

`Table_Figure2A_PrimaryDomain_Counts.csv`

All-domain multilabel table:

`Table_Figure2B_AllDomain_Multilabel_Counts.csv`

Domains include:

- exercise/rehabilitation
- surgery/escalation
- nutrition/weight management
- psychology/behavior/self-management
- pharmacologic/injection
- assistive support

## GitHub Policy

Recommended for public upload:

- skill files
- schemas
- metadata
- documentation
- validation scripts
- small non-sensitive aggregate tables if permitted

Do not upload by default:

- identifiable patient information
- raw clinical notes
- DICOM or X-ray files with metadata
- proprietary full-text article content
- copyrighted database exports without permission
- local credentials or API keys

## Database Inspection

Run:

```bash
python koa-treatment-agent-system/scripts/inspect_koa_treatment_database.py --sheet 01_Master_Optimized
```

The script is read-only and reports sheet schema.

