---
name: kom-clinical-workbench-release
description: Maintain, deepen, validate, package, and deploy the local KOM/KVM knee osteoarthritis clinical workbench in the user's KOM返修修改 final-version folder. Use when working on KOM-Profile, KOM-Rad, KOM-Risk, KOM-RAG, KOM-MDT, KOM-Safe, KOM-Rx, evidence-unit databases, bilateral knee logic, reviewer-facing clinical wording, Windows zip delivery, GitHub Release packaging, Docker/Render public web deployment, or package validation for `KOM_WB_V24` and related final workbench folders.
---

# KOM Clinical Workbench Release

## Purpose

Use this skill to continue the existing KOM clinical workbench in place and deliver a verified local/Web-ready release. Do not restart from a fresh prototype unless the user explicitly asks.

Canonical current package:

```text
C:\OAI研究项目\pythonProject1\KOM返修修改\投稿使用\最终版本\KOM_WB_V24
```

Canonical zip:

```text
C:\OAI研究项目\pythonProject1\KOM返修修改\投稿使用\最终版本\KOM_WB_V24.zip
```

## Fast Decision Tree

- For clinical product behavior, bilateral logic, UI layout, risk endpoint, RAG graph, MDT/Rx, or safety gates: read `references/clinical_product_rules.md`.
- For evidence-unit/RAG database enrichment or reviewer-facing evidence detail: read `references/evidence_rag_database.md`.
- For final Windows package, GitHub Release, Docker/Render deployment, or public URL delivery: read `references/release_and_deploy.md`.
- For a repeatable local operation, run `scripts/kom_release_ops.ps1` with `-Action inspect`, `validate`, `cloud-check`, `secret-scan`, `package`, `verify-zip`, or `all`.

## Operating Rules

1. Work in the current package, not a new app, unless the user explicitly requests a rebuild.
2. Preserve clinician-facing English public wording. Remove visible `demo`, `prototype`, `reviewer`, old-version, cache, and internal labels from public UI/docs unless the exact term is clinically required.
3. Keep left and right knees as first-class state throughout KOM-Profile, KOM-Rad, KOM-Risk, KOM-RAG, KOM-MDT, KOM-Safe, and KOM-Rx.
4. Treat KL grade as profile/imaging data. It can be edited in KOM-Profile when the profile is being configured; it must be read-only downstream in KOM-Risk/RAG/Rx scenario views.
5. Do not claim the package is done until a real `Expand-Archive` extraction and extracted-copy validation pass.
6. Never include private API keys, local `llm_config.local.json`, transient current-profile JSON, final prescription JSON, `__pycache__`, or verification extraction folders in the release zip.
7. Prefer deterministic local validation over live model dependency. Model API calls can be tested when the user gives a key, but package readiness must not depend on a live key.

## Core File Map

```text
app\static\kom_v9.js                 frontend UI and state
app\backend\server.py                local API, risk, RAG, profile, settings, safety
app\data\v9_workbench_content.json   clinical content, cases, agents, report scaffolds
app\data\kom_workbench.sqlite        evidence database
app\data\evidence_units.jsonl        evidence export/index
tools\*.py                           evidence enrichment utilities
PACKAGE_MANIFEST.json                machine-readable release claims
README_START_HERE.md                 local user launch instructions
README_GITHUB_AND_WEB_DEPLOY.md      GitHub/Web deployment instructions
package_integrity.py                 executable release validation
```

## Standard Workflow

1. Inspect package state:

```bat
"C:\Users\Liu\.codex\skills\kom-clinical-workbench-release\scripts\kom_release_ops.cmd" -Action inspect
```

2. Apply scoped edits to the relevant frontend/backend/content/data files.

3. Run local validation:

```bat
"C:\Users\Liu\.codex\skills\kom-clinical-workbench-release\scripts\kom_release_ops.cmd" -Action validate
```

4. For public-web changes, also run:

```bat
"C:\Users\Liu\.codex\skills\kom-clinical-workbench-release\scripts\kom_release_ops.cmd" -Action cloud-check
```

5. Build and verify a deliverable zip:

```bat
"C:\Users\Liu\.codex\skills\kom-clinical-workbench-release\scripts\kom_release_ops.cmd" -Action all
```

6. Report the folder path, zip path, validation status, zip hash, local URL, and any untested boundary such as Docker CLI not being installed.

## Validation Minimum

For a final answer, verify at least:

- `runtime\python\python.exe package_integrity.py` returns `PASS`.
- `/api/v9/validate` returns `KOM_ENGLISH_READY`.
- A real extracted copy of the zip also returns `PASS`.
- Secret scan returns zero hits for OpenAI-style keys and recently supplied key fragments.
- `PACKAGE_MANIFEST.json` and `app\data\v9_workbench_content.json` parse as JSON.
- The zip includes Windows launcher, portable launcher, Dockerfile, `.dockerignore`, `render.yaml`, deployment README, and GitHub Actions validation workflow.

Use Browser/Playwright screenshots for any visual/UI claim that depends on layout, overlap, scrolling, or interaction.
