# Demo Workflow

This demo shows how KOM Skills should be presented to a GitHub visitor or reviewer.

## Input

A patient case or capture page includes:

- age, sex, BMI
- affected knee
- symptom duration
- pain score
- morning stiffness
- swelling, locking, instability
- walking/stairs/sit-to-stand limitations
- comorbidities and medication risks
- prior treatments and response
- patient goals
- imaging report if available

## Step 1: Intake

Use `koa-patient-intake-assessment` to produce:

- structured patient profile
- missing required fields
- red flags
- clinical KOA likelihood
- contraindication profile

## Step 2: Imaging and Risk

Use `koa-imaging-risk-progression` to produce:

- imaging appropriateness
- structural severity
- symptom-imaging concordance
- progression risk
- escalation signal

## Step 3: Treatment Agent Routing

Use `koa-treatment-agent-system` to route to:

- exercise/rehabilitation
- nutrition/weight management
- psychology/self-management
- pharmacologic/injection
- assistive support
- escalation/surgery

## Step 4: MDT Synthesis

Use `koa-integrated-care-orchestrator` to assemble:

- patient-specific treatment plan
- evidence basis
- dose or parameter readiness
- contraindications
- monitoring plan
- non-selection reasoning
- clinician review triggers

## Step 5: Evolution

Use `koa-self-evolution-governance` if the run reveals:

- a missing field in the capture page schema
- a new treatment database column
- a recurrent recommendation error
- a reviewer-requested reporting requirement

## Step 6: Reviewer-Facing Demonstration

Use `koa-case-demonstration-showcase` when the case should be shown publicly or to reviewers.

The demo should expose:

- patient material normalization;
- imaging and progression context;
- Evidence Unit GraphRAG retrieval;
- specialty-agent drafts;
- MDT challenge and correction;
- final fused prescription;
- audit output;
- human-AI interaction experiment conditions.
