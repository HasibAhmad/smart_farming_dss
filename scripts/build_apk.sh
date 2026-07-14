#!/usr/bin/env bash
# Build a release APK for the thesis defense.
#
# Usage: bash scripts/build_apk.sh [debug|release]
#
# By default produces a release APK signed with Flutter's debug keystore
# (sufficient for the thesis demo). For a Play-Store-ready build, the
# user must supply a production keystore via android/key.properties and
# pass `release` (CLAUDE.md §10 Phase 15: production keystore deferred).
set -euo pipefail

MODE="${1:-release}"
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$REPO_ROOT"

# Ensure the bundled DB exists. If not, run the data pipeline first.
if [[ ! -f assets/data/dss.db ]]; then
  echo "==> assets/data/dss.db missing — running data pipeline first"
  bash scripts/run_pipeline.sh
fi

echo "==> flutter clean"
flutter clean

echo "==> flutter pub get"
flutter pub get

echo "==> flutter gen-l10n"
flutter gen-l10n

echo "==> flutter analyze"
flutter analyze

echo "==> flutter test"
flutter test

case "$MODE" in
  debug)
    echo "==> flutter build apk --debug"
    flutter build apk --debug
    ;;
  release)
    echo "==> flutter build apk --release --split-per-abi"
    # split-per-abi keeps each APK small (≈ 8 MB) for low-end devices on
    # patchy connections — important for the rural Afghan use case.
    flutter build apk --release --split-per-abi
    ;;
  *)
    echo "Unknown mode: $MODE (expected debug|release)" >&2
    exit 2
    ;;
esac

echo
echo "APK output:"
find build/app/outputs/flutter-apk -name '*.apk' -print
