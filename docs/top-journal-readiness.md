# Top-Journal Readiness

KOM Skills is designed to support a top-journal trajectory, but a top-journal manuscript requires evidence beyond a polished system description.

## Publication Thesis Options

### 1. Clinical Workflow Intervention

Claim: KOM improves the quality, speed, consistency, or safety of KOA management planning.

Minimum evidence:

- representative patient cases;
- blinded clinician comparison;
- human+AI arm;
- predefined scoring rubric;
- safety and contraindication audit;
- statistical comparison.

Stronger evidence:

- prospective workflow study;
- pragmatic clinical pilot;
- external-site validation.

### 2. Evidence-Grounded Multi-Agent Medical AI System

Claim: KOM demonstrates a reproducible architecture for specialty chronic-disease management.

Minimum evidence:

- modular skill architecture;
- evidence database;
- transparent routing;
- non-selection logic;
- auditability;
- ablation tests against generic LLM baselines.

Stronger evidence:

- multiple LLM backbones;
- multi-reviewer adjudication;
- reproducibility package;
- error taxonomy and safety mitigations.

### 3. Reviewer-Facing Case Demonstrator

Claim: KOM can make a complex specialty AI workflow inspectable at the level of one patient.

Minimum evidence:

- de-identified patient material;
- structured intake object;
- imaging/risk context;
- Evidence Unit GraphRAG visualization;
- MDT draft/challenge/arbitration record;
- audit schema;
- HCI evaluation conditions.

Stronger evidence:

- multiple cases across phenotype quadrants;
- clinician usability feedback;
- reviewer-style source pack;
- downloadable audit JSON;
- blinded assessment of trust calibration and mismatched-plan detection.

### 4. KOA Progression and Treatment Personalization

Claim: KOM links assessment, imaging, risk, and treatment to personalize KOA care.

Minimum evidence:

- validated structured intake schema;
- imaging/progression model validation;
- treatment database linkage;
- patient-specific recommendation evaluation.

Stronger evidence:

- OAI/MOST-style external validation;
- calibration and decision-curve analysis;
- subgroup/fairness evaluation;
- real-world clinician feedback.

## Target Journals

Potentially relevant targets:

- Nature Medicine
- The Lancet Digital Health
- NEJM AI
- JAMA Network Open or JAMA specialty journals
- BMJ
- npj Digital Medicine
- Nature Biomedical Engineering
- Osteoarthritis and Cartilage
- Arthritis & Rheumatology
- Radiology: Artificial Intelligence

## Top-Journal Checklist

- Clear clinical problem and unmet need
- Defined target users and workflow
- Representative patient population
- Prespecified evaluation protocol
- External validation or strong prospective evidence
- Comparison against clinician-only and generic-AI baselines
- Human+AI performance analysis
- Safety, contraindication, and error taxonomy
- Fairness and subgroup analysis
- Transparent data provenance
- Code and prompt documentation
- Reporting-guideline alignment
- Ethical and regulatory boundary statement

## Literature-Learning Gates

Before a manuscript, case demonstration, or GitHub claim is treated as publication-grade, run the `koa-literature-learning-research-suite` gates:

- evidence matrix exists for major claims;
- search date, source classes, and inclusion logic are recorded;
- claim-citation audit has no unsupported clinical claims;
- guideline statements include version/date/source;
- reviewer panel has produced EIC, methods, KOA clinical, AI implementation, and devil's advocate critiques;
- revision map resolves or explicitly limits every major critique;
- publication thesis is matched to the actual evidence package, not to aspirational claims.

## Avoid Overclaiming

Do not claim:

- autonomous clinical readiness;
- definitive diagnosis without clinical context;
- treatment superiority without comparative evidence;
- progression prediction without validation;
- safety without an adverse-event and contraindication audit.
