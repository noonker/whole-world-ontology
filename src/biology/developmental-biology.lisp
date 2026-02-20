;;;; developmental-biology.lisp — Embryonic stages, germ layers, morphogenesis, stem cells

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; Embryonic Stages
;;; ===========================================================================

(defnode *zygote-stage* developmental-stage
  :name "Zygote Stage"
  :description "The initial single-celled stage formed by the fusion of male and female
gametes during fertilization. The zygote is totipotent and contains the complete
diploid genome of the new organism. This stage marks the beginning of embryonic
development and precedes the first mitotic cleavage division."
  :order 1)

(defnode *cleavage-stage* developmental-stage
  :name "Cleavage Stage"
  :description "A series of rapid mitotic divisions of the zygote that partition the
cytoplasm into progressively smaller cells called blastomeres. Cleavage divisions
occur without significant cell growth, resulting in an increasing number of cells
with a decreasing cell volume. The pattern of cleavage is influenced by the amount
and distribution of yolk within the egg."
  :order 2)

(defnode *morula-stage* developmental-stage
  :name "Morula Stage"
  :description "A solid ball of approximately 16 to 32 cells formed by successive
cleavage divisions. The morula resembles a mulberry in appearance and represents
a transitional stage before cavitation begins. In mammals, compaction occurs at
this stage as outer cells form tight junctions and become polarized."
  :order 3)

(defnode *blastula-stage* developmental-stage
  :name "Blastula Stage"
  :description "A hollow sphere of cells surrounding a fluid-filled cavity called the
blastocoel. In mammals, the equivalent structure is the blastocyst, which
differentiates into an inner cell mass and an outer trophoblast layer. The blastula
stage establishes the first spatial asymmetries critical for subsequent axis
formation and gastrulation."
  :order 4)

(defnode *gastrula-stage* developmental-stage
  :name "Gastrula Stage"
  :description "The stage at which the three primary germ layers—ectoderm, mesoderm, and
endoderm—are established through dramatic cell movements collectively known as
gastrulation. Invagination, involution, and epiboly reorganize the blastula into
a multilayered embryo. This stage defines the basic body plan and establishes the
primary body axes."
  :order 5)

(defnode *neurula-stage* developmental-stage
  :name "Neurula Stage"
  :description "The stage during which the neural plate folds to form the neural tube, the
precursor of the central nervous system. Neurulation involves coordinated cell shape
changes, convergent extension, and neural crest cell delamination. Failure of neural
tube closure leads to congenital defects such as spina bifida and anencephaly."
  :order 6)

(defnode *organogenesis-stage* developmental-stage
  :name "Organogenesis Stage"
  :description "The phase of embryonic development during which the three germ layers
interact and differentiate to form the rudiments of all major organ systems.
Organogenesis involves complex reciprocal inductive interactions between tissues,
precise regulation of cell proliferation and apoptosis, and progressive restriction
of developmental potential."
  :order 7)

(defnode *fetal-stage* developmental-stage
  :name "Fetal Stage"
  :description "The period of development following organogenesis in which established organ
systems undergo growth, maturation, and functional differentiation. In humans, the
fetal stage spans from approximately the ninth week of gestation until birth. This
stage is characterized by rapid growth, skeletal ossification, and the development
of coordinated physiological responses."
  :order 8)

(defnode *larval-stage* developmental-stage
  :name "Larval Stage"
  :description "A free-living, immature form found in many invertebrates and some vertebrates
that is morphologically distinct from the adult. Larvae are often adapted for
dispersal and feeding in different ecological niches than the adult form. Examples
include the tadpole of amphibians, the caterpillar of lepidopterans, and the
trochophore of marine annelids."
  :order 9)

(defnode *metamorphosis-stage* developmental-stage
  :name "Metamorphosis Stage"
  :description "A dramatic post-embryonic transformation in which the larval body plan is
remodeled into the adult form. Metamorphosis involves extensive tissue remodeling,
including programmed cell death of larval structures and proliferation of adult
progenitor cells. In amphibians, this process is regulated by thyroid hormone,
while in insects it is controlled by ecdysone and juvenile hormone."
  :order 10)

;;; ===========================================================================
;;; Germ Layers
;;; ===========================================================================

(defnode *ectoderm* germ-layer
  :name "Ectoderm"
  :description "The outermost primary germ layer established during gastrulation. The
ectoderm gives rise to the epidermis and its derivatives, the nervous system
including the brain and spinal cord, neural crest cells, and sensory organs.
Surface ectoderm forms the skin and associated structures, while the neuroectoderm
generates the entire central and peripheral nervous systems.")

(defnode *mesoderm* germ-layer
  :name "Mesoderm"
  :description "The middle primary germ layer positioned between the ectoderm and endoderm.
The mesoderm differentiates into the musculoskeletal system, circulatory system,
excretory system, and connective tissues. It is subdivided into axial mesoderm
(notochord), paraxial mesoderm (somites), intermediate mesoderm (kidneys and
gonads), and lateral plate mesoderm (body wall and visceral coverings).")

(defnode *endoderm* germ-layer
  :name "Endoderm"
  :description "The innermost primary germ layer that lines the primitive gut tube. The
endoderm gives rise to the epithelial lining of the gastrointestinal tract,
respiratory tract, and associated organs including the liver, pancreas, thyroid,
and lungs. Endoderm differentiation is regulated by signaling gradients along
the anterior-posterior axis that specify regional organ identity.")

;;; ===========================================================================
;;; Morphogenetic Processes
;;; ===========================================================================

(defnode *gastrulation* morphogenetic-process
  :name "Gastrulation"
  :description "The fundamental morphogenetic process that transforms the single-layered
blastula into a multilayered gastrula with ectoderm, mesoderm, and endoderm.
Gastrulation involves coordinated cell movements including invagination, involution,
ingression, and epiboly. It establishes the body axes and the spatial relationships
among the germ layers that are essential for subsequent organogenesis.")

(defnode *neurulation* morphogenetic-process
  :name "Neurulation"
  :description "The morphogenetic process by which the neural plate bends and closes to form
the neural tube, the embryonic precursor of the brain and spinal cord. Primary
neurulation involves folding of the neural plate epithelium, while secondary
neurulation forms the posterior neural tube by cavitation of a solid cord of cells.
Neural crest cells delaminate from the dorsal neural tube during this process.")

(defnode *segmentation-process* morphogenetic-process
  :name "Segmentation"
  :description "The process by which the body plan is divided into repeating metameric units
along the anterior-posterior axis. In vertebrates, segmentation is most evident
in the formation of somites from presomitic mesoderm, governed by a molecular
oscillator known as the segmentation clock. In arthropods, parasegments are
established by pair-rule and segment polarity genes.")

(defnode *pattern-formation* morphogenetic-process
  :name "Pattern Formation"
  :description "The process by which spatial patterns of cell differentiation are organized
within developing tissues and organs. Pattern formation relies on morphogen
gradients, cell-cell signaling, and transcription factor networks to assign
positional identity to cells. The French Flag model describes how cells interpret
concentration thresholds of diffusible signals to adopt distinct fates.")

(defnode *axis-formation* morphogenetic-process
  :name "Axis Formation"
  :description "The establishment of the primary body axes—anterior-posterior, dorsal-ventral,
and left-right—during early embryonic development. Axis specification often
begins with maternal determinants asymmetrically distributed in the egg cytoplasm
and is refined through zygotic signaling pathways. Symmetry breaking events such
as cortical rotation in amphibians and nodal flow in mammals establish laterality.")

(defnode *limb-development* morphogenetic-process
  :name "Limb Development"
  :description "The morphogenetic program that generates vertebrate limbs from limb bud
mesenchyme and overlying ectoderm. Three signaling centers coordinate limb
patterning: the apical ectodermal ridge controls proximal-distal outgrowth, the
zone of polarizing activity specifies anterior-posterior identity through Sonic
hedgehog signaling, and the dorsal ectoderm establishes dorsal-ventral polarity.")

(defnode *angiogenesis* morphogenetic-process
  :name "Angiogenesis"
  :description "The formation of new blood vessels from pre-existing vasculature through
sprouting, branching, and remodeling. During development, angiogenesis is driven
by vascular endothelial growth factor signaling and involves tip cell selection,
stalk cell proliferation, and lumen formation. This process is essential for
organ growth and tissue homeostasis beyond the diffusion limit of oxygen.")

(defnode *apoptosis-developmental* morphogenetic-process
  :name "Developmental Apoptosis"
  :description "Programmed cell death that sculpts tissues and eliminates superfluous cells
during normal embryonic development. Developmental apoptosis is essential for
digit separation in tetrapod limbs, elimination of interdigital webbing, neural
tube closure, and immune system maturation. The process is regulated by the
Bcl-2 family of proteins and executed by caspase cascades.")

(defnode *epithelial-mesenchymal-transition* morphogenetic-process
  :name "Epithelial-Mesenchymal Transition"
  :description "A fundamental morphogenetic process in which polarized epithelial cells
undergo biochemical changes to acquire a migratory mesenchymal phenotype. EMT is
essential for gastrulation, neural crest migration, and heart valve formation.
Cells downregulate E-cadherin, lose apical-basal polarity, and gain motility
through cytoskeletal reorganization mediated by transcription factors such as
Snail, Slug, and Twist.")

(defnode *cell-migration-developmental* morphogenetic-process
  :name "Developmental Cell Migration"
  :description "The directed movement of cells from their site of origin to their final
destination during embryonic development. Migrating cell populations include
neural crest cells, primordial germ cells, and lateral line primordia. Cell
migration is guided by chemotactic gradients, substrate adhesion molecules, and
contact-mediated repulsion, and is essential for proper tissue assembly and
organogenesis.")

;;; ===========================================================================
;;; Stem Cell Types
;;; ===========================================================================

(defnode *totipotent-stem-cell* stem-cell-type
  :name "Totipotent Stem Cell"
  :description "A stem cell capable of giving rise to all cell types of the organism,
including both embryonic and extraembryonic tissues such as the placenta. In
mammals, only the zygote and early blastomeres up to approximately the 8-cell
stage are considered truly totipotent. Totipotency represents the highest level
of developmental potential."
  :potency :totipotent)

(defnode *pluripotent-stem-cell* stem-cell-type
  :name "Pluripotent Stem Cell"
  :description "A stem cell that can differentiate into any cell type derived from the three
primary germ layers—ectoderm, mesoderm, and endoderm—but cannot form
extraembryonic tissues. Pluripotent cells are found in the inner cell mass of the
blastocyst and can be maintained indefinitely in culture under appropriate
conditions while retaining their differentiation capacity."
  :potency :pluripotent)

(defnode *multipotent-stem-cell* stem-cell-type
  :name "Multipotent Stem Cell"
  :description "A stem cell with the capacity to differentiate into multiple, but limited,
cell types typically within a single germ layer or tissue lineage. Examples include
hematopoietic stem cells that generate all blood cell types and mesenchymal stem
cells that produce bone, cartilage, and adipose tissue. Multipotent stem cells
are critical for tissue maintenance and repair throughout life."
  :potency :multipotent)

(defnode *induced-pluripotent-stem-cell* stem-cell-type
  :name "Induced Pluripotent Stem Cell"
  :description "A somatic cell that has been reprogrammed to a pluripotent state through
the ectopic expression of defined transcription factors, typically Oct4, Sox2,
Klf4, and c-Myc. First generated by Shinya Yamanaka in 2006, iPSCs closely
resemble embryonic stem cells in gene expression, epigenetic state, and
differentiation potential, offering a powerful tool for disease modeling and
regenerative medicine."
  :potency :pluripotent)

(defnode *embryonic-stem-cell* stem-cell-type
  :name "Embryonic Stem Cell"
  :description "A pluripotent stem cell derived from the inner cell mass of a preimplantation
blastocyst-stage embryo. Embryonic stem cells can self-renew indefinitely in vitro
while maintaining the ability to differentiate into all somatic cell lineages.
They are sustained in an undifferentiated state by LIF/STAT3 and BMP signaling in
mice, and FGF/Activin signaling in humans."
  :potency :pluripotent)

;;; ===========================================================================
;;; Model Organisms
;;; ===========================================================================

(defnode *drosophila-model* model-organism
  :name "Drosophila melanogaster"
  :description "The premier invertebrate model for genetics and developmental biology,
instrumental in elucidating the genetic control of body plan specification.
Studies in Drosophila revealed homeotic selector genes, morphogen gradients, and
signaling pathways conserved across metazoans. Its short generation time, large
brood sizes, and powerful genetic tools make it indispensable."
  :common-name "Fruit fly"
  :species "Drosophila melanogaster")

(defnode *c-elegans-model* model-organism
  :name "Caenorhabditis elegans"
  :description "A transparent nematode with an invariant cell lineage of exactly 959 somatic
cells in the adult hermaphrodite, making it the only metazoan with a completely
mapped developmental cell lineage. C. elegans was the first multicellular organism
to have its genome fully sequenced and its complete neuronal wiring diagram
reconstructed."
  :common-name "Roundworm"
  :species "Caenorhabditis elegans")

(defnode *zebrafish-model* model-organism
  :name "Danio rerio"
  :description "A small tropical freshwater fish that has become a leading vertebrate model
for developmental biology due to its optical transparency during embryogenesis,
external fertilization, and rapid development. Large-scale forward genetic screens
in zebrafish have identified thousands of genes essential for vertebrate
organogenesis, and its amenability to live imaging enables real-time visualization
of developmental processes."
  :common-name "Zebrafish"
  :species "Danio rerio")

(defnode *xenopus-model* model-organism
  :name "Xenopus laevis"
  :description "An aquatic frog that has been central to the study of vertebrate embryology
since the mid-twentieth century. Its large, robust embryos are ideal for
microsurgical manipulation, fate mapping, and explant assays. Xenopus research
has been foundational in understanding mesoderm induction, organizer function,
and the molecular basis of axis formation."
  :common-name "African clawed frog"
  :species "Xenopus laevis")

(defnode *mouse-model* model-organism
  :name "Mus musculus"
  :description "The primary mammalian model organism for developmental biology, genetics, and
biomedical research. The mouse genome is extensively annotated, and sophisticated
genetic tools including knockout, knock-in, conditional mutagenesis, and CRISPR
editing enable precise functional analysis. Mouse development closely parallels
human embryogenesis, making it invaluable for modeling human disease."
  :common-name "House mouse"
  :species "Mus musculus")

(defnode *chick-model* model-organism
  :name "Gallus gallus"
  :description "A classical model for experimental embryology valued for the accessibility
of the embryo within the egg, enabling surgical manipulation, tissue grafting,
and real-time observation. Chick embryos were instrumental in the discovery of
the organizer, neural crest migration pathways, and limb patterning mechanisms.
Electroporation techniques allow efficient gene misexpression studies in vivo."
  :common-name "Chicken"
  :species "Gallus gallus")

(defnode *arabidopsis-model* model-organism
  :name "Arabidopsis thaliana"
  :description "The principal model organism for plant developmental biology and genetics.
Arabidopsis possesses a small, fully sequenced genome and a rapid life cycle of
approximately six weeks. Studies in Arabidopsis have elucidated the ABC model of
floral organ identity, auxin-mediated patterning, and the genetic networks
controlling meristem maintenance and organogenesis in plants."
  :common-name "Thale cress"
  :species "Arabidopsis thaliana")

(defnode *yeast-model* model-organism
  :name "Saccharomyces cerevisiae"
  :description "A unicellular fungus that serves as a foundational eukaryotic model organism
for cell biology and genetics. Although unicellular, yeast undergoes developmental
processes including mating-type switching, sporulation, and pseudohyphal growth.
Its tractable genetics, conserved cell cycle machinery, and comprehensive deletion
library make it essential for understanding fundamental eukaryotic cellular
processes."
  :common-name "Baker's yeast"
  :species "Saccharomyces cerevisiae")

;;; ===========================================================================
;;; Developmental Signaling Pathways
;;; ===========================================================================

(defnode *wnt-signaling-dev* developmental-signaling
  :name "Wnt Signaling Pathway"
  :description "A highly conserved signaling cascade that regulates cell fate determination,
proliferation, and polarity throughout development. Canonical Wnt signaling
stabilizes beta-catenin, which translocates to the nucleus and activates target
gene transcription via TCF/LEF transcription factors. Wnt signaling is essential
for axis specification, neural crest induction, limb patterning, and stem cell
maintenance.")

(defnode *hedgehog-signaling-dev* developmental-signaling
  :name "Hedgehog Signaling Pathway"
  :description "A signaling pathway mediated by the Hedgehog family of secreted morphogens,
including Sonic hedgehog, Indian hedgehog, and Desert hedgehog in vertebrates.
Hedgehog ligands bind to the Patched receptor, relieving its inhibition of
Smoothened and activating Gli transcription factors. This pathway is critical for
limb patterning, neural tube ventralization, somite differentiation, and tooth
and hair follicle development.")

(defnode *notch-signaling-dev* developmental-signaling
  :name "Notch Signaling Pathway"
  :description "A juxtacrine signaling pathway that mediates cell fate decisions through
direct contact between neighboring cells. Binding of Delta or Jagged ligands to
the Notch receptor triggers proteolytic cleavage and release of the Notch
intracellular domain, which enters the nucleus and activates transcription of Hes
and Hey target genes. Notch signaling governs lateral inhibition, boundary
formation, somitogenesis, and neurogenesis.")

(defnode *bmp-signaling* developmental-signaling
  :name "BMP Signaling Pathway"
  :description "A branch of the TGF-beta superfamily signaling system mediated by bone
morphogenetic proteins. BMPs bind to type I and type II serine-threonine kinase
receptors, activating Smad1/5/8 transcription factors. BMP signaling is essential
for dorsal-ventral axis specification, neural induction through BMP antagonism by
organizer-derived factors such as Noggin and Chordin, bone and cartilage
formation, and kidney development.")

(defnode *fgf-signaling* developmental-signaling
  :name "FGF Signaling Pathway"
  :description "A signaling pathway activated by fibroblast growth factors binding to
receptor tyrosine kinases, triggering RAS/MAPK, PI3K/AKT, and PLCgamma cascades.
FGF signaling is essential for mesoderm induction, limb bud outgrowth via the
apical ectodermal ridge, branching morphogenesis in the lung and kidney, and
maintenance of stem cell pluripotency. The FGF family comprises over 20 ligands
in mammals.")

(defnode *retinoic-acid-signaling* developmental-signaling
  :name "Retinoic Acid Signaling"
  :description "A morphogen signaling pathway mediated by retinoic acid, a metabolite of
vitamin A that diffuses into cells and binds to nuclear retinoic acid receptors
(RARs) and retinoid X receptors (RXRs). Retinoic acid establishes concentration
gradients along the anterior-posterior axis that pattern the hindbrain rhombomeres,
specify Hox gene expression domains, and regulate limb proximodistal identity
and neuronal differentiation.")

;;; ===========================================================================
;;; Developmental Concepts
;;; ===========================================================================

(defnode *induction-concept* morphogenetic-process
  :name "Embryonic Induction"
  :description "The process by which one group of cells influences the developmental fate of
neighboring cells through signaling interactions. First demonstrated by Spemann
and Mangold's organizer transplant experiments in amphibians, induction is a
fundamental mechanism underlying tissue diversification. Inductive signals can
act at short range through direct cell contact or over longer distances via
diffusible morphogens.")

(defnode *competence-concept* morphogenetic-process
  :name "Developmental Competence"
  :description "The ability of a cell or tissue to respond to a specific inductive signal
and adopt a particular developmental fate. Competence is temporally and spatially
restricted, depending on the expression of appropriate receptors and intracellular
signal transduction components. Loss of competence limits the window during which
cells can respond to inductive cues, contributing to the progressive restriction
of developmental potential.")

(defnode *determination-concept* morphogenetic-process
  :name "Cell Determination"
  :description "The commitment of a cell to a specific developmental fate that is stable and
heritable through subsequent cell divisions. Determination is distinguished from
specification in that determined cells maintain their fate even when transplanted
to a different embryonic environment. This commitment is encoded by the stable
expression of master regulatory transcription factors and epigenetic modifications.")

(defnode *differentiation-concept* morphogenetic-process
  :name "Cell Differentiation"
  :description "The process by which a less specialized cell acquires the structural and
functional characteristics of a mature, specialized cell type. Differentiation
involves selective gene expression regulated by transcription factor networks,
chromatin remodeling, and signaling pathway integration. Terminally differentiated
cells typically exit the cell cycle and express tissue-specific proteins that
define their functional identity.")

(defnode *morphogen-gradient* morphogenetic-process
  :name "Morphogen Gradient"
  :description "A concentration gradient of a secreted signaling molecule that provides
positional information to cells in a developing tissue. Cells interpret different
threshold concentrations of the morphogen to activate distinct gene expression
programs and adopt corresponding fates. Classical morphogens include Bicoid in
Drosophila, Sonic hedgehog in vertebrate limb and neural tube patterning, and
Activin in Xenopus mesoderm induction.")

(defnode *homeotic-genes* morphogenetic-process
  :name "Homeotic Genes"
  :description "A class of regulatory genes that specify segment identity along the
anterior-posterior body axis. Mutations in homeotic genes cause the transformation
of one body segment into the likeness of another, as exemplified by the Antennapedia
and Ultrabithorax mutations in Drosophila. Homeotic genes encode transcription
factors containing the highly conserved homeodomain DNA-binding motif and are
organized in genomic clusters with collinear expression patterns.")

(defnode *hox-genes* morphogenetic-process
  :name "Hox Genes"
  :description "A conserved family of homeodomain transcription factors arranged in genomic
clusters that specify positional identity along the anterior-posterior axis in
bilaterian animals. Hox genes exhibit spatial and temporal collinearity, with their
order on the chromosome mirroring their expression domains along the body axis.
Mammals possess four paralogous Hox clusters (HoxA through HoxD) containing a
total of 39 genes derived from tandem duplications and whole-genome duplications.")

(defnode *maternal-effect-genes* morphogenetic-process
  :name "Maternal-Effect Genes"
  :description "Genes whose mRNA or protein products are deposited into the egg cytoplasm by
the mother during oogenesis and direct early embryonic patterning before zygotic
genome activation. In Drosophila, maternal-effect genes such as bicoid, nanos,
and dorsal establish the primary body axes through localized mRNA determinants.
Mutations in these genes produce embryonic phenotypes determined by the mother's
genotype rather than the zygote's own genotype.")
