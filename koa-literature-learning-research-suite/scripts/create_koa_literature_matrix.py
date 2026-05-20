#!/usr/bin/env python3
"""Create a blank KOA literature matrix CSV template."""

from __future__ import annotations

import argparse
import csv
from pathlib import Path


FIELDS = [
    "source_id",
    "citation_short",
    "title",
    "doi",
    "pmid",
    "url",
    "source_type",
    "peer_review_status",
    "publication_year",
    "country_or_cohort",
    "koa_domain",
    "population",
    "inclusion_key",
    "exclusion_key",
    "intervention_or_exposure",
    "comparator",
    "outcomes",
    "follow_up",
    "effect_summary",
    "risk_of_bias_tool",
    "risk_of_bias_judgment",
    "evidence_directness",
    "guideline_alignment",
    "patient_match_tags",
    "contraindication_notes",
    "negative_or_null_findings",
    "kom_agent_route",
    "claim_support_level",
    "verification_status",
    "notes",
]


def write_template(output: Path) -> None:
    output.parent.mkdir(parents=True, exist_ok=True)
    with output.open("w", newline="", encoding="utf-8-sig") as handle:
        writer = csv.DictWriter(handle, fieldnames=FIELDS)
        writer.writeheader()


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--output",
        default="koa_literature_matrix_template.csv",
        help="CSV path to create.",
    )
    parser.add_argument(
        "--dry-run",
        action="store_true",
        help="Print the header fields without writing a file.",
    )
    args = parser.parse_args()

    if args.dry_run:
        print(",".join(FIELDS))
        return 0

    output = Path(args.output).resolve()
    write_template(output)
    print(f"Created {output}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
