"""Stage 06 — Build the province → climate zone mapping.

Sources (cited in citations.yaml):
  - FAO (2020). Afghanistan Soil Atlas, Volume 1. [fao_2020_soil_atlas]
  - FAO/IIASA. Afghanistan AEZ Atlas, Part 2. [fao_naez_atlas]
  - FAO. Afghanistan Agro-Ecological Zoning. [fao_aez_afg]

This is a DRAFT mapping. Every row has requires_expert_review=1 and must be validated
by an agronomist before thesis defense (see validation-checklist.md).

Inputs:  intermediate/provinces.csv (from stage 04)
Output:  intermediate/province_climate_zones.csv
"""

from __future__ import annotations

import csv

from common import INTERMEDIATE_DIR, normalize_dari, warn, write_csv


# Climate zones by province (default; overridable per-farm in app)
# Based on FAO AEZ broad zones:
#   - Central Mountains (highland >2000m) → cold
#   - Helmand-Arghandab Valley + Eastern Lowlands → warm
#   - Northern Plains (Turkistan) + intermediate elevations → temperate
CLIMATE_BY_PROVINCE: dict[str, dict] = {
    # Cold — Central Mountains AEZ, high elevation
    "بامیان":    {"climate": "cold",      "naez": "Central Mountains",     "elev": "highland", "soil_atlas": "high mountain"},
    "دایکندی":   {"climate": "cold",      "naez": "Central Mountains",     "elev": "highland", "soil_atlas": "high mountain"},
    "غور":       {"climate": "cold",      "naez": "Central Mountains",     "elev": "highland", "soil_atlas": "high mountain"},
    "پنجشیر":    {"climate": "cold",      "naez": "Central Mountains",     "elev": "highland", "soil_atlas": "high mountain"},
    "بدخشان":    {"climate": "cold",      "naez": "Hindu Kush Highlands",  "elev": "highland", "soil_atlas": "mountain valleys"},
    "نورستان":   {"climate": "cold",      "naez": "Eastern Highlands",     "elev": "highland", "soil_atlas": "mountain"},

    # Warm — Helmand Valley + South + East lowlands
    "هلمند":     {"climate": "warm",      "naez": "Helmand Valley",        "elev": "lowland",  "soil_atlas": "alluvial"},
    "کندهار":    {"climate": "warm",      "naez": "Helmand-Arghandab",     "elev": "lowland",  "soil_atlas": "alluvial"},
    "نیمروز":    {"climate": "warm",      "naez": "Sistan Basin",          "elev": "lowland",  "soil_atlas": "desert"},
    "فراه":      {"climate": "warm",      "naez": "Western Lowlands",      "elev": "lowland",  "soil_atlas": "desert"},
    "ننگرهار":   {"climate": "warm",      "naez": "Eastern Lowlands",      "elev": "lowland",  "soil_atlas": "alluvial"},
    "لغمان":     {"climate": "warm",      "naez": "Eastern Lowlands",      "elev": "lowland",  "soil_atlas": "alluvial"},
    "کنر ها":    {"climate": "warm",      "naez": "Eastern Lowlands",      "elev": "midland",  "soil_atlas": "mountain valleys"},
    "خوست":      {"climate": "warm",      "naez": "Southeastern Lowlands", "elev": "midland",  "soil_atlas": "alluvial"},

    # Temperate — Northern Plains + Central + intermediate elevations
    "بلخ":       {"climate": "temperate", "naez": "Turkistan Plains",      "elev": "midland",  "soil_atlas": "loess plains"},
    "کندز":      {"climate": "temperate", "naez": "Turkistan Plains",      "elev": "midland",  "soil_atlas": "alluvial"},
    "تخار":      {"climate": "temperate", "naez": "Turkistan Plains",      "elev": "midland",  "soil_atlas": "alluvial"},
    "فاریاب":    {"climate": "temperate", "naez": "Turkistan Plains",      "elev": "midland",  "soil_atlas": "loess plains"},
    "جوزجان":    {"climate": "temperate", "naez": "Turkistan Plains",      "elev": "midland",  "soil_atlas": "loess plains"},
    "سرپل":      {"climate": "temperate", "naez": "Turkistan Plains",      "elev": "midland",  "soil_atlas": "loess plains"},
    "سمنگان":    {"climate": "temperate", "naez": "Turkistan Plains",      "elev": "midland",  "soil_atlas": "loess plains"},
    "بغلان":     {"climate": "temperate", "naez": "Hindu Kush Foothills",  "elev": "midland",  "soil_atlas": "alluvial"},
    "هرات":      {"climate": "temperate", "naez": "Western Plateau",       "elev": "midland",  "soil_atlas": "loess plains"},
    "بادغیس":    {"climate": "temperate", "naez": "Western Plateau",       "elev": "midland",  "soil_atlas": "loess plains"},
    "کابل":      {"climate": "temperate", "naez": "Central Plateau",       "elev": "midland",  "soil_atlas": "mountain valleys"},
    "پروان":     {"climate": "temperate", "naez": "Central Plateau",       "elev": "midland",  "soil_atlas": "mountain valleys"},
    "کاپیسا":    {"climate": "temperate", "naez": "Central Plateau",       "elev": "midland",  "soil_atlas": "mountain valleys"},
    "لوگر":      {"climate": "temperate", "naez": "Central Plateau",       "elev": "midland",  "soil_atlas": "mountain valleys"},
    "میدان وردک":{"climate": "temperate", "naez": "Central Plateau",       "elev": "midland",  "soil_atlas": "mountain valleys"},
    "غزنی":      {"climate": "temperate", "naez": "Central Plateau",       "elev": "midland",  "soil_atlas": "mountain valleys"},
    "پکتیا":     {"climate": "temperate", "naez": "Southeastern Plateau",  "elev": "midland",  "soil_atlas": "mountain valleys"},
    "پکتیکا":    {"climate": "temperate", "naez": "Southeastern Plateau",  "elev": "midland",  "soil_atlas": "mountain valleys"},
    "زابل":      {"climate": "temperate", "naez": "Southern Plateau",      "elev": "midland",  "soil_atlas": "loess plains"},
    "ارزگان":    {"climate": "temperate", "naez": "Southern Plateau",      "elev": "midland",  "soil_atlas": "mountain valleys"},
}


# Pashto and English province names (drafts; need expert sign-off)
PROVINCE_TRANSLATIONS: dict[str, dict] = {
    "بامیان":    {"pashto": "بامیان",       "english": "Bamyan"},
    "دایکندی":   {"pashto": "دایکندي",      "english": "Daikundi"},
    "غور":       {"pashto": "غور",          "english": "Ghor"},
    "پنجشیر":    {"pashto": "پنجشیر",       "english": "Panjshir"},
    "بدخشان":    {"pashto": "بدخشان",       "english": "Badakhshan"},
    "نورستان":   {"pashto": "نورستان",      "english": "Nuristan"},
    "هلمند":     {"pashto": "هلمند",        "english": "Helmand"},
    "کندهار":    {"pashto": "کندهار",       "english": "Kandahar"},
    "نیمروز":    {"pashto": "نیمروز",       "english": "Nimroz"},
    "فراه":      {"pashto": "فراه",         "english": "Farah"},
    "ننگرهار":   {"pashto": "ننګرهار",      "english": "Nangarhar"},
    "لغمان":     {"pashto": "لغمان",        "english": "Laghman"},
    "کنر ها":    {"pashto": "کنړ",          "english": "Kunar"},
    "خوست":      {"pashto": "خوست",         "english": "Khost"},
    "بلخ":       {"pashto": "بلخ",          "english": "Balkh"},
    "کندز":      {"pashto": "کندز",         "english": "Kunduz"},
    "تخار":      {"pashto": "تخار",         "english": "Takhar"},
    "فاریاب":    {"pashto": "فاریاب",       "english": "Faryab"},
    "جوزجان":    {"pashto": "جوزجان",       "english": "Jowzjan"},
    "سرپل":      {"pashto": "سرپل",         "english": "Sar-e Pol"},
    "سمنگان":    {"pashto": "سمنګان",       "english": "Samangan"},
    "بغلان":     {"pashto": "بغلان",        "english": "Baghlan"},
    "هرات":      {"pashto": "هرات",         "english": "Herat"},
    "بادغیس":    {"pashto": "بادغیس",       "english": "Badghis"},
    "کابل":      {"pashto": "کابل",         "english": "Kabul"},
    "پروان":     {"pashto": "پروان",        "english": "Parwan"},
    "کاپیسا":    {"pashto": "کاپیسا",       "english": "Kapisa"},
    "لوگر":      {"pashto": "لوګر",         "english": "Logar"},
    "میدان وردک":{"pashto": "میدان وردګ",    "english": "Maidan Wardak"},
    "غزنی":      {"pashto": "غزني",         "english": "Ghazni"},
    "پکتیا":     {"pashto": "پکتیا",        "english": "Paktia"},
    "پکتیکا":    {"pashto": "پکتیکا",       "english": "Paktika"},
    "زابل":      {"pashto": "زابل",         "english": "Zabul"},
    "ارزگان":    {"pashto": "ارزګان",       "english": "Uruzgan"},
}


def main() -> None:
    print("Stage 06: Building province climate zones...")

    provinces_csv = INTERMEDIATE_DIR / "provinces.csv"
    if not provinces_csv.exists():
        print("ERROR: provinces.csv not found. Run stage 04 first.", flush=True)
        return

    rows = []
    seen_provinces = set()
    with provinces_csv.open(encoding="utf-8") as f:
        for r in csv.DictReader(f):
            name = normalize_dari(r["name_dari"])
            seen_provinces.add(name)
            climate_info = CLIMATE_BY_PROVINCE.get(name)
            translations = PROVINCE_TRANSLATIONS.get(name, {"pashto": "", "english": ""})

            if not climate_info:
                warn(f"Province '{name}' not in CLIMATE_BY_PROVINCE — defaulting to temperate")
                climate_info = {"climate": "temperate", "naez": "UNKNOWN — needs review",
                                "elev": "unknown", "soil_atlas": "unknown"}

            rows.append({
                "province_id": int(r["id"]),
                "name_dari": name,
                "name_pashto": translations["pashto"],
                "name_english": translations["english"],
                "default_climate_zone": climate_info["climate"],
                "fao_naez_zone": climate_info["naez"],
                "soil_atlas_zone": climate_info["soil_atlas"],
                "elevation_band": climate_info["elev"],
                "citation_key": "fao_naez_atlas;fao_2020_soil_atlas",
                "requires_expert_review": 1,
            })

    # Warn about provinces in our table that didn't appear in source data
    for p in CLIMATE_BY_PROVINCE:
        if p not in seen_provinces:
            warn(f"Climate zone defined for '{p}' but province not present in data")

    write_csv(rows, INTERMEDIATE_DIR / "province_climate_zones.csv")
    print(f"  ✓ Mapped {len(rows)} provinces")
    print("  ⚠  All rows flagged requires_expert_review=1 — see validation-checklist.md")
    print("Stage 06: ✓ done")


if __name__ == "__main__":
    main()
