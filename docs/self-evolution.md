# Self-Evolution

Self-evolution is controlled change management for a medical AI skill pack.

It does not mean that the system automatically accepts every new idea, user preference, or uploaded file. It means that new material is reviewed, verified, safety-checked, logged, and then written into the smallest relevant skill file only when it is durable and appropriate.

## Sources of Evolution

- new patient capture-page fields
- new treatment databases
- new guideline versions
- new reporting standards
- reviewer comments
- user feedback
- validation failures
- clinician audit findings
- new contraindication or safety logic

## Decision States

- `accepted`
- `partially_accepted`
- `pending_verification`
- `rejected`

## Safety Rules

Reject changes that:

- invent citations;
- weaken contraindication checks;
- present weak evidence as proof of ineffectiveness;
- recommend invasive therapy without clinician review;
- remove human review triggers;
- imply autonomous clinical deployment;
- conflict with current guidelines or reporting standards.

## Workflow

1. Capture the proposed change.
2. Identify source and date.
3. Verify against official or primary sources when evidence-based.
4. Check safety and clinical plausibility.
5. Update one narrow file.
6. Append the evolution log.
7. Validate affected skills.

## Recording Events

Run:

```bash
python koa-self-evolution-governance/scripts/record_evolution_event.py --summary "Added new patient capture fields" --decision accepted --source "uploaded patient page" --files-changed "koa-patient-intake-assessment/references/patient-page-field-map.md"
```

