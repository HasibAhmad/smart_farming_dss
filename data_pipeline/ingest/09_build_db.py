"""Stage 09 — Assemble all intermediate CSVs into the bundled SQLite database.

Output: ../assets/data/dss.db   (relative to the Flutter app root)

The Flutter app loads this read-only at first launch. Schema version is bumped on
every breaking change (constant SCHEMA_VERSION below).

Run-time effect: drops & recreates every table, then bulk-inserts from CSVs.
Existing dss.db is overwritten — there is no migration concept for the bundled DB.
(User-state DB lives separately on device and is migration-aware in Dart code.)
"""

from __future__ import annotations

import csv
import sqlite3
from pathlib import Path

from common import INTERMEDIATE_DIR, PIPELINE_DIR, warn


SCHEMA_VERSION = 1
DB_OUT = PIPELINE_DIR.parent / "assets" / "data" / "dss.db"


SCHEMA_SQL = """
DROP TABLE IF EXISTS schema_meta;
CREATE TABLE schema_meta (
    key TEXT PRIMARY KEY,
    value TEXT NOT NULL
);

DROP TABLE IF EXISTS crops;
CREATE TABLE crops (
    crop_id INTEGER PRIMARY KEY,
    canonical_dari TEXT NOT NULL UNIQUE,
    canonical_pashto TEXT,
    canonical_english TEXT,
    scientific_name TEXT,
    crop_family TEXT,
    crop_category TEXT,
    icon_asset TEXT,
    verified_by_expert INTEGER NOT NULL DEFAULT 0,
    notes TEXT
);

DROP TABLE IF EXISTS crop_aliases;
CREATE TABLE crop_aliases (
    alias_dari TEXT PRIMARY KEY,
    canonical_dari TEXT NOT NULL,
    crop_id INTEGER NOT NULL REFERENCES crops(crop_id),
    source TEXT
);

DROP TABLE IF EXISTS provinces;
CREATE TABLE provinces (
    province_id INTEGER PRIMARY KEY,
    name_dari TEXT NOT NULL,
    name_pashto TEXT,
    name_english TEXT,
    default_climate_zone TEXT NOT NULL CHECK (default_climate_zone IN ('cold','warm','temperate')),
    fao_naez_zone TEXT,
    soil_atlas_zone TEXT,
    elevation_band TEXT,
    citation_key TEXT,
    requires_expert_review INTEGER NOT NULL DEFAULT 1
);

DROP TABLE IF EXISTS agronomic_guidelines;
CREATE TABLE agronomic_guidelines (
    id INTEGER PRIMARY KEY,
    crop_id INTEGER NOT NULL REFERENCES crops(crop_id),
    sow_date_cold_raw TEXT,
    sow_date_warm_raw TEXT,
    seed_drill_kg_min REAL,
    seed_drill_kg_max REAL,
    seed_broadcast_kg_min REAL,
    seed_broadcast_kg_max REAL,
    urea_kg_per_jerib REAL,
    dap_kg_per_jerib REAL,
    organic_tons_per_jerib REAL,
    remarks TEXT,
    citation_key TEXT NOT NULL DEFAULT 'mail_agronomic_1403'
);

DROP TABLE IF EXISTS crop_calendar;
CREATE TABLE crop_calendar (
    id INTEGER PRIMARY KEY,
    crop_id INTEGER NOT NULL REFERENCES crops(crop_id),
    sow_start_week INTEGER,
    sow_start_month INTEGER,
    sow_end_week INTEGER,
    sow_end_month INTEGER,
    harvest_start_week INTEGER,
    harvest_start_month INTEGER,
    harvest_end_week INTEGER,
    harvest_end_month INTEGER,
    has_complete_data INTEGER NOT NULL DEFAULT 0,
    citation_key TEXT NOT NULL DEFAULT 'mail_calendar_1403'
);

DROP TABLE IF EXISTS production_area;
CREATE TABLE production_area (
    id INTEGER PRIMARY KEY,
    province_id INTEGER REFERENCES provinces(province_id),  -- NULL when row is national totals
    is_national_total INTEGER NOT NULL DEFAULT 0,
    crop_id INTEGER NOT NULL REFERENCES crops(crop_id),
    area_ha REAL,
    yield_t_per_ha REAL,
    production_t REAL,
    citation_key TEXT NOT NULL DEFAULT 'mail_production_1403'
);

DROP TABLE IF EXISTS fertilizer_imports;
CREATE TABLE fertilizer_imports (
    id INTEGER PRIMARY KEY,
    fertilizer_name_dari TEXT NOT NULL,
    unit TEXT,
    quantity_kg REAL,
    value_usd REAL,
    year_solar_hijri INTEGER NOT NULL,
    citation_key TEXT NOT NULL DEFAULT 'mail_imports_1403'
);

DROP TABLE IF EXISTS soil_types_simple;
CREATE TABLE soil_types_simple (
    id INTEGER PRIMARY KEY,
    name_dari TEXT NOT NULL,
    name_pashto TEXT,
    name_english TEXT,
    description TEXT,
    identification_hint TEXT,
    fao_class_default TEXT,
    citation_key TEXT NOT NULL DEFAULT 'fao_2020_soil_atlas'
);

DROP TABLE IF EXISTS soil_fao_classes;
CREATE TABLE soil_fao_classes (
    id INTEGER PRIMARY KEY,
    fao_class_code TEXT NOT NULL UNIQUE,
    fao_class_name TEXT NOT NULL,
    description TEXT,
    citation_key TEXT NOT NULL DEFAULT 'fao_2020_soil_atlas'
);

DROP TABLE IF EXISTS soil_simple_to_fao;
CREATE TABLE soil_simple_to_fao (
    soil_simple_id INTEGER NOT NULL REFERENCES soil_types_simple(id),
    fao_class_id INTEGER NOT NULL REFERENCES soil_fao_classes(id),
    prevalence_note TEXT,
    PRIMARY KEY (soil_simple_id, fao_class_id)
);

DROP TABLE IF EXISTS soil_fertilizer_adjustments;
CREATE TABLE soil_fertilizer_adjustments (
    soil_simple_id INTEGER PRIMARY KEY REFERENCES soil_types_simple(id),
    urea_multiplier REAL NOT NULL DEFAULT 1.0,
    dap_multiplier REAL NOT NULL DEFAULT 1.0,
    organic_multiplier REAL NOT NULL DEFAULT 1.0,
    rationale_key TEXT,
    citation_key TEXT,
    requires_expert_review INTEGER NOT NULL DEFAULT 1
);

DROP TABLE IF EXISTS rotation_principles;
CREATE TABLE rotation_principles (
    id INTEGER PRIMARY KEY,
    principle_key TEXT NOT NULL UNIQUE,
    description_en TEXT NOT NULL,
    score INTEGER NOT NULL,
    citation_key TEXT NOT NULL
);

DROP TABLE IF EXISTS crop_rotation_compat;
CREATE TABLE crop_rotation_compat (
    predecessor_crop_id INTEGER NOT NULL REFERENCES crops(crop_id),
    successor_crop_id INTEGER NOT NULL REFERENCES crops(crop_id),
    score INTEGER NOT NULL CHECK (score BETWEEN -2 AND 2),
    reason_key TEXT NOT NULL,
    citation_key TEXT NOT NULL,
    requires_expert_review INTEGER NOT NULL DEFAULT 1,
    PRIMARY KEY (predecessor_crop_id, successor_crop_id)
);

CREATE INDEX idx_alias_crop_id ON crop_aliases(crop_id);
CREATE INDEX idx_calendar_crop ON crop_calendar(crop_id);
CREATE INDEX idx_production_province ON production_area(province_id);
CREATE INDEX idx_production_crop ON production_area(crop_id);
CREATE INDEX idx_rotation_pred ON crop_rotation_compat(predecessor_crop_id);
"""


def load_csv(path: Path) -> list[dict]:
    if not path.exists():
        warn(f"Missing CSV: {path.name}. Skipping.")
        return []
    with path.open(encoding="utf-8") as f:
        return list(csv.DictReader(f))


def coerce(row: dict) -> dict:
    """Convert empty strings to None and stringly-typed numbers to numbers."""
    out = {}
    for k, v in row.items():
        if v == "" or v is None:
            out[k] = None
        else:
            out[k] = v
    return out


def parse_seed_range(s: str | None) -> tuple[float | None, float | None]:
    """Parse '15-18' or '25' into (min, max)."""
    if not s:
        return None, None
    s = str(s).strip()
    if "-" in s:
        parts = s.split("-")
        try:
            return float(parts[0]), float(parts[1])
        except ValueError:
            return None, None
    try:
        v = float(s)
        return v, v
    except ValueError:
        return None, None


def main() -> None:
    print("Stage 09: Building SQLite database...")
    DB_OUT.parent.mkdir(parents=True, exist_ok=True)
    if DB_OUT.exists():
        DB_OUT.unlink()

    conn = sqlite3.connect(DB_OUT)
    conn.executescript(SCHEMA_SQL)

    # --- schema_meta ---
    conn.execute("INSERT INTO schema_meta (key, value) VALUES (?, ?)",
                 ("schema_version", str(SCHEMA_VERSION)))
    conn.execute("INSERT INTO schema_meta (key, value) VALUES (?, ?)",
                 ("source_year_solar_hijri", "1403"))

    # --- crops ---
    crops = load_csv(INTERMEDIATE_DIR / "crops.csv")
    crop_id_by_canonical = {}
    for r in crops:
        r = coerce(r)
        crop_id_by_canonical[r["canonical_dari"]] = int(r["crop_id"])
        conn.execute(
            "INSERT INTO crops VALUES (?,?,?,?,?,?,?,?,?,?)",
            (
                int(r["crop_id"]), r["canonical_dari"], r["canonical_pashto"],
                r["canonical_english"], r["scientific_name"], r["crop_family"],
                r["crop_category"], r["icon_asset"], int(r["verified_by_expert"] or 0),
                r["notes"],
            ),
        )

    # --- crop_aliases ---
    for r in load_csv(INTERMEDIATE_DIR / "crop_aliases.csv"):
        r = coerce(r)
        try:
            conn.execute(
                "INSERT OR REPLACE INTO crop_aliases VALUES (?,?,?,?)",
                (r["alias_dari"], r["canonical_dari"], int(r["crop_id"]), r["source"]),
            )
        except sqlite3.IntegrityError as e:
            warn(f"alias insert failed for {r['alias_dari']}: {e}")

    def lookup_crop_id(name: str | None) -> int | None:
        if not name:
            return None
        if name in crop_id_by_canonical:
            return crop_id_by_canonical[name]
        # Try alias resolution
        cur = conn.execute("SELECT crop_id FROM crop_aliases WHERE alias_dari = ?", (name,))
        row = cur.fetchone()
        return row[0] if row else None

    # --- provinces ---
    province_id_by_dari = {}
    for r in load_csv(INTERMEDIATE_DIR / "province_climate_zones.csv"):
        r = coerce(r)
        province_id_by_dari[r["name_dari"]] = int(r["province_id"])
        conn.execute(
            "INSERT INTO provinces VALUES (?,?,?,?,?,?,?,?,?,?)",
            (
                int(r["province_id"]), r["name_dari"], r["name_pashto"], r["name_english"],
                r["default_climate_zone"], r["fao_naez_zone"], r["soil_atlas_zone"],
                r["elevation_band"], r["citation_key"], int(r["requires_expert_review"] or 1),
            ),
        )

    # --- agronomic_guidelines ---
    agro_id = 0
    for r in load_csv(INTERMEDIATE_DIR / "agronomic.csv"):
        r = coerce(r)
        crop_id = lookup_crop_id(r["crop_name_dari_raw"])
        if crop_id is None:
            warn(f"Agronomic: no crop_id for '{r['crop_name_dari_raw']}'")
            continue
        agro_id += 1
        drill_min, drill_max = parse_seed_range(r["seed_drill_kg_raw"])
        bcast_min, bcast_max = parse_seed_range(r["seed_broadcast_kg_raw"])
        conn.execute(
            "INSERT INTO agronomic_guidelines VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?)",
            (
                agro_id, crop_id, r["sow_date_cold_raw"], r["sow_date_warm_raw"],
                drill_min, drill_max, bcast_min, bcast_max,
                _f(r["urea_kg_per_jerib"]), _f(r["dap_kg_per_jerib"]),
                _f(r["organic_tons_per_jerib"]), r["remarks"],
                "mail_agronomic_1403",
            ),
        )

    # --- crop_calendar ---
    cal_id = 0
    for r in load_csv(INTERMEDIATE_DIR / "crop_calendar.csv"):
        r = coerce(r)
        crop_id = lookup_crop_id(r["crop_name_dari_raw"])
        if crop_id is None:
            warn(f"Calendar: no crop_id for '{r['crop_name_dari_raw']}'")
            continue
        cal_id += 1
        conn.execute(
            "INSERT INTO crop_calendar VALUES (?,?,?,?,?,?,?,?,?,?,?,?)",
            (
                cal_id, crop_id,
                _i(r["sow_start_week"]), _i(r["sow_start_month"]),
                _i(r["sow_end_week"]), _i(r["sow_end_month"]),
                _i(r["harvest_start_week"]), _i(r["harvest_start_month"]),
                _i(r["harvest_end_week"]), _i(r["harvest_end_month"]),
                int(r["has_complete_data"] or 0),
                "mail_calendar_1403",
            ),
        )

    # --- production_area ---
    pa_id = 0
    for r in load_csv(INTERMEDIATE_DIR / "production_area.csv"):
        r = coerce(r)
        crop_id = lookup_crop_id(r["crop_name_dari_raw"])
        if crop_id is None:
            continue  # warning already emitted by previous stages
        is_total = int(r["is_national_total"] or 0)
        province_id = None if is_total else province_id_by_dari.get(r["province_name_dari"])
        if not is_total and province_id is None:
            warn(f"Production: no province_id for '{r['province_name_dari']}'")
            continue
        pa_id += 1
        conn.execute(
            "INSERT INTO production_area VALUES (?,?,?,?,?,?,?,?)",
            (
                pa_id, province_id, is_total, crop_id,
                _f(r["area_ha"]), _f(r["yield_t_per_ha"]), _f(r["production_t"]),
                "mail_production_1403",
            ),
        )

    # --- fertilizer_imports ---
    for r in load_csv(INTERMEDIATE_DIR / "fertilizer_imports.csv"):
        r = coerce(r)
        conn.execute(
            "INSERT INTO fertilizer_imports VALUES (?,?,?,?,?,?,?)",
            (
                int(r["index"]), r["fertilizer_name_dari"], r["unit"],
                _f(r["quantity_kg"]), _f(r["value_usd"]),
                int(r["year_solar_hijri"]),
                "mail_imports_1403",
            ),
        )

    # --- soil tables ---
    for r in load_csv(INTERMEDIATE_DIR / "soil_types_simple.csv"):
        r = coerce(r)
        conn.execute(
            "INSERT INTO soil_types_simple VALUES (?,?,?,?,?,?,?,?)",
            (int(r["id"]), r["name_dari"], r["name_pashto"], r["name_english"],
             r["description"], r["identification_hint"], r["fao_class_default"],
             r["citation_key"]),
        )
    for r in load_csv(INTERMEDIATE_DIR / "soil_fao_classes.csv"):
        r = coerce(r)
        conn.execute(
            "INSERT INTO soil_fao_classes VALUES (?,?,?,?,?)",
            (int(r["id"]), r["fao_class_code"], r["fao_class_name"],
             r["description"], r["citation_key"]),
        )
    for r in load_csv(INTERMEDIATE_DIR / "soil_simple_to_fao.csv"):
        r = coerce(r)
        conn.execute(
            "INSERT INTO soil_simple_to_fao VALUES (?,?,?)",
            (int(r["soil_simple_id"]), int(r["fao_class_id"]), r["prevalence_note"]),
        )
    for r in load_csv(INTERMEDIATE_DIR / "soil_fertilizer_adjustments.csv"):
        r = coerce(r)
        conn.execute(
            "INSERT INTO soil_fertilizer_adjustments VALUES (?,?,?,?,?,?,?)",
            (int(r["soil_simple_id"]), _f(r["urea_multiplier"]),
             _f(r["dap_multiplier"]), _f(r["organic_multiplier"]),
             r["rationale_key"], r["citation_key"],
             int(r["requires_expert_review"] or 1)),
        )

    # --- rotation tables ---
    for r in load_csv(INTERMEDIATE_DIR / "rotation_principles.csv"):
        r = coerce(r)
        conn.execute(
            "INSERT INTO rotation_principles VALUES (?,?,?,?,?)",
            (int(r["id"]), r["principle_key"], r["description_en"],
             int(r["score"]), r["citation_key"]),
        )
    for r in load_csv(INTERMEDIATE_DIR / "crop_rotation_compat.csv"):
        r = coerce(r)
        conn.execute(
            "INSERT OR REPLACE INTO crop_rotation_compat VALUES (?,?,?,?,?,?)",
            (int(r["predecessor_crop_id"]), int(r["successor_crop_id"]),
             int(r["score"]), r["reason_key"], r["citation_key"],
             int(r["requires_expert_review"] or 1)),
        )

    conn.commit()

    # --- summary ---
    print("\n  Build summary:")
    for tbl in [
        "crops", "crop_aliases", "provinces", "agronomic_guidelines",
        "crop_calendar", "production_area", "fertilizer_imports",
        "soil_types_simple", "soil_fao_classes", "soil_simple_to_fao",
        "soil_fertilizer_adjustments", "rotation_principles", "crop_rotation_compat",
    ]:
        n = conn.execute(f"SELECT COUNT(*) FROM {tbl}").fetchone()[0]
        print(f"    {tbl:<35} {n:>6} rows")

    conn.close()
    print(f"\n  ✓ Wrote {DB_OUT}")
    print(f"  Schema version: {SCHEMA_VERSION}")
    print("\n  ⚠  REMINDER: validate the following with an agronomist before defense:")
    print("     - province_climate_zones (every row)")
    print("     - crop_rotation_compat (pairwise scores)")
    print("     - soil_fertilizer_adjustments (multipliers)")
    print("     - crops (Pashto/English translations)")
    print("     See docs/thesis-appendix/validation-checklist.md")


def _f(x):
    if x is None or x == "":
        return None
    try:
        return float(x)
    except (TypeError, ValueError):
        return None


def _i(x):
    if x is None or x == "":
        return None
    try:
        return int(float(x))
    except (TypeError, ValueError):
        return None


if __name__ == "__main__":
    main()
