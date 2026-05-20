---
name: koa-literature-learning-research-suite
description: Knee osteoarthritis literature learning and research-to-publication suite for deep searching, evidence mapping, systematic review planning, claim and citation auditing, top-journal manuscript pipelines, reviewer simulation, and monthly surveillance. Use when Codex needs to learn KOA literature, identify publishable gaps, design reviews or studies, write/revise manuscripts, or integrate user feedback into KOM skills.
---

# KOA Literature Learning Research Suite

## Purpose

Use this skill when the task is to learn, organize, critique, or apply knee osteoarthritis literature for KOM assessment, imaging, progression, treatment, case demonstration, or top-journal publication strategy.

This skill adapts useful mechanisms from the public `Imbad0202/academic-research-skills` repository into a KOA-specific medical AI workflow. It keeps the parts that support rigorous literature learning, manuscript design, citation integrity, and reviewer simulation; it adds clinical safety, evidence hierarchy, reporting-guideline selection, and KOM treatment-agent routing.

## Mode Selection

Choose the narrowest mode that satisfies the request.

| Mode | Use when | Output |
|---|---|---|
| `socratic-scope` | The research question is unclear or too broad | FINER plus PICO/PECO question, hypothesis, endpoints, minimum dataset |
| `rapid-brief` | The user needs a quick evidence brief | Search scope, key evidence, uncertainty, immediate next actions |
| `literature-map` | The user needs landscape learning or gap scouting | Domain map, evidence levels, novelty gaps, top-journal angles |
| `systematic-review` | The user asks for review/meta-analysis style work | Protocol skeleton, search strategy, screening schema, bias tools, synthesis plan |
| `fact-check` | A claim, citation, guideline statement, or draft needs verification | Claim-citation table with support level and required corrections |
| `paper-pipeline` | The user wants manuscript development | Outline, evidence matrix, integrity gate, reviewer panel, revision plan |
| `reviewer-panel` | The user wants top-journal style critique | EIC, methods, KOA clinical, AI/implementation, and devil's advocate reviews |
| `monitoring` | The user asks to keep the skill current | Monthly surveillance checklist and accepted/rejected update log |

## Core Workflow

1. Define the clinical-research question.
   - Specify population, KOA phenotype, disease stage, setting, data modality, intervention or exposure, comparator, outcomes, follow-up, and intended journal story.
   - Classify the task as diagnosis, prognosis, treatment, workflow support, imaging AI, LLM-in-medicine, systematic review, or case demonstration.

2. Build the evidence acquisition plan.
   - Search PubMed, guideline bodies, trial registries, journal sites, arXiv/medRxiv only when appropriate, and local KOM assets.
   - Record search date, query strings, inclusion/exclusion logic, source type, and whether each source is peer reviewed.
   - Prioritize guidelines, randomized trials, prospective cohorts, systematic reviews, external validation studies, and high-quality implementation studies.

3. Convert literature into an evidence matrix.
   - Use `references/koa-evidence-matrix-schema.md`.
   - Every actionable claim must map to one or more evidence rows.
   - Preserve negative, null, mixed, and non-selection evidence; do not discard it because it is less publishable.

4. Apply medical AI and clinical reporting gates.
   - Select reporting standards from PRISMA, CONSORT-AI, SPIRIT-AI, TRIPOD+AI, STARD-AI, DECIDE-AI, CLAIM, FUTURE-AI, and journal-specific policies.
   - For treatment claims, check guideline concordance, contraindications, comorbidity restrictions, patient preference, and evidence directness.
   - For prediction claims, require discrimination, calibration, validation split/external validation, decision-curve or clinical utility logic, and subgroup/fairness analysis when relevant.

5. Run the manuscript/reviewer loop.
   - Draft only after the evidence matrix and claim map exist.
   - Simulate top-journal review with editor-in-chief, methodology reviewer, KOA domain reviewer, clinical implementation reviewer, AI transparency reviewer, and devil's advocate.
   - Convert every major criticism into a revision action, additional analysis, or explicit limitation.

6. Govern self-evolution.
   - Accepted new methods, sources, schemas, or user feedback must be recorded in the KOM self-evolution log.
   - Reject updates that are unsupported, non-reproducible, clinically unsafe, or only cosmetic.
   - Monthly updates should refresh search anchors, guideline versions, reporting standards, and local database assumptions.

## Agent Roles

Use these roles as an internal checklist, not as fictional authors.

- KOA research question architect: narrows the topic into a testable question.
- Search strategist: creates reproducible queries and source hierarchy.
- Source verification agent: checks DOI, PMID, journal, date, source status, and retraction concern.
- Guideline alignment agent: checks NICE, ACR/AF, OARSI, Australian KOA Clinical Care Standard, and other relevant sources.
- Evidence matrix builder: converts studies into structured rows and KOM routing tags.
- Risk-of-bias and synthesis agent: selects RoB 2, ROBINS-I, QUADAS, PROBAST, AMSTAR, GRADE, or equivalent tools.
- Manuscript architect: turns evidence into a publishable narrative without overclaiming.
- Reviewer panel: performs EIC, methods, domain, implementation, AI, and devil's advocate reviews.
- Integrity gate: blocks unsupported clinical claims, hallucinated citations, and unsafe treatment language.
- Monitoring agent: proposes monthly updates and logs accepted changes.

## Mandatory Safety Gates

Do not:

- create or keep a clinical claim without a source row, guideline anchor, or clearly marked hypothesis status;
- imply autonomous diagnosis or treatment;
- treat an LLM answer as evidence;
- turn weak, indirect, or null evidence into a strong recommendation;
- cite a guideline without version/date/source;
- use a top-journal target as proof of quality;
- ignore contraindications, red flags, or clinician review triggers;
- hide negative evidence, missing data, or patient-study mismatch.

## Output Contracts

For literature learning, return:

- research question;
- search sources and date;
- evidence matrix summary;
- top gaps and novelty angles;
- clinical safety notes;
- manuscript or skill-update implications.

For claim checking, return:

- claim;
- current support level: strong, moderate, weak, indirect, unsupported, contradicted, or needs verification;
- source rows or source links;
- corrected wording.

For manuscript work, return:

- journal thesis;
- evidence package needed;
- reporting guideline map;
- reviewer risks;
- next analyses or documents to create.

## Local Resources

- `references/adaptation-from-academic-research-skills.md`: what was learned from the external academic-research skill repository.
- `references/koa-literature-learning-workflow.md`: detailed mode workflows.
- `references/koa-evidence-matrix-schema.md`: structured literature matrix fields.
- `references/koa-reviewer-panel.md`: top-journal reviewer simulation prompts.
- `references/citation-and-claim-integrity.md`: claim verification and citation audit rules.
- `scripts/create_koa_literature_matrix.py`: creates a blank KOA literature matrix CSV template.
