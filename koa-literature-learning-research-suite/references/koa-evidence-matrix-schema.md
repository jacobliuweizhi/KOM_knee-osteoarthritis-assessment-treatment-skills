# KOA Evidence Matrix Schema

Use this schema when turning literature into KOM-usable knowledge.

## Required Fields

| Field | Meaning |
|---|---|
| `source_id` | Local stable ID, for example `KOA-LIT-0001` |
| `citation_short` | First author, year, journal |
| `title` | Full title |
| `doi` | DOI if available |
| `pmid` | PubMed ID if available |
| `url` | Source URL |
| `source_type` | guideline, RCT, cohort, systematic_review, diagnostic_accuracy, prediction_model, qualitative, implementation, preprint, other |
| `peer_review_status` | peer_reviewed, preprint, guideline, registry, unknown |
| `publication_year` | Year |
| `country_or_cohort` | Country, registry, OAI, MOST, local, multicenter, etc. |
| `koa_domain` | assessment, imaging, progression, exercise, weight, medication, injection, surgery, HCI, AI, safety, other |
| `population` | Study population |
| `inclusion_key` | Main inclusion criteria |
| `exclusion_key` | Main exclusion criteria |
| `intervention_or_exposure` | Intervention, exposure, model, or workflow |
| `comparator` | Comparator |
| `outcomes` | Main outcomes |
| `follow_up` | Follow-up period |
| `effect_summary` | Short effect or qualitative result |
| `risk_of_bias_tool` | RoB 2, ROBINS-I, QUADAS, PROBAST, AMSTAR, GRADE, not_applicable |
| `risk_of_bias_judgment` | low, some_concerns, high, unclear, not_assessed |
| `evidence_directness` | direct, partially_direct, indirect |
| `guideline_alignment` | aligned, partially_aligned, conflicts, not_applicable |
| `patient_match_tags` | Tags used for KOM patient matching |
| `contraindication_notes` | Safety exclusions or cautions |
| `negative_or_null_findings` | Null, negative, or mixed evidence worth preserving |
| `kom_agent_route` | treatment or assessment agent that can use this source |
| `claim_support_level` | strong, moderate, weak, indirect, unsupported, contradicted |
| `verification_status` | verified, needs_check, rejected |
| `notes` | Concise notes |

## Recommended Practice

- One row can support multiple KOM domains only when the domain mapping is explicit.
- Guideline rows should include version/date.
- Preprints can inform scouting but should not anchor strong clinical recommendations.
- For AI studies, add validation design, dataset split, external validation, calibration, fairness, and deployment setting in `notes` if no separate fields exist.
- For treatment studies, always keep non-selection and contraindication notes.
