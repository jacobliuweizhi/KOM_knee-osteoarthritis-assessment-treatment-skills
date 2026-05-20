# Change Control

## Decision Labels

- `accepted`: verified, durable, safe, and useful across future KOA workflows.
- `partially_accepted`: useful with constraints or narrower scope.
- `pending_verification`: potentially useful but source, safety, or schema is not verified.
- `rejected`: unsafe, unsupported, too task-specific, or conflicts with evidence.

## Files To Update

- Patient page or assessment fields: `koa-patient-intake-assessment/references/patient-page-field-map.md` or `assessment-schema.md`.
- Imaging or progression model fields: `koa-imaging-risk-progression/references/`.
- Treatment database fields or routing: `koa-treatment-agent-system/references/database-schema.md` or `agent-routing.md`.
- Guideline updates: `koa-treatment-agent-system/references/treatment-guideline-anchors.md`.
- Full workflow behavior: `koa-integrated-care-orchestrator/SKILL.md`.

## Validation

After any change:
- run `quick_validate.py` on every affected skill folder
- run changed scripts with `--help` or a dry-run
- check that no temporary template text remains
- preserve source dates and uncertainty
