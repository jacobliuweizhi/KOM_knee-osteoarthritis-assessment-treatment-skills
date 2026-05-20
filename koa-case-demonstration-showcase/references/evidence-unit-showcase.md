# Evidence Unit Showcase

An Evidence Unit is a normalized, action-ready clinical evidence atom. It is not a raw abstract, generic citation, or unranked vector-search chunk.

## Minimum Evidence Unit Fields

- `unit_id`
- `source_title`
- `doi_or_url`
- `evidence_level_code`
- `study_design_tier`
- `population_tags`
- `intervention_domain`
- `intervention_subtype`
- `intervention_parameters`
- `comparator`
- `outcomes`
- `effect_direction`
- `follow_up`
- `applicability_boundary`
- `safety_boundary`
- `role_in_prescription`
- `traceability_status`

## Demonstration Rules

- Show how patient anchors become retrieval targets.
- Show how Evidence Units are ranked by hierarchy.
- Keep guideline anchors separate from RCTs, reviews, lower-tier evidence, and null/negative constraints.
- Show why an evidence unit applies or does not apply to the patient.
- Avoid using raw count density as treatment strength.
- Preserve non-selection reasoning.

## GraphRAG Display

The graph should expose routing logic:

- patient material -> phenotype/context tags
- phenotype tags -> Evidence Units
- Evidence Units -> treatment domains
- treatment domains -> MDT modules
- MDT modules -> final prescription payload

Use graph structure for transparency, not as an opaque authority signal.

