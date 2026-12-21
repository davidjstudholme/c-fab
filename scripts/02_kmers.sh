#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
require_pairs
mkdir -p work/kmers results logs
K="${K:-21}"
[[ "$K" =~ ^[0-9]+$ ]] || { echo "K must be an integer" >&2; exit 1; }
DB="work/kmers/illumina_k${K}.jf"
HIST="results/illumina_k${K}.histo"
[[ ! -e "$DB" && ! -e "$HIST" ]] || { echo "K-mer output already exists; move it before rerunning." >&2; exit 1; }
# Jellyfish reads uncompressed FASTQ; use disposable local scratch to avoid
# relying on seekability of process substitution or masking decompression errors.
TMP="$(mktemp work/kmers/reads.XXXXXX.fastq)"
trap 'rm -f -- "$TMP"' EXIT
gzip -dc -- "$R1" "$R2" > "$TMP"
# Count the exact number of A/C/G/T-only windows in the four-line Illumina
# FASTQ records; reject incomplete counts before accepting a histogram.
EXPECTED="$(awk -v k="$K" '
    NR % 4 == 2 {
        n = split(toupper($0), runs, /[^ACGT]+/)
        for (i = 1; i <= n; i++)
            if (length(runs[i]) >= k) total += length(runs[i]) - k + 1
    }
    END {
        if (NR % 4 != 0) exit 1
        printf "%.0f\n", total
    }
' "$TMP")"
[[ "$EXPECTED" =~ ^[1-9][0-9]*$ ]] || { echo "No valid k-mer windows found in input" >&2; exit 1; }
jellyfish --version > results/jellyfish_version.txt
jellyfish count -C -m "$K" -s 100M -t "$THREADS" -o "$DB" "$TMP" 2>&1 | tee "logs/jellyfish_k${K}.log"
jellyfish stats "$DB" > "logs/jellyfish_k${K}_stats.txt"
OBSERVED="$(awk '$1 == "Total:" {print $2}' "logs/jellyfish_k${K}_stats.txt")"
printf 'expected_acgt_windows\tobserved_total\n%s\t%s\n' "$EXPECTED" "$OBSERVED" > "logs/jellyfish_k${K}_validation.tsv"
if [[ "$EXPECTED" != "$OBSERVED" ]]; then
    printf 'ERROR: expected %s k-mer occurrences but Jellyfish counted %s; preserve DB and logs for diagnosis. No histogram generated.\n' "$EXPECTED" "$OBSERVED" >&2
    exit 1
fi
cp "logs/jellyfish_k${K}_validation.tsv" "results/jellyfish_k${K}_validation.tsv"
jellyfish histo -t "$THREADS" "$DB" > "$HIST.tmp"
mv "$HIST.tmp" "$HIST"
printf 'K-mer histogram: %s\n' "$HIST"
