# Initial assembly comparison — 2026-12-21

Results supplied by the project owner from the Linux server (SeqKit statistics on the original FASTA files; length-filtered statistics using `seqkit seq -m` piped to `seqkit stats -a -T`). These are preliminary, not selected final genomes. The standard Illumina and hybrid runs reported the SPAdes high-uniform-coverage warning recommending isolate mode; the Illumina isolate run completed without a reported warning. Exact executed commands and SPAdes version should be reconciled with logs and results version files.

| Assembly | Contigs | Contig bp | Contig N50 (bp) | Max contig (bp) | Contig GC (%) | Scaffolds | Scaffold bp | Scaffold N50 (bp) | Max scaffold (bp) | Scaffold Ns |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| spades_illumina | 6342 | 13480125 | 19025 | 360260 | 44.25 | 5494 | 13564243 | 84398 | 676246 | 84710 |
| spades_illumina_isolate | 43268 | 18601477 | 707 | 141517 | 44.21 | 42897 | 18637896 | 710 | 527258 | 36920 |
| spades_hybrid | 6278 | 13552250 | 18192 | 315886 | 44.13 | 5355 | 13672037 | 80579 | 617669 | 119575 |

## Length-filtered contigs

| Assembly | Minimum length (bp) | Count | Total bp | N50 (bp) |
|---|---:|---:|---:|---:|
| spades_illumina | 500 | 2216 | 12384697 | 22961 |
| spades_illumina | 1000 | 1386 | 11814662 | 28617 |
| spades_illumina | 5000 | 427 | 9576160 | 45186 |
| spades_illumina_isolate | 500 | 7543 | 11016610 | 1718 |
| spades_illumina_isolate | 1000 | 2568 | 7573833 | 3909 |
| spades_illumina_isolate | 5000 | 155 | 3517881 | 48621 |
| spades_hybrid | 500 | 2181 | 12481976 | 21171 |
| spades_hybrid | 1000 | 1428 | 11965260 | 25437 |
| spades_hybrid | 5000 | 447 | 9658838 | 43137 |

The isolate-mode assembly contains 7,584,867 bp in contigs shorter than 500 bp (40.8%), vs 1,095,428 bp (8.1%) and 1,070,274 bp (7.9%) in the standard Illumina and hybrid assemblies. The extra sequence is predominantly short fragments; its biological origin is unresolved. The higher N50 of the subset of isolate contigs >=5 kb is not directly evidence of superior assembly because that subset retains only 18.9% of its assembly length.

The hybrid has 72,125 bp more contig sequence but slightly lower contig and scaffold N50 and more scaffold Ns than the standard Illumina assembly. The standard Illumina assembly is a provisional baseline, not a final choice. Defer a fourth (hybrid isolate) run until completeness, taxonomy, k-mer spectrum and read support have been examined. Preserve all three original assemblies and avoid discarding short sequences until their origin is understood.

## Next
- Run fungal BUSCO on unfiltered scaffolds of all three candidates using the same BUSCO version, exact compatible lineage dataset release and settings. Compare complete single-copy, duplicated, fragmented and missing categories; record the dataset metadata and summary files.
- Interpret existing Jellyfish k21 histogram; estimate genome size independently if model fit permits.
- Assess taxonomic composition, contig GC and depth, and ITS/rDNA identity; revisit pre-Filtlong ONT availability and facility QC.
- Record the actual software versions and settings from local logs and manifests before manuscript preparation.

Disk available at this session: 248 GB on /data; assembly directories approximately 1.1 GB each for standard Illumina and hybrid, 397 MB for Illumina isolate. Recheck resources before further runs.
