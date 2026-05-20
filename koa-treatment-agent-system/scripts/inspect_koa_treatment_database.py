#!/usr/bin/env python3
"""Inspect the local KOA treatment workbook schema without modifying it."""

from __future__ import annotations

import argparse
from pathlib import Path

import pandas as pd


DEFAULT_WORKBOOK = (
    Path("C:/")
    / "OAI研究项目"
    / "pythonProject1"
    / "KOM返修修改"
    / "治疗智能体组"
    / "OA_KOA_Complete_Optimized_Database_v13_nonselection_upgrade.xlsx"
)


def main() -> int:
    parser = argparse.ArgumentParser(description="Inspect KOA treatment database sheets and columns.")
    parser.add_argument("--workbook", default=str(DEFAULT_WORKBOOK))
    parser.add_argument("--sheet", default=None)
    args = parser.parse_args()

    workbook = Path(args.workbook)
    if not workbook.exists():
        raise FileNotFoundError(workbook)

    xl = pd.ExcelFile(workbook)
    sheets = [args.sheet] if args.sheet else xl.sheet_names
    for sheet in sheets:
        header = 3
        df = pd.read_excel(workbook, sheet_name=sheet, header=header).dropna(how="all")
        print(f"\n[{sheet}] rows={len(df)} cols={len(df.columns)}")
        print("columns=" + " | ".join(map(str, df.columns)))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
