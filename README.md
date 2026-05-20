# KOM Skills

**KOM Skills** is a specialist skill system for knee osteoarthritis (KOA) management research. It packages a full-cycle, multi-agent workflow for patient intake, clinical assessment, imaging-aware risk stratification, progression forecasting, Evidence Unit GraphRAG, evidence-grounded treatment planning, reviewer-facing case demonstration, human-AI interaction evaluation, and controlled self-evolution.

Keywords: knee osteoarthritis, KOA, osteoarthritis, medical AI, clinical decision support, multi-agent system, treatment agents, Evidence Unit GraphRAG, literature learning, citation audit, self-evolution.

This repository is designed as a GitHub-ready showcase of a domain-specific medical AI capability: not a generic chatbot prompt set, but a modular clinical-research operating layer for KOA.

> Research and clinical decision-support prototype. Not a medical device, not a substitute for clinician judgment, and not intended for autonomous diagnosis or treatment.

## Why It Exists

Knee osteoarthritis management requires more than one model answer. A credible system must connect patient history, symptoms, function, imaging, progression risk, treatment evidence, contraindications, patient goals, and safety governance. KOM Skills turns that requirement into reusable, inspectable skills.

The design is aligned with:

- clinical OA guidance from NICE, ACR/Arthritis Foundation, OARSI, and the Australian KOA Clinical Care Standard;
- medical AI reporting expectations such as TRIPOD+AI, SPIRIT-AI, CONSORT-AI, DECIDE-AI, STARD-AI, CLAIM, and FUTURE-AI;
- top-journal expectations for external validity, workflow integration, fairness, safety, reproducibility, and transparent evidence reasoning.

## Skill Modules

| Skill | Role |
|---|---|
| `koa-integrated-care-orchestrator` | Full-cycle coordinator from patient intake to treatment-plan assembly |
| `koa-patient-intake-assessment` | Patient information extraction, missingness, red flags, clinical assessment |
| `koa-imaging-risk-progression` | Imaging appropriateness, structural severity, progression and escalation risk |
| `koa-treatment-agent-system` | Treatment-domain agents and evidence-database routing |
| `koa-case-demonstration-showcase` | Audit-ready single-case demonstration for reviewers and HCI evaluation |
| `koa-literature-learning-research-suite` | KOA literature learning, systematic review planning, evidence matrix, citation audit, manuscript pipeline, and reviewer simulation |
| `koa-self-evolution-governance` | Controlled update mechanism for new databases, guidelines, feedback, and reviewer comments |

## Architecture

```mermaid
flowchart LR
  A["Patient capture page / case data"] --> B["Intake and clinical assessment"]
  B --> C["Imaging appropriateness and interpretation support"]
  C --> D["Risk stratification and progression forecast"]
  B --> E["Treatment-agent routing"]
  D --> E
  E --> F["Evidence Unit GraphRAG and MDT synthesis"]
  F --> G["Personalized recommendation payload"]
  G --> H["Reviewer-facing case demonstrator"]
  H --> K["Human-AI interaction evaluation"]
  M["KOA literature learning and reviewer panel"] --> I
  M --> F
  G --> L["Human clinician review triggers"]
  I["Guidelines, evidence database, reviewer feedback"] --> J["Self-evolution governance"]
  J --> B
  J --> C
  J --> E
  J --> H
```

## Current Local Evidence Assets

The current treatment-agent database is documented in [`docs/data-assets.md`](docs/data-assets.md). The large workbook itself is intentionally kept outside the skill pack by default; upload only data that is safe and permitted to share.

Observed local assets include:

- `OA_KOA_Complete_Optimized_Database_v13_nonselection_upgrade.xlsx`
- `Table_Figure2A_PrimaryDomain_Counts.csv`
- `Table_Figure2B_AllDomain_Multilabel_Counts.csv`

## Repository Map

- [`KOM_Skills_Documentation.md`](KOM_Skills_Documentation.md): main narrative document for GitHub visitors.
- [`docs/architecture.md`](docs/architecture.md): system architecture and module boundaries.
- [`docs/skill-catalog.md`](docs/skill-catalog.md): skill-by-skill catalog.
- [`docs/evidence-and-literature-map.md`](docs/evidence-and-literature-map.md): clinical and medical AI evidence anchors.
- [`docs/top-journal-readiness.md`](docs/top-journal-readiness.md): publication strategy and top-journal readiness logic.
- [`koa-literature-learning-research-suite/`](koa-literature-learning-research-suite/): KOA literature learning and research-to-publication skill.
- [`docs/data-assets.md`](docs/data-assets.md): local database schema and asset policy.
- [`docs/self-evolution.md`](docs/self-evolution.md): controlled self-evolution workflow.
- [`docs/demo-workflow.md`](docs/demo-workflow.md): end-to-end example flow.
- [`docs/case-demonstration-showcase.md`](docs/case-demonstration-showcase.md): reviewer-facing single-case demonstration logic.
- [`docs/github-release-checklist.md`](docs/github-release-checklist.md): before-upload checklist.
- [`SECURITY_AND_PRIVACY.md`](SECURITY_AND_PRIVACY.md): privacy and safety boundaries.

## Validation

Run:

```bash
python scripts/validate_skill_pack.py
```

The GitHub Actions workflow in `.github/workflows/validate.yml` runs the same structural validation on every push.

## How To Cite

If you use KOM Skills, or develop related methods for knee osteoarthritis assessment, treatment-agent routing, Evidence Unit GraphRAG, KOA literature learning, citation audit, reviewer-facing case demonstration, or self-evolving specialty medical AI workflows, please cite this repository.

Recommended citation:

> KOM Research Team. KOM Skills: Knee Osteoarthritis Assessment and Treatment Skills. 2026. https://github.com/Imbad0202/knee-osteoarthritis-assessment-treatment-skills

For formal citation tracking, create a GitHub release and archive it with Zenodo to obtain a DOI, then update `CITATION.cff`.

## Citation and Sources

This repository summarizes public guidance and reporting frameworks. It does not reproduce copyrighted checklists or paywalled article text. The literature-learning module also acknowledges process inspiration from [Imbad0202/academic-research-skills](https://github.com/Imbad0202/academic-research-skills), adapted here with KOA-specific clinical safety and evidence-governance rules. See [`docs/evidence-and-literature-map.md`](docs/evidence-and-literature-map.md) for source links.
