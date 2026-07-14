# Data Pipeline

This pipeline transforms the four raw MAIL Afghanistan Excel datasets into a single, normalized SQLite database (`dss.db`) that ships with the Flutter app as a read-only asset.

## What this pipeline produces

Outputs to `../assets/data/dss.db` (relative to repo root) with the following tables (full schema in `docs/data-model.md`):

- `crops` — master crop registry with canonical names in 3 languages
- `crop_aliases` — variant spellings → canonical crop_id
- `provinces` — 34 Afghan provinces
- `province_climate_zones` — province → cold/warm/temperate
- `agronomic_guidelines` — fertilizer & seed recommendations per crop × climate
- `crop_calendar` — sowing & harvest windows per crop × climate
- `production_area` — provincial area, yield, production per crop
- `fertilizer_imports` — annual import volumes per fertilizer type
- `fertilizer_types` — Urea, DAP, NPK, organic, etc.
- `soil_types_simple`, `soil_fao_classes`, `soil_simple_to_fao`, `soil_fertilizer_adjustments`
- `rotation_principles`, `crop_rotation_compat`
- `citations` — source citations referenced by other tables

## Running the pipeline

```bash
# 1. Place source Excel files in source_files/
cp /path/to/Agronomic_Table_*.xlsx source_files/
cp /path/to/Chemical_fertilizer_imports_*.xlsx source_files/
cp /path/to/National_crop_calendar_*.xlsx source_files/
cp /path/to/Production_and_Area*.xlsx source_files/

# 2. Install dependencies
pip install -e .

# 3. Run all stages in order
python ingest/01_load_agronomic.py
python ingest/02_load_fertilizer_imports.py
python ingest/03_load_crop_calendar.py
python ingest/04_load_production_area.py
python ingest/05_normalize_crops.py
python ingest/06_climate_zones.py
python ingest/07_soil_types.py
python ingest/08_rotation_rules.py
python ingest/09_build_db.py
```

Or use `scripts/run_pipeline.sh` from the repo root (created in Phase 1 by Claude Code).

## Stage outputs

Stages 01–08 write intermediate CSVs to `intermediate/`. Stage 09 reads those CSVs and emits `dss.db`.

The pipeline is **deterministic and idempotent** — running it twice produces byte-identical CSVs and a DB with the same schema version.

## Validation warnings

The pipeline prints warnings to stderr for:

- Missing data (e.g., crop calendar entries with empty sowing/harvest dates)
- Unmatched crop name aliases
- Provinces without a climate zone classification
- Numerical anomalies (e.g., production > area × yield × 1.05)

Warnings are also written to `intermediate/validation_warnings.txt` for review.

## Items requiring expert review

Several reference tables (climate zones, rotation rules, Pashto/English crop translations) are derived from FAO literature with `requires_expert_review = 1`. See `../docs/thesis-appendix/validation-checklist.md` for the full list to walk through with an agronomist before thesis defense.

## Source files expected

Place these in `source_files/`:

| Filename | Description |
|---|---|
| `Agronomic_Table_جدول_اگرانومیکی2.xlsx` | 18 crops × seed/fertilizer dosage by climate |
| `Chemical_fertilizer_imports_واردات_کود_های_کیمیاوی_1403.xlsx` | Annual fertilizer import volumes |
| `National_crop_calendar_جنتری_کشت_به_سطح_کشور_1403.xlsx` | 71 crops × sowing/harvest windows |
| `Production_and_Areaساحه_و_تولید_سال_1403.xlsx` | 34 provinces × 73 crops × area/yield/production |

Filenames must match exactly (Dari characters and all). If your filenames differ, edit `INGESTION_NOTES.md` and update the constants at the top of each `0X_*.py` script.
