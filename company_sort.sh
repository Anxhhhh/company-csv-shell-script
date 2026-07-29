#!/usr/bin/env bash
# company_sort.sh
# Downloads the S&P 500 CSV dataset and extracts/sorts specific columns.

set -euo pipefail

# Configuration
URL="https://raw.githubusercontent.com/datasets/s-and-p-500-companies/refs/heads/main/data/constituents.csv"
OUTPUT_FILE="output.csv"

# Temporary files for cleanup
TMP_CSV=$(mktemp)
TMP_EXTRACT=$(mktemp)
TMP_SORTED=$(mktemp)

# Cleanup function executed on script exit
cleanup() {
    rm -f "$TMP_CSV" "$TMP_EXTRACT" "$TMP_SORTED"
}
trap cleanup EXIT

echo "Checking dependencies..."
for cmd in curl awk sort column mktemp; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Error: Required command '$cmd' is not installed or not in PATH." >&2
        exit 1
    fi
done

echo "Downloading dataset from GitHub..."
if ! curl -sS -f -o "$TMP_CSV" "$URL"; then
    echo "Error: Failed to download the dataset. Please check your network connection or the URL." >&2
    exit 2
fi

if [ ! -s "$TMP_CSV" ]; then
    echo "Error: Downloaded file is empty." >&2
    exit 3
fi

# Check for a valid CSV by looking at the header (first line should contain "Symbol")
if ! head -n 1 "$TMP_CSV" | grep -q "Symbol"; then
    echo "Error: Invalid CSV format downloaded. Expected 'Symbol' in header." >&2
    exit 4
fi

echo "Processing and extracting columns..."
# Using AWK to properly handle CSV fields with commas inside quotes
awk '
BEGIN {
    FS = ""
}
{
    line = $0
    col = 1
    in_quotes = 0
    field = ""
    
    # Parse character by character to handle commas within quotes
    for (i = 1; i <= length(line); i++) {
        c = substr(line, i, 1)
        if (c == "\"") {
            in_quotes = !in_quotes
        } else if (c == "," && !in_quotes) {
            f[col++] = field
            field = ""
        } else {
            field = field c
        }
    }
    f[col] = field
    
    # Clean fields from existing quotes to safely wrap them later
    gsub(/"/, "", f[2])
    gsub(/"/, "", f[5])
    gsub(/"/, "", f[8])
    # Strip carriage returns if present
    gsub(/\r$/, "", f[8])
    
    # We want: 2 (Security), 5 (Headquarters Location), 8 (Founded)
    if (NR == 1) {
        printf "\"%s\",\"%s\",\"%s\"\n", "Company Name", "Headquarters Location", "Founded Year"
    } else {
        printf "\"%s\",\"%s\",\"%s\"\n", f[2], f[5], f[8]
    }
}' "$TMP_CSV" > "$TMP_EXTRACT"

# Sort by Founded Year (ascending)
# Extract header first, then sort the rest and append
head -n 1 "$TMP_EXTRACT" > "$TMP_SORTED"
tail -n +2 "$TMP_EXTRACT" | sort -t ',' -k3,3 >> "$TMP_SORTED"

# Save to output file
cp "$TMP_SORTED" "$OUTPUT_FILE"

# Count processed companies (excluding header)
TOTAL_COMPANIES=$(($(wc -l < "$OUTPUT_FILE") - 1))

echo ""
echo "==============================================================================="
echo "                            S&P 500 COMPANIES                                  "
echo "==============================================================================="
# Format neatly as a table using column command
# We replace "," with | and strip boundary quotes for clean column alignment
sed 's/\",\"/|/g; s/^\"//; s/\"$//' "$OUTPUT_FILE" | column -s '|' -t
echo "==============================================================================="
echo ""
echo "Summary:"
echo "- Total companies processed: $TOTAL_COMPANIES"
echo "- Output file saved to: $(pwd)/$OUTPUT_FILE"
echo "- Execution completed successfully."
echo "==============================================================================="
