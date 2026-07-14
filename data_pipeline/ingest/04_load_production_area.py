"""Stage 04 — Load the Production and Area dataset.

Source file: Production_and_Areaساحه_و_تولید_سال_1403.xlsx
Sheet: 'ساحه و تولید'
Structure:
  Row 1: header level 1 — col 1=شماره, col 2=ولایات, then crop names every 3 cols starting at col 3
  Row 2: header level 2 — under each crop, 3 sub-headers:
         ساحه (هکتار) | اوسط حاصل (تن/هکتار) | تولیــــدات (تن)
  Row 3..36: 34 provinces — col 1 = number, col 2 = province name, then 73 × 3 metric values
  Row 37: مجموع کل ولایات (national totals)

Output:
  intermediate/provinces.csv — id, name_dari
  intermediate/production_area.csv — long-format: province_name_dari, crop_name_dari_raw, area_ha, yield_t_per_ha, production_t
"""

from __future__ import annotations

import openpyxl

from common import (
    INTERMEDIATE_DIR,
    SOURCE_PRODUCTION,
    normalize_dari,
    require_source,
    warn,
    write_csv,
)


NATIONAL_TOTALS_LABEL = "مجموع کل ولایات"


def main() -> None:
    print("Stage 04: Loading production and area...")
    require_source(SOURCE_PRODUCTION)

    wb = openpyxl.load_workbook(SOURCE_PRODUCTION, data_only=True)
    ws = wb.active

    # Step 1: read crop names from row 1 (every 3 columns from col 3)
    crops = []
    for c in range(3, ws.max_column + 1, 3):
        crop_name = ws.cell(row=1, column=c).value
        if crop_name:
            crops.append({"col_start": c, "name_dari": normalize_dari(crop_name)})
    print(f"  Found {len(crops)} crops in column headers")

    # Step 2: read provinces and their data (rows 3..36; row 37 is national totals)
    provinces = []
    long_rows = []

    for r in range(3, ws.max_row + 1):
        index_val = ws.cell(row=r, column=1).value
        province_raw = ws.cell(row=r, column=2).value
        if not province_raw:
            continue

        province_name = normalize_dari(province_raw)
        is_total = province_name == normalize_dari(NATIONAL_TOTALS_LABEL)

        if not is_total:
            if not isinstance(index_val, (int, float)):
                # row without index, but with province name — skip
                continue
            provinces.append({"id": int(index_val), "name_dari": province_name})

        for crop in crops:
            c = crop["col_start"]
            area = ws.cell(row=r, column=c).value
            yld = ws.cell(row=r, column=c + 1).value
            prod = ws.cell(row=r, column=c + 2).value
            # Skip empty cells (province does not grow this crop)
            if area is None and yld is None and prod is None:
                continue
            long_rows.append({
                "province_name_dari": province_name,
                "is_national_total": int(is_total),
                "crop_name_dari_raw": crop["name_dari"],
                "area_ha": area,
                "yield_t_per_ha": yld,
                "production_t": prod,
            })

            # Light validation: production should ~= area * yield
            if (area and yld and prod and isinstance(area, (int, float))
                    and isinstance(yld, (int, float)) and isinstance(prod, (int, float))):
                expected = area * yld
                if expected > 0 and abs(prod - expected) / expected > 0.10:
                    warn(
                        f"Production mismatch ({province_name} / {crop['name_dari']}): "
                        f"area={area}, yield={yld}, expected≈{expected:.1f}, actual={prod}"
                    )

    print(f"  Parsed {len(provinces)} provinces, {len(long_rows)} province×crop entries")
    write_csv(provinces, INTERMEDIATE_DIR / "provinces.csv")
    write_csv(long_rows, INTERMEDIATE_DIR / "production_area.csv")
    print("Stage 04: ✓ done")


if __name__ == "__main__":
    main()
