#!/usr/bin/env bash
# Render every PlantUML source in docs/diagrams/ to PNG.
#
# Usage:
#   bash scripts/render_diagrams.sh                  # use docker (default)
#   PLANTUML_JAR=/path/to/plantuml.jar bash ...      # use a local jar
#
# The PNGs sit next to their .puml source so the docs can reference them
# with relative paths. Re-running is idempotent — PlantUML overwrites
# existing PNGs in place.
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DIAG_DIR="$REPO_ROOT/docs/diagrams"

shopt -s nullglob
sources=("$DIAG_DIR"/*.puml)
if [[ ${#sources[@]} -eq 0 ]]; then
  echo "No .puml files found in $DIAG_DIR" >&2
  exit 1
fi

if [[ -n "${PLANTUML_JAR:-}" ]]; then
  echo "==> Rendering with local jar: $PLANTUML_JAR"
  java -jar "$PLANTUML_JAR" -tpng -o "$DIAG_DIR" "${sources[@]}"
elif command -v docker >/dev/null 2>&1; then
  echo "==> Rendering with docker (plantuml/plantuml-server)"
  docker run --rm \
    -v "$DIAG_DIR":/work \
    -w /work \
    plantuml/plantuml -tpng *.puml
else
  echo "Neither PLANTUML_JAR nor docker is available." >&2
  echo "Install plantuml.jar (https://plantuml.com/download) and re-run:" >&2
  echo "  PLANTUML_JAR=/path/to/plantuml.jar bash scripts/render_diagrams.sh" >&2
  exit 2
fi

echo
echo "Generated PNGs:"
ls -1 "$DIAG_DIR"/*.png
