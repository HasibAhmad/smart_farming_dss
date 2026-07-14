# Store-listing assets

Placeholders for the Google Play Store and Apple App Store submissions
(CLAUDE.md §10 Phase 14). Files are intentionally absent until the
thesis defense, when the user/agronomist can sign off on final visuals.
The folder structure is fixed so the release pipeline knows where to
look.

## Folder layout

| Path                         | Purpose                                                              |
| ---------------------------- | -------------------------------------------------------------------- |
| `icon/`                      | Adaptive icon source (foreground + background SVG @ 432×432).        |
| `screenshots/`               | Phone screenshots (1080×2340 portrait), one per primary screen.      |
| `listing/short_description.txt` | ≤ 80 chars, in Dari (primary), Pashto, English.                   |
| `listing/full_description.txt`  | ≤ 4000 chars, mirrors the README pitch + thesis context.          |
| `listing/feature_graphic.png`   | 1024×500 PNG used as the Play Store hero banner.                  |

## Required screenshots (minimum 4 per locale)

Capture from the running APK on a Pixel 6 emulator with
`flutter run --release`:

1. Today screen with one farm + planting-week list populated.
2. Fertilizer Planner output card with all blocks visible.
3. Crop Catalog detail page (with calendar mini-widget).
4. Insights → Province Profile.

## Adaptive icon

Use `flutter_launcher_icons` with this `icon/` folder as the source.
The brand seed is `Color(0xFF2E7D32)` (see `lib/app/theme/app_theme.dart`).

## Privacy policy

Required by the Play Store. The current stub lives in the in-app
About blurb (`settingsAboutBody`). A full policy must be drafted and
hosted before submission — see `docs/release-checklist.md`.
