---
name: koa-self-evolution-governance
description: Self-evolution governance skill for the knee osteoarthritis skill pack. Use when Codex needs to ingest new KOA patient-page fields, treatment databases, guideline updates, reviewer comments, user feedback, validation results, domain taxonomies, or agent-performance observations and convert only accepted, verified, durable improvements into the KOA skills without unsafe medical drift.
---

# KOA Self-Evolution Governance

## Principle

Self-evolution means controlled improvement, not automatic belief change. New material must be verified, mapped, reviewed for safety, and written into the smallest relevant skill or reference file.

## What Can Evolve

- patient capture page field map
- assessment schema
- treatment database schema
- treatment routing rules
- guideline anchors
- non-selection logic
- output schema
- missingness rules
- contraindication checks
- risk/progression features
- user formatting preferences
- reviewer-requested evidence logic

## What Cannot Be Accepted

- fabricated citations
- unsupported clinical claims
- treatment selection based only on popularity or record count
- unsafe medication advice without contraindication checks
- claims that imaging is required for routine diagnosis
- claims that weak or indirect evidence proves ineffectiveness
- autonomous surgical or injection recommendation without clinician review

## Evolution Workflow

1. Capture proposed change.
2. Classify source: user preference, uploaded database, guideline, literature, reviewer comment, validation failure, bug.
3. Verify source and date if evidence-based.
4. Decide accepted, partially accepted, rejected, or pending.
5. Update one narrow file.
6. Append `references/evolution-log.md`.
7. Validate all affected skills.
8. If database schema changed, rerun the inspection script and update treatment database references.

## References and Scripts

- `references/evolution-log.md`
- `references/change-control.md`
- `scripts/record_evolution_event.py`
