# C_fab fungal genome assembly

Reproducible de novo genome assembly of an environmental fungal isolate, provisionally designated C_fab. Taxonomic identity, genome size, ploidy and culture purity remain to be established.

## Data and strategy

Illumina paired-end reads provide 1,869,065,662 sequenced bases (6,819,866 read pairs); the available filtered Oxford Nanopore reads provide 3,596,372 bases (1,163 reads). We will compare a short-read-only SPAdes assembly with a hybrid SPAdes assembly, initially keeping other settings identical. Long-read-first assembly is not currently justified by the yield.

- [Read manifest](manifests/reads.tsv)
- [Reported read statistics](results/read_yield_reported.tsv)
- [Methods and analysis record](docs/methods.md)
- [Roadmap](ROADMAP.md)
- [Handover and commands](HANDOVER.md)

Run the workflow on Linux with the three input FASTQ symlinks at repository root. The raw reads, assembly FASTAs and intermediate files remain local. The repository tracks analysis scripts, small summary tables and documentation; no sequencing reads are committed.

Current status: read yields assessed on 18 December 2026; assembly workflow prepared but not yet run.
