"""Shared helpers for the ingestion pipeline."""

from __future__ import annotations

import io
import os
import sys
import unicodedata
from pathlib import Path

# Force UTF-8 on Windows consoles (cp1252 default chokes on ✓ ⚠ Dari text).
for _stream_name in ("stdout", "stderr"):
    _stream = getattr(sys, _stream_name, None)
    if _stream is not None and hasattr(_stream, "reconfigure"):
        try:
            _stream.reconfigure(encoding="utf-8")
        except Exception:
            pass

# Repo paths
SCRIPT_DIR = Path(__file__).resolve().parent
PIPELINE_DIR = SCRIPT_DIR.parent
SOURCE_DIR = PIPELINE_DIR / "source_files"
INTERMEDIATE_DIR = PIPELINE_DIR / "intermediate"
INTERMEDIATE_DIR.mkdir(exist_ok=True)

# Standard source filenames (must match exactly, including Dari characters)
SOURCE_AGRONOMIC = SOURCE_DIR / "Agronomic_Table_جدول_اگرانومیکی2.xlsx"
SOURCE_IMPORTS = SOURCE_DIR / "Chemical_fertilizer_imports_واردات_کود_های_کیمیاوی_1403.xlsx"
SOURCE_CALENDAR = SOURCE_DIR / "National_crop_calendar_جنتری_کشت_به_سطح_کشور_1403.xlsx"
SOURCE_PRODUCTION = SOURCE_DIR / "Production_and_Areaساحه_و_تولید_سال_1403.xlsx"

WARNINGS_FILE = INTERMEDIATE_DIR / "validation_warnings.txt"


def warn(message: str) -> None:
    """Log a validation warning to stderr and to the running warnings file."""
    print(f"⚠  {message}", file=sys.stderr)
    with WARNINGS_FILE.open("a", encoding="utf-8") as f:
        f.write(message + "\n")


def reset_warnings() -> None:
    """Clear the warnings file at the start of the pipeline."""
    if WARNINGS_FILE.exists():
        WARNINGS_FILE.unlink()


def normalize_dari(text: str | None) -> str:
    """Normalize a Dari/Persian string for comparison.

    - Strips whitespace and zero-width chars (ZWJ, ZWNJ, BOM).
    - NFC normalizes Unicode (combines decomposed forms).
    - Replaces Arabic ya (ي U+064A) with Persian ya (ی U+06CC).
    - Replaces Arabic kaf (ك U+0643) with Persian kaf (ک U+06A9).
    - Collapses internal whitespace to single space.
    """
    if text is None:
        return ""
    s = unicodedata.normalize("NFC", str(text))
    # Remove zero-width characters
    for zw in ["\u200b", "\u200c", "\u200d", "\u200e", "\u200f", "\ufeff"]:
        s = s.replace(zw, "")
    # Persian/Arabic equivalent letters
    s = s.replace("\u064a", "\u06cc")  # ي -> ی
    s = s.replace("\u0643", "\u06a9")  # ك -> ک
    # Collapse whitespace
    s = " ".join(s.split())
    return s.strip()


def require_source(path: Path) -> None:
    """Exit cleanly if a source file is missing."""
    if not path.exists():
        print(f"ERROR: Required source file not found: {path}", file=sys.stderr)
        print(f"Place the file in {SOURCE_DIR}/ and re-run.", file=sys.stderr)
        sys.exit(1)


def write_csv(rows: list[dict], path: Path, columns: list[str] | None = None) -> None:
    """Write a list of dicts to a UTF-8 CSV with deterministic ordering."""
    import csv

    if not rows:
        warn(f"No rows to write for {path.name}")
        path.write_text("", encoding="utf-8")
        return
    if columns is None:
        columns = list(rows[0].keys())
    with path.open("w", encoding="utf-8", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=columns)
        writer.writeheader()
        for row in rows:
            writer.writerow(row)
    print(f"  ✓ Wrote {len(rows)} rows → {path.relative_to(PIPELINE_DIR)}")


# Solar Hijri month name canonicalization
SOLAR_HIJRI_MONTHS = {
    "حمل": 1, "ثور": 2, "جوزا": 3, "سرطان": 4, "اسد": 5, "سنبله": 6,
    "میزان": 7, "عقرب": 8, "قوس": 9, "جدی": 10, "دلو": 11, "حوت": 12,
}


def parse_solar_hijri_month(text: str | None) -> int | None:
    """Convert a Dari solar-hijri month name to its number 1..12. Returns None if blank/unknown."""
    if not text:
        return None
    norm = normalize_dari(text)
    return SOLAR_HIJRI_MONTHS.get(norm)
