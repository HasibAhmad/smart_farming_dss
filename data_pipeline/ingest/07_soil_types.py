"""Stage 07 — Build soil type taxonomy and fertilizer adjustments.

Two-layer model per spec §3.5:
  1. Farmer-facing simplified taxonomy (4 classes: Sandy / Loamy / Clay / Silty)
  2. FAO Afghanistan Soil Atlas detailed classes for thesis appendix

Outputs:
  intermediate/soil_types_simple.csv
  intermediate/soil_fao_classes.csv
  intermediate/soil_simple_to_fao.csv
  intermediate/soil_fertilizer_adjustments.csv

All rows from FAO Soil Atlas — citation_key = fao_2020_soil_atlas.
"""

from __future__ import annotations

from common import INTERMEDIATE_DIR, write_csv


def main() -> None:
    print("Stage 07: Building soil taxonomy + adjustments...")

    soil_simple = [
        {
            "id": 1, "name_dari": "ریگی", "name_pashto": "شګلن", "name_english": "Sandy",
            "description": "Loose, gritty texture; drains very quickly; low water and nutrient retention.",
            "identification_hint": "Falls apart when squeezed wet; feels gritty. Light tan/yellow color.",
            "fao_class_default": "Arenosol",
            "citation_key": "fao_2020_soil_atlas",
        },
        {
            "id": 2, "name_dari": "خاک رس‌مند", "name_pashto": "د خاورې او شګې ګډ", "name_english": "Loamy",
            "description": "Balanced mix of sand, silt, and clay. Most fertile and easy to work.",
            "identification_hint": "Forms a soft ball when squeezed wet; crumbles easily. Dark brown.",
            "fao_class_default": "Cambisol",
            "citation_key": "fao_2020_soil_atlas",
        },
        {
            "id": 3, "name_dari": "رسی", "name_pashto": "خاور", "name_english": "Clay",
            "description": "Heavy, sticky soil. High nutrient retention but poor drainage; cracks when dry.",
            "identification_hint": "Forms a sticky ribbon when squeezed wet. Reddish-brown to dark gray.",
            "fao_class_default": "Vertisol",
            "citation_key": "fao_2020_soil_atlas",
        },
        {
            "id": 4, "name_dari": "لای‌دار", "name_pashto": "لیې", "name_english": "Silty",
            "description": "Smooth, flour-like texture. Holds water well; can become compacted.",
            "identification_hint": "Feels smooth and slippery when wet. Light brown/grey.",
            "fao_class_default": "Fluvisol",
            "citation_key": "fao_2020_soil_atlas",
        },
    ]

    soil_fao = [
        {"id": 1, "fao_class_code": "AR", "fao_class_name": "Arenosol",
         "description": "Sandy soils, low fertility, found in desert and semi-desert regions.",
         "citation_key": "fao_2020_soil_atlas"},
        {"id": 2, "fao_class_code": "CM", "fao_class_name": "Cambisol",
         "description": "Moderately developed soils with weathered subsoil; widespread in Afghan valleys.",
         "citation_key": "fao_2020_soil_atlas"},
        {"id": 3, "fao_class_code": "VR", "fao_class_name": "Vertisol",
         "description": "Clay-rich soils with shrink-swell properties; cracks open in dry seasons.",
         "citation_key": "fao_2020_soil_atlas"},
        {"id": 4, "fao_class_code": "FL", "fao_class_name": "Fluvisol",
         "description": "Recent alluvial soils along rivers; often silty and fertile.",
         "citation_key": "fao_2020_soil_atlas"},
        {"id": 5, "fao_class_code": "CL", "fao_class_name": "Calcisol",
         "description": "Soils with secondary calcium carbonate accumulation; common in arid Afghan plateaus.",
         "citation_key": "fao_2020_soil_atlas"},
        {"id": 6, "fao_class_code": "GY", "fao_class_name": "Gypsisol",
         "description": "Soils with substantial gypsum accumulation; found in arid central regions.",
         "citation_key": "fao_2020_soil_atlas"},
        {"id": 7, "fao_class_code": "SC", "fao_class_name": "Solonchak",
         "description": "Saline soils; problematic for agriculture without leaching.",
         "citation_key": "fao_2020_soil_atlas"},
        {"id": 8, "fao_class_code": "LP", "fao_class_name": "Leptosol",
         "description": "Shallow soils over hard rock; very limited agricultural use; mountain areas.",
         "citation_key": "fao_2020_soil_atlas"},
    ]

    # Many-to-many: which FAO classes commonly map to each simplified class
    soil_mapping = [
        {"soil_simple_id": 1, "fao_class_id": 1, "prevalence_note": "Primary"},
        {"soil_simple_id": 1, "fao_class_id": 5, "prevalence_note": "Secondary in arid regions"},
        {"soil_simple_id": 2, "fao_class_id": 2, "prevalence_note": "Primary"},
        {"soil_simple_id": 2, "fao_class_id": 4, "prevalence_note": "Often overlaps in floodplains"},
        {"soil_simple_id": 3, "fao_class_id": 3, "prevalence_note": "Primary"},
        {"soil_simple_id": 3, "fao_class_id": 6, "prevalence_note": "Heavy clays with gypsum"},
        {"soil_simple_id": 4, "fao_class_id": 4, "prevalence_note": "Primary — riverine silts"},
        {"soil_simple_id": 4, "fao_class_id": 5, "prevalence_note": "When carbonate-rich"},
    ]

    # Fertilizer adjustments per simplified soil class.
    # Multiplier applied to the agronomic-table base dosage. Values within FAO general guidance.
    # Every row flagged requires_expert_review=1 because they represent agronomic judgement.
    soil_adj = [
        # Sandy: leaches nitrogen quickly, organic matter critical
        {"soil_simple_id": 1, "urea_multiplier": 1.10, "dap_multiplier": 1.05,
         "organic_multiplier": 1.20, "rationale_key": "sandy_high_leaching",
         "citation_key": "fao_2020_soil_atlas", "requires_expert_review": 1},
        # Loamy: baseline (no adjustment)
        {"soil_simple_id": 2, "urea_multiplier": 1.00, "dap_multiplier": 1.00,
         "organic_multiplier": 1.00, "rationale_key": "loamy_baseline",
         "citation_key": "fao_2020_soil_atlas", "requires_expert_review": 1},
        # Clay: retains nutrients, but watch drainage; slight reduction in N
        {"soil_simple_id": 3, "urea_multiplier": 0.95, "dap_multiplier": 1.00,
         "organic_multiplier": 1.10, "rationale_key": "clay_retention_with_drainage",
         "citation_key": "fao_2020_soil_atlas", "requires_expert_review": 1},
        # Silty: good fertility but compaction risk; emphasize organic
        {"soil_simple_id": 4, "urea_multiplier": 1.00, "dap_multiplier": 1.00,
         "organic_multiplier": 1.15, "rationale_key": "silty_compaction",
         "citation_key": "fao_2020_soil_atlas", "requires_expert_review": 1},
    ]

    write_csv(soil_simple, INTERMEDIATE_DIR / "soil_types_simple.csv")
    write_csv(soil_fao, INTERMEDIATE_DIR / "soil_fao_classes.csv")
    write_csv(soil_mapping, INTERMEDIATE_DIR / "soil_simple_to_fao.csv")
    write_csv(soil_adj, INTERMEDIATE_DIR / "soil_fertilizer_adjustments.csv")
    print(f"  ✓ {len(soil_simple)} simple classes, {len(soil_fao)} FAO classes")
    print("  ⚠  soil_fertilizer_adjustments rows require expert review")
    print("Stage 07: ✓ done")


if __name__ == "__main__":
    main()
