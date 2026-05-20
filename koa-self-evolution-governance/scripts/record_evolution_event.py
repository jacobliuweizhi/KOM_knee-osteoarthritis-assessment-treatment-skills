#!/usr/bin/env python3
"""Append a controlled self-evolution event."""

from __future__ import annotations

import argparse
import datetime as dt
from pathlib import Path


def default_log() -> Path:
    return Path(__file__).resolve().parents[1] / "references" / "evolution-log.md"


def main() -> int:
    parser = argparse.ArgumentParser(description="Record KOA skill-pack evolution event.")
    parser.add_argument("--summary", required=True)
    parser.add_argument("--decision", required=True, choices=["accepted", "partially_accepted", "pending_verification", "rejected"])
    parser.add_argument("--source", default="user")
    parser.add_argument("--files-changed", default="")
    parser.add_argument("--log", default=str(default_log()))
    args = parser.parse_args()

    now = dt.datetime.now().isoformat(timespec="seconds")
    path = Path(args.log)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open("a", encoding="utf-8") as handle:
        handle.write(
            f"\n## {now}\n\n"
            f"- Decision: {args.decision}\n"
            f"- Source: {args.source}\n"
            f"- Summary: {args.summary}\n"
            f"- Files changed: {args.files_changed or 'none'}\n"
        )
    print(f"Recorded evolution event in {path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
