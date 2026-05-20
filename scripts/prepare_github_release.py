#!/usr/bin/env python3
"""Create a lightweight GitHub release inventory for KOM Skills."""

from __future__ import annotations

import datetime as dt
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
OUT = ROOT / "docs" / "release-inventory.md"


def main() -> int:
    lines = [
        "# Release Inventory",
        "",
        f"Generated: {dt.datetime.now().isoformat(timespec='seconds')}",
        "",
        "## Included Files",
        "",
    ]
    for path in sorted(ROOT.rglob("*")):
        if path.is_file() and ".git" not in path.parts:
            rel = path.relative_to(ROOT).as_posix()
            lines.append(f"- `{rel}`")
    OUT.write_text("\n".join(lines) + "\n", encoding="utf-8")
    print(f"Wrote {OUT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

