# Evidence and Literature Map

Updated: 2026-05-20.

This file summarizes anchor sources used to position KOM Skills for clinical credibility and top-journal readiness. Always verify the latest version before submission or clinical translation.

## KOA Clinical Guidance

### NICE NG226

NICE NG226 is a central anchor for diagnosis and management. It states that osteoarthritis can be diagnosed clinically in people 45 or older with activity-related joint pain and no morning stiffness or morning stiffness no longer than 30 minutes. It also states that imaging should not routinely be used for diagnosis unless atypical features or alternative/additional diagnosis concerns exist.

Source: https://www.nice.org.uk/guidance/NG226/chapter/recommendations

### Australian KOA Clinical Care Standard 2024

The Australian Commission standard emphasizes comprehensive, person-centred assessment: symptom history, comorbidities, physical examination, and psychosocial evaluation. This directly supports the KOM intake schema.

Source: https://www.safetyandquality.gov.au/standards/clinical-care-standards/osteoarthritis-knee-clinical-care-standard

### ACR/Arthritis Foundation 2019 Guideline

The ACR/AF guideline supports central non-pharmacologic and pharmacologic treatment domains, including self-management, exercise-related interventions, topical/oral NSAIDs, and intra-articular steroid use in selected contexts.

Source: https://rheumatology.org/press-releases/american-college-of-rheumatology-arthritis-foundation-release-updated-treatment-guideline-for-osteoarthritis

### OARSI Non-Surgical Management

OARSI guidance is useful for phenotype- and comorbidity-sensitive non-surgical KOA management, especially when routing treatment agents by comorbidity and patient context.

Source: https://oarsi.org/non-surgical-management-knee-oa

## Medical AI Reporting and Translation Standards

### TRIPOD+AI

TRIPOD+AI updates prediction-model reporting for regression and machine-learning studies. Use it for KOA progression models, risk prediction, prognosis, and any individualized prediction component.

Source: https://www.bmj.com/content/385/bmj.q902

### SPIRIT-AI and CONSORT-AI

Use SPIRIT-AI for protocols involving AI interventions and CONSORT-AI for reporting AI clinical trials. KOM should use these if moving into prospective or randomized evaluation.

SPIRIT-AI source: https://www.nature.com/articles/s41591-020-1037-7

### DECIDE-AI

DECIDE-AI is relevant for early-stage clinical evaluation of AI-based decision support systems. It is especially important for KOM as a workflow-support tool.

Source: https://www.nature.com/articles/s41591-022-01772-9

### STARD-AI

STARD-AI is relevant if KOM includes diagnostic accuracy claims around imaging or AI-supported diagnosis.

Source: https://www.nature.com/articles/s41591-025-03953-8

### CLAIM 2024

CLAIM supports transparent reporting for AI in medical imaging. It is relevant for KOA X-ray/MRI modules.

Source: https://pubs.rsna.org/doi/10.1148/ryai.240300

### FUTURE-AI

FUTURE-AI provides consensus guidance for trustworthy and deployable AI in healthcare. Its themes map directly to KOM's self-evolution and safety strategy: fairness, universality, traceability, usability, robustness, and explainability.

Source: https://www.bmj.com/content/388/bmj-2024-081554

## KOA AI and Progression Literature

### KOM Multi-Agent KOA System

The public KOM preprint positions a multi-agent system for KOA evaluation, risk prediction, and treatment prescription. This repository operationalizes the skill layer around that kind of specialist architecture.

Source: https://arxiv.org/abs/2511.19798

### KOA Progression Prediction

Recent KOA progression work increasingly combines clinical data, imaging, and longitudinal cohorts such as OAI and MOST. Systematic-review evidence emphasizes the need for standardized progression definitions, methodological rigor, and external validation.

Examples:

- Predictive value of machine learning in KOA progression: https://pubmed.ncbi.nlm.nih.gov/41468605/
- Multimodal radiograph and clinical-data progression prediction: https://www.nature.com/articles/s41598-019-56527-3
- Multi-classifier longitudinal progression prediction: https://www.nature.com/articles/s41598-020-64643-8
- OAI: https://nda.nih.gov/oai/

## Practical Translation

KOM should be framed as a structured medical AI workflow, not as an autonomous replacement for care. For high-impact publication, the key evidence package should include:

- guideline-concordant intake and treatment logic;
- transparent evidence retrieval;
- external validation;
- clinician comparison;
- human+AI workflow evaluation;
- safety/contraindication audit;
- subgroup and fairness analysis;
- reproducible code and data documentation.

## Literature-Learning Skill Adaptation

The `koa-literature-learning-research-suite` skill adds a formal literature-learning layer to the KOM skill pack. It adapts useful process ideas from the public [Imbad0202/academic-research-skills](https://github.com/Imbad0202/academic-research-skills) repository, including deep research modes, systematic review planning, paper-pipeline checkpoints, reviewer simulation, and citation integrity gates.

KOM keeps only the parts that are useful for medical AI and KOA publication work, then adds domain-specific requirements:

- every actionable clinical claim must map to a structured evidence row;
- guideline claims must include source, version, and date;
- treatment claims must include contraindication and patient-match logic;
- AI claims must specify validation design, clinical utility, and reporting-guideline fit;
- negative, null, mixed, and non-selection evidence must be preserved;
- user feedback becomes durable behavior only through self-evolution governance.
