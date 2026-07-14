"""Stage 03 — Load the National Crop Calendar.

Source file: National_crop_calendar_جنتری_کشت_به_سطح_کشور_1403.xlsx
Sheet: 'به سطح کشور'
Structure:
  Row 1: title
  Row 2: header level 1 (شماره | نام نبات | شروع زرع | ختم زرع | شروع رفع حاصل | ختم رفع حاصل)
  Row 3: header level 2 (هفته | نام ماه — repeated under each merged cell)
  Row 4..74: 71 numbered crops (some have empty timing cells — handle gracefully)

Output: intermediate/crop_calendar.csv with columns:
  source_index, crop_name_dari_raw,
  sow_start_week, sow_start_month, sow_end_week, sow_end_month,
  harvest_start_week, harvest_start_month, harvest_end_week, harvest_end_month,
  has_complete_data
"""

from __future__ import annotations

import openpyxl

from common import (
    INTERMEDIATE_DIR,
    SOURCE_CALENDAR,
    normalize_dari,
    parse_solar_hijri_month,
    require_source,
    warn,
    write_csv,
)


def main() -> None:
    print("Stage 03: Loading crop calendar...")
    require_source(SOURCE_CALENDAR)

    wb = openpyxl.load_workbook(SOURCE_CALENDAR, data_only=True)
    ws = wb.active

    rows = []
    incomplete_count = 0

    for row_idx in range(4, ws.max_row + 1):
        index_val = ws.cell(row=row_idx, column=1).value
        crop_raw = ws.cell(row=row_idx, column=2).value
        if not index_val or not crop_raw:
            continue
        if not isinstance(index_val, (int, float)):
            continue

        sow_start_week = ws.cell(row=row_idx, column=3).value
        sow_start_month = parse_solar_hijri_month(ws.cell(row=row_idx, column=4).value)
        sow_end_week = ws.cell(row=row_idx, column=5).value
        sow_end_month = parse_solar_hijri_month(ws.cell(row=row_idx, column=6).value)
        harv_start_week = ws.cell(row=row_idx, column=7).value
        harv_start_month = parse_solar_hijri_month(ws.cell(row=row_idx, column=8).value)
        harv_end_week = ws.cell(row=row_idx, column=9).value
        harv_end_month = parse_solar_hijri_month(ws.cell(row=row_idx, column=10).value)

        complete = all(v is not None for v in [
            sow_start_week, sow_start_month, sow_end_week, sow_end_month,
            harv_start_week, harv_start_month, harv_end_week, harv_end_month
        ])
        if not complete:
            incomplete_count += 1
            warn(f"Calendar row {row_idx} ({crop_raw}): incomplete timing data")

        rows.append({
            "source_index": int(index_val),
            "crop_name_dari_raw": normalize_dari(crop_raw),
            "sow_start_week": sow_start_week,
            "sow_start_month": sow_start_month,
            "sow_end_week": sow_end_week,
            "sow_end_month": sow_end_month,
            "harvest_start_week": harv_start_week,
            "harvest_start_month": harv_start_month,
            "harvest_end_week": harv_end_week,
            "harvest_end_month": harv_end_month,
            "has_complete_data": int(complete),
        })

    print(f"  Parsed {len(rows)} crops ({incomplete_count} with incomplete timing data)")
    write_csv(rows, INTERMEDIATE_DIR / "crop_calendar.csv")
    print("Stage 03: ✓ done")


if __name__ == "__main__":
    main()
