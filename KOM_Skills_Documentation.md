# KOM Skills Documentation

## 中文概要

KOM Skills 是一个面向膝骨关节炎（knee osteoarthritis, KOA）的专科化多智能体技能系统。它的目标不是做一个泛泛而谈的医疗问答机器人，而是把 KOA 患者信息抓取、临床评估、影像分析、风险预测、治疗证据路由、MDT 式推理、输出 schema、人工复核触发和 self-evolution 机制全部拆成可审计、可复用、可持续更新的技能模块。

这个系统的核心特点是：

- 从患者信息页开始，而不是从模型回答开始。
- 从症状、功能、体征、合并症、用药风险、患者目标进入评估。
- 把影像作为结构化证据和风险预测输入，而不是把影像当作唯一诊断依据。
- 将治疗拆成多个专科智能体：运动康复、药物/注射、营养体重、心理行为自管理、辅助支持、升级/手术。
- 所有治疗建议必须经过证据数据库和指南锚点，而不是依靠语言模型即时发挥。
- 引入 Evidence Unit GraphRAG：把证据变成可路由、可审计、可匹配患者画像的行动单元。
- 引入 MDT 审计和再生成：如果专科初稿遗漏、冲突或越过证据边界，需要回写重做。
- 引入病例展示页能力：把单个患者从 intake 到最终处方和 HCI 实验完整展示给 reviewer。
- 引入 non-selection logic：不仅说明为什么选 A，也说明为什么暂不选 B，并避免把弱证据说成“无效”。
- 引入 self-evolution：新数据库、新指南、审稿意见、用户反馈必须经过验证和安全审查后，才会写回 skill。

## English Summary

KOM Skills is a specialist multi-agent skill layer for full-cycle knee osteoarthritis management research. It is designed to transform fragmented patient data, imaging findings, progression signals, and treatment evidence into a structured, auditable decision-support workflow.

The system is intentionally modular:

1. **Patient intake and assessment** converts patient-facing or clinician-facing information into a structured KOA profile.
2. **Imaging/risk/progression** determines imaging appropriateness, summarizes structural severity, and estimates future risk with explicit uncertainty.
3. **Treatment agents** route the patient profile to evidence-backed treatment domains.
4. **Case demonstration showcase** exposes Evidence Unit GraphRAG, MDT challenge, final prescription, audit output, and human-AI evaluation in a reviewer-facing format.
5. **MDT synthesis** assembles recommendations, risks, contraindications, and non-selection reasoning.
6. **Self-evolution governance** controls how new evidence, databases, and feedback become durable skill updates.

## Design Philosophy

KOM Skills is built around five publication-grade principles:

1. **Clinical realism**: The workflow starts from actual assessment needs: symptoms, function, examination, comorbidity, prior treatment, patient preference, and safety.
2. **Evidence hierarchy**: Recommendations are anchored in guidelines and a structured treatment evidence database.
3. **Human-AI collaboration**: The system supports clinicians and researchers; it does not replace clinical judgment.
4. **Transparent uncertainty**: Missing data, weak evidence, indirect evidence, and mismatch between patient and study population are surfaced.
5. **Continuous governance**: Updates are controlled, logged, validated, and safety-checked.

## What Makes It Different

Many medical AI systems stop at one layer: image classification, diagnosis text generation, or a generic recommendation. KOM Skills is different because it packages the whole KOA management pathway:

- **Evaluation first**: It asks what information must be collected and what is missing.
- **Imaging-aware but not imaging-dependent**: It respects guideline logic that typical OA can often be diagnosed clinically.
- **Treatment is evidence-routed**: Recommendations are matched against domain-specific evidence fields.
- **Negative evidence is handled carefully**: The system distinguishes “not prioritized,” “insufficient evidence,” “not matched,” and “not recommended.”
- **GitHub-readable by design**: The skills, schemas, and governance rules are visible rather than hidden in prompts.

## Skill Pack

| Module | Primary question | Main output |
|---|---|---|
| `koa-integrated-care-orchestrator` | How should the whole KOA workflow run? | Full assessment-to-treatment orchestration |
| `koa-patient-intake-assessment` | What must be extracted from the patient page? | Structured patient profile and missingness report |
| `koa-imaging-risk-progression` | What does imaging add, and what is future risk? | Imaging severity, concordance, progression risk |
| `koa-treatment-agent-system` | Which treatment domains fit this patient? | Evidence-backed treatment payload |
| `koa-case-demonstration-showcase` | How can one case prove the system is inspectable? | Reviewer-facing case page, audit logic, HCI design |
| `koa-literature-learning-research-suite` | How should KOA literature learning become publishable evidence? | Evidence matrix, citation audit, manuscript pipeline, reviewer simulation |
| `koa-self-evolution-governance` | How does the system safely improve? | Change-control and evolution log |

## Expected Impact

The intended research value is to support:

- reproducible KOA patient assessment;
- patient-specific treatment recommendation research;
- multi-agent medical AI evaluation;
- human-vs-AI or human+AI comparison experiments;
- evidence-backed treatment selection and non-selection reasoning;
- KOA literature learning, systematic review planning, and claim-citation audit;
- top-journal manuscript development around specialty clinical AI systems.

## Top-Journal Direction

For a Nature Medicine, Lancet Digital Health, BMJ, JAMA, or NEJM AI style story, KOM Skills should be evaluated not only as a model system but as a clinical workflow intervention. The strongest future evidence package would include:

- representative patient cases or real-world cohorts;
- external validation;
- clinician comparison and human+AI collaboration experiments;
- safety and contraindication audit;
- fairness and subgroup analysis;
- reproducibility package;
- clear reporting against medical AI guidelines;
- prospective or pragmatic evaluation where feasible.

## Boundary

KOM Skills is a research and decision-support framework. It is not a medical device, is not validated for autonomous clinical deployment, and should not be used to make unsupervised patient-care decisions.
