# Methods and analysis record

## Completed: input data assessment (18 December 2026)

An environmental fungal isolate provisionally designated C_fab was sequenced using Illumina paired-end and Oxford Nanopore sequencing. Input filenames indicate sequencing project 12388, Illumina sample S629 and Nanopore identifier PBM97466. Facility, instrument models, library preparation, isolation metadata, basecaller, trimming and filtering settings require verification from sequencing reports or laboratory records; do not infer them solely from filenames.

At the Linux server, the three FASTQ files were linked into the repository root as symbolic links, without copying or committing read data. The paired Illumina FASTQ files contained 6,819,866 reads each, with 934,084,524 and 934,981,138 bases respectively. The available trimmed/filtered Nanopore FASTQ contained 1,163 reads totalling 3,596,372 bases (read N50 4,851 bp; longest read 34,074 bp). These statistics were obtained using `seqkit stats -a -T *.fastq.gz | tee read_stats.tsv` (SeqKit version not yet recorded for the original run). The reported core metrics are transcribed into [read_yield_reported.tsv](../results/read_yield_reported.tsv); the terminal transcript was incomplete for some quality fields, which are not transcribed. Matching mate counts alone do not establish pairing or read quality.

At 40 Mb hypothetical genome size, nominal coverage is 46.7× Illumina and 0.09× Nanopore prior to correction for non-target DNA. The actual nuclear genome size and ploidy are unknown. A search for files matching C_fab in the Nanopore preprocessing directory located only the filtered file; earlier data may exist elsewhere.

## Planned (not yet performed)

1. Reproduce read statistics with a recorded SeqKit version; inspect Illumina FastQC reports for quality, adapter content and overrepresented sequences. Assess whether further preprocessing is needed, keeping identical paired inputs for the initial controlled comparison.
2. Count canonical 21-mers from both mates using Jellyfish (hash size 100 million; initial setting). Examine the abundance histogram and fit GenomeScope 2.0 if interpretable. Document fitted ploidy, model fit and uncertainty; avoid interpreting mixtures or low coverage as definitive heterozygosity.
3. Assemble paired Illumina reads de novo with SPAdes (standard isolate/genomic assembly mode, no explicit `--isolate` flag initially, automatic k-mer selection and default error correction). Run a matched hybrid assembly with `--nanopore` supplying the filtered long reads. If coverage and sample purity support explicit isolate mode, trial it in matched comparisons. Do not treat the sparse long-read dataset as sufficient for standalone long-read assembly.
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
