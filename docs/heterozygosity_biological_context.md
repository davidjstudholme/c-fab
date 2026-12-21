# Biological significance of the preliminary heterozygosity signal

Scientific interpretation recorded 21 December 2026. This is a working hypothesis and literature note, not a claim of verified diploidy or priority. The project remains paused; no new computation is required now.

## Why the finding may be interesting

The reported species is *Cyberlindnera fabianii* (currently *Petasospora fabianii* in NCBI Taxonomy; formerly *Lindnera*, *Hansenula*, *Pichia* and *Candida fabianii*). See [species identity and references](species_reference_genomes.md). The identification is owner-supplied and awaits independent sequence-based confirmation.

Kurtzman's treatment of *Lindnera fabianii* in *The Yeasts: A Taxonomic Study* (2011, pp. 521–543, [DOI](https://doi.org/10.1016/B978-0-444-52149-1.00042-2); [accessible excerpt, section 42.6](https://www.sciencedirect.com/topics/agricultural-and-biological-sciences/pichia-jadinii)) describes a heterothallic species for which natural isolates known at the time were haploid. The complementary mating types identified there are NRRL Y-1871 (CBS 5640, type strain) and NRRL Y-1873 (CBS 5641). A diploid phase is compatible with the sexual life cycle; the question is whether stable heterozygous vegetative diploids occur in natural isolates.

**Research question:** does C_fab represent a stable, genuinely heterozygous diploid (or another non-haploid state), and how common is this state across the species? If confirmed, it would be noteworthy in light of the historical description. The preliminary literature search is not exhaustive; do not assert that this would be the first reported example. Search older species names as well as the current name when assessing novelty.

## Preliminary evidence and magnitude

The validated Illumina canonical 21-mer abundance spectrum has peaks at approximately 55 and 110. The GenomeScope diploid model estimates heterozygosity at 0.464% (reported bounds 0.455383–0.471877%), a haploid genome length of approximately 13.94 Mb and a coverage parameter of 56.2. These imply roughly 64,700 heterozygous positions or one per 215 bp on average, conditional on the diploid model. They are not directly counted SNPs, proof of ploidy, or evidence that variants lie in the same cell. The haploid model gives approximately 13.06 Mb and a coverage parameter of 112; model fit intervals overlap. See [methods and numerical results](methods.md), [diploid summary](../results/genomescope_diploid/summary.txt), and [haploid summary](../results/genomescope_haploid/summary.txt).

This magnitude of heterozygosity is biologically plausible for budding yeasts; it is the possible natural non-haploid state in this species that is especially interesting. In *Saccharomyces cerevisiae*, a survey of 3,034 isolates found substantial within-isolate variation, from homozygous genomes to 65,785 heterozygous SNPs ([G3, 2024](https://doi.org/10.1093/g3journal/jkae245)). This is illustrative context, not a species-specific expected range or a directly comparable SNP count. SNP analyses and flow cytometry also supported diploidy in *Cyberlindnera jadinii* CBS 1600 (Rupp et al., 2015, [DOI](https://doi.org/10.1016/j.jbiotec.2015.06.423)); it is a useful methodological precedent, not a demonstration of ploidy in *C. fabianii*.

A heterozygosity estimate of ~0.46% is compatible with mating between divergent conspecific lineages. It does not by itself establish interspecific hybridisation, nor exclude hybrid ancestry.

## Comparative context

| Strain/analysis | Genome length | Meaning |
|---|---:|---|
| YJS4271 | ~12.3 Mb | Published assembly |
| 65 | ~12.3 Mb | Published assembly |
| TBRC 4498 | 12,320,282 bp | Published assembly |
| C_fab standard Illumina | 12,384,697 bp | Contigs >=500 bp |
| C_fab GenomeScope diploid | ~13.94 Mb | Model-inferred haploid length |
| C_fab GenomeScope haploid | ~13.06 Mb | Model-inferred haploid length |

Published lengths and strain accessions are documented in [species_reference_genomes.md](species_reference_genomes.md). Bonthong et al. (2025, [DOI](https://doi.org/10.3390/jof11060453)) do not explicitly report ploidy or heterozygosity analyses for TBRC 4498. Assembly lengths do not measure cellular DNA content; collapse of homologues, retained haplotigs, repeats, contamination and missing sequence can affect comparisons. The discrepancy between model and published assembly lengths merits investigation but is not evidence of diploidy.

## Sequencing facility QC and species evidence

The recovered [project 12388 facility records](sequencing_facility_12388.md) provide supportive short-read composition evidence (950/1,000 records assigned to C. fabianii against 2020 nt), but the ONT composition chart is dominated by no hits (1,137/1,163). This does not resolve culture purity or explain the k-mer bimodality. Independent read-level taxonomy and mapping remain essential. The retained ONT reads have mean NanoPlot quality Q22.8; the limiting feature for phasing is yield rather than obviously low retained-read quality.

## Competing explanations and discriminating evidence

| Hypothesis | Evidence to look for |
|---|---|
| Stable heterozygous diploid | Broadly distributed biallelic variants with allele fractions near 0.5 in uniquely mappable nuclear regions; persistence in independent purified single-colony isolates; DNA-content measurements consistent with diploidy. |
| Mixed culture of genetically distinct haploids | A bulk allele-fraction spectrum can mimic diploidy if mixture proportions are similar; independently purified colonies may segregate distinct haplotypes. |
| Polyploidy/aneuploidy | Alternative allele-fraction peaks, segment/chromosome depth differences, and independent nuclear DNA-content estimation. |
| Hybrid ancestry | Phased homologues with disparate phylogenetic affinities; comparison to a suitably broad same- and close-species panel, and assessment of introgression/LOH. |
| Mapping artefacts, paralogs, repeats or contamination | Test read-level taxonomic assignments, unique mappability, depth, multi-mapping and sensitivity to reference choice; inspect repetitive and organellar DNA separately. |

## Deferred follow-up, in priority order

1. Confirm species identity, isolation provenance, culture history (including whether a single colony was purified), read provenance and contamination assessment. Retrieve completed BUSCO outputs if available.
2. Map existing Illumina reads to versioned same-species references and the provisional de novo assembly. Inspect allele balance without forcing all sites to be diploid, call high-confidence biallelic SNPs, calculate heterozygous SNPs per callable nuclear base, examine allele depths, copy-number/aneuploidy signals and candidate loss-of-heterozygosity (LOH) windows. Consider independent k-mer pairing with Smudgeplot; model fit alone is insufficient.
3. Analyse the mating-type (MAT) region: identify orthologous MAT genes and neighbouring syntenic regions, compare complementary type-strain mating types where data are available, and use read evidence to confirm alleles. Both idiomorphs might be consistent with mating of opposite types but could also reflect mixture or unusual locus architecture; neither their presence nor absence alone diagnoses ploidy. Examine MAT in suitable reference genomes.
4. Inventory public raw reads for TBRC 4498, YJS4271, 65, JOY008, NRRL Y-1871 and other independent isolates (including NRRL Y-1873 if available). Verify strain/accession metadata, sample independence, library and read quality, access and applicable reuse requirements; include same-species controls and analyse using a common k-mer/mapping pipeline and comparable callable-site definitions. Do not infer ploidy or within-isolate heterozygosity from consensus assemblies alone. Availability and suitability of raw reads have not yet been established.
5. If cultures remain viable, analyse independently purified single-colony isolates and use flow cytometry with suitable known-ploidy controls and cell-cycle-aware interpretation. This helps discriminate mixed haploid cultures from within-cell heterozygosity and establish nuclear DNA content. Document culture and passage history when interpreting ecological origin.
6. If these analyses support within-cell heterozygosity and haplotype resolution remains scientifically useful, investigate pre-Filtlong read availability and/or obtain substantially better long-read sequencing. Current filtered ONT yield (~0.29x relative to a 12.3 Mb genome) is insufficient for genome-wide phasing. Compare phased homologues, LOH, structural and copy-number variation and phylogenetic ancestry across the species panel once reliable data exist.

## Claim boundaries

The result is preliminary evidence for a potentially heterozygous genome under a diploid model, not a confirmed discovery of a natural diploid isolate. An extensive species-level literature review and biological validation are prerequisites for a novelty claim. Do not restart analysis merely because these plans have been documented.
