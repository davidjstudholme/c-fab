#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
mkdir -p results
shopt -s nullglob
FASTA=(assemblies/*/contigs.fasta assemblies/*/scaffolds.fasta)
(( ${#FASTA[@]} > 0 )) || { echo "No completed assembly FASTAs found" >&2; exit 1; }
seqkit stats -a -T -j "$THREADS" "${FASTA[@]}" > results/assembly_stats.tsv.tmp
mv results/assembly_stats.tsv.tmp results/assembly_stats.tsv
cat results/assembly_stats.tsv
