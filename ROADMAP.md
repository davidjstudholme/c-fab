# Roadmap

- [x] Create repository and establish three input links locally.
- [x] Quantify data yield; record initial read statistics.
- [x] Protect data with .gitignore; version reproducible workflow and handover.
- [ ] Create dedicated assembly environment; record installed versions.
- [ ] Reproduce SeqKit statistics and inspect FastQC; verify source preprocessing and input checksums.
- [ ] Obtain original or adapter-trimmed pre-Filtlong Nanopore reads if possible; do not delay baseline assembly.
- [ ] Count 21-mers and evaluate genome size, repeat content and ploidy assumptions.
- [ ] Run Illumina-only and matched hybrid SPAdes; record versions and commands.
- [ ] Optional: contrast explicit isolate mode or alternative long-read input based on results.
- [ ] Compare completeness, contiguity, mapping support, taxonomy and contamination (QUAST/BUSCO/mapping tools; environments to be added once required).
- [ ] Decide on final assembly and document rationale; record taxonomic identification and isolate provenance.
- [ ] Consider annotation, sequence deposition and manuscript preparation once quality and identity are established.

Do not commit raw read files, symlinks, assembly intermediates or unreviewed draft sequence data. Keep this roadmap and the handover current after each analysis session.
