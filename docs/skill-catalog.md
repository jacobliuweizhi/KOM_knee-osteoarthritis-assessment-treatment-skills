# Skill Catalog

## `koa-integrated-care-orchestrator`

Coordinates the full workflow from patient profile to final treatment plan. It defines the sequence, output shape, and handoff rules.

Use it for:

- full KOA case analysis
- workflow demonstration
- combining assessment, imaging, risk, and treatment
- preparing a case report or manuscript-ready system description

## `koa-patient-intake-assessment`

Extracts and normalizes information from patient capture pages, case text, consultation notes, or structured forms.

Use it for:

- patient information schema
- missingness detection
- red flag detection
- clinical KOA likelihood
- downstream input normalization

## `koa-imaging-risk-progression`

Handles imaging appropriateness, imaging severity, symptom-imaging concordance, and progression forecasting.

Use it for:

- X-ray/MRI summaries
- KL/OARSI-style structural fields
- imaging vs symptom mismatch
- risk/progression estimates
- surgery-escalation signal support

## `koa-treatment-agent-system`

Routes the structured patient profile into treatment-domain agents and the local evidence database.

Use it for:

- personalized treatment plan generation
- evidence matching
- domain-specific treatment comparison
- non-selection reasoning
- database schema inspection

## `koa-case-demonstration-showcase`

Turns a single KOA case into an audit-ready reviewer-facing demonstration.

Use it for:

- case presentation pages
- GitHub Pages style demos
- manuscript supplement walkthroughs
- Evidence Unit GraphRAG explanation
- MDT draft/challenge/arbitration display
- final fused prescription display
- human-AI interaction study design

## `koa-literature-learning-research-suite`

Converts KOA literature learning into a repeatable research-to-publication workflow.

Use it for:

- deep KOA literature learning
- rapid evidence briefs
- systematic review and meta-analysis planning
- evidence matrix construction
- claim and citation auditing
- top-journal manuscript pipeline design
- reviewer-panel simulation
- monthly literature surveillance and skill updates

## `koa-self-evolution-governance`

Controls how new knowledge is incorporated.

Use it for:

- adding new patient-page fields
- integrating a new workbook/database
- updating guideline anchors
- incorporating reviewer comments
- accepting or rejecting user feedback
- recording change history
