#!/usr/bin/env bash
# Run the full data ingestion pipeline (stages 01..09).
# Produces assets/data/dss.db from the MAIL Excel files in data_pipeline/source_files/.
#
# Usage: bash scripts/run_pipeline.sh
#
# Honors the PYTHON env var (default: python). Force UTF-8 IO so Windows consoles
# don't crash on Dari/Pashto text or pipeline status glyphs.
set -euo pipefail

PYTHON="${PYTHON:-python}"
export PYTHONIOENCODING="${PYTHONIOENCODING:-utf-8}"
export PYTHONUTF8="${PYTHONUTF8:-1}"

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

STAGES=(
  data_pipeline/ingest/01_load_agronomic.py
  data_pipeline/ingest/02_load_fertilizer_imports.py
  data_pipeline/ingest/03_load_crop_calendar.py
  data_pipeline/ingest/04_load_production_area.py
  data_pipeline/ingest/05_normalize_crops.py
  data_pipeline/ingest/06_climate_zones.py
  data_pipeline/ingest/07_soil_types.py
  data_pipeline/ingest/08_rotation_rules.py
  data_pipeline/ingest/09_build_db.py
)

for stage in "${STAGES[@]}"; do
  echo "==> $stage"
  "$PYTHON" "$stage"
done

echo
echo "Pipeline complete. Output: assets/data/dss.db"
