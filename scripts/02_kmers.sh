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
jellyfish --version > results/jellyfish_version.txt
jellyfish count -C -m "$K" -s 100M -t "$THREADS" -o "$DB" "$TMP" 2>&1 | tee "logs/jellyfish_k${K}.log"
jellyfish histo -t "$THREADS" "$DB" > "$HIST.tmp"
mv "$HIST.tmp" "$HIST"
printf 'K-mer histogram: %s\n' "$HIST"
