# Handover — C_fab

Updated 2026-12-21. **PAUSED at the owner's request.** Three SPAdes assemblies, validated Jellyfish k21 counting and haploid/diploid GenomeScope fits are complete. The key result is model-based evidence for heterozygosity (~0.464% assuming diploidy), not confirmation of ploidy or within-cell heterozygosity. Both GenomeScope output directories (including plots and model summaries) are preserved in commit 086be19. See [methods and results](docs/methods.md) and [assembly comparison](docs/assembly_comparison_2026-12-21.md). Standard Illumina assembly remains the provisional baseline; biological completeness is unresolved.

**Restart point:** no new analyses are required during the pause. BUSCO was last reported running; its results have not been supplied or interpreted. Retain outputs if it finishes. When resuming, inspect GenomeScope plots and BUSCO results, then test heterozygosity using Illumina mapping, allele balance, callable SNP density and depth. Pre-filter pass reads have now been recovered but still lack sufficient depth; seek better long-read data only if needed for phasing. Preserve local reads, assemblies and logs; do not rerun completed steps.

## SRA deposition preparation (23 December 2026)

The pre-Filtlong ONT pass FASTQ has been recovered (6,238 reads, 4,366,680 bases; ~0.36× nominal coverage). Comparison and interpretation are recorded in [facility documentation](docs/sequencing_facility_12388.md). Three intended SRA files have passed gzip integrity checks; exact filenames, counts and MD5 values are in [SRA manifest](manifests/sra_submission.tsv). Use one BioSample and two distinct WGS experiments if the same single isolate supplied both libraries: paired-end Illumina (two files) and single-end ONT pass reads (one file). Do not deposit filtered ONT as an independent experiment. Confirm BioSample provenance, any existing accessions, exact instrument, and desired release date before submission; record accessions when assigned. No upload or submission has yet been confirmed. The analysis remains paused.

## Biological context and future research

A historical species account from Kurtzman (2011) describes the species as heterothallic and reports that natural isolates known then were haploid. The potential heterozygosity signal motivates testing whether C_fab is a stable heterozygous diploid and whether this occurs in other natural isolates. See [biological context, references and prioritised validation plan](docs/heterozygosity_biological_context.md). First assess bulk-read allele balance and depth, culture purity and sequence-based species identity; then compare the MAT region, publicly available reads from other isolates, and, if feasible, independently purified colonies and flow cytometry. No priority claim is warranted yet. The project remains paused.

## Historical first session

```bash
cd ~/PROJECTS/c-fab
git status -sb
git pull --ff-only
git check-ignore -v -- *.fastq.gz
ls -lhL -- *.fastq.gz
nproc
free -h
df -h .
conda env create -f environments/assembly.yml
conda activate c-fab-assembly
conda list --explicit > results/assembly_environment_linux_explicit.txt
THREADS=8 bash scripts/01_read_qc.sh
cat results/read_stats.tsv
```

If any FASTQ symlink is already tracked, stop and review `git ls-files -- '*.fastq.gz'` before committing; .gitignore cannot untrack an existing file. Never force-add reads. If using an existing environment, record it separately and ensure the required tools are available.

Check available RAM, CPU and disk, and change the resource limits to suit the server and other jobs. Defaults are 8 threads and 32 GB SPAdes RAM limit, not a statement of the server's capacity. Do not run two jobs simultaneously unless there is sufficient aggregate memory. Use a persistent terminal session (e.g. tmux) for long jobs.

## Historical assembly commands

```bash
# Local scratch for uncompressed reads and Jellyfish database: allow several GB.
THREADS=8 bash scripts/02_kmers.sh
# After reviewing QC/coverage, run the initial baseline.
THREADS=8 MEM_GB=32 bash scripts/03_assemble.sh illumina
# Run after baseline (or parallel only if resources permit).
THREADS=8 MEM_GB=32 bash scripts/03_assemble.sh hybrid
bash scripts/04_assembly_stats.sh
```

For a pre-Filtlong alternative, first record provenance and compute SeqKit stats, then run `bash scripts/03_assemble.sh hybrid-alt /path/to/alternate.fastq.gz`. For explicit isolate mode, use `ISOLATE=1` on both matched branches; the outputs get separate names. Scripts refuse to overwrite existing assembly directories; preserve failed outputs and inspect logs before rerunning.

Inspect FastQC HTML reports in work/fastqc; the k-mer histogram is results/illumina_k21.histo. Evaluate GenomeScope model fit rather than assuming ploidy. Share the read statistics, histogram, summary assembly statistics and any errors in the next discussion. Before committing, use `git status --short` and stage only intended small text outputs, not raw reads or intermediate files. The exact environment export is useful for repeatability; inspect it for any local/private URLs before publishing. Detailed log files stay local; preserve the SPAdes params/log, and summarise exact executed command/parameters in docs/methods.md without private paths.

Future steps: QUAST, BUSCO, read mapping and taxonomic screening; add scripts after reviewing the assemblies. Defer hybrid isolate mode pending these assessments. No final assembly or independent sequence-based species determination is claimed. The project owner identifies C_fab as Cyberlindnera fabianii (NCBI current name Petasospora fabianii); see [species and reference genomes](docs/species_reference_genomes.md). Target a compatible Saccharomycetes BUSCO lineage and compare to the published and type-material references. Preserve all original assemblies.

## Sequencing Facility documentation

The project 12388 facility records have been reviewed and summarised in [sequencing_facility_12388.md](docs/sequencing_facility_12388.md), including the completed Illumina library-preparation worksheet, NovaSeq X and ONT sequencing/processing protocols with exact software versions, sample-specific FastQC/fastp and NanoPlot statistics, and both Krona composition screens. Core facility read counts/lengths reconcile with local SeqKit. An Illumina screen assigned 950/1,000 records to C. fabianii, but the ONT screen reported 1,137/1,163 no hits and sparse taxonomic assignments. The nominal subsampling sizes in facility notes differ from the Krona counts. When resuming, review these findings against current reference mapping and verify the outstanding fields listed in that document. Original reports and unrelated sample data are retained privately; only C_fab-specific summaries were committed. Do not initiate further analysis during the pause.

## Primary research objective (clarified 2026-12-21)

The owner clarified that the sequencing was motivated by investigating genome-wide heterozygosity, with long reads intended to aid haplotype resolution. Assembly quality is a means to this end, not the primary objective. BUSCO was reported running during the assembly assessment; its final results are not yet documented. Defer further assembly experiments and reference-guided scaffolding until heterozygosity has been assessed.

The 1.869 Gb Illumina yield corresponds to approximately 152x nominal coverage of a 12.3 Mb haploid reference (about 76x per homolog under a balanced diploid model); the 3.596 Mb filtered ONT yield corresponds to only ~0.29x haploid-reference coverage, insufficient for reliable genome-wide phasing. Do not infer actual ploidy from assembly size or N50.

The first planned follow-up was to inspect results/illumina_k21.histo and fit alternative plausible GenomeScope models (now completed; see below). Consider Smudgeplot (version-specific input and requirements) for k-mer pairing. Map Illumina reads to a suitable same-species reference (e.g. JOY008) and compare against the provisional de novo assembly; assess high-confidence biallelic SNP allele fractions and depth across unique callable nuclear sequence, count heterozygous SNPs per callable base, and examine genomic windows for candidate loss of heterozygosity. Mixed cultures, paralogy, mapping bias, copy-number variation and aneuploidy are alternative explanations for allele patterns. Flow cytometry or a suitable independent ploidy measurement may be needed. See Ranallo-Benavidez et al. 2020, doi:10.1038/s41467-020-14998-3.

Recover pre-Filtlong reads and inspect facility QC before deciding whether resequencing is required. If the scientific aim is chromosome-scale haplotype resolution, substantially better long-read data will likely be needed, but the existing short reads can test the primary hypothesis first. A provisional k-mer model estimate is now recorded below; no phasing result is claimed.

## Incomplete k21 spectrum — do not interpret (2026-12-21)

The regenerated histogram committed in 352e5a1 is invalid for whole-genome profiling: Jellyfish stats reported 17,484 unique, 32,621 distinct, 1,627,259 total occurrences, max count 153,853 (database size 320 KB). The histogram's multiplicity-weighted sum was 1,483,407, with the high-multiplicity overflow explaining the difference. Expected input windows are approximately 1.60 billion before excluding non-ACGT bases. Cause of the thousandfold deficit is not established. Retain the old histogram/database separately for diagnosis and replace the main histogram only after the rerun passes validation. The updated scripts/02_kmers.sh independently counts valid ACGT windows from the temporary FASTQ and checks the Jellyfish total before making the histogram. Shell syntax and matching/mismatched counts were tested with synthetic FASTQs and a mock Jellyfish command; real server execution subsequently passed validation (see below). Inspect current reads and available disk space before running; preserve any failed-run logs. Do not fit GenomeScope or infer ploidy from the invalid histogram.

## Validated k21 spectrum — 2026-12-21, 18:14

The invalid spectrum above was superseded by commit 6281066. Jellyfish 2.3.1 counts exactly 1,593,398,719 ACGT-only windows, matching the independent FASTQ count. Distinct canonical k-mers: 34,624,221; singletons: 18,406,267; maximum multiplicity: 858,010. The histogram has 20 k-mers in its high-multiplicity overflow bin (10001). The corrected genomic spectrum has local maxima at multiplicity 55 (70,857 distinct k-mers) and 110 (229,788 distinct k-mers), and both persist with a nine-bin moving average. Their 1:2 spacing is consistent with a heterozygous diploid model, but neither ploidy nor heterozygosity has yet been conclusively established. See results/illumina_k21.histo and results/jellyfish_k21_validation.tsv. GenomeScope alternative model fits are now complete (see below); on resumption inspect short-read mapping and allele-balance distributions across unique callable nuclear regions. Do not infer percent heterozygosity from relative peak heights alone. No additional assembly run is needed at this stage.

## GenomeScope analysis (2026-12-21)

Owner ran the Bioconda `genomescope2` executable (`summary.txt` reports GenomeScope version 2.0; Bioconda package version 2.1.0, build py313r44hdfd78af_0) in `c-fab-genomescope` using `-i results/illumina_k21.histo -k 21`, with `-p 2 -o results/genomescope_diploid` and `-p 1 -o results/genomescope_haploid`. Both converged. Diploid: heterozygosity 0.455383–0.471877% (point estimate 0.464%), haploid length 13,929,555–13,945,067 bp, repeats 2,472,026–2,474,778 bp, unique length 11,457,530–11,470,288 bp, model fit 86.4069–93.8397%, read error rate 0.077878%, coverage parameter 56.2. Haploid: heterozygosity fixed at zero, haploid length 13,040,601–13,079,050 bp, repeats 2,253,231–2,259,875 bp, unique length 10,787,370–10,819,176 bp, model fit 84.3958–92.3408%, read error rate 0.40361%, coverage parameter 112. The paired peaks and lower model-inferred error favour the diploid hypothesis, but model fit ranges overlap, and assumed ploidy is not measured by GenomeScope. The diploid estimate implies ~64,700 heterozygous positions (~1 per 215 bp on average), not a directly observed SNP count. Inspect plots and evaluate allele balance, depth and callable SNP density under suitable reference mapping; distinguish true within-cell heterozygosity from mixture, paralogs, and copy-number variation. Smudgeplot and independent ploidy measurements may help. Both model output directories (summary, model, progress and four PNG plots each) were committed and pushed by the owner in 086be19. Results supplied by owner and summary files verified in the repository; not independently rerun. Reference: Ranallo-Benavidez et al. 2020, doi:10.1038/s41467-020-14998-3.
