;;;; molecular-biology.lisp — Central dogma, RNA types, protein structure, molecular machines

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; 1. Central Dogma Processes
;;; ===========================================================================

(defnode *central-dogma* molecular-process
  :name "Central Dogma of Molecular Biology"
  :description "The fundamental framework of molecular biology describing the flow of genetic
information from DNA to RNA to protein. First articulated by Francis Crick in 1958, the central
dogma states that sequence information transfers from nucleic acids to proteins but cannot be
transferred from protein back to nucleic acids or other proteins.")

(defnode *dna-replication* molecular-process
  :name "DNA Replication"
  :description "The semiconservative process by which a double-stranded DNA molecule is copied
to produce two identical replicas. Each strand of the original molecule serves as a template
for the synthesis of its complementary strand, catalyzed by DNA polymerase and requiring a
complex of accessory proteins including helicase, primase, and ligase.")

(defnode *transcription-process* molecular-process
  :name "Transcription"
  :description "The process by which the information encoded in a DNA template strand is copied
into a complementary RNA molecule by RNA polymerase. Transcription proceeds through initiation
at a promoter, elongation of the nascent RNA chain in the 5' to 3' direction, and termination
at specific sequence signals or through factor-dependent mechanisms.")

(defnode *translation-process* molecular-process
  :name "Translation"
  :description "The process by which the nucleotide sequence of a messenger RNA is decoded by
ribosomes to synthesize a polypeptide chain. Transfer RNAs serve as adapter molecules, matching
codons in the mRNA to their corresponding amino acids. Translation proceeds through initiation,
elongation, and termination phases requiring numerous protein factors.")

(defnode *reverse-transcription* molecular-process
  :name "Reverse Transcription"
  :description "The synthesis of DNA from an RNA template, catalyzed by the enzyme reverse
transcriptase. This process, discovered independently by Howard Temin and David Baltimore in 1970,
is essential for the replication of retroviruses such as HIV and is exploited in molecular biology
for generating complementary DNA libraries from mRNA.")

;;; ===========================================================================
;;; 2. RNA Types
;;; ===========================================================================

(defnode *messenger-rna* rna-type
  :name "Messenger RNA (mRNA)"
  :description "A single-stranded RNA molecule that carries the coding sequence for a protein
from the DNA in the nucleus to the ribosomes in the cytoplasm. In eukaryotes, mRNA undergoes
extensive processing including 5' capping, 3' polyadenylation, and splicing of introns before
export from the nucleus for translation.")

(defnode *transfer-rna* rna-type
  :name "Transfer RNA (tRNA)"
  :description "A small RNA molecule, typically 76 to 90 nucleotides in length, that serves as
the physical link between the nucleotide sequence of mRNA and the amino acid sequence of proteins.
Each tRNA carries a specific amino acid and contains an anticodon triplet that base-pairs with
the corresponding codon in the mRNA during translation.")

(defnode *ribosomal-rna* rna-type
  :name "Ribosomal RNA (rRNA)"
  :description "The catalytic and structural RNA component of ribosomes, constituting approximately
60 percent of the ribosome by mass. Ribosomal RNA provides the peptidyl transferase activity that
catalyzes peptide bond formation during translation, making the ribosome a ribozyme. In eukaryotes,
four rRNA species (28S, 18S, 5.8S, and 5S) are assembled with ribosomal proteins.")

(defnode *micro-rna* rna-type
  :name "MicroRNA (miRNA)"
  :description "A class of small non-coding RNA molecules, approximately 21 to 23 nucleotides in
length, that regulate gene expression post-transcriptionally. MicroRNAs bind to complementary
sequences in the 3' untranslated regions of target mRNAs, leading to mRNA degradation or
translational repression via the RNA-induced silencing complex (RISC).")

(defnode *small-interfering-rna* rna-type
  :name "Small Interfering RNA (siRNA)"
  :description "Double-stranded RNA molecules of 20 to 25 nucleotides that mediate
RNA interference by guiding the RISC complex to complementary mRNA targets for cleavage and
degradation. Unlike microRNAs, siRNAs typically require perfect complementarity to their target
and were originally discovered as a defense mechanism against viral RNA and transposons.")

(defnode *long-noncoding-rna* rna-type
  :name "Long Non-coding RNA (lncRNA)"
  :description "A diverse class of RNA transcripts longer than 200 nucleotides that do not encode
proteins but play critical regulatory roles in gene expression. Long non-coding RNAs function
through diverse mechanisms including chromatin remodeling, transcriptional regulation, and
post-transcriptional processing. Notable examples include XIST, which mediates X-chromosome
inactivation.")

(defnode *small-nuclear-rna* rna-type
  :name "Small Nuclear RNA (snRNA)"
  :description "A class of small RNA molecules found within the nucleus of eukaryotic cells,
typically around 150 nucleotides in length. Small nuclear RNAs associate with specific proteins
to form small nuclear ribonucleoprotein particles (snRNPs), which are essential components of the
spliceosome and catalyze the removal of introns from pre-mRNA during splicing.")

(defnode *piwi-interacting-rna* rna-type
  :name "PIWI-Interacting RNA (piRNA)"
  :description "The largest class of small non-coding RNA molecules, typically 26 to 31 nucleotides
in length, that interact with PIWI-subfamily Argonaute proteins. piRNAs are primarily expressed in
germline cells where they function to silence transposable elements and maintain genome integrity.
Unlike miRNAs and siRNAs, piRNAs are generated through a Dicer-independent biogenesis pathway.")

;;; ===========================================================================
;;; 3. Protein Structure Levels
;;; ===========================================================================

(defnode *primary-structure* protein-structure-level
  :name "Primary Structure"
  :description "The linear sequence of amino acids in a polypeptide chain, determined by the
nucleotide sequence of the encoding gene. Primary structure is maintained by covalent peptide
bonds between adjacent amino acids and defines all subsequent levels of protein folding.
Even single amino acid substitutions can have profound effects on protein function."
  :order 1)

(defnode *secondary-structure* protein-structure-level
  :name "Secondary Structure"
  :description "The local folding patterns within a polypeptide chain, stabilized primarily by
hydrogen bonds between backbone amide and carbonyl groups. The most common secondary structure
elements are alpha helices and beta sheets, whose formation is dictated by the phi and psi
dihedral angles of the polypeptide backbone as described by the Ramachandran plot."
  :order 2)

(defnode *tertiary-structure* protein-structure-level
  :name "Tertiary Structure"
  :description "The overall three-dimensional arrangement of all atoms in a single polypeptide
chain, resulting from interactions between amino acid side chains including hydrophobic
interactions, hydrogen bonds, ionic bonds, and disulfide bridges. Tertiary structure determines
the protein's functional properties including active site geometry and ligand binding specificity."
  :order 3)

(defnode *quaternary-structure* protein-structure-level
  :name "Quaternary Structure"
  :description "The spatial arrangement of multiple polypeptide subunits in a multi-chain protein
complex, stabilized by non-covalent interactions and occasionally disulfide bonds between subunits.
Quaternary structure enables cooperative binding behavior, as exemplified by hemoglobin, and
allows the assembly of large molecular machines from smaller modular components."
  :order 4)

;;; ===========================================================================
;;; 4. Protein Secondary Structure Elements
;;; ===========================================================================

(defnode *alpha-helix* molecular-process
  :name "Alpha Helix"
  :description "A common right-handed coiled secondary structure element in which the polypeptide
backbone forms a helix with 3.6 amino acid residues per turn. Alpha helices are stabilized by
hydrogen bonds between the carbonyl oxygen of residue i and the amide nitrogen of residue i+4,
and are frequently found in transmembrane domains and coiled-coil motifs.")

(defnode *beta-sheet* molecular-process
  :name "Beta Sheet"
  :description "A secondary structure element formed by lateral hydrogen bonding between extended
polypeptide strands, which may run parallel or antiparallel to one another. Beta sheets create
a pleated planar arrangement that can involve strands from distant regions of the polypeptide
chain, contributing significantly to the structural core of many globular proteins.")

(defnode *random-coil* molecular-process
  :name "Random Coil"
  :description "Regions of a polypeptide chain that lack a defined, regularly repeating secondary
structure. Despite the name, random coil regions are not truly random but adopt a dynamic ensemble
of conformations. These flexible loop and turn regions often play critical roles in protein
function, serving as hinges, binding sites, and regulatory switches.")

;;; ===========================================================================
;;; 5. Molecular Machines
;;; ===========================================================================

(defnode *ribosome-machine* molecular-machine
  :name "Ribosome"
  :description "A large ribonucleoprotein complex that catalyzes protein synthesis by translating
the genetic code carried by messenger RNA into polypeptide chains. Eukaryotic ribosomes (80S)
consist of a large 60S subunit and a small 40S subunit, containing four rRNA molecules and
approximately 80 proteins. The ribosome is fundamentally a ribozyme, with catalysis performed
by rRNA.")

(defnode *spliceosome* molecular-machine
  :name "Spliceosome"
  :description "A dynamic multi-megadalton ribonucleoprotein complex that catalyzes the removal
of introns from precursor messenger RNA in eukaryotic cells. The major spliceosome comprises five
small nuclear RNAs (U1, U2, U4, U5, U6) and over 100 associated proteins. It assembles de novo
on each intron through a series of ordered RNA-RNA and RNA-protein rearrangements.")

(defnode *proteasome* molecular-machine
  :name "Proteasome"
  :description "A large barrel-shaped protease complex responsible for the regulated degradation
of ubiquitin-tagged proteins in eukaryotic cells. The 26S proteasome consists of a 20S catalytic
core particle capped by 19S regulatory particles that recognize ubiquitinated substrates, unfold
them, and thread them into the proteolytic chamber for processive degradation into short peptides.")

(defnode *chaperone-complex* molecular-machine
  :name "Chaperone Complex"
  :description "A molecular machine that assists in the correct folding of newly synthesized or
stress-denatured proteins by providing a protected environment that prevents aggregation. Major
chaperone systems include the GroEL/GroES chaperonin in bacteria and the TRiC/CCT complex in
eukaryotes, which encapsulate unfolded polypeptides within a cage-like structure and consume ATP
to drive conformational cycling.")

(defnode *dna-helicase* molecular-machine
  :name "DNA Helicase"
  :description "An ATP-dependent enzyme that unwinds double-stranded DNA by disrupting the
hydrogen bonds between complementary base pairs. DNA helicases are essential for replication,
transcription, repair, and recombination. They translocate along one strand of the duplex in
a defined polarity (3' to 5' or 5' to 3') and many function as hexameric ring-shaped complexes
that encircle single-stranded DNA.")

(defnode *dna-polymerase* molecular-machine
  :name "DNA Polymerase"
  :description "An enzyme that synthesizes new DNA strands by catalyzing the addition of
deoxyribonucleotides complementary to a template strand, extending the chain in the 5' to 3'
direction. Replicative DNA polymerases possess proofreading exonuclease activity that confers
high fidelity, with error rates of approximately one in ten million nucleotides. Multiple
specialized polymerases exist for replication, repair, and translesion synthesis.")

(defnode *rna-polymerase* molecular-machine
  :name "RNA Polymerase"
  :description "A multi-subunit enzyme that catalyzes the transcription of DNA into RNA by
synthesizing a complementary RNA strand in the 5' to 3' direction. Eukaryotic cells contain
three nuclear RNA polymerases: Pol I transcribes ribosomal RNA precursors, Pol II transcribes
messenger RNAs and most small nuclear RNAs, and Pol III transcribes transfer RNAs and 5S rRNA.")

(defnode *telomerase-complex* molecular-machine
  :name "Telomerase"
  :description "A specialized reverse transcriptase ribonucleoprotein complex that maintains
telomere length by adding repetitive TTAGGG sequences to chromosome ends. Telomerase consists of
a catalytic protein subunit (TERT) and an integral RNA component (TERC) that serves as the
template for telomere repeat synthesis. Its activity is tightly regulated, being active in stem
cells and germ cells but repressed in most somatic tissues.")

;;; ===========================================================================
;;; 6. DNA Repair Mechanisms
;;; ===========================================================================

(defnode *base-excision-repair* dna-repair-mechanism
  :name "Base Excision Repair (BER)"
  :description "A DNA repair pathway that corrects small, non-helix-distorting base lesions
caused by oxidation, alkylation, or deamination. The process is initiated by a DNA glycosylase
that recognizes and removes the damaged base, creating an abasic site. An AP endonuclease then
cleaves the backbone, and the gap is filled by DNA polymerase beta and sealed by DNA ligase.")

(defnode *nucleotide-excision-repair* dna-repair-mechanism
  :name "Nucleotide Excision Repair (NER)"
  :description "A versatile DNA repair pathway that removes bulky, helix-distorting lesions such
as pyrimidine dimers caused by ultraviolet radiation and chemical adducts. The mechanism involves
damage recognition, dual incision of the damaged strand on both sides of the lesion to excise a
short oligonucleotide, followed by gap filling and ligation. Defects in NER cause xeroderma
pigmentosum.")

(defnode *mismatch-repair* dna-repair-mechanism
  :name "Mismatch Repair (MMR)"
  :description "A post-replicative DNA repair system that corrects base-base mismatches and small
insertion-deletion loops that escape proofreading by DNA polymerase. The MutS homolog recognizes
the mismatch, MutL coordinates the repair response, and the newly synthesized strand is
identified and excised. Defects in mismatch repair genes cause Lynch syndrome and microsatellite
instability in cancers.")

(defnode *homologous-recombination-repair* dna-repair-mechanism
  :name "Homologous Recombination Repair (HRR)"
  :description "A high-fidelity DNA double-strand break repair pathway that uses an undamaged
homologous sequence, typically the sister chromatid, as a template for accurate repair. The
process involves end resection to generate 3' single-stranded overhangs, strand invasion
mediated by RAD51, and resolution of recombination intermediates. BRCA1 and BRCA2 are critical
participants in this pathway.")

(defnode *non-homologous-end-joining* dna-repair-mechanism
  :name "Non-Homologous End Joining (NHEJ)"
  :description "A DNA double-strand break repair pathway that directly ligates broken DNA ends
without requiring a homologous template. The Ku70/Ku80 heterodimer binds to the broken ends,
recruits DNA-PKcs, and the XRCC4-Ligase IV complex seals the break. While faster than homologous
recombination, NHEJ is error-prone and can introduce small insertions or deletions at the
repair junction.")

(defnode *direct-repair* dna-repair-mechanism
  :name "Direct Repair"
  :description "The simplest DNA repair mechanism, in which damaged bases are chemically reversed
in situ without excision of nucleotides or breakage of the phosphodiester backbone. Examples
include photoreactivation of pyrimidine dimers by photolyase and removal of O6-methylguanine
by O6-methylguanine-DNA methyltransferase (MGMT), which transfers the methyl group to an
internal cysteine residue in a stoichiometric, self-inactivating reaction.")

;;; ===========================================================================
;;; 7. Gene Regulation
;;; ===========================================================================

(defnode *gene-regulation-concept* molecular-process
  :name "Gene Regulation"
  :description "The set of mechanisms by which cells control the timing, location, and amount of
gene expression. Gene regulation operates at multiple levels including transcriptional initiation,
RNA processing, mRNA stability, translational efficiency, and post-translational modification.
Precise regulation of gene expression is essential for cell differentiation, development, and
homeostasis.")

(defnode *promoter-concept* molecular-process
  :name "Promoter"
  :description "A regulatory DNA sequence located upstream of a gene that serves as the binding
site for RNA polymerase and general transcription factors to initiate transcription. Eukaryotic
promoters often contain a TATA box approximately 25 to 30 base pairs upstream of the
transcription start site, along with other elements such as the Inr, BRE, and DPE that
collectively determine the basal level of transcription.")

(defnode *enhancer-concept* molecular-process
  :name "Enhancer"
  :description "A cis-regulatory DNA element that increases transcription of a target gene when
bound by specific transcription factors, often acting over distances of tens to hundreds of
kilobases. Enhancers function independently of their orientation and position relative to the
promoter, communicating through chromatin looping mechanisms mediated by cohesin and the
mediator complex.")

(defnode *silencer-concept* molecular-process
  :name "Silencer"
  :description "A cis-regulatory DNA element that represses transcription of a target gene when
bound by repressor proteins. Silencers can act over variable distances and function in an
orientation-independent manner, analogous to enhancers but with opposite effect. Silencer-bound
repressors recruit histone deacetylases and other chromatin-modifying complexes to establish a
transcriptionally repressive chromatin state.")

(defnode *transcription-factor-concept* molecular-process
  :name "Transcription Factor"
  :description "A protein that binds to specific DNA sequences to regulate the rate of
transcription of genetic information from DNA to messenger RNA. Transcription factors contain
DNA-binding domains such as zinc fingers, helix-turn-helix, or leucine zippers, and activation
or repression domains that interact with the basal transcription machinery or chromatin-modifying
complexes to modulate gene expression.")

(defnode *operon-concept* molecular-process
  :name "Operon"
  :description "A unit of gene regulation in prokaryotes consisting of a cluster of functionally
related genes transcribed as a single polycistronic mRNA under the control of a shared promoter
and operator. The operon model, proposed by Jacob and Monod in 1961, explains how bacteria
coordinate the expression of metabolically related enzymes in response to environmental signals.")

(defnode *lac-operon* molecular-process
  :name "Lac Operon"
  :description "The prototypical inducible operon in Escherichia coli, encoding enzymes required
for lactose metabolism: beta-galactosidase (lacZ), lactose permease (lacY), and
thiogalactoside transacetylase (lacA). The lac operon is subject to dual regulation by the lac
repressor, which is inactivated by allolactose, and by the catabolite activator protein (CAP),
which activates transcription when glucose is absent.")

(defnode *trp-operon* molecular-process
  :name "Trp Operon"
  :description "A repressible operon in Escherichia coli encoding five enzymes required for
tryptophan biosynthesis. The trp operon is regulated by the trp repressor, which binds the
operator only when complexed with tryptophan as a corepressor, and by an attenuation mechanism
that senses the level of charged tryptophanyl-tRNA through ribosome stalling at tandem
tryptophan codons in a leader peptide sequence.")

;;; ===========================================================================
;;; 8. Chromatin and DNA Packaging
;;; ===========================================================================

(defnode *chromatin-concept* molecular-process
  :name "Chromatin"
  :description "The complex of DNA, histone proteins, and associated non-histone proteins that
constitutes the physiological form of the eukaryotic genome. Chromatin structure is highly
dynamic, transitioning between open and condensed states to regulate access to the genetic
information. The fundamental repeating unit of chromatin is the nucleosome, and higher-order
folding produces increasingly compact structures.")

(defnode *euchromatin* molecular-process
  :name "Euchromatin"
  :description "A lightly packed, transcriptionally active form of chromatin that is enriched in
acetylated histones and methylated histone H3 at lysine 4. Euchromatin adopts an open
conformation that is accessible to transcription factors and RNA polymerase, and it replicates
early during S phase. The majority of gene-dense regions of the genome exist as euchromatin in
most cell types.")

(defnode *heterochromatin* molecular-process
  :name "Heterochromatin"
  :description "A tightly packed, transcriptionally silent form of chromatin characterized by
methylation of histone H3 at lysine 9, binding of heterochromatin protein 1 (HP1), and DNA
methylation. Constitutive heterochromatin is found at centromeres and telomeres in all cell
types, while facultative heterochromatin encompasses genes that are silenced in a
developmentally regulated manner, such as the inactive X chromosome.")

(defnode *histone-concept* molecular-process
  :name "Histone"
  :description "A family of small, highly basic proteins that serve as the principal structural
components of chromatin. The core histones H2A, H2B, H3, and H4 assemble into an octamer
around which DNA is wrapped, while the linker histone H1 stabilizes higher-order chromatin
structure. Histone tails are subject to extensive post-translational modifications that
constitute a histone code regulating chromatin accessibility and gene expression.")

(defnode *nucleosome-concept* molecular-process
  :name "Nucleosome"
  :description "The fundamental repeating structural unit of eukaryotic chromatin, consisting of
approximately 147 base pairs of DNA wrapped 1.65 times around an octamer of core histone
proteins (two copies each of H2A, H2B, H3, and H4). Nucleosomes compact DNA approximately
six-fold and are connected by linker DNA of variable length. Their positioning along the genome
influences all DNA-templated processes including transcription, replication, and repair.")

;;; ===========================================================================
;;; 9. Post-translational Modifications
;;; ===========================================================================

(defnode *phosphorylation* molecular-process
  :name "Phosphorylation"
  :description "A reversible post-translational modification in which a phosphate group is
covalently attached to serine, threonine, or tyrosine residues of a protein by kinase enzymes.
Phosphorylation is the most prevalent regulatory modification in eukaryotic cells, controlling
protein activity, localization, and interactions. It is reversed by phosphatase enzymes and
plays central roles in signal transduction cascades.")

(defnode *glycosylation* molecular-process
  :name "Glycosylation"
  :description "A post-translational modification involving the enzymatic attachment of
carbohydrate moieties to proteins, occurring as N-linked glycosylation on asparagine residues
or O-linked glycosylation on serine and threonine residues. Glycosylation occurs primarily in
the endoplasmic reticulum and Golgi apparatus and affects protein folding, stability, cell-cell
recognition, and immune function.")

(defnode *ubiquitination* molecular-process
  :name "Ubiquitination"
  :description "A post-translational modification in which the small protein ubiquitin is
covalently attached to lysine residues of target proteins through an enzymatic cascade involving
E1 activating enzymes, E2 conjugating enzymes, and E3 ligases. Polyubiquitination with
lysine-48-linked chains targets proteins for proteasomal degradation, while other chain types
and monoubiquitination regulate DNA repair, endocytosis, and signal transduction.")

(defnode *acetylation-process* molecular-process
  :name "Acetylation"
  :description "A post-translational modification in which an acetyl group is transferred from
acetyl-CoA to the epsilon-amino group of lysine residues by acetyltransferase enzymes. Histone
acetylation neutralizes the positive charge of lysine side chains, weakening histone-DNA
interactions and promoting an open chromatin conformation associated with active transcription.
Non-histone protein acetylation regulates metabolism, signaling, and protein stability.")

(defnode *methylation-process* molecular-process
  :name "Methylation"
  :description "A post-translational modification in which one to three methyl groups are added
to lysine or arginine residues of proteins by methyltransferase enzymes. Histone methylation
can either activate or repress transcription depending on the specific residue modified:
trimethylation of histone H3 lysine 4 marks active promoters, while trimethylation of H3 lysine
27 is associated with Polycomb-mediated gene silencing.")

;;; ===========================================================================
;;; 10. Signaling Pathways
;;; ===========================================================================

(defnode *signal-transduction-concept* signaling-pathway
  :name "Signal Transduction"
  :description "The process by which extracellular signals are detected by cell surface or
intracellular receptors and converted into intracellular responses through cascades of molecular
interactions. Signal transduction pathways amplify and integrate diverse signals to produce
specific cellular outcomes including changes in gene expression, metabolism, cell shape, and
motility. Dysregulation of signaling pathways is a hallmark of cancer.")

(defnode *mapk-pathway* signaling-pathway
  :name "MAPK/ERK Pathway"
  :description "A highly conserved signal transduction cascade that relays extracellular growth
factor signals from receptor tyrosine kinases through the sequential activation of Ras, Raf,
MEK, and ERK kinases. The MAPK/ERK pathway regulates cell proliferation, differentiation,
and survival. Oncogenic mutations in components of this pathway, particularly KRAS and BRAF,
are among the most frequent drivers of human cancer.")

(defnode *wnt-pathway* signaling-pathway
  :name "Wnt Signaling Pathway"
  :description "A highly conserved signaling cascade initiated by Wnt ligands binding to Frizzled
receptors and LRP5/6 co-receptors, leading to stabilization of beta-catenin and its nuclear
translocation to activate target gene transcription. The Wnt pathway is essential for embryonic
development, stem cell maintenance, and tissue homeostasis. Aberrant Wnt signaling, particularly
through APC mutations, drives colorectal carcinogenesis.")

(defnode *notch-pathway* signaling-pathway
  :name "Notch Signaling Pathway"
  :description "A juxtacrine signaling pathway in which transmembrane Notch receptors on one cell
interact with Delta or Jagged ligands on an adjacent cell, triggering proteolytic cleavage that
releases the Notch intracellular domain (NICD). NICD translocates to the nucleus where it forms
a transcriptional activation complex with CSL/RBPJ. Notch signaling governs cell fate decisions
during development and maintains stem cell populations in adult tissues.")

(defnode *hedgehog-pathway* signaling-pathway
  :name "Hedgehog Signaling Pathway"
  :description "A developmental signaling pathway in which Hedgehog ligands (Sonic, Indian, or
Desert) bind to the receptor Patched, relieving its inhibition of the signal transducer
Smoothened. This activates Gli transcription factors that regulate target genes involved in cell
proliferation and patterning. The pathway is essential for embryonic development and limb
patterning, and its aberrant activation drives basal cell carcinoma and medulloblastoma.")

(defnode *second-messenger-concept* signaling-pathway
  :name "Second Messenger System"
  :description "An intracellular signaling mechanism in which small molecules or ions relay and
amplify signals received at the cell surface. Major second messengers include cyclic AMP,
generated by adenylyl cyclase in response to G-protein-coupled receptor activation; inositol
trisphosphate and diacylglycerol, produced by phospholipase C; and calcium ions, released from
the endoplasmic reticulum. Second messengers enable rapid, amplified cellular responses.")
