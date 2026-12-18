#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
require_pairs
require_read "$ONT_DEFAULT"
mkdir -p results work/fastqc logs
seqkit version > results/seqkit_version.txt
seqkit stats -a -T -j "$THREADS" "$R1" "$R2" "$ONT_DEFAULT" > results/read_stats.tsv.tmp
mv results/read_stats.tsv.tmp results/read_stats.tsv
fastqc --version > results/fastqc_version.txt
fastqc --threads 2 --outdir work/fastqc "$R1" "$R2" 2>&1 | tee logs/fastqc.log
printf 'Read statistics: results/read_stats.tsv\nFastQC: work/fastqc/\n'
