# Species identity and comparative reference genomes

Project owner reported on 2026-12-21 that C_fab belongs to the species studied by Bonthong et al. (2025), Cyberlindnera fabianii TBRC 4498. This is owner-supplied identification; sequence-based confirmation and isolate identification provenance remain to be documented. Do not conflate C_fab with TBRC 4498.

## Nomenclature

NCBI Taxonomy [taxid 36022](https://www.ncbi.nlm.nih.gov/Taxonomy/Browser/wwwtax.cgi?id=36022) currently lists the 2026 combination *Petasospora fabianii* (Wick.) Q.M. Wang, Boekhout, Yurkov, G. Péter & F.Y. Bai, with *Cyberlindnera fabianii* and other earlier names (Hansenula, Pichia, Lindnera and Candida fabianii) as synonyms. [Species Fungorum synonymy](https://www.speciesfungorum.org/names/Synonymy.asp?RecordId=858197). Use both current and historical names when searching; verify preferred manuscript nomenclature at submission. The species is in Saccharomycetes. Type material NRRL Y-1871 (equivalent culture CBS 5640/JCM 3601); NCBI type-material 28S reference [NG_055731.1](https://www.ncbi.nlm.nih.gov/nuccore/NG_055731.1).

## Reference panel

| Strain | GenBank assembly | Source |
|---|---|---|
| TBRC 4498 | GCA_050575385.1 | [PRJNA1257546](https://www.ncbi.nlm.nih.gov/bioproject/PRJNA1257546) |
| JOY008 | GCA_022641835.1 | [PRJNA605184](https://www.ncbi.nlm.nih.gov/bioproject/605184) |
| 65 | GCA_001983305.1 | [PRJNA353175](https://www.ncbi.nlm.nih.gov/bioproject/353175) |
| YJS4271 | GCA_003205855.1 | [PRJEB6138](https://www.ncbi.nlm.nih.gov/bioproject/251833) |
| NRRL Y-1871 (type material) | GCA_018343965.1 | [PRJNA647756](https://www.ncbi.nlm.nih.gov/bioproject/PRJNA647756) |

Before analysis verify strain metadata, assembly versions, quality and provenance; do not count alternate assemblies of a strain as independent isolates. Include type material and suitable close-species references for phylogenomic confirmation.

Bonthong et al. (2025), J. Fungi 11:453, [doi:10.3390/jof11060453](https://doi.org/10.3390/jof11060453), report 12,320,282 bp at 43% GC for TBRC 4498, and approximately 12.3 Mb at 44.4% GC for strains YJS4271 and 65. They used SPAdes 3.15.4 with 500 bp minimum contig length and reference-guided scaffolding (RagTag 2.1.0, JOY008). Their paper reports 77 contigs; NCBI currently lists GCA_050575385.1 at chromosome level with 11 genomic sequences. Do not treat the article's de novo contiguity metrics and deposited reference-guided assembly metrics as interchangeable. The present C_fab standard Illumina assembly totals 12,384,697 bp at >=500 bp, and standard hybrid 12,481,976 bp. Similarity of size is encouraging but not evidence of taxonomic identity or completeness alone.

## Ploidy and mating-type context

Kurtzman (2011), [The Yeasts, chapter 42](https://doi.org/10.1016/B978-0-444-52149-1.00042-2), described *Lindnera fabianii* as heterothallic with only haploid natural isolates known at the time. The complementary mating types are NRRL Y-1871 (CBS 5640) and NRRL Y-1873 (CBS 5641). Include Y-1873 in a future reference/data inventory if a suitable sequence dataset exists; availability has not been verified. Published assembly sizes do not establish ploidy. Inspect public raw-read availability for the panel above and assess within-isolate heterozygosity in a comparable pipeline. See [biological interpretation and validation plan](heterozygosity_biological_context.md).

## Next steps

- Use a compatible Saccharomycetes BUSCO lineage for all C_fab candidates and reference(s), alongside any broader fungal BUSCO already running. Record dataset release and settings.
- Download versioned references and compute assembly-to-assembly alignments with reciprocal coverage, sequence identity and length distribution of unaligned C_fab contigs; verify rDNA/ITS identity against type material. Do not apply bacterial ANI species thresholds to yeast.
- Assess contamination, alternate haplotypes and read support before filtering; distinguish genuine divergent or accessory sequence from unsupported fragments.
- Consider separate reference-guided scaffolding only after independent de novo quality assessment, retaining unscaffolded assemblies and documenting reference bias.
- Review the completed k21/GenomeScope results against the ~12.3 Mb expectation; revisit usable Nanopore yield only if needed for haplotype phasing.

No reference genomes have yet been downloaded or aligned on the Linux server.
