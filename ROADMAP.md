# Roadmap

**Status: paused 21 December 2026 at the owner's request.** Completed results are archived. Unchecked items are deferred, not instructions to start new jobs now. See [handover](HANDOVER.md) for the restart point.

Primary objective: investigate heterozygosity and ploidy-related genomic patterns in C_fab; assembly is supporting evidence.

- [x] Create repository and establish three input links locally.
- [x] Quantify data yield; record initial read statistics.
- [x] Protect data with .gitignore; version reproducible workflow and handover.
- [x] Create dedicated assembly environment; explicit export reported locally (review before publishing).
- [x] Recover the facility's project 12388 preparation/QC records, record Illumina and Nanopore methods and C_fab-specific statistics, and reconcile core read yields with local SeqKit reports. See [facility methods and QC](docs/sequencing_facility_12388.md).
- [ ] Confirm input checksums, retrieve remaining plot-level QC, investigate composition screening discrepancies and obtain outstanding DNA extraction/pre-filter long-read information.
- [x] Recover pre-Filtlong pass Nanopore reads and quantify trimming/filtering effects (23 December 2026).
- [x] Validate three intended SRA gzip files and record MD5 checksums in [submission manifest](manifests/sra_submission.tsv).
- [ ] Submit reads to SRA, confirm isolate provenance and release timing, and record BioProject/BioSample/SRR accessions (deposition preparation can proceed independently of paused analysis).
- [x] Count and validate 21-mers (Jellyfish k21 histogram and validation committed in 6281066).
- [x] Fit haploid and diploid GenomeScope models; archive summaries, plots and exact package version. Provisional diploid-model heterozygosity ~0.464%; see [results and caveats](docs/methods.md).
- [ ] On resumption, assess model plots and consider Smudgeplot; independently validate heterozygosity and ploidy.
- [ ] Map short reads to a same-species reference and the provisional de novo assembly; examine variant allele balance, callable heterozygous SNP density, coverage and candidate LOH windows.
- [x] Record historical haploid-isolate description, biological hypothesis and [literature context](docs/heterozygosity_biological_context.md).
- [ ] Confirm species identity and culture provenance; review the MAT locus and complementary mating types.
- [ ] Inventory public raw-read data for independent same-species isolates and compare heterozygosity, allele balance and depth using a common pipeline; review older taxonomic literature to establish novelty.
- [ ] If cultures are available, assess independently purified single-colony isolates and measure DNA content by flow cytometry with suitable controls.
- [ ] Determine whether improved long-read sequencing is needed for haplotype phasing after short-read assessment; consider independent ploidy measurement.
- [x] Run standard Illumina-only and hybrid SPAdes; verify recorded exact versions and commands before write-up.
- [x] Compare Illumina isolate mode and standard assemblies; see [initial comparison](docs/assembly_comparison_2026-12-21.md).
- [ ] Optional: test alternative long-read input if recoverable; defer hybrid isolate mode until completeness and taxonomy are evaluated.
- [ ] Compare completeness, mapping support, taxonomy and contamination (BUSCO last reported running, final results not yet available; other QC deferred).
- [ ] Decide on final assembly and document rationale; record taxonomic identification and isolate provenance.
- [ ] Consider annotation, sequence deposition and manuscript preparation once quality and identity are established.

Do not commit raw read files, symlinks, assembly intermediates or unreviewed draft sequence data. Keep this roadmap and the handover current after each analysis session.
