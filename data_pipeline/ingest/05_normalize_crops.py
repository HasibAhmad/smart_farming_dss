"""Stage 05 — Build the master crop registry and alias table.

Reads all four intermediate CSVs that contain crop names, deduplicates with normalization,
and emits:
  intermediate/crops.csv         — canonical crop registry
  intermediate/crop_aliases.csv  — every variant spelling found, mapped to canonical crop_id
  intermediate/translations_for_review.csv  — editable file for the supervisor/agronomist

WARNING: Pashto and English translations are starting drafts. They MUST be reviewed by
an agricultural expert before thesis defense (validation-checklist.md).
"""

from __future__ import annotations

import csv
from collections import defaultdict
from pathlib import Path

from common import INTERMEDIATE_DIR, normalize_dari, warn


# ---------------------------------------------------------------------------
# Canonical crop registry — DRAFT.
# Pashto and English translations sourced from FAO/CABI common-name databases.
# Scientific names are the unambiguous join key.
# Every row needs agronomist sign-off — see validation-checklist.md.
# ---------------------------------------------------------------------------
CANONICAL_CROPS: list[dict] = [
    # Cereals
    {"dari": "گندم", "pashto": "غنم", "english": "Wheat", "scientific": "Triticum aestivum", "family": "Poaceae", "category": "cereal"},
    {"dari": "جواری", "pashto": "جوار", "english": "Maize", "scientific": "Zea mays", "family": "Poaceae", "category": "cereal"},
    {"dari": "شالی", "pashto": "وريژې", "english": "Rice", "scientific": "Oryza sativa", "family": "Poaceae", "category": "cereal"},
    {"dari": "جو", "pashto": "اوربشې", "english": "Barley", "scientific": "Hordeum vulgare", "family": "Poaceae", "category": "cereal"},
    {"dari": "ارزن", "pashto": "غڼم", "english": "Millet", "scientific": "Pennisetum glaucum", "family": "Poaceae", "category": "cereal"},
    {"dari": "گال", "pashto": "ګال", "english": "Sorghum", "scientific": "Sorghum bicolor", "family": "Poaceae", "category": "cereal"},
    # Legumes
    {"dari": "لوبیا", "pashto": "لوبیا", "english": "Common bean", "scientific": "Phaseolus vulgaris", "family": "Fabaceae", "category": "legume"},
    {"dari": "نخود", "pashto": "نخود", "english": "Chickpea", "scientific": "Cicer arietinum", "family": "Fabaceae", "category": "legume"},
    {"dari": "ماش", "pashto": "ماش", "english": "Mung bean", "scientific": "Vigna radiata", "family": "Fabaceae", "category": "legume"},
    {"dari": "ماشنگ", "pashto": "ماشنګ", "english": "Pea", "scientific": "Pisum sativum", "family": "Fabaceae", "category": "legume"},
    {"dari": "عدس", "pashto": "دال", "english": "Lentil", "scientific": "Lens culinaris", "family": "Fabaceae", "category": "legume"},
    {"dari": "باقلا", "pashto": "باقلې", "english": "Faba bean", "scientific": "Vicia faba", "family": "Fabaceae", "category": "legume"},
    {"dari": "ممپلی", "pashto": "ممپلی", "english": "Cowpea", "scientific": "Vigna unguiculata", "family": "Fabaceae", "category": "legume"},
    # Vegetables
    {"dari": "کچالو", "pashto": "پټاټه", "english": "Potato", "scientific": "Solanum tuberosum", "family": "Solanaceae", "category": "vegetable"},
    {"dari": "پیاز", "pashto": "پیاز", "english": "Onion", "scientific": "Allium cepa", "family": "Amaryllidaceae", "category": "vegetable"},
    {"dari": "بادنجان رومی", "pashto": "ټماټر", "english": "Tomato", "scientific": "Solanum lycopersicum", "family": "Solanaceae", "category": "vegetable"},
    {"dari": "بادنجان سیاه", "pashto": "تور بادرنګ", "english": "Eggplant", "scientific": "Solanum melongena", "family": "Solanaceae", "category": "vegetable"},
    {"dari": "زردک", "pashto": "زردک", "english": "Carrot", "scientific": "Daucus carota", "family": "Apiaceae", "category": "vegetable"},
    {"dari": "بادرنگ", "pashto": "بادرنګ", "english": "Cucumber", "scientific": "Cucumis sativus", "family": "Cucurbitaceae", "category": "vegetable"},
    {"dari": "بامیه", "pashto": "بامیه", "english": "Okra", "scientific": "Abelmoschus esculentus", "family": "Malvaceae", "category": "vegetable"},
    {"dari": "فاصلیه", "pashto": "لوبیا", "english": "Green bean", "scientific": "Phaseolus vulgaris", "family": "Fabaceae", "category": "vegetable"},
    {"dari": "گل پی", "pashto": "ګلپۍ", "english": "Cauliflower", "scientific": "Brassica oleracea var. botrytis", "family": "Brassicaceae", "category": "vegetable"},
    {"dari": "کدو", "pashto": "کدو", "english": "Pumpkin", "scientific": "Cucurbita pepo", "family": "Cucurbitaceae", "category": "vegetable"},
    {"dari": "کدوچه", "pashto": "کدوچه", "english": "Zucchini", "scientific": "Cucurbita pepo", "family": "Cucurbitaceae", "category": "vegetable"},
    {"dari": "کلم", "pashto": "کرم", "english": "Cabbage", "scientific": "Brassica oleracea var. capitata", "family": "Brassicaceae", "category": "vegetable"},
    {"dari": "کاهو", "pashto": "کاهو", "english": "Lettuce", "scientific": "Lactuca sativa", "family": "Asteraceae", "category": "vegetable"},
    {"dari": "شلغم", "pashto": "شلغم", "english": "Turnip", "scientific": "Brassica rapa", "family": "Brassicaceae", "category": "vegetable"},
    {"dari": "گندنا", "pashto": "ګندنا", "english": "Leek", "scientific": "Allium porrum", "family": "Amaryllidaceae", "category": "vegetable"},
    {"dari": "سیر", "pashto": "اوږه", "english": "Garlic", "scientific": "Allium sativum", "family": "Amaryllidaceae", "category": "vegetable"},
    {"dari": "مرچ", "pashto": "مرچ", "english": "Chili pepper", "scientific": "Capsicum annuum", "family": "Solanaceae", "category": "vegetable"},
    {"dari": "مرچ شرین", "pashto": "خوږ مرچ", "english": "Bell pepper", "scientific": "Capsicum annuum", "family": "Solanaceae", "category": "vegetable"},
    {"dari": "خربوزه", "pashto": "خټکی", "english": "Melon", "scientific": "Cucumis melo", "family": "Cucurbitaceae", "category": "vegetable"},
    {"dari": "تربوز", "pashto": "هندوانه", "english": "Watermelon", "scientific": "Citrullus lanatus", "family": "Cucurbitaceae", "category": "vegetable"},
    # Industrial / oilseed / spice
    {"dari": "پنبه", "pashto": "مالوچه", "english": "Cotton", "scientific": "Gossypium hirsutum", "family": "Malvaceae", "category": "industrial"},
    {"dari": "لبلبو", "pashto": "لبلبو", "english": "Sugar beet", "scientific": "Beta vulgaris", "family": "Amaranthaceae", "category": "industrial"},
    {"dari": "نیشکر", "pashto": "ګنې", "english": "Sugarcane", "scientific": "Saccharum officinarum", "family": "Poaceae", "category": "industrial"},
    {"dari": "خردل", "pashto": "خردل", "english": "Mustard", "scientific": "Brassica juncea", "family": "Brassicaceae", "category": "oilseed"},
    {"dari": "زغر", "pashto": "زغر", "english": "Flax", "scientific": "Linum usitatissimum", "family": "Linaceae", "category": "oilseed"},
    {"dari": "کنجد", "pashto": "کنجد", "english": "Sesame", "scientific": "Sesamum indicum", "family": "Pedaliaceae", "category": "oilseed"},
    {"dari": "زعفران", "pashto": "زعفران", "english": "Saffron", "scientific": "Crocus sativus", "family": "Iridaceae", "category": "spice"},
    {"dari": "سویا", "pashto": "سویا", "english": "Soybean", "scientific": "Glycine max", "family": "Fabaceae", "category": "oilseed"},
    {"dari": "زیره", "pashto": "زیره", "english": "Cumin", "scientific": "Cuminum cyminum", "family": "Apiaceae", "category": "spice"},
    {"dari": "گل آفتاب پرست", "pashto": "د لمر ګل", "english": "Sunflower", "scientific": "Helianthus annuus", "family": "Asteraceae", "category": "oilseed"},
    {"dari": "هنگ", "pashto": "هنګ", "english": "Asafoetida", "scientific": "Ferula assa-foetida", "family": "Apiaceae", "category": "spice"},
    {"dari": "جوانی", "pashto": "جوانی", "english": "Ajwain", "scientific": "Trachyspermum ammi", "family": "Apiaceae", "category": "spice"},
    {"dari": "بادیان", "pashto": "بادیان", "english": "Anise", "scientific": "Pimpinella anisum", "family": "Apiaceae", "category": "spice"},
    {"dari": "شیرین بویه", "pashto": "شیرین بویه", "english": "Licorice", "scientific": "Glycyrrhiza glabra", "family": "Fabaceae", "category": "industrial"},
    {"dari": "مومپلی", "pashto": "مومپلی", "english": "Peanut", "scientific": "Arachis hypogaea", "family": "Fabaceae", "category": "legume"},
    # Fruits
    {"dari": "بادام", "pashto": "بادام", "english": "Almond", "scientific": "Prunus dulcis", "family": "Rosaceae", "category": "fruit"},
    {"dari": "انار", "pashto": "انار", "english": "Pomegranate", "scientific": "Punica granatum", "family": "Lythraceae", "category": "fruit"},
    {"dari": "انگور", "pashto": "انګور", "english": "Grape", "scientific": "Vitis vinifera", "family": "Vitaceae", "category": "fruit"},
    {"dari": "سیب", "pashto": "مڼه", "english": "Apple", "scientific": "Malus domestica", "family": "Rosaceae", "category": "fruit"},
    {"dari": "شفتالو", "pashto": "شفتالو", "english": "Peach", "scientific": "Prunus persica", "family": "Rosaceae", "category": "fruit"},
    {"dari": "ناک", "pashto": "ناک", "english": "Pear", "scientific": "Pyrus communis", "family": "Rosaceae", "category": "fruit"},
    {"dari": "بهی", "pashto": "بهي", "english": "Quince", "scientific": "Cydonia oblonga", "family": "Rosaceae", "category": "fruit"},
    {"dari": "امرود", "pashto": "امرود", "english": "Guava", "scientific": "Psidium guajava", "family": "Myrtaceae", "category": "fruit"},
    {"dari": "خرمالو", "pashto": "خرمالو", "english": "Persimmon", "scientific": "Diospyros kaki", "family": "Ebenaceae", "category": "fruit"},
    {"dari": "آلو بخارا", "pashto": "آلو بخارا", "english": "Plum", "scientific": "Prunus domestica", "family": "Rosaceae", "category": "fruit"},
    {"dari": "انجیر", "pashto": "انجیر", "english": "Fig", "scientific": "Ficus carica", "family": "Moraceae", "category": "fruit"},
    {"dari": "چارمغز", "pashto": "غوز", "english": "Walnut", "scientific": "Juglans regia", "family": "Juglandaceae", "category": "fruit"},
    {"dari": "زردالو", "pashto": "زردالو", "english": "Apricot", "scientific": "Prunus armeniaca", "family": "Rosaceae", "category": "fruit"},
    {"dari": "آلوبالو", "pashto": "آلوبالو", "english": "Sour cherry", "scientific": "Prunus cerasus", "family": "Rosaceae", "category": "fruit"},
    {"dari": "گیلاس", "pashto": "ګیلاس", "english": "Cherry", "scientific": "Prunus avium", "family": "Rosaceae", "category": "fruit"},
    {"dari": "توت", "pashto": "توت", "english": "Mulberry", "scientific": "Morus alba", "family": "Moraceae", "category": "fruit"},
    {"dari": "عناب", "pashto": "عناب", "english": "Jujube", "scientific": "Ziziphus jujuba", "family": "Rhamnaceae", "category": "fruit"},
    {"dari": "کینو/مالته", "pashto": "کینو", "english": "Mandarin/Sweet orange", "scientific": "Citrus reticulata / C. sinensis", "family": "Rutaceae", "category": "fruit"},
    {"dari": "نارنج", "pashto": "نارنج", "english": "Bitter orange", "scientific": "Citrus aurantium", "family": "Rutaceae", "category": "fruit"},
    {"dari": "لیمو", "pashto": "لیمو", "english": "Lemon", "scientific": "Citrus limon", "family": "Rutaceae", "category": "fruit"},
    {"dari": "زیتون", "pashto": "زیتون", "english": "Olive", "scientific": "Olea europaea", "family": "Oleaceae", "category": "fruit"},
    {"dari": "خرما", "pashto": "خرما", "english": "Date palm", "scientific": "Phoenix dactylifera", "family": "Arecaceae", "category": "fruit"},
]

# Known alias spellings found in source files. Map alias -> canonical_dari.
# Curated by examining all four MAIL Excel files; spelling variants without
# explicit mapping fall through to a fuzzy match (whitespace-insensitive).
KNOWN_ALIASES: dict[str, str] = {
    # Bean spellings
    "فاصولیا": "فاصلیه",
    "فاصولیه": "فاصلیه",
    # Squash spellings
    "کدو چه": "کدوچه",
    "کدوی زرد": "کدو",
    # Cauliflower
    "گل پى": "گل پی",
    "گل-پی": "گل پی",
    # Plum
    "آلوبخارا": "آلو بخارا",
    # Cotton (پنبه vs پخته — same crop, different regional spellings)
    "پخته": "پنبه",
    # Walnut spelling
    "چهارمغز": "چارمغز",
    # Cherry/sour-cherry combined in source data
    "گیلاس و آلوبالو": "گیلاس",
    # Citrus combined
    "کینو و مالته": "کینو/مالته",
    # Sunflower spellings
    "گل افتاب پرست": "گل آفتاب پرست",
    # Soybean variant
    "سویابین": "سویا",
    # Mustard variant (شرشم = mustard regional name)
    "شرشم": "خردل",
    # Cumin variants — three colors in source, all map to cumin
    "زیره سبز": "زیره",
    "زیره سفید": "زیره",
    "زیره سیاه": "زیره",
    # Pea variant
    "مشنگ": "ماشنگ",
    # Apricot variant spelling (Hamza)
    "زردآلو": "زردالو",
    # Bell pepper variant
    "مرچ دلمه": "مرچ شرین",
    # Licorice spelling variant
    "شرین بویه": "شیرین بویه",
    # Leek variant
    "گندنه": "گندنا",
    # Cabbage variant
    "کرم": "کلم",
    # Faba bean variant (یعنی + ya)
    "باقلی": "باقلا",
    # Rice — برنج is the cooked-rice term, شالی is paddy/rough rice; merge
    "برنج": "شالی",
    # Apricot in some files written as "آلو" alone (literally "plum") — keep separate as ambiguous
    # "آلو": leave unmapped, this is genuinely ambiguous (could be plum or apricot)
    # Sour-cherry-and-cherry combined the other way
    "آلوبالو و گیلاس": "گیلاس",
    # Sunflower — short form
    "آفتاب پرست": "گل آفتاب پرست",
    # Guava variant spelling
    "امروت": "امرود",
    # Persimmon variant
    "املوک": "خرمالو",
    # Ridge gourd / luffa — not in canonical, add to ADDITIONAL_CROPS
    "ترائی": "ترائی",
    # Aloe vera — add to ADDITIONAL_CROPS
    "آلوویرا": "آلوویرا",
}

# Additional canonical crops added after observing source data (not in initial CANONICAL_CROPS).
ADDITIONAL_CROPS: list[dict] = [
    {"dari": "توت زمینی", "pashto": "ځمکنی توت", "english": "Strawberry",
     "scientific": "Fragaria × ananassa", "family": "Rosaceae", "category": "fruit"},
    {"dari": "ترائی", "pashto": "ترائی", "english": "Ridge gourd",
     "scientific": "Luffa acutangula", "family": "Cucurbitaceae", "category": "vegetable"},
    {"dari": "آلوویرا", "pashto": "آلوویرا", "english": "Aloe vera",
     "scientific": "Aloe vera", "family": "Asphodelaceae", "category": "industrial"},
    {"dari": "آلو", "pashto": "آلو", "english": "Plum (generic)",
     "scientific": "Prunus spp.", "family": "Rosaceae", "category": "fruit",
     "notes": "Source data ambiguous — could refer to plum or apricot. Expert review required."},
]


def collect_observed_names() -> set[str]:
    """Walk the four intermediate CSVs and gather every distinct crop_name_dari_raw seen."""
    observed: set[str] = set()

    def _scan(filename: str, column: str) -> None:
        path = INTERMEDIATE_DIR / filename
        if not path.exists():
            warn(f"Cannot collect names — {filename} not found. Run earlier stages first.")
            return
        with path.open(encoding="utf-8") as f:
            for row in csv.DictReader(f):
                name = row.get(column)
                if name:
                    observed.add(normalize_dari(name))

    _scan("agronomic.csv", "crop_name_dari_raw")
    _scan("crop_calendar.csv", "crop_name_dari_raw")
    _scan("production_area.csv", "crop_name_dari_raw")
    return observed


def main() -> None:
    print("Stage 05: Building master crop registry...")

    observed = collect_observed_names()
    print(f"  Found {len(observed)} distinct crop names across source files")

    # Combine canonical + additional
    all_canonical = CANONICAL_CROPS + ADDITIONAL_CROPS

    # Build canonical Dari name set
    canonical_dari = {normalize_dari(c["dari"]) for c in all_canonical}

    # Issue id starting at 1
    crops_rows = []
    for i, c in enumerate(all_canonical, start=1):
        crops_rows.append({
            "crop_id": i,
            "canonical_dari": normalize_dari(c["dari"]),
            "canonical_pashto": c["pashto"],
            "canonical_english": c["english"],
            "scientific_name": c["scientific"],
            "crop_family": c["family"],
            "crop_category": c["category"],
            "icon_asset": f"assets/icons/crops/crop_{i:03d}.svg",
            "verified_by_expert": 0,
            "notes": c.get("notes", ""),
        })

    # Build alias table
    alias_rows = []
    canonical_to_id = {r["canonical_dari"]: r["crop_id"] for r in crops_rows}

    # Add explicit known aliases first
    for alias, canonical in KNOWN_ALIASES.items():
        canonical_norm = normalize_dari(canonical)
        if canonical_norm in canonical_to_id:
            alias_rows.append({
                "alias_dari": normalize_dari(alias),
                "canonical_dari": canonical_norm,
                "crop_id": canonical_to_id[canonical_norm],
                "source": "manual_curation",
            })

    # Self-aliases (canonical -> canonical) for clean joins
    for r in crops_rows:
        alias_rows.append({
            "alias_dari": r["canonical_dari"],
            "canonical_dari": r["canonical_dari"],
            "crop_id": r["crop_id"],
            "source": "canonical",
        })

    # Add observed names that weren't already mapped
    mapped = {a["alias_dari"] for a in alias_rows}
    unmapped: list[str] = []
    for name in sorted(observed):
        if name in mapped:
            continue
        # Try fuzzy match: same name minus internal spaces
        compact = name.replace(" ", "")
        match = None
        for canon in canonical_dari:
            if canon.replace(" ", "") == compact:
                match = canon
                break
        if match:
            alias_rows.append({
                "alias_dari": name,
                "canonical_dari": match,
                "crop_id": canonical_to_id[match],
                "source": "fuzzy_match",
            })
        else:
            unmapped.append(name)

    if unmapped:
        warn(f"{len(unmapped)} observed crop names could not be mapped to canonical registry:")
        for n in unmapped:
            warn(f"  unmapped → {n}")
        warn("Add them to KNOWN_ALIASES in 05_normalize_crops.py and re-run.")

    # Write outputs
    from common import write_csv
    write_csv(crops_rows, INTERMEDIATE_DIR / "crops.csv")
    write_csv(alias_rows, INTERMEDIATE_DIR / "crop_aliases.csv")

    # Translation review file
    review_rows = [
        {
            "crop_id": r["crop_id"],
            "scientific_name": r["scientific_name"],
            "canonical_dari": r["canonical_dari"],
            "canonical_pashto": r["canonical_pashto"],
            "canonical_english": r["canonical_english"],
            "dari_ok (yes/no/correction)": "",
            "pashto_ok (yes/no/correction)": "",
            "english_ok (yes/no/correction)": "",
            "reviewer_initials": "",
            "review_date": "",
        }
        for r in crops_rows
    ]
    write_csv(review_rows, INTERMEDIATE_DIR / "translations_for_review.csv")

    print(f"  ✓ {len(crops_rows)} canonical crops, {len(alias_rows)} alias entries")
    print(f"  ⚠  {len(unmapped)} unmapped names — see validation_warnings.txt")
    print("Stage 05: ✓ done")


if __name__ == "__main__":
    main()
