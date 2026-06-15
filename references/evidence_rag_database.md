# Evidence RAG Database Workflow

## Table of Contents

1. Evidence Unit expectations
2. L2/L3 enrichment standard
3. Source retrieval practice
4. Database update surfaces
5. Quality checks

## 1. Evidence Unit Expectations

An Evidence Unit should be specific enough for a reviewer to understand what source supports a clinical option. Prefer explicit fields for:

- population fingerprint
- sample size or evidence set size
- intervention/exposure details
- comparator/control details
- result direction
- quantitative effect status
- source PMID/DOI when available
- extraction QA/status

For interventions, encode practical details when the source supports them: drug name, dose, route, frequency, treatment duration; exercise FITT-VP and modality; injection product/PRP subtype; nutrition target; psychology intervention steps.

## 2. L2/L3 Enrichment Standard

Meta-analysis and RCT-like rows should usually have population and result-detail fields. Missing fields are acceptable only when the source genuinely lacks extractable information after checking DOI/PubMed/Crossref/abstract/local metadata.

V28 enrichment added source-abstract derived fields:

```text
Population_Fingerprint
Intervention_Detail
Comparator_Detail
Result_Direction
Quantitative_Effect_Status
Evidence_Extraction_QA
Source_PMID
Source_Abstract
```

Maintain these fields in `app\data\kom_workbench.sqlite` and expose them through `/api/v10/evidence/units`.

## 3. Source Retrieval Practice

Use public metadata and abstracts first. Do not fabricate unavailable effect sizes. If exact MD/SMD/RR/CI is absent from local metadata, mark the quantitative effect status honestly and link the source identifier.

For live literature updates, search PubMed/Crossref by DOI/title and cache raw source metadata in `app\data\source_cache_*.jsonl` or a versioned equivalent.

## 4. Database Update Surfaces

When changing evidence content, keep these in sync:

```text
app\data\kom_workbench.sqlite
app\data\evidence_units.jsonl
app\data\v9_workbench_content.json
app\backend\server.py
app\static\kom_v9.js
tools\*.py
validation\*.json
PACKAGE_MANIFEST.json
```

The frontend Evidence Unit detail card and catalog must display the new fields. The backend SQL query must select and search across them.

## 5. Quality Checks

Before release:

- Run `/api/v10/evidence/units?q=semaglutide&level=L3&limit=3` and confirm STEP 9-like rows show detailed fields.
- Search for known artifact strings such as false `stem` extraction from `systematic`.
- Confirm RAG graph and specialty-chain cards open the same detail overlay.
- Confirm catalog pagination does not freeze the browser.
- Update `evidence_enrichment_report_*.json` and manifest counts when a bulk enrichment is performed.
