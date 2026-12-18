#!/usr/bin/env bash
# Source from the scripts directory; always run relative to the repository root.
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"
R1=12388_C_fab_S629_R1_001.fastq.gz
R2=12388_C_fab_S629_R2_001.fastq.gz
ONT_DEFAULT=12388_C_fab_PBM97466_pass_dtrim_filtlong.fastq.gz
THREADS="${THREADS:-8}"
MEM_GB="${MEM_GB:-32}"
require_read() {
    if [[ ! -f "$1" || ! -r "$1" || ! -s "$1" ]]; then
        printf 'Missing, empty or unreadable input: %s\n' "$1" >&2
        exit 1
    fi
}
require_pairs() {
    require_read "$R1"
    require_read "$R2"
}
