# Ingestion Notes

Environment-specific quirks and deviations encountered while running the data pipeline. Append here whenever the pipeline behaves differently on a new machine.

---

## 2026-04-30 — Initial run on user's Windows machine

**Environment**
- OS: Windows 10 Pro (10.0.19045)
- Shell: Git Bash + PowerShell
- Python: 3.12.3 at `C:\Users\hasib\Desktop\Odoo\python\python.exe`
- pandas: 3.0.2, openpyxl, pyyaml, unidecode, rich (all pulled by `pip install` from `pyproject.toml`)

**Issue: Windows console (cp1252) crashed on Unicode glyphs**
- The pipeline status messages use `✓`, `→`, `⚠` and write Dari text to stdout.
- On Windows, the default `sys.stdout` encoding is `cp1252`, which raises `UnicodeEncodeError` on these characters.
- **Fix applied** in `data_pipeline/ingest/common.py`: added a top-level block that calls `sys.stdout.reconfigure(encoding="utf-8")` (and same for stderr) on import. This is a no-op on platforms where stdout is already UTF-8.
- Belt-and-braces: `scripts/run_pipeline.sh` also exports `PYTHONIOENCODING=utf-8` and `PYTHONUTF8=1`.

**Result: end-to-end pipeline runs cleanly**
- 13 tables produced, 2,658 total rows.
- `assets/data/dss.db` written successfully.
- 12 validation warnings, all matching the documented data gaps in CLAUDE.md §3.1 (1 missing fertilizer row + 11 missing calendar timings). See `docs/open-questions.md` for status.

**Row counts verified against `docs/progress.md` "Pre-Phase 1" entry**
- crops: 74 (matches "74 canonical crops")
- crop_aliases: 104 (bootstrap stated 106 from stage 05; stage 09 dedups to 104 when normalized aliases collide — see open-questions.md)
- provinces: 34 ✓
- production_area: 1,368 ✓
- agronomic_guidelines: 16 ✓
- crop_calendar: 71 ✓
- 0 unmapped crop names ✓

**No source-data changes were required.** The four `.xlsx` files shipped by the user matched the schema assumed by the ingestion scripts.

---

## How to re-run

```bash
# from repo root
PYTHON="C:/Users/hasib/Desktop/Odoo/python/python.exe" bash scripts/run_pipeline.sh
```

Or set `PYTHON` to whatever Python interpreter has the deps installed; the wrapper script handles the UTF-8 environment for Windows.
