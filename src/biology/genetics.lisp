;;;; genetics.lisp — Genes, chromosomes, mutations, inheritance, genetic techniques

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; 1. Gene Concepts
;;; ===========================================================================

(defnode *gene-concept* genetic-concept
  :name "Gene"
  :description "A fundamental unit of heredity consisting of a specific sequence of
nucleotides on a strand of DNA that encodes a functional product, typically a protein
or RNA molecule. Genes occupy fixed positions (loci) on chromosomes and can exist in
multiple variant forms known as alleles.")

(defnode *allele-concept* genetic-concept
  :name "Allele"
  :description "One of two or more alternative forms of a gene that arise by mutation
and are found at the same locus on homologous chromosomes. Alleles account for
variation in inherited characteristics and may be dominant, recessive, or
codominant in their expression relative to one another.")

(defnode *locus-concept* genetic-concept
  :name "Locus"
  :description "The specific fixed position on a chromosome where a particular gene
or genetic marker is located. Each chromosome carries a defined set of loci, and
the identity of alleles at a given locus determines part of an organism's genotype.
Loci are fundamental to genetic mapping and linkage analysis.")

(defnode *genotype-concept* genetic-concept
  :name "Genotype"
  :description "The complete set of alleles carried by an individual organism at one
or more genetic loci. The genotype represents the genetic constitution as distinct
from the physical appearance, and it determines the range of phenotypes that can
develop under various environmental conditions.")

(defnode *phenotype-concept* genetic-concept
  :name "Phenotype"
  :description "The set of observable characteristics or traits of an organism that
result from the interaction of the genotype with the environment. Phenotypes
encompass morphological, physiological, biochemical, and behavioral attributes,
and may be influenced by multiple genes and epigenetic factors.")

(defnode *dominant-allele* genetic-concept
  :name "Dominant Allele"
  :description "An allele that expresses its phenotypic effect even when present in
a heterozygous state, masking the expression of the recessive allele at the same
locus. Dominance is a relationship between alleles rather than an intrinsic property,
and the dominant phenotype is produced by one or two copies of the allele.")

(defnode *recessive-allele* genetic-concept
  :name "Recessive Allele"
  :description "An allele whose phenotypic effect is masked in the heterozygous state
by the presence of a dominant allele at the same locus. The recessive phenotype is
expressed only when the organism is homozygous for the recessive allele, carrying
two copies inherited from both parents.")

(defnode *codominant-alleles* genetic-concept
  :name "Codominant Alleles"
  :description "A pair of alleles at a single locus in which both alleles are fully
expressed in the heterozygous state, resulting in a phenotype that simultaneously
displays the characteristics of both homozygous forms. The ABO blood group system
in humans provides a classic example, where A and B alleles are codominant.")

;;; ===========================================================================
;;; 2. Chromosome Concepts
;;; ===========================================================================

(defnode *chromosome-node* chromosome-concept
  :name "Chromosome"
  :description "A threadlike structure of nucleic acids and protein found in the
nucleus of most living cells, carrying genetic information in the form of genes.
Chromosomes are composed of DNA tightly coiled around histone proteins to form
chromatin, and they become visible as distinct structures during cell division.")

(defnode *autosome* chromosome-concept
  :name "Autosome"
  :description "Any chromosome that is not a sex chromosome. In humans, there are
22 pairs of autosomes numbered 1 through 22, which carry the vast majority of
genes responsible for somatic characteristics. Autosomes are inherited equally
from both parents regardless of the offspring's sex.")

(defnode *sex-chromosome* chromosome-concept
  :name "Sex Chromosome"
  :description "A chromosome involved in the determination of biological sex in
many organisms. In mammals, the X and Y chromosomes constitute the sex chromosomes,
with females typically carrying two X chromosomes and males carrying one X and one Y.
Sex chromosomes also carry genes unrelated to sex determination.")

(defnode *homologous-chromosomes* chromosome-concept
  :name "Homologous Chromosomes"
  :description "A pair of chromosomes, one inherited from each parent, that have
the same gene loci in the same order and pair during meiosis. Homologous chromosomes
are similar in length, centromere position, and staining pattern, and they exchange
genetic material through crossing over during prophase I of meiosis.")

(defnode *sister-chromatids* chromosome-concept
  :name "Sister Chromatids"
  :description "Two identical copies of a single replicated chromosome that are
joined at the centromere. Sister chromatids are produced during the S phase of the
cell cycle and remain attached until they are separated during anaphase of mitosis
or anaphase II of meiosis, ensuring equal distribution of genetic material.")

(defnode *centromere-concept* chromosome-concept
  :name "Centromere"
  :description "The specialized constricted region of a chromosome that holds sister
chromatids together and serves as the attachment point for spindle fibers during
cell division. The centromere contains repetitive DNA sequences and specialized
proteins forming the kinetochore, which mediates chromosome movement.")

(defnode *telomere-concept* chromosome-concept
  :name "Telomere"
  :description "The repetitive nucleotide sequences (TTAGGG in vertebrates) found
at the ends of chromosomes that protect them from deterioration and from fusion
with neighboring chromosomes. Telomeres shorten with each cell division, and their
progressive erosion is associated with cellular aging and senescence.")

(defnode *karyotype-concept* chromosome-concept
  :name "Karyotype"
  :description "The complete set of chromosomes in an organism, arranged and
displayed as a standardized image showing their number, size, shape, and banding
pattern. Karyotyping is used in cytogenetics to detect chromosomal abnormalities
such as aneuploidy, translocations, and large-scale deletions or duplications.")

;;; ===========================================================================
;;; 3. Mutation Types
;;; ===========================================================================

(defnode *point-mutation* mutation-type
  :name "Point Mutation"
  :description "A mutation that affects a single nucleotide or a very small number
of nucleotides within a gene sequence. Point mutations include substitutions,
small insertions, and small deletions, and they represent the most common type
of genetic change at the molecular level.")

(defnode *substitution-mutation* mutation-type
  :name "Substitution Mutation"
  :description "A point mutation in which one nucleotide base is replaced by another.
Substitutions are classified as transitions (purine to purine or pyrimidine to
pyrimidine) or transversions (purine to pyrimidine or vice versa), and their
effects on the protein product depend on the resulting codon change.")

(defnode *insertion-mutation* mutation-type
  :name "Insertion Mutation"
  :description "A mutation in which one or more nucleotide base pairs are added into
a DNA sequence. Insertions that are not multiples of three nucleotides cause
frameshift mutations in coding regions, altering the reading frame downstream
of the insertion and typically producing a nonfunctional protein.")

(defnode *deletion-mutation* mutation-type
  :name "Deletion Mutation"
  :description "A mutation in which one or more nucleotide base pairs are removed
from a DNA sequence. Like insertions, deletions that are not multiples of three
nucleotides cause frameshift mutations. Large deletions may remove entire genes
or regulatory regions, often resulting in loss of function.")

(defnode *frameshift-mutation* mutation-type
  :name "Frameshift Mutation"
  :description "A mutation caused by insertion or deletion of nucleotides that are
not a multiple of three, which shifts the translational reading frame of the mRNA.
Frameshift mutations alter every codon downstream of the mutation site, typically
leading to a premature stop codon and a truncated, nonfunctional protein.")

(defnode *missense-mutation* mutation-type
  :name "Missense Mutation"
  :description "A point mutation in which a single nucleotide change results in a
codon that specifies a different amino acid. The functional consequences range
from benign to severely deleterious depending on the chemical properties of the
substituted amino acid and its location within the protein structure.")

(defnode *nonsense-mutation* mutation-type
  :name "Nonsense Mutation"
  :description "A point mutation in which a codon encoding an amino acid is changed
to a premature stop codon (UAA, UAG, or UGA). Nonsense mutations result in a
truncated polypeptide that is usually nonfunctional and often targeted for
degradation by nonsense-mediated mRNA decay pathways.")

(defnode *silent-mutation* mutation-type
  :name "Silent Mutation"
  :description "A nucleotide substitution that does not alter the amino acid sequence
of the encoded protein, owing to the degeneracy of the genetic code. Although silent
mutations do not change protein structure, they may affect mRNA splicing, stability,
or translation efficiency through codon usage bias.")

(defnode *chromosomal-mutation* mutation-type
  :name "Chromosomal Mutation"
  :description "A large-scale alteration in chromosome structure or number, including
deletions, duplications, inversions, and translocations of chromosome segments.
Chromosomal mutations can affect many genes simultaneously and often have severe
phenotypic consequences, including developmental abnormalities and cancer.")

(defnode *translocation-mutation* mutation-type
  :name "Translocation"
  :description "A chromosomal mutation in which a segment of one chromosome breaks
off and attaches to a nonhomologous chromosome. Reciprocal translocations involve
mutual exchange between two chromosomes, while Robertsonian translocations involve
fusion of acrocentric chromosomes. The Philadelphia chromosome is a well-known example.")

;;; ===========================================================================
;;; 4. Inheritance Patterns
;;; ===========================================================================

(defnode *mendelian-inheritance* inheritance-pattern
  :name "Mendelian Inheritance"
  :description "The pattern of inheritance that follows the principles established by
Gregor Mendel, including the laws of segregation and independent assortment. Mendelian
inheritance applies to traits controlled by single genes with clearly dominant and
recessive alleles, producing predictable phenotypic ratios in offspring.")

(defnode *autosomal-dominant* inheritance-pattern
  :name "Autosomal Dominant Inheritance"
  :description "An inheritance pattern in which a single copy of a mutant allele on
an autosome is sufficient to produce the associated phenotype. Affected individuals
typically have at least one affected parent, and there is a 50 percent chance of
transmitting the trait to each offspring. Examples include Huntington disease.")

(defnode *autosomal-recessive* inheritance-pattern
  :name "Autosomal Recessive Inheritance"
  :description "An inheritance pattern in which two copies of a mutant allele on an
autosome are required for phenotypic expression. Heterozygous carriers are
phenotypically unaffected, and two carrier parents have a 25 percent chance of
producing an affected child. Cystic fibrosis is a classic example.")

(defnode *x-linked-inheritance* inheritance-pattern
  :name "X-Linked Inheritance"
  :description "An inheritance pattern involving genes located on the X chromosome.
X-linked recessive traits disproportionately affect males, who have only one X
chromosome and thus express the phenotype with a single mutant allele. Carrier
females transmit the condition to approximately half of their sons.")

(defnode *incomplete-dominance* inheritance-pattern
  :name "Incomplete Dominance"
  :description "An inheritance pattern in which the heterozygous phenotype is
intermediate between the two homozygous phenotypes, because neither allele is fully
dominant over the other. The classic example is the snapdragon flower, where crossing
red and white homozygotes produces pink heterozygous offspring.")

(defnode *codominance-pattern* inheritance-pattern
  :name "Codominance"
  :description "An inheritance pattern in which both alleles at a locus are fully
and simultaneously expressed in the heterozygote, producing a phenotype that is
distinct from either homozygous form. Unlike incomplete dominance, both gene
products are independently detectable, as in the AB blood type in humans.")

(defnode *polygenic-inheritance* inheritance-pattern
  :name "Polygenic Inheritance"
  :description "An inheritance pattern in which a single phenotypic trait is
influenced by the additive effects of multiple genes, each contributing a small
amount to the overall phenotype. Polygenic traits such as height, skin color, and
body mass show continuous variation and typically follow a normal distribution.")

(defnode *epistasis-concept* inheritance-pattern
  :name "Epistasis"
  :description "A form of gene interaction in which the expression of one gene is
modified or masked by one or more other genes at different loci. Epistasis produces
phenotypic ratios that deviate from simple Mendelian expectations and reveals the
hierarchical relationships among genes in biochemical and developmental pathways.")

;;; ===========================================================================
;;; 5. Genetic Techniques
;;; ===========================================================================

(defnode *pcr-technique* genetic-technique
  :name "Polymerase Chain Reaction (PCR)"
  :description "A molecular biology technique that amplifies a specific segment of
DNA through repeated cycles of denaturation, annealing, and extension using a
thermostable DNA polymerase. PCR can generate millions of copies of a target
sequence from minute quantities of template DNA, enabling detection and analysis.")

(defnode *gel-electrophoresis* genetic-technique
  :name "Gel Electrophoresis"
  :description "A laboratory technique that separates DNA, RNA, or protein molecules
by size and charge as they migrate through a porous gel matrix under the influence
of an electric field. Smaller molecules move faster through the gel, allowing
visualization and analysis of nucleic acid fragments or proteins.")

(defnode *dna-sequencing* genetic-technique
  :name "DNA Sequencing"
  :description "The process of determining the precise order of nucleotide bases in
a DNA molecule. Modern next-generation sequencing technologies enable rapid,
high-throughput determination of entire genomes, and have transformed fields
ranging from clinical diagnostics to evolutionary biology and forensics.")

(defnode *crispr-cas9* genetic-technique
  :name "CRISPR-Cas9"
  :description "A revolutionary genome editing system adapted from a bacterial
adaptive immune defense mechanism. CRISPR-Cas9 uses a guide RNA to direct the
Cas9 endonuclease to a specific genomic locus, where it creates a double-strand
break that can be repaired to introduce targeted insertions, deletions, or replacements.")

(defnode *molecular-cloning* genetic-technique
  :name "Molecular Cloning"
  :description "A set of experimental methods used to assemble recombinant DNA
molecules and direct their replication within a host organism. The process involves
inserting a DNA fragment of interest into a vector such as a plasmid, transforming
a host cell, and selecting for cells that carry the recombinant construct.")

(defnode *southern-blot* genetic-technique
  :name "Southern Blot"
  :description "A molecular biology technique developed by Edwin Southern for
detecting specific DNA sequences in a sample. DNA is digested with restriction
enzymes, separated by gel electrophoresis, transferred to a membrane, and
hybridized with a labeled complementary probe to identify target fragments.")

(defnode *northern-blot* genetic-technique
  :name "Northern Blot"
  :description "A technique analogous to the Southern blot used to detect specific
RNA sequences in a sample. RNA molecules are separated by electrophoresis,
transferred to a membrane, and hybridized with a labeled probe. Northern blotting
is used to study gene expression by measuring mRNA abundance and size.")

(defnode *western-blot* genetic-technique
  :name "Western Blot"
  :description "A widely used analytical technique for detecting specific proteins
in a sample. Proteins are separated by gel electrophoresis, transferred to a
membrane, and identified using antibodies specific to the target protein. Western
blotting is essential for confirming protein expression and molecular weight.")

(defnode *gene-therapy* genetic-technique
  :name "Gene Therapy"
  :description "A therapeutic approach that involves introducing, altering, or
replacing genetic material within a patient's cells to treat or prevent disease.
Delivery methods include viral vectors such as adeno-associated viruses and
lentiviruses, as well as non-viral approaches including lipid nanoparticles and
electroporation.")

(defnode *genetic-engineering-concept* genetic-technique
  :name "Genetic Engineering"
  :description "The deliberate modification of an organism's genome using
biotechnology techniques, including recombinant DNA technology, gene editing, and
synthetic biology. Genetic engineering enables the introduction of novel traits,
the correction of genetic defects, and the production of valuable proteins such as
insulin and growth hormone.")

;;; ===========================================================================
;;; 6. Epigenetic Mechanisms
;;; ===========================================================================

(defnode *dna-methylation* epigenetic-mechanism
  :name "DNA Methylation"
  :description "An epigenetic modification in which a methyl group is added to the
cytosine base of DNA, primarily at CpG dinucleotides, by DNA methyltransferase
enzymes. DNA methylation typically represses gene transcription and plays critical
roles in genomic imprinting, X-chromosome inactivation, and transposon silencing.")

(defnode *histone-modification* epigenetic-mechanism
  :name "Histone Modification"
  :description "Post-translational chemical modifications to histone proteins,
including acetylation, methylation, phosphorylation, and ubiquitination of specific
amino acid residues. These modifications alter chromatin structure and regulate gene
expression by changing the accessibility of DNA to transcriptional machinery.")

(defnode *genomic-imprinting* epigenetic-mechanism
  :name "Genomic Imprinting"
  :description "An epigenetic phenomenon in which certain genes are expressed in a
parent-of-origin-specific manner due to differential DNA methylation established
during gametogenesis. Imprinted genes are functionally haploid, and disruption of
imprinting is associated with disorders such as Prader-Willi and Angelman syndromes.")

(defnode *x-inactivation* epigenetic-mechanism
  :name "X-Chromosome Inactivation"
  :description "An epigenetic process in female mammals by which one of the two X
chromosomes is transcriptionally silenced to achieve dosage compensation with males.
Inactivation is initiated by expression of the XIST long noncoding RNA and is
maintained through DNA methylation and histone modifications, forming a Barr body.")

(defnode *chromatin-remodeling* epigenetic-mechanism
  :name "Chromatin Remodeling"
  :description "The dynamic modification of chromatin architecture by ATP-dependent
remodeling complexes that reposition, eject, or restructure nucleosomes. Chromatin
remodeling regulates the accessibility of genomic DNA to transcription factors,
polymerases, and repair machinery, and is essential for gene regulation and DNA repair.")

;;; ===========================================================================
;;; 7. Genetic Code and Information
;;; ===========================================================================

(defnode *genetic-code-concept* genetic-concept
  :name "Genetic Code"
  :description "The set of rules by which the nucleotide sequence of mRNA is
translated into the amino acid sequence of a polypeptide. The genetic code is
composed of 64 triplet codons, is nearly universal across all known life forms,
is degenerate (multiple codons per amino acid), and is nonoverlapping.")

(defnode *codon-concept* genetic-concept
  :name "Codon"
  :description "A sequence of three consecutive nucleotides in mRNA that specifies
a particular amino acid during translation or signals the termination of polypeptide
synthesis. Of the 64 possible codons, 61 encode amino acids and three (UAA, UAG,
UGA) serve as stop codons that trigger release of the completed polypeptide.")

(defnode *anticodon-concept* genetic-concept
  :name "Anticodon"
  :description "A sequence of three nucleotides on transfer RNA that is complementary
to a corresponding codon on messenger RNA. During translation at the ribosome,
base pairing between the anticodon and codon ensures that the correct amino acid
is incorporated into the growing polypeptide chain.")

(defnode *mendels-laws* genetic-concept
  :name "Mendel's Laws"
  :description "The foundational principles of genetics formulated by Gregor Mendel,
comprising the Law of Segregation (allele pairs separate during gamete formation)
and the Law of Independent Assortment (genes on different chromosomes are inherited
independently). These laws form the basis of classical transmission genetics.")

(defnode *linkage-concept* genetic-concept
  :name "Genetic Linkage"
  :description "The tendency of genes located close together on the same chromosome
to be inherited together during meiosis, deviating from Mendel's law of independent
assortment. The degree of linkage between two loci is inversely proportional to the
frequency of recombination between them and is measured in centimorgans.")

(defnode *recombination-concept* genetic-concept
  :name "Genetic Recombination"
  :description "The process by which genetic material is rearranged to produce new
combinations of alleles, primarily through crossing over during meiosis. Homologous
recombination between nonsister chromatids generates genetic diversity in gametes
and is essential for proper chromosome segregation and DNA repair.")

(defnode *genetic-mapping* genetic-concept
  :name "Genetic Mapping"
  :description "The determination of the relative positions of genes on a chromosome
based on recombination frequencies observed in genetic crosses. Genetic maps measure
distances in centimorgans and complement physical maps, which measure distances in
base pairs, together providing a comprehensive picture of genome organization.")

;;; ===========================================================================
;;; 8. Population Genetics
;;; ===========================================================================

(defnode *hardy-weinberg-principle* genetic-concept
  :name "Hardy-Weinberg Principle"
  :description "A fundamental theorem of population genetics stating that allele and
genotype frequencies in a population remain constant from generation to generation
in the absence of evolutionary forces. The principle requires an idealized population
with no mutation, migration, selection, genetic drift, or nonrandom mating.")

(defnode *genetic-drift-concept* genetic-concept
  :name "Genetic Drift"
  :description "A mechanism of evolution involving random fluctuations in allele
frequencies within a population due to chance sampling effects during reproduction.
Genetic drift has a greater effect in small populations and can lead to the fixation
or loss of alleles independent of their adaptive value.")

(defnode *gene-flow-concept* genetic-concept
  :name "Gene Flow"
  :description "The transfer of genetic material from one population to another
through migration and subsequent interbreeding. Gene flow introduces new alleles
into a population, increases genetic diversity, and tends to homogenize allele
frequencies among connected populations, counteracting the effects of drift.")

(defnode *bottleneck-effect-genetics* genetic-concept
  :name "Bottleneck Effect"
  :description "A form of genetic drift that occurs when a population undergoes a
dramatic reduction in size due to a catastrophic event, resulting in a surviving
population with reduced genetic variation. The allele frequencies in the remnant
population may differ significantly from those of the original population.")

(defnode *founder-effect-genetics* genetic-concept
  :name "Founder Effect"
  :description "A form of genetic drift that occurs when a small group of individuals
establishes a new population that is isolated from the original population. The
founders carry only a subset of the genetic variation present in the source
population, leading to reduced diversity and shifted allele frequencies.")

(defnode *allele-frequency* genetic-concept
  :name "Allele Frequency"
  :description "The relative proportion of a particular allele among all copies of
a gene in a population, expressed as a value between zero and one. Allele frequencies
are central to population genetics and change over time due to natural selection,
genetic drift, mutation, and gene flow, driving the process of evolution.")
