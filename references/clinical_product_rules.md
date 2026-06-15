# KOM Clinical Product Rules

## Table of Contents

1. Bilateral source of truth
2. Profile and KL editing
3. Risk prediction expectations
4. RAG interaction expectations
5. MDT and Rx expectations
6. Safety audit expectations
7. UI quality gates

## 1. Bilateral Source of Truth

The workbench is bilateral. Every patient example and profile must carry left and right knee state separately:

- KL grade
- pain NRS
- WOMAC function
- strength/function signal
- progression or ceiling status
- imaging anchor
- treatment priority/monitoring role

Downstream modules must consume this same patient state. Do not let KOM-Risk, KOM-RAG, KOM-MDT, or KOM-Rx silently diverge from KOM-Profile.

## 2. Profile and KL Editing

KL grade is allowed to change only where the clinician is defining or correcting the patient profile/imaging anchor. The risk page can display KL and use it as input, but must not present it as a scenario slider.

When KOM-Profile changes pain, WOMAC, BMI, strength, safety fields, goals, or KL grades, downstream risk inputs, RAG queries, MDT specialty routing, safety gates, and final Rx evidence support must update.

## 3. Risk Prediction Expectations

Risk logic must call the real local endpoint, currently `/api/v9/risk/predict`, rather than duplicating a disconnected frontend formula. If endpoint behavior changes, update frontend labels, endpoint payload, manifest, and validation together.

Risk should support bilateral coupling: changing one knee's pain/WOMAC/BMI scenario can affect both knees through shared burden and contralateral load terms.

KL4 is an end-stage structural ceiling, not ordinary KL+1 progression. For severe KL4 with high pain/function burden, total knee arthroplasty event probability should not look falsely low; use explicit clinical ceiling/floor semantics and explain them in the UI.

## 4. RAG Interaction Expectations

KOM-RAG should:

- Search arbitrary terms such as OA, PRP, semaglutide, cycling, CBT, NSAID, arthroplasty, or falls.
- Return a patient/query-specific evidence neighborhood, not only a static full graph.
- Keep graph nodes clickable and tied to the same Evidence Unit detail card as the catalog.
- Let users switch specialty domains without losing the domain control when scrolling.
- Avoid browser freezes by paginating large catalog rendering and avoiding one-shot DOM insertion of all local units.

## 5. MDT and Rx Expectations

MDT agents should be usable both deterministically and, when configured, through an OpenAI-compatible API. Each specialty agent should identify itself, use current patient data, draft specialty content, and state safety boundaries.

Rx must be modular and clinician-selectable. Clicking treatment options changes the draft; confirming final KOM-Rx saves a final prescription view. Each selected item should include L1-L7 evidence support, not just category labels.

Treatment content should be concrete:

- Medication: specific drug, dose, route, frequency, duration/stop rules, contraindication gate.
- Injection: sodium hyaluronate, PRP variants, corticosteroid and research/frontier boundaries where applicable.
- Exercise: FITT-VP plus specific modality/action menu such as walking intervals, cycling, quadriceps isometrics, sit-to-stand, step-up/step-down, balance, aquatic bridge.
- Nutrition: explicit weight or protein/muscle-preservation targets and renal/GI/metabolic gates.
- Psychology: screened signal, communication guidance, CBT/self-management steps, escalation criteria.
- Orthopedics: referral-screen status, not an autonomous surgery decision; report missing pre-referral screening data.

## 6. Safety Audit Expectations

KOM-Safe separates:

- cross-specialty prescription compatibility gates
- patient-data completeness gates
- medication/injection/surgery/nutrition/psychology risk gates
- auditable negotiation events with event IDs, input gate status, re-audit, and adoption rule

Do not let prescriptions conflict silently, especially NSAIDs/renal/GI/CV/anticoagulant gates, injection repetition, exercise fall risk, surgery referral screening, and nutrition renal/metabolic risks.

## 7. UI Quality Gates

Use browser validation for UI changes. Specifically inspect:

- no text overlap in case cards or hero visual
- centered sticky Next buttons
- no distorted text baked into images
- evidence graph alignment and clickable details
- settings-first workflow after overview
- compact KOM-Profile case selection
- current patient summary not visually swallowing the left-side workflow

If screenshots show overlap, treat the task as unfinished.
