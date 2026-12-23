# C_fab fungal genome assembly

Investigation of heterozygosity and ploidy-related genomic patterns in the environmental yeast isolate C_fab, reported by the project owner as *Cyberlindnera fabianii* (see [species and reference genomes](docs/species_reference_genomes.md)). De novo assembly supports the investigation; sequence-based identity, culture purity and ploidy are not independently established.

**Status: paused 21 December 2026.** Initial assemblies and validated k-mer profiling are complete. SRA deposition is being prepared (23 December 2026).

## Preliminary findings

- Illumina paired-end reads provide 1,869,065,662 bases (6,819,866 read pairs); filtered Oxford Nanopore reads provide 3,596,372 bases (1,163 reads), too little for reliable genome-wide phasing.
- Validated Illumina 21-mer spectrum shows peaks near 55 and 110.
- GenomeScope 2.0 (Bioconda package 2.1.0) estimates heterozygosity of approximately **0.464% under the diploid model**, with an estimated haploid length of 13.94 Mb. The haploid model estimates 13.06 Mb. Model fit ranges overlap, so independent validation is needed; these are not direct measurements of ploidy or heterozygous SNPs.
- Standard Illumina SPAdes is the provisional assembly baseline; hybrid and isolate-mode assemblies did not improve contiguity. No final assembly is selected.

## Biological question

A historical taxonomic account (Kurtzman, 2011) describes the species as heterothallic with only haploid natural isolates known at that time. A stable, genuinely heterozygous diploid isolate would therefore be scientifically interesting if confirmed. This is a working hypothesis, not an established ploidy or novelty claim. See [biological context and validation plan](docs/heterozygosity_biological_context.md).

## Results and documentation

- [Validated k-mer spectrum](results/illumina_k21.histo) and [count validation](results/jellyfish_k21_validation.tsv)
- [Diploid GenomeScope output](results/genomescope_diploid/summary.txt) and [plot](results/genomescope_diploid/linear_plot.png)
- [Haploid GenomeScope output](results/genomescope_haploid/summary.txt) and [plot](results/genomescope_haploid/linear_plot.png)
- [Read manifest](manifests/reads.tsv) and [SRA submission file manifest and checksums](manifests/sra_submission.tsv) and [reported read statistics](results/read_yield_reported.tsv)
- [Initial assembly comparison](docs/assembly_comparison_2026-12-21.md)
- [Methods and analysis record](docs/methods.md)
- [Exeter Sequencing Facility project 12388: library preparation, sequencing and sample QC](docs/sequencing_facility_12388.md)
- [Roadmap](ROADMAP.md) and [handover/restart point](HANDOVER.md)

Run the workflow on Linux with the three input FASTQ symlinks at repository root. Raw reads, assembly FASTAs and intermediate files remain local. The repository tracks scripts, small summary tables, plots and documentation; no sequencing reads are committed.

When the project resumes, prioritise independent short-read evidence of heterozygosity (allele balance, callable SNP density and depth) and review any completed BUSCO results before considering additional sequencing or assembly.
