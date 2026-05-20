# Demo Page Architecture

Local source reviewed on 2026-05-20:

`C:\OAI研究项目\pythonProject1\KOM返修修改\单病例全流程展示`

The current single-case demonstrator contains:

- `index.html`: reviewer-facing landing page and full workflow overview.
- `systems/assessment_assistant.html`: patient information capture and physician summary prototype.
- `systems/treatment_engine/index.html`: precision prescription engine.
- `systems/treatment_engine/docs/SYSTEM_DESIGN_EN.md`: English system-design explanation.
- `systems/hci_experiment.html`: human-AI interaction experiment page.
- `graphrag_visualization/koa_graphrag_visualization/index.html`: Evidence Unit knowledge-graph atlas.
- `assets/figure_2a_primary_domain_evidence_map.png`: treatment-domain evidence map.
- `assets/figure_2b_all_domain_evidence_flow.png`: all-domain Evidence Unit flow.

## Design Commitments

The page should communicate:

- This is a de-identified single-patient workflow.
- The system is audit-ready and reviewer-facing.
- Patient material is transformed into a structured phenotype.
- Imaging and longitudinal risk inform, but do not replace, clinical reasoning.
- Evidence Unit GraphRAG is used to retrieve structured evidence.
- Specialty agents draft and challenge treatment components.
- MDT audit detects omissions, conflicts, and evidence-boundary violations.
- Human-AI interaction evaluation tests whether clinicians use the system appropriately.

## Recommended GitHub Packaging

For public GitHub:

- Include static HTML/CSS/JS when de-identified and permitted.
- Include figures and aggregate evidence maps when not restricted.
- Do not include raw patient information, identifiable images, proprietary workbooks, or sensitive metadata.
- If large source workbooks are needed, document them as local assets and provide schema rather than uploading full data.

