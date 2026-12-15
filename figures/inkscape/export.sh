#!/usr/bin/env bash
set -euo pipefail

function export_svg_to_pdf() {
    local file="$1"
    local svg="${file%.*}.svg"
    local pdf="${file%.*}.pdf"
    if [[ ! -f "$pdf" || "$svg" -nt "$pdf" ]]; then
        echo "Exporting $svg to $pdf..."
        inkscape "$svg" --export-type=pdf --export-filename="$pdf"
    else
        echo "Skipping $svg, PDF is up to date."
        return
    fi
}

if [ $# -eq 0 ]; then
    DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

    find "$DIR" -maxdepth 1 -type f -name '*.svg' -print0 |
    while IFS= read -r -d '' svg; do
        export_svg_to_pdf "$svg"
    done
else
    for svg in "$@"; do
        export_svg_to_pdf "$svg"
    done
fi
