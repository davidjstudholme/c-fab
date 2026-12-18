#!/usr/bin/env bash
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/common.sh"
require_pairs
MODE="${1:-}"
case "$MODE" in
    illumina) LABEL=spades_illumina; EXTRA=() ;;
    hybrid) LABEL=spades_hybrid; require_read "$ONT_DEFAULT"; EXTRA=(--nanopore "$ONT_DEFAULT") ;;
    hybrid-alt)
        [[ $# -eq 2 ]] || { echo "Usage: $0 hybrid-alt /path/to/alternate.fastq.gz" >&2; exit 2; }
        require_read "$2"; LABEL=spades_hybrid_alt; EXTRA=(--nanopore "$2") ;;
    *) echo "Usage: $0 {illumina|hybrid|hybrid-alt /path/to/reads.fastq.gz}" >&2; exit 2 ;;
esac
OUT="assemblies/$LABEL"
mkdir -p assemblies logs results
# Optional matched isolate-mode runs only after inspecting k-mer/coverage evidence.
FLAGS=()
case "${ISOLATE:-0}" in
    0) ;;
    1) FLAGS=(--isolate); OUT="${OUT}_isolate"; LABEL="${LABEL}_isolate" ;;
    *) echo "ISOLATE must be 0 or 1" >&2; exit 2 ;;
esac
[[ ! -e "$OUT" ]] || { echo "Output exists: $OUT" >&2; exit 1; }
SPADES="$(command -v spades.py || command -v spades)"
CMD=("$SPADES" -1 "$R1" -2 "$R2" "${EXTRA[@]}" "${FLAGS[@]}" -t "$THREADS" -m "$MEM_GB" -o "$OUT")
"$SPADES" --version > "results/${LABEL}_version.txt"
printf '%q ' "${CMD[@]}" > "logs/${LABEL}_command.sh"
printf '\n' >> "logs/${LABEL}_command.sh"
"${CMD[@]}" 2>&1 | tee "logs/${LABEL}.log"
[[ -s "$OUT/contigs.fasta" && -s "$OUT/scaffolds.fasta" ]] || { echo "Expected FASTA files missing" >&2; exit 1; }
printf 'Completed: %s\n' "$OUT"
