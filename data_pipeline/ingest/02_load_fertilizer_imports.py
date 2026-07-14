"""Stage 02 — Load chemical fertilizer imports.

Source file: Chemical_fertilizer_imports_واردات_کود_های_کیمیاوی_1403.xlsx
Sheet structure (RTL columns):
  Row 1: title (merged)
  Row 2: headers: ارزش به دالر | مقدار | واحد مقياس مقدار | جنس | شماره
  Row 3: blank separator
  Row 4..10: data rows (7 fertilizer types)
  Row 11: total row "مجموع ارزش واردات کود های کیمیاوی"

Output: intermediate/fertilizer_imports.csv with columns:
  index, fertilizer_name_dari, unit, quantity_kg, value_usd, year_solar_hijri
"""

from __future__ import annotations

import openpyxl

from common import (
    INTERMEDIATE_DIR,
    SOURCE_IMPORTS,
    normalize_dari,
    require_source,
    warn,
    write_csv,
)


YEAR_SOLAR_HIJRI = 1403


def main() -> None:
    print("Stage 02: Loading fertilizer imports...")
    require_source(SOURCE_IMPORTS)

    wb = openpyxl.load_workbook(SOURCE_IMPORTS, data_only=True)
    ws = wb.active

    rows = []
    for row_idx in range(4, ws.max_row + 1):
        # Columns (1-indexed): A=value_usd, B=quantity, C=unit, D=name, E=index
        index_val = ws.cell(row=row_idx, column=5).value
        name = ws.cell(row=row_idx, column=4).value
        if not index_val or not name:
            continue
        if not isinstance(index_val, (int, float)):
            continue

        unit = normalize_dari(ws.cell(row=row_idx, column=3).value)
        quantity = ws.cell(row=row_idx, column=2).value
        value_usd = ws.cell(row=row_idx, column=1).value

        rows.append({
            "index": int(index_val),
            "fertilizer_name_dari": normalize_dari(name),
            "unit": unit,
            "quantity_kg": quantity,
            "value_usd": value_usd,
            "year_solar_hijri": YEAR_SOLAR_HIJRI,
        })

        if quantity is None:
            warn(f"Fertilizer imports row {row_idx}: missing quantity for {name}")

    print(f"  Parsed {len(rows)} fertilizer types")
    write_csv(rows, INTERMEDIATE_DIR / "fertilizer_imports.csv")
    print("Stage 02: ✓ done")


if __name__ == "__main__":
    main()
