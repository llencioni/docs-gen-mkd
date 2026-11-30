#!/usr/bin/env bash
# Builds docs/output/embedded-architecture.pdf from the markdown files in docs/.
#
# Requirements:
#   - pandoc            (https://pandoc.org)
#   - a LaTeX engine     (xelatex/pdflatex, e.g. via MacTeX/TeX Live)
#   - java + plantuml.jar, to regenerate diagrams from .puml sources
#
# Usage:
#   ./build.sh                 # reuse existing PNGs in docs/images/
#   PLANTUML_JAR=/path/to/plantuml.jar ./build.sh --regen-diagrams

set -euo pipefail

cd "$(dirname "$0")"

if [[ "${1:-}" == "--regen-diagrams" ]]; then
  : "${PLANTUML_JAR:?Set PLANTUML_JAR=/path/to/plantuml.jar to regenerate diagrams}"
  java -jar "$PLANTUML_JAR" -tpng -o ../images docs/diagrams/*.puml
fi

mkdir -p docs/output

pandoc \
  docs/01-title.md \
  docs/02-application-architecture.md \
  docs/03-bsp-architecture.md \
  --from markdown \
  --to pdf \
  --output docs/output/embedded-architecture.pdf \
  --pdf-engine=xelatex \
  --resource-path=docs:docs/images \
  --toc \
  --toc-depth=1 \
  -V geometry:margin=1in \
  -V colorlinks=true

echo "Wrote docs/output/embedded-architecture.pdf"
