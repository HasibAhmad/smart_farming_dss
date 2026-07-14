# Smart Farming DSS — Afghanistan

A fully offline Flutter mobile app providing fertilizer dosages, planting calendars, crop rotation advice, and provincial yield benchmarks for smallholder farmers in Afghanistan.

This repository is the artifact deliverable of a Master's thesis (Computer Science, Kabul University) by **Hasib Ahmad Khaliqi**.

---

## What it does

Given a farmer's province, crop, area, soil type, previous crop, yield goal, and the current date, the app returns a complete plan:

- Fertilizer dosages (Urea / DAP / organic) scaled to area, soil, and yield goal
- Seed rate (drill vs broadcast)
- Planting & harvest windows in Solar Hijri (with Gregorian secondary)
- Provincial yield benchmark vs national average
- Rotation feedback against the previous crop
- Multilingual PDF export

The rule base is encoded from four MAIL (Ministry of Agriculture, Irrigation and Livestock) datasets and FAO agronomic literature. **No internet connection is required at runtime.**

## Stack

- Flutter 3.38 / Dart 3.10 — cross-platform mobile (Android 5.0+, iOS 12+)
- Riverpod 2.x — state management
- drift (SQLite) — bundled read-only reference DB + writable user-state DB
- go_router — routing
- shamsi_date — Solar Hijri ↔ Gregorian
- flutter_local_notifications — offline planting reminders
- pdf + printing — multilingual PDF export
- Three locales: Dari (`fa-AF`, primary), Pashto (`ps-AF`), English — full RTL

Architecture: Clean Architecture (presentation / domain / data) with a pure-Dart DSS rule engine in `lib/domain/dss/`.

## Repository layout

```
.
├── lib/
│   ├── app/                     # MaterialApp + router + theme
│   ├── core/                    # i18n, dates, units, logging
│   ├── data/                    # drift schema, repositories
│   ├── domain/                  # entities, use-cases, pure DSS engines
│   ├── features/                # 5 sections + utilities
│   └── l10n/                    # ARB files + generated localizations
├── assets/data/dss.db           # bundled SQLite reference DB (built by pipeline)
├── data_pipeline/               # Python ingest scripts (see data_pipeline/README.md)
├── scripts/
│   ├── run_pipeline.sh          # rebuild dss.db from source Excel files
│   ├── build_apk.sh             # signed-debug-keystore APK build
│   └── render_diagrams.sh       # PlantUML → PNG (via docker or local jar)
├── assets/store/                # Play / App Store listing assets
└── test/                        # unit, widget, golden tests (170+ tests)
```

## Building from source

### Prerequisites

- Flutter 3.38.x (stable channel) — `flutter --version`
- Python 3.10+ — only required if you want to rebuild `assets/data/dss.db`
- Android Studio + SDK (for Android builds) or Xcode (for iOS builds)

### First-time setup

```bash
# 1. Resolve Flutter dependencies
flutter pub get

# 2. Generate localizations
flutter gen-l10n

# 3. (Optional) Rebuild the bundled SQLite DB from MAIL Excel files
#    Requires the 4 source files in data_pipeline/source_files/
PYTHON=python bash scripts/run_pipeline.sh

# 4. Run the app on a connected device or emulator
flutter run
```

### Quality gates (run before every commit)

```bash
dart format --set-exit-if-changed lib test
flutter analyze
flutter test
```

CI runs the same gates on every push — see [`.github/workflows/flutter.yml`](.github/workflows/flutter.yml).

## Data sources

- MAIL Afghanistan (1403 SH): Agronomic table, chemical fertilizer imports, national crop calendar, production & area
- FAO (2020) — Islamic Republic of Afghanistan Soil Atlas
- FAO/IIASA — Agro-Ecological Zoning Atlas, Part 2
- FAO crop rotation guidelines

## License

[MIT](LICENSE) — © 2026 Hasib Ahmad Khaliqi.

## Credits

- **Author:** Hasib Ahmad Khaliqi (`hasibahmadkh@gmail.com`)
- **Institution:** Computer Science, Kabul University
