"""Stage 01 — Load the Agronomic Table.

Source file: Agronomic_Table_جدول_اگرانومیکی2.xlsx
Sheet structure:
  Row 1: title (merged)
  Row 2: header level 1 (شماره | نبات | ساحه/جریب | تاریخ بذر | مقدار تخم ریز | مقدار کود | ملاحضات)
  Row 3: header level 2 (sub-headers under merged cells: سرد سیر / گرم سیر, قطار / پاشان, یوریا / DAP / عضوی)
  Row 4+: data, one row per crop (18 crops total)

Output: intermediate/agronomic.csv with columns:
  source_row, crop_name_dari_raw, area_unit, sow_date_cold_raw, sow_date_warm_raw,
  seed_drill_kg, seed_broadcast_kg, urea_kg_per_jerib, dap_kg_per_jerib,
  organic_tons_per_jerib, remarks
"""

from __future__ import annotations

import openpyxl

from common import (
    INTERMEDIATE_DIR,
    SOURCE_AGRONOMIC,
    normalize_dari,
    require_source,
    reset_warnings,
    warn,
    write_csv,
)


def main() -> None:
    print("Stage 01: Loading agronomic table...")
    reset_warnings()
    require_source(SOURCE_AGRONOMIC)

    wb = openpyxl.load_workbook(SOURCE_AGRONOMIC, data_only=True)
    ws = wb.active

    rows = []
    for row_idx in range(4, ws.max_row + 1):
        crop_raw = ws.cell(row=row_idx, column=2).value
        if not crop_raw:
            continue  # skip blank rows

        crop_name = normalize_dari(crop_raw)

        rows.append({
            "source_row": row_idx,
            "crop_name_dari_raw": crop_name,
            "area_unit": normalize_dari(ws.cell(row=row_idx, column=3).value) or "یک جریب",
            "sow_date_cold_raw": normalize_dari(ws.cell(row=row_idx, column=4).value),
            "sow_date_warm_raw": normalize_dari(ws.cell(row=row_idx, column=5).value),
            "seed_drill_kg_raw": str(ws.cell(row=row_idx, column=6).value or ""),
            "seed_broadcast_kg_raw": str(ws.cell(row=row_idx, column=7).value or ""),
            "urea_kg_per_jerib": ws.cell(row=row_idx, column=8).value,
            "dap_kg_per_jerib": ws.cell(row=row_idx, column=9).value,
            "organic_tons_per_jerib": ws.cell(row=row_idx, column=10).value,
            "remarks": normalize_dari(ws.cell(row=row_idx, column=11).value),
        })

        # Validation
        if rows[-1]["urea_kg_per_jerib"] is None and rows[-1]["dap_kg_per_jerib"] is None:
            warn(f"Agronomic row {row_idx} ({crop_name}): no fertilizer values")

    print(f"  Parsed {len(rows)} crop entries")
    write_csv(rows, INTERMEDIATE_DIR / "agronomic.csv")
    print("Stage 01: ✓ done")


if __name__ == "__main__":
    main()
