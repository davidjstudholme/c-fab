# Exeter Sequencing Facility — project 12388: C_fab library preparation, sequencing and QC

Compiled 21 December 2026 from the facility's uploaded project documentation. This record covers only C_fab (Illumina S629; Nanopore PBM97466); the original multi-sample reports and correspondence are retained privately, not committed. Dates, numerical values and software versions below are facility-reported unless identified as local results or interpretations.

## Source documents reviewed

| Source filename | Relevant evidence |
|---|---|
| `12388_EXSQ_SOP034_NEBNext__Ultra__FS_II_DNA_Library_Prep_Kit_for_Illumina_v3 (1).xlsx` | Completed Half Reaction <50ng worksheet, sample G7; Upload to LIMS and pooling worksheets; SOP version 3 |
| `12388-short-reads-dragen-bioinformatics (1).md` | Sequencer, flowcell, processing and QC methods |
| `12388_X0146_sequencing_qc (1).html` | MultiQC 1.31 general statistics, sample-specific FastQC/fastp values and QC module statuses |
| `12388_X0146_krona (1).html` | Illumina composition screen, dataset 12388_C_fab_S629 |
| `12388-long-reads-bioinformatics.md` | Nanopore library, basecalling, adapter trimming, filtering and QC |
| `P0272_261208_12388_nanoplot_summary.csv` | C_fab-specific NanoPlot metrics |
| `P0272_261208_12388_nanoplot_output_by_sample.html` | Sample-labelled graphical NanoPlot report (sample presence confirmed; plots not quantitatively digitised) |
| `P0272_261208_12388_krona.html` | Nanopore composition screen, dataset 12388_C_fab_PBM97466 |
| Facility delivery notification and accompanying correspondence, 17 December 2026 | Long-read delivery; low-quality/low-yield samples discussed at project level, cause still unconfirmed |

The supplied files with suffix "(1)" are later uploaded copies; the other versions have matching reported file sizes, but their byte identity was not verified. Only sample-relevant details are reproduced. No personal correspondence, portal URLs, full project workbook or unrelated sample data are included.

## Illumina library preparation

University of Exeter Sequencing Facility, internal SOP EXSQ_SOP034 v3 (NEBNext Ultra II FS DNA Library Prep Kit for Illumina, E7805; the workbook also references the E6177 manual). Version revision dated 4 June 2025. The completed worksheet is **Half Reaction <50ng**; do not substitute the unfilled full- or quarter-reaction templates. The preparation date is recorded as `12/2/26` (consistent with 2 December 2026 given the subsequent pooling label, but confirm date format before publication).

- C_fab input: 20 ng/µL, 1.5 µL DNA plus 11.5 µL 0.1× TE, i.e. 30 ng in 13 µL.
- Enzymatic fragmentation/end repair in a 17.5 µL reaction: 4.5 µL master mix (3.5 µL FS reaction buffer, 1 µL FS enzyme mix); 37°C for 8 min, then 65°C for 30 min, followed by 4°C hold.
- Adapter ligation: adapter diluted 1:10 (working concentration 1.5 µM); 1.25 µL diluted adapter, 15 µL Ultra II Ligation Master Mix, 0.5 µL enhancer; 20°C for 15 min. USER enzyme (1.5 µL) treatment at 37°C for 15 min.
- Bead purification at 0.8× following ligation and PCR, with two 80% ethanol washes and 0.1× TE elution. The batch header records Omega Magbind beads, while the SOP step text generically refers to AMPure beads; confirm actual product if necessary.
- NEBNext unique dual indexes: 5 µL indexes, 12.5 µL Ultra II PCR master mix, and 7.5 µL cleaned library in 25 µL total. Five PCR cycles recorded: initial 98°C 30 s, cycles of 98°C 10 s and 65°C 75 s, final 65°C 5 min. Indexes for C_fab: i7 7-474 (CTATTCGT), i5 5-426 (AGCATTGT), recorded orientations as supplied in LIMS; do not infer sequencer i5 orientation.
- Worksheet indicates Bio-Rad PCR apparatus, batch-level D1000 TapeStation size checks and Quantifluor dsDNA quantification guidance for batches larger than 48. No C_fab-specific TapeStation trace/size result was verified; the C_fab LIMS row has accepted concentration 25.7 and the pooling row also records 25.7, weight 1 and amount 1.3. Pooling sheet primary target 5 nM in 400 µL provides the context for interpreting pool concentration and volume as nM and µL, respectively. Actual final pool concentration is not filled in. Pool label `12388 illumina 261203`. C_fab library group l1. Worksheet plate identifier discrepancy (batch header/LIMS 361, post-PCR cleanup cell 631) is not resolved.
- The DNA extraction procedure, upstream culture purity, input DNA integrity and extraction date were not provided.

## Illumina sequencing and read preprocessing

- Illumina NovaSeq X platform, 25B flowcell **25FWHTLT4**, paired-end 2 × 150 bp, ESF run **X0146**.
- Online DRAGEN **4.4.12** for demultiplexing and adapter removal (facility notes). The delivered FASTQs are therefore adapter-trimmed, not untouched instrument reads.
- fastp **0.23.4** used for insert-size estimation and QC only; do not claim fastp filtering was applied to the delivered assembly input. The MultiQC report explicitly describes sampled reads for fastp read-filtering and insert-size plots.
- FastQC **0.12.1**, FastQ Screen **0.16.0** for contamination screening, and MultiQC **1.31** for aggregation.
- BLASTn **2.11.0+** (build 14 June 2021), against NCBI nt database downloaded 6 April 2020; KronaTools **2.7.1** for composition visualisation. Facility methods describe a subsample of 10,000 reads; actual C_fab Krona root count is 1,000 (see below). This discrepancy is unresolved and must not be silently corrected.

### C_fab-specific Illumina QC

Values extracted from the General Statistics table of the facility MultiQC report (sample labels `12388_C_fab_S629_R1_001`, `12388_C_fab_S629_R2_001`). Counts reconcile exactly with SeqKit results from the Linux inputs.

| FastQC metric | R1 | R2 |
|---|---:|---:|
| Sequences | 6,819,866 | 6,819,866 |
| Mean length (bp) | 136.965 | 137.097 |
| Median length (bp) | 149 | 149 |
| GC (%) | 43 | 43 |
| Estimated duplicate reads (%) | 22.177 | 21.936 |
| Failed modules (%) | 27.273 | 27.273 |

Both mates passed basic statistics, per-base quality, per-sequence quality scores and per-base N content; both failed per-tile quality, per-base sequence content and per-sequence GC content, and both warned for sequence-length distribution. The report's failed-module fraction corresponds to three of eleven modules. These warnings require review in context, not automatic read rejection; per-base sequence-composition bias and GC-distribution departures are not proof of contamination.

| fastp sampled-QC metric | Value |
|---|---:|
| Reads passing filter | 199,030 |
| Reads passing filter (%) | 99.515 |
| Q30 rate after filtering (%) | 96.88 |
| Q30 bases after filtering | 26,191,230 |
| Post-filtering GC (%) | 43.1297 |
| Duplication before filtering (%) | 2.307 |
| Adapter-trimmed reads (%) | 0.438 |
| Mean R1/R2 lengths before filtering (bp) | 135 / 136 |

The 199,030 surviving reads and 99.515% survival imply 200,000 sampled reads. These metrics describe the fastp QC sample (not the 13.64 million delivered reads), and its duplication estimate is not directly comparable with whole-file FastQC duplication. Exact fastp insert-size distribution/estimate, FastQ Screen reference-specific percentages and other unextracted plot-level values remain to be recovered from the original interactive MultiQC report; the report modules and versions are confirmed, but no unverified plot values are reported.

## Nanopore sequencing and processing

- Oxford Nanopore Rapid Barcoding Kit **SQK-RBK114.96** (facility calls it a rapid adapter ligation kit).
- FLO-PRO114M flowcells PBM97466 and PBM98794 at project level; C_fab dataset is **PBM97466**, run **P0272_261208_12388**. Do not infer a different flowcell assignment. Facility note gives flowcell model but not exact instrument hardware configuration or sequencing duration.
- On-instrument super-accurate (SUP) basecalling model v5.2.0, 400 bases/s, Dorado Server **7.13.9** (Dorado **1.3.2**).
- Adapter removal with Dorado CLI **1.2.0+f9443bb8**.
- Removal of reads shorter than 500 bp with Filtlong **0.3.1**. Additional demultiplexing settings, basecalling pass threshold, exact model identifier and full commands were not supplied; no extra filtering options are assumed.
- NanoPlot **1.43.0** for read QC. BLASTn **2.11.0+** against NCBI nt dated 6 April 2020. The notes describe a 1,000-read subsample for composition, although the C_fab Krona root counts all 1,163 reads. Confirm actual selection procedure before publication.

### C_fab-specific Nanopore QC

NanoPlot summary row `12388_C_fab_PBM97466` reports the following; the CSV rounds count to 1 thousand and bases to 4 million. Exact count and bases below are from the local SeqKit statistics (consistent with the facility summary, including mean length and N50).

| Metric | Value |
|---|---:|
| Read count (local exact) | 1,163 |
| Total bases (local exact) | 3,596,372 |
| Mean length | 3,092.3 bp |
| Median length | 1,875 bp |
| Read length N50 | 4,851 bp |
| Mean read quality (NanoPlot) | Q22.8 |
| Reads above Q10 (NanoPlot) | 99.8% |
| Bases in reads above Q10 (rounded) | 3.6 Mb |
| Longest read (local) | 34,074 bp |

The CSV header repeats "mean_read_quality"; both columns in C_fab are 22.8, so do not assume the second is a median. Relative to a ~12.3 Mb haploid reference, the filtered long reads provide only ~0.29× nominal coverage. This is a yield limitation, not evidence that the retained reads themselves have poor basecall quality. The 17 December correspondence noted problems for some high-concentration submissions, but it did not establish a sample-specific causal explanation for C_fab. Pre-Filtlong yield has now been recovered (see update below); library-specific input amount, barcode, and DNA integrity/preparation details remain outstanding.

## Facility composition reports: C_fab dataset-specific counts

Extracted from the Krona HTML node count arrays; each chart explicitly lists C_fab as the second dataset, so only its counts were transcribed. Nested taxonomic counts overlap (e.g. species within genus); do not sum them as independent categories.

| Krona node | Illumina S629 (1,000 records) | ONT PBM97466 (1,163 records) |
|---|---:|---:|
| Root (total) | 1,000 | 1,163 |
| No hits | 33 | 1,137 |
| Bacteria | 0 | 17 |
| Fungi | 964 | 9 |
| Cyberlindnera (genus, historical name) | 953 | 9 |
| Cyberlindnera fabianii | 950 | 4 |

The ONT genus count also includes five reads assigned to *C. saturnus*. Thus the short-read screen strongly supports the reported species identity (95% of sampled records assigned to *C. fabianii*, as named in the 2020 reference database). In contrast, the ONT chart is dominated by no-hit records (97.76%); the 17 bacterial assignments represent ~1.46% of all records, and species-level ONT calls are sparse. This unexpected classification disparity warrants review of original BLAST output, database and pipeline settings, particularly since the old nt database and undocumented sampling/assignment behaviour can bias counts. These chart assignments are not proof of culture purity, sequence-confirmed species identity, mixed infection, or absolute contamination proportion; absence of bacterial hits in a small Illumina subsample is not proof of no contamination. Verify by mapping to current references and read/contig-level taxonomic assessment on resumption.

## Manuscript-ready draft (methods, pending confirmation of outstanding fields)

DNA libraries for Illumina sequencing were prepared at the University of Exeter Sequencing Facility using the NEBNext Ultra II FS DNA Library Prep Kit (half-volume reaction; 30 ng DNA input), including enzymatic fragmentation/end repair, unique dual indexing, bead clean-up and five PCR amplification cycles. Paired-end 150-bp reads were generated on an Illumina NovaSeq X 25B flowcell. Demultiplexing and adapter removal used DRAGEN 4.4.12. Read quality and library composition were evaluated using FastQC 0.12.1, fastp 0.23.4 (QC and insert-size estimation only), and FastQ Screen 0.16.0, with results aggregated by MultiQC 1.31. ONT libraries were generated using SQK-RBK114.96 and sequenced on a FLO-PRO114M flowcell. On-instrument basecalling used the super-accurate v5.2.0 400 bases/s model (Dorado Server 7.13.9, Dorado 1.3.2); adapters were removed using Dorado CLI 1.2.0+f9443bb8 and reads shorter than 500 bp removed using Filtlong 0.3.1. Read statistics were assessed using NanoPlot 1.43.0. Facility composition screening used BLASTn 2.11.0+ against the April 2020 NCBI nt database. Exact composition-sampling parameters should be confirmed before writing the final manuscript Methods.

## Method references

- Chen et al. 2018, fastp: https://doi.org/10.1093/bioinformatics/bty560
- FastQC: https://www.bioinformatics.babraham.ac.uk/projects/fastqc/
- Wingett & Andrews 2018, FastQ Screen: https://doi.org/10.12688/f1000research.15931.2
- Ewels et al. 2016, MultiQC: Bioinformatics 32:3047–3048.
- Camacho et al. 2009, BLAST+: BMC Bioinformatics 10:421.
- Ondov et al. 2011, Krona: BMC Bioinformatics 12:385.
- Software versions and protocols above are from the facility project notes, not independently rerun.

## Recovery of pre-Filtlong pass reads (23 December 2026)

The owner recovered `12388_C_fab_PBM97466_pass.fastq.gz` from the facility and compared it with the original assembly input using `seqkit stats -a -T`. This is a basecalled pass-read FASTQ, not raw signal or all reads including failed basecalls. The filename and facility workflow indicate it precedes additional Dorado trimming and Filtlong; exact upstream pass settings are not known.

| Metric | Pass reads (before additional trimming/filtering) | dtrim + Filtlong |
|---|---:|---:|
| Read count | 6,238 | 1,163 |
| Bases | 4,366,680 | 3,596,372 |
| Minimum length (bp) | 71 | 500 |
| Mean length (bp) | 700.0 | 3,092.3 |
| Median length (bp) | 112 | 1,875 |
| Longest read (bp) | 34,193 | 34,074 |
| N50 length (bp) | 3,828 | 4,851 |
| Q20 bases (%) | 84 | 92 |

Combined trimming and filtering reduced read count by 5,075 (81.36%) and bases by 770,308 (17.64%); the latter includes bases lost through trimming, so cannot be attributed entirely to removing short reads. The pre-filter reads provide only ~0.36× nominal coverage of a 12.3 Mb reference (vs ~0.29× after filtering). Consequently, recovery does not materially change the long-read phasing limitation. No additional assembly was run. Local SeqKit output for the filtered file was truncated in the terminal transcript; do not infer unreported quality fields. Exact local TSV: `results/ont_filtering_comparison.tsv`.

For SRA, the minimally processed pass FASTQ is the proposed ONT file; the two facility-delivered DRAGEN-trimmed Illumina mates comprise the other experiment. All three passed gzip integrity validation and MD5 checksums were recorded by the owner (see [submission manifest](../manifests/sra_submission.tsv)). This does not establish read pairing or confirm taxonomy. BioProject/BioSample metadata, release date, upload and accessions remain pending. Preserve the filtered dataset as the assembly input, not a duplicate SRA run.

## Outstanding items (project remains paused)

Retain recovered pass ONT reads and retrieve any earlier source QC, extract the remaining sample-level MultiQC/NanoPlot plot data, clarify conflicting composition subsample sizes and ONT no-hit fraction, retrieve exact commands/pass thresholds, confirm library prep dates and bead type, document DNA extraction/isolate provenance, validate input checksums and perform independent species/contamination assessment. Retain raw facility reports privately; record changes in this document when verified. No additional analysis or sequencing was undertaken as part of this documentation update.
