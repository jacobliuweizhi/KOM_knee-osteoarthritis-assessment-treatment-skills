#!/usr/bin/env python3
"""Inspect expected files for the local KOA single-case demonstrator."""

from __future__ import annotations

import argparse
from pathlib import Path


DEFAULT_DEMO_DIR = (
    Path("C:/")
    / "OAI研究项目"
    / "pythonProject1"
    / "KOM返修修改"
    / "单病例全流程展示"
)

EXPECTED = [
    "index.html",
    "systems/assessment_assistant.html",
    "systems/treatment_engine/index.html",
    "systems/treatment_engine/README.md",
    "systems/treatment_engine/docs/SYSTEM_DESIGN_EN.md",
    "systems/hci_experiment.html",
    "graphrag_visualization/koa_graphrag_visualization/index.html",
    "graphrag_visualization/koa_graphrag_visualization/README.md",
    "assets/figure_2a_primary_domain_evidence_map.png",
    "assets/figure_2b_all_domain_evidence_flow.png",
]


def main() -> int:
    parser = argparse.ArgumentParser(description="Check KOA case demo assets.")
    parser.add_argument("--demo-dir", default=str(DEFAULT_DEMO_DIR))
    args = parser.parse_args()

    root = Path(args.demo_dir)
    missing = []
    print(f"Demo directory: {root}")
    for rel in EXPECTED:
        path = root / rel
        status = "OK" if path.exists() else "MISSING"
        print(f"{status}: {rel}")
        if not path.exists():
            missing.append(rel)
    return 1 if missing else 0


if __name__ == "__main__":
    raise SystemExit(main())
