#!/usr/bin/env bash
set -u

LIST_FILE="${1:-files.txt}"

if [[ ! -f "$LIST_FILE" ]]; then
    echo "List file not found: $LIST_FILE" >&2
    exit 1
fi

while IFS=',' read -r infile state || [[ -n "$infile" ]]; do
    # Skip blank lines and comments
    [[ -z "$infile" || "$infile" == \#* ]] && continue

    if [[ ! -f "$infile" ]]; then
        echo "Skipping (not found): $infile" >&2
        continue
    fi

    # Year is everything before the first underscore in the filename
    base="$(basename "$infile")"
    year="${base:0:4}"
    outfile="${year}_${state// /_}.csv"

    if python3 filter.py "$infile" "$outfile" "$state" "$year"; then
        echo "Wrote $outfile"
    else
        echo "Failed on $infile" >&2
    fi
done < "$LIST_FILE"
