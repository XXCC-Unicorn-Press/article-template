#!/usr/bin/env bash
set -euo pipefail

# Precompile the LaTeX preamble into .aux/preamble.fmt for faster incremental builds.
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

AUX_DIR=".aux"
mkdir -p "$AUX_DIR/memoize"

echo "Precompiling preamble into ${AUX_DIR}/preamble.fmt..."
pdflatex -ini -interaction=nonstopmode -shell-escape -file-line-error \
  -output-directory="$AUX_DIR" -jobname=preamble \
  "&pdflatex" '\def\dumpingpreamble{}\input{main.tex}'
echo "Done: ${AUX_DIR}/preamble.fmt"
