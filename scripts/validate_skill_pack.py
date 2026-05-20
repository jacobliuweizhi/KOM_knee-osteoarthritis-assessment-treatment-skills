#!/usr/bin/env python3
"""Validate the KOM Skills repository structure."""

from __future__ import annotations

import re
import sys
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
EXPECTED_SKILLS = [
    "koa-integrated-care-orchestrator",
    "koa-patient-intake-assessment",
    "koa-imaging-risk-progression",
    "koa-treatment-agent-system",
    "koa-case-demonstration-showcase",
    "koa-literature-learning-research-suite",
    "koa-self-evolution-governance",
]


def validate_frontmatter(path: Path) -> list[str]:
    errors: list[str] = []
    text = path.read_text(encoding="utf-8")
    if not text.startswith("---\n"):
        return [f"{path}: missing YAML frontmatter start"]
    try:
        _, fm, _ = text.split("---", 2)
    except ValueError:
        return [f"{path}: malformed YAML frontmatter"]
    fields = {}
    for raw in fm.strip().splitlines():
        if ":" not in raw:
            continue
        key, value = raw.split(":", 1)
        fields[key.strip()] = value.strip()
    name = fields.get("name")
    description = fields.get("description")
    if not name:
        errors.append(f"{path}: missing name")
    elif not re.fullmatch(r"[a-z0-9-]+", name):
        errors.append(f"{path}: invalid skill name {name!r}")
    if not description or len(description) < 40:
        errors.append(f"{path}: description is missing or too short")
    return errors


def main() -> int:
    errors: list[str] = []
    for skill in EXPECTED_SKILLS:
        skill_dir = ROOT / skill
        if not skill_dir.is_dir():
            errors.append(f"Missing skill directory: {skill}")
            continue
        skill_md = skill_dir / "SKILL.md"
        if not skill_md.is_file():
            errors.append(f"Missing SKILL.md: {skill}")
            continue
        errors.extend(validate_frontmatter(skill_md))
        if not (skill_dir / "references").is_dir():
            errors.append(f"Missing references directory: {skill}")
        if not (skill_dir / "agents" / "openai.yaml").is_file():
            errors.append(f"Missing agents/openai.yaml: {skill}")

    required_docs = [
        "README.md",
        "CITATION.cff",
        "LICENSE",
        "KOM_Skills_Documentation.md",
        "SECURITY_AND_PRIVACY.md",
        "docs/architecture.md",
        "docs/skill-catalog.md",
        "docs/evidence-and-literature-map.md",
        "docs/top-journal-readiness.md",
        "docs/data-assets.md",
        "docs/self-evolution.md",
        "docs/demo-workflow.md",
        "docs/case-demonstration-showcase.md",
        "docs/github-release-checklist.md",
        "docs/github-upload-settings.md",
    ]
    for doc in required_docs:
        if not (ROOT / doc).is_file():
            errors.append(f"Missing documentation file: {doc}")

    if errors:
        print("KOM skill pack validation failed:")
        for error in errors:
            print(f"- {error}")
        return 1

    print("KOM skill pack validation passed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
