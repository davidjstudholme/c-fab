# Roadmap

- [x] Create repository and establish three input links locally.
- [x] Quantify data yield; record initial read statistics.
- [x] Protect data with .gitignore; version reproducible workflow and handover.
- [x] Create dedicated assembly environment; explicit export reported locally (review before publishing).
- [ ] Reproduce SeqKit statistics and inspect FastQC; verify source preprocessing and input checksums.
- [ ] Obtain original or adapter-trimmed pre-Filtlong Nanopore reads if possible; do not delay baseline assembly.
- [x] Count 21-mers (Jellyfish k21 histogram generated).
- [ ] Interpret histogram; evaluate genome size, repeat content and ploidy assumptions.
- [x] Run standard Illumina-only and hybrid SPAdes; verify recorded exact versions and commands before write-up.
- [x] Compare Illumina isolate mode and standard assemblies; see [initial comparison](docs/assembly_comparison_2026-12-21.md).
- [ ] Optional: test alternative long-read input if recoverable; defer hybrid isolate mode until completeness and taxonomy are evaluated.
- [ ] Compare completeness, contiguity, mapping support, taxonomy and contamination (QUAST/BUSCO/mapping tools; environments to be added once required).
- [ ] Decide on final assembly and document rationale; record taxonomic identification and isolate provenance.
- [ ] Consider annotation, sequence deposition and manuscript preparation once quality and identity are established.

Do not commit raw read files, symlinks, assembly intermediates or unreviewed draft sequence data. Keep this roadmap and the handover current after each analysis session.
