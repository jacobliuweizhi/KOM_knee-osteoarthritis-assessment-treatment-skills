# Architecture

## System Pattern

KOM Skills follows a modular, evidence-routed architecture:

```mermaid
flowchart TB
  subgraph Intake["Assessment Layer"]
    P["Patient capture page"]
    S["Structured patient profile"]
    M["Missingness and red flags"]
  end

  subgraph Imaging["Imaging and Prognosis Layer"]
    X["X-ray / MRI / report"]
    R["Structural severity"]
    G["Risk and progression estimate"]
  end

  subgraph Treatment["Treatment Agent Layer"]
    E["Exercise/Rehabilitation"]
    N["Nutrition/Weight"]
    B["Psychology/Self-management"]
    D["Pharmacologic/Injection"]
    A["Assistive support"]
    U["Escalation/Surgery"]
  end

  subgraph Showcase["Reviewer Showcase Layer"]
    CP["Single-case demo page"]
    AU["Audit output"]
    HC["Human-AI interaction evaluation"]
  end

  subgraph Evidence["Evidence Layer"]
    GA["Guideline anchors"]
    DB["Optimized treatment database"]
    NS["Non-selection review queue"]
  end

  subgraph Governance["Governance Layer"]
    SE["Self-evolution"]
    V["Validation"]
    L["Evolution log"]
  end

  P --> S --> M
  S --> X
  X --> R --> G
  S --> E
  S --> N
  S --> B
  S --> D
  S --> A
  S --> U
  GA --> E
  DB --> E
  DB --> N
  DB --> B
  DB --> D
  DB --> A
  DB --> U
  NS --> E
  NS --> D
  E --> CP
  N --> CP
  B --> CP
  D --> CP
  A --> CP
  U --> CP
  CP --> AU --> HC
  SE --> V --> L
  SE --> S
  SE --> DB
  SE --> CP
```

## Module Boundaries

### Patient Intake

Responsible for extracting and normalizing patient data. It must not generate treatment plans directly.

### Imaging/Risk/Progression

Responsible for deciding when imaging is appropriate, summarizing imaging features, and estimating progression risk with uncertainty. It must not turn structural severity into automatic treatment escalation.

### Treatment Agents

Responsible for domain-specific evidence matching and recommendation payloads. Treatment agents must check patient match, contraindications, database evidence, and non-selection logic.

### Orchestrator

Responsible for sequencing modules and assembling final outputs. It does not bypass domain agents.

### Case Demonstration

Responsible for turning the workflow into an inspectable single-case reviewer package: structured intake, imaging/risk, Evidence Unit GraphRAG, specialty-agent drafts, MDT audit, final prescription, and HCI experiment. It does not add new clinical claims without evidence traceability.

### Self-Evolution

Responsible for durable updates after verification. It must not accept unsafe or unsupported changes.

## Output Contract

Each end-to-end run should produce:

- patient snapshot
- missing critical fields
- red flags and atypical features
- clinical KOA assessment
- imaging appropriateness and imaging summary
- progression risk estimate
- treatment recommendations by domain
- non-selection reasoning for important alternatives
- clinician review triggers
- source and database trace
