"""Stage 08 — Build crop rotation principles and the pairwise compatibility matrix.

Two outputs:
  intermediate/rotation_principles.csv — 5 named principles (FAO-cited)
  intermediate/crop_rotation_compat.csv — pairwise (predecessor, successor, score, reason)

Score scale:
  +2  excellent  (e.g., legume → cereal)
  +1  good
   0  neutral / no specific guidance
  -1  caution
  -2  avoid     (e.g., same family back-to-back)

Logic computed automatically from crop family + N-fixer flag, then refined by
explicit allelopathy / pest pressure rules.

ALL crop_rotation_compat rows flagged requires_expert_review=1 — see validation-checklist.md.
"""

from __future__ import annotations

import csv

from common import INTERMEDIATE_DIR, write_csv, warn


# Botanical families that fix nitrogen
N_FIXERS = {"Fabaceae"}

# Heavy-feeder families (need lots of N): cereals, brassicas, solanaceae fruits
HEAVY_FEEDERS = {"Poaceae", "Brassicaceae", "Solanaceae"}

# Documented allelopathy / pest-pressure pairs in agronomic literature.
# Keyed by (predecessor_scientific, successor_scientific) → (score_override, reason_key)
EXPLICIT_RULES: dict[tuple[str, str], tuple[int, str]] = {
    # Sunflower → wheat is poor (allelochemicals)
    ("Helianthus annuus", "Triticum aestivum"): (-1, "sunflower_to_wheat_allelopathy"),
    # Potato after tomato (same family, common pest cycle)
    ("Solanum lycopersicum", "Solanum tuberosum"): (-2, "same_family_solanaceae"),
    ("Solanum tuberosum", "Solanum lycopersicum"): (-2, "same_family_solanaceae"),
    # Cotton-cotton continuous cropping
    ("Gossypium hirsutum", "Gossypium hirsutum"): (-2, "continuous_cotton_pest"),
    # Wheat-wheat continuous (root rot)
    ("Triticum aestivum", "Triticum aestivum"): (-1, "continuous_cereal_root_rot"),
    # Maize after legume — excellent
    ("Vigna radiata", "Zea mays"): (2, "legume_to_cereal"),
    ("Cicer arietinum", "Triticum aestivum"): (2, "legume_to_cereal"),
}


def main() -> None:
    print("Stage 08: Building rotation principles & compatibility matrix...")

    crops_csv = INTERMEDIATE_DIR / "crops.csv"
    if not crops_csv.exists():
        print("ERROR: crops.csv not found. Run stage 05 first.")
        return

    # Read crop registry
    crops: list[dict] = []
    with crops_csv.open(encoding="utf-8") as f:
        for r in csv.DictReader(f):
            crops.append(r)

    # ---- Principles ----
    principles = [
        {"id": 1, "principle_key": "legume_before_heavy_feeder",
         "description_en": "Plant legumes (nitrogen-fixers) before heavy nitrogen feeders such as cereals or brassicas.",
         "score": 2, "citation_key": "fao_crop_rotation"},
        {"id": 2, "principle_key": "avoid_same_family",
         "description_en": "Avoid planting crops of the same botanical family in consecutive seasons; pest and disease pressure builds up.",
         "score": -2, "citation_key": "fao_crop_rotation"},
        {"id": 3, "principle_key": "deep_after_shallow",
         "description_en": "Follow shallow-rooted crops with deep-rooted ones to access different soil layers.",
         "score": 1, "citation_key": "fao_crop_rotation"},
        {"id": 4, "principle_key": "heavy_to_light",
         "description_en": "After a heavy feeder, plant a light feeder, then a soil builder (typical 3-year cycle).",
         "score": 1, "citation_key": "fao_crop_rotation"},
        {"id": 5, "principle_key": "allelopathy_avoidance",
         "description_en": "Some crops release chemicals harmful to specific successors (e.g., sunflower before wheat).",
         "score": -1, "citation_key": "fao_crop_rotation"},
    ]

    # ---- Pairwise compatibility ----
    pairs: list[dict] = []
    for pred in crops:
        for succ in crops:
            score, reason = compute_score(pred, succ)
            if score == 0 and pred["scientific_name"] != succ["scientific_name"]:
                continue  # don't store every neutral pair to keep DB small
            pairs.append({
                "predecessor_crop_id": int(pred["crop_id"]),
                "successor_crop_id": int(succ["crop_id"]),
                "score": score,
                "reason_key": reason,
                "citation_key": "fao_crop_rotation",
                "requires_expert_review": 1,
            })

    write_csv(principles, INTERMEDIATE_DIR / "rotation_principles.csv")
    write_csv(pairs, INTERMEDIATE_DIR / "crop_rotation_compat.csv")
    print(f"  ✓ {len(principles)} principles, {len(pairs)} compatibility entries")
    print("  ⚠  All rotation pairs flagged requires_expert_review=1")
    print("Stage 08: ✓ done")


def compute_score(pred: dict, succ: dict) -> tuple[int, str]:
    """Compute (score, reason_key) for an ordered pair (predecessor, successor)."""
    pred_sci = pred["scientific_name"]
    succ_sci = succ["scientific_name"]
    pred_fam = pred["crop_family"]
    succ_fam = succ["crop_family"]

    # 1. Explicit overrides win
    if (pred_sci, succ_sci) in EXPLICIT_RULES:
        return EXPLICIT_RULES[(pred_sci, succ_sci)]

    # 2. Same family back-to-back
    if pred_fam == succ_fam and pred_fam:
        return -2, "same_family_avoid"

    # 3. Legume → heavy feeder
    if pred_fam in N_FIXERS and succ_fam in HEAVY_FEEDERS:
        return 2, "legume_before_heavy_feeder"

    # 4. Heavy feeder → legume (replenishes soil N)
    if pred_fam in HEAVY_FEEDERS and succ_fam in N_FIXERS:
        return 1, "heavy_to_legume_recovery"

    # 5. Heavy feeder → heavy feeder (different family) — caution
    if pred_fam in HEAVY_FEEDERS and succ_fam in HEAVY_FEEDERS:
        return -1, "consecutive_heavy_feeders"

    # 6. Default neutral
    return 0, "neutral_no_specific_rule"


if __name__ == "__main__":
    main()
