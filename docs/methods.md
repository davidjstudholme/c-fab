# Methods and analysis record

## Completed: sequencing facility methods and QC documentation (21 December 2026)

The University of Exeter Sequencing Facility project 12388 source records have now been reviewed. See [sequencing_facility_12388.md](sequencing_facility_12388.md) for the detailed, sample-specific library preparation, sequencing, bioinformatics, QC and composition screens, source filenames, discrepancies and draft Methods wording. Illumina libraries used half-volume NEBNext Ultra II FS (30 ng DNA; five PCR cycles), NovaSeq X 25B 2 × 150 bp flowcell 25FWHTLT4 (X0146), and DRAGEN 4.4.12 demultiplexing/adapter removal. ONT libraries used SQK-RBK114.96 and FLO-PRO114M PBM97466, SUP v5.2.0 400 bases/s (Dorado 1.3.2), Dorado CLI 1.2.0+f9443bb8 trimming and Filtlong 0.3.1 (minimum length 500 bp). The Illumina FASTQC counts and ONT NanoPlot length statistics match local input statistics. Facility short-read composition screening assigned 950 of 1,000 records to C. fabianii; the ONT chart had 1,137 no-hit records out of 1,163 and warrants investigation. Do not treat these as definitive taxonomy or culture purity results. The full report details remaining uncertainties.

## Completed: input data assessment (18 December 2026)

An environmental fungal isolate provisionally designated C_fab was sequenced using Illumina paired-end and Oxford Nanopore sequencing. Input filenames indicate sequencing project 12388, Illumina sample S629 and Nanopore identifier PBM97466. The facility methods and core settings are confirmed in the linked report above; isolation metadata, upstream DNA extraction and some exact pipeline settings remain outstanding.

At the Linux server, the three FASTQ files were linked into the repository root as symbolic links, without copying or committing read data. The paired Illumina FASTQ files contained 6,819,866 reads each, with 934,084,524 and 934,981,138 bases respectively. The available trimmed/filtered Nanopore FASTQ contained 1,163 reads totalling 3,596,372 bases (read N50 4,851 bp; longest read 34,074 bp). These statistics were obtained using `seqkit stats -a -T *.fastq.gz | tee read_stats.tsv` (SeqKit version not yet recorded for the original run). The reported core metrics are transcribed into [read_yield_reported.tsv](../results/read_yield_reported.tsv); the terminal transcript was incomplete for some quality fields, which are not transcribed. Matching mate counts alone do not establish pairing or read quality.

Relative to the approximately 12.3 Mb published same-species reference, nominal coverage is ~152× Illumina and ~0.29× filtered Nanopore, before correction for non-target DNA. The actual nuclear genome size and ploidy remain unresolved. The pre-Filtlong pass FASTQ was recovered on 23 December 2026 (6,238 reads, 4,366,680 bases; ~0.36× nominal coverage), confirming severe yield limitation even before additional trimming/filtering. See [facility documentation and filtering comparison](sequencing_facility_12388.md). The filtered data remain the input for completed assemblies; the pass reads are intended for SRA.

## Completed: assemblies and k-mer profiling (19–21 December 2026)

Three SPAdes assemblies were produced: standard Illumina-only, Illumina with `--isolate`, and standard hybrid. See [assembly comparison](assembly_comparison_2026-12-21.md) for reported statistics and interpretation. The standard Illumina assembly is the provisional baseline; no final assembly has been selected. The owner's species identification and comparative references are recorded in [species_reference_genomes.md](species_reference_genomes.md).

Canonical 21-mers were counted from both Illumina mates using Jellyfish 2.3.1 (`THREADS=8 bash scripts/02_kmers.sh`). An earlier incomplete database was rejected and the corrected spectrum committed in 6281066. The count of valid ACGT windows independently calculated from the inputs matched the Jellyfish total exactly (1,593,398,719; 34,624,221 distinct k-mers). See [histogram](../results/illumina_k21.histo) and [validation](../results/jellyfish_k21_validation.tsv). Peaks at multiplicities 55 and 110 are consistent with a heterozygous diploid model but not diagnostic of ploidy.

GenomeScope was run in `c-fab-genomescope` using Bioconda package `genomescope2` 2.1.0 (build `py313r44hdfd78af_0`; executable reports GenomeScope 2.0):

```bash
conda activate c-fab-genomescope
genomescope2 -i results/illumina_k21.histo -o results/genomescope_diploid -k 21 -p 2
genomescope2 -i results/illumina_k21.histo -o results/genomescope_haploid -k 21 -p 1
```

Both runs converged; the original summaries, model and progress files and plots are archived in commit 086be19.

| Model output | Diploid (p=2) | Haploid (p=1) |
|---|---:|---:|
| Heterozygosity | 0.455383–0.471877% | 0% (fixed by assumption) |
| Estimated haploid genome length (bp) | 13,929,555–13,945,067 | 13,040,601–13,079,050 |
| Repeat length (bp) | 2,472,026–2,474,778 | 2,253,231–2,259,875 |
| Unique length (bp) | 11,457,530–11,470,288 | 10,787,370–10,819,176 |
| Model fit | 86.4069–93.8397% | 84.3958–92.3408% |
| Model-estimated read error | 0.077878% | 0.40361% |
| Coverage parameter | 56.2 | 112 |

- Diploid: [summary](../results/genomescope_diploid/summary.txt), [linear plot](../results/genomescope_diploid/linear_plot.png), [log plot](../results/genomescope_diploid/log_plot.png).
- Haploid: [summary](../results/genomescope_haploid/summary.txt), [linear plot](../results/genomescope_haploid/linear_plot.png), [log plot](../results/genomescope_haploid/log_plot.png).

The diploid fit gives a point estimate of 0.464% heterozygosity, equivalent to approximately 64,700 heterozygous positions (one per 215 bp on average) under the fitted model, not a directly observed SNP count. The paired peaks and lower model-inferred read error support investigating diploidy, but model fit ranges overlap and the models assume rather than establish ploidy. A mixed culture, paralogy and other genomic complexities could contribute to the spectrum. Mapping-based estimates, allele-balance and depth assessment and potentially independent ploidy measurement are needed. The very low long-read yield is inadequate for general genome-wide phasing. See Ranallo-Benavidez et al. (2020), https://doi.org/10.1038/s41467-020-14998-3.

## Deferred analyses (project paused 21 December 2026)

1. Reproduce read statistics with a recorded SeqKit version; inspect Illumina FastQC reports for quality, adapter content and overrepresented sequences. Assess whether further preprocessing is needed, keeping identical paired inputs for the initial controlled comparison.
2. On resumption, review the completed GenomeScope model plots and assess independent Illumina mapping and variant allele balance, callable nuclear SNP density, depth and possible loss of heterozygosity. Consider Smudgeplot and independent ploidy assessment where appropriate.
3. Review existing assembly outputs and BUSCO results (BUSCO was last reported running; no final results supplied). Further assembly experiments are deferred.
4. If earlier Nanopore data become available, quantify their yield and quality, then optionally run a third assembly using a documented, appropriately filtered alternative. Do not change the Illumina inputs during this comparison.
5. Compare contigs and scaffolds separately, recording length distributions (including a common >=500 bp threshold for comparisons), N50, total length, gap counts, BUSCO completeness and duplication with a consistent lineage/database release, Illumina coverage and mapping, and Nanopore support for any new joins. Assess contamination by taxonomy, GC and read depth; examine mitochondrial sequences separately. Do not remove contigs just for unusual GC or coverage. Decide assembly choice using structural support and completeness as well as contiguity.
6. Establish fungal taxonomic identity (e.g. ITS/LSU and appropriately curated references), then select lineage-specific BUSCO datasets and assess possible heterozygosity/haplotigs. Confirm metadata before naming the isolate more specifically.
7. Record final input checksums, exact software versions, database releases, command lines, QC decisions, and any assembly changes for manuscript preparation.

## Software references / documentation

- SeqKit: https://bioinf.shenwei.me/seqkit/
- SPAdes: https://ablab.github.io/spades/ (including hybrid assembly and isolate mode)
- Jellyfish: https://github.com/gmarcais/Jellyfish
- GenomeScope 2.0: https://github.com/tbenavi1/genomescope2.0
- FastQC: https://www.bioinformatics.babraham.ac.uk/projects/fastqc/
- QUAST: https://quast.sourceforge.net/
- BUSCO: https://busco.ezlab.org/

Add formal citations and exact versions after execution. This record describes planned analyses separately from completed work; it is not yet a final manuscript Methods section.
