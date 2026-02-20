;;;; cell-biology.lisp — Cell types, organelles, cellular processes, cell cycle

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; 1. Cell Types
;;; ===========================================================================

(defnode *prokaryotic-cell-node* prokaryotic-cell
  :name "Prokaryotic Cell"
  :description "A cell lacking a membrane-bound nucleus and other membrane-enclosed organelles.
Prokaryotic cells are typically smaller and simpler than eukaryotic cells, with their
genetic material located in a nucleoid region. They include bacteria and archaea, and
reproduce primarily through binary fission.")

(defnode *eukaryotic-cell-node* eukaryotic-cell
  :name "Eukaryotic Cell"
  :description "A cell possessing a true membrane-bound nucleus containing its genetic material.
Eukaryotic cells are characterized by extensive internal compartmentalization through
membrane-bound organelles such as mitochondria, endoplasmic reticulum, and the Golgi
apparatus. They are found in animals, plants, fungi, and protists.")

(defnode *animal-cell-node* animal-cell
  :name "Animal Cell"
  :description "A eukaryotic cell distinguished by the absence of a cell wall and chloroplasts.
Animal cells contain centrioles for cell division, possess relatively small vacuoles,
and rely on mitochondria for aerobic respiration to generate ATP. They exhibit diverse
morphologies corresponding to specialized tissue functions.")

(defnode *plant-cell-node* plant-cell
  :name "Plant Cell"
  :description "A eukaryotic cell characterized by a rigid cellulose cell wall, large central vacuole,
and chloroplasts for photosynthesis. Plant cells maintain turgor pressure through their
vacuole and cell wall, and are interconnected by plasmodesmata that allow cytoplasmic
communication between adjacent cells.")

(defnode *fungal-cell-node* fungal-cell
  :name "Fungal Cell"
  :description "A eukaryotic cell enclosed by a cell wall composed primarily of chitin rather than
cellulose. Fungal cells lack chloroplasts and obtain nutrients through absorption.
They may exist as unicellular organisms such as yeasts or form multicellular
filamentous structures called hyphae in molds and mushrooms.")

(defnode *protist-cell-node* eukaryotic-cell
  :name "Protist Cell"
  :description "A eukaryotic cell belonging to the diverse and largely paraphyletic group of organisms
known as protists. Protist cells exhibit remarkable diversity in form and function,
ranging from photosynthetic algae with chloroplasts to heterotrophic protozoa with
specialized feeding structures such as pseudopodia, cilia, or flagella.")

(defnode *red-blood-cell* cell-type
  :name "Red Blood Cell"
  :description "A highly specialized biconcave disc-shaped cell responsible for oxygen transport in
vertebrates. Mature mammalian red blood cells, or erythrocytes, lack a nucleus and
most organelles, maximizing space for hemoglobin molecules. Their flexible shape
allows passage through narrow capillaries for efficient gas exchange.")

(defnode *neuron-cell* cell-type
  :name "Neuron"
  :description "A specialized electrically excitable cell that processes and transmits information
through electrochemical signals. Neurons possess distinctive structures including
dendrites for receiving signals, a cell body containing the nucleus, and an axon
for conducting action potentials to synaptic terminals where neurotransmitters are released.")

;;; ===========================================================================
;;; 2. Organelles
;;; ===========================================================================

(defnode *nucleus-organelle* organelle
  :name "Nucleus"
  :description "The membrane-bound organelle that houses the cell's chromosomal DNA and serves as
the control center for gene expression. The nucleus is enclosed by a double membrane
called the nuclear envelope, perforated by nuclear pores that regulate molecular
traffic between the nucleus and cytoplasm.")

(defnode *mitochondrion* organelle
  :name "Mitochondrion"
  :description "A double-membrane organelle responsible for aerobic respiration and the majority of
cellular ATP production through oxidative phosphorylation. Mitochondria possess their
own circular DNA and ribosomes, supporting the endosymbiotic theory of their origin
from ancient alpha-proteobacteria.")

(defnode *endoplasmic-reticulum-rough* organelle
  :name "Rough Endoplasmic Reticulum"
  :description "A network of membrane-enclosed tubules and flattened sacs studded with ribosomes on
its cytoplasmic surface. The rough ER is the primary site for synthesis of secretory
proteins, membrane proteins, and lysosomal enzymes, which are co-translationally
inserted into the ER lumen for folding and initial post-translational modification.")

(defnode *endoplasmic-reticulum-smooth* organelle
  :name "Smooth Endoplasmic Reticulum"
  :description "A network of tubular membranes lacking ribosomes on its surface, continuous with the
rough endoplasmic reticulum. The smooth ER is involved in lipid and steroid hormone
synthesis, carbohydrate metabolism, calcium ion storage, and detoxification of drugs
and poisons, particularly abundant in hepatocytes and steroid-producing cells.")

(defnode *golgi-apparatus* organelle
  :name "Golgi Apparatus"
  :description "A stack of flattened membrane-bound cisternae that functions as the cell's processing,
packaging, and distribution center for proteins and lipids. The Golgi apparatus receives
vesicles from the endoplasmic reticulum at its cis face, modifies their contents through
glycosylation and phosphorylation, and dispatches them from its trans face.")

(defnode *ribosome* organelle
  :name "Ribosome"
  :description "A macromolecular complex of ribosomal RNA and proteins that catalyzes the translation
of messenger RNA into polypeptide chains. Ribosomes consist of a large and small subunit
and can function freely in the cytoplasm or bound to the rough endoplasmic reticulum.
Eukaryotic ribosomes sediment at 80S, while prokaryotic ribosomes sediment at 70S.")

(defnode *lysosome* organelle
  :name "Lysosome"
  :description "A membrane-bound organelle containing hydrolytic enzymes that function optimally at
acidic pH, maintained by proton pumps in the lysosomal membrane. Lysosomes are
responsible for intracellular digestion of macromolecules obtained through endocytosis,
phagocytosis, and autophagy, as well as recycling of worn-out cellular components.")

(defnode *peroxisome* organelle
  :name "Peroxisome"
  :description "A single-membrane organelle containing oxidative enzymes that generate and decompose
hydrogen peroxide as a byproduct of their metabolic activities. Peroxisomes are involved
in fatty acid beta-oxidation, detoxification of harmful substances, and biosynthesis of
plasmalogens and bile acids. They proliferate by fission of pre-existing peroxisomes.")

(defnode *vacuole* organelle
  :name "Vacuole"
  :description "A membrane-enclosed compartment filled with fluid that serves various functions depending
on cell type. In plant cells, the large central vacuole maintains turgor pressure, stores
nutrients and waste products, and contains hydrolytic enzymes. In animal cells, smaller
vacuoles participate in endocytosis, exocytosis, and intracellular storage.")

(defnode *chloroplast* organelle
  :name "Chloroplast"
  :description "A double-membrane organelle found in plant and algal cells that carries out photosynthesis,
converting light energy into chemical energy stored in glucose. Chloroplasts contain an
internal thylakoid membrane system where light-dependent reactions occur, and a stroma
where carbon fixation takes place via the Calvin cycle. They possess their own DNA and ribosomes.")

(defnode *centriole* organelle
  :name "Centriole"
  :description "A cylindrical organelle composed of nine triplets of microtubules arranged in a pinwheel
pattern. Centrioles occur in pairs within the centrosome and play a critical role in
organizing the mitotic spindle during cell division. They also serve as basal bodies for
the assembly of cilia and flagella in animal cells.")

(defnode *cytoskeleton-node* organelle
  :name "Cytoskeleton"
  :description "A dynamic network of protein filaments extending throughout the cytoplasm that provides
structural support, facilitates cell movement, and enables intracellular transport. The
cytoskeleton comprises three main types of filaments: microfilaments made of actin,
intermediate filaments, and microtubules composed of tubulin dimers.")

(defnode *vesicle* organelle
  :name "Vesicle"
  :description "A small membrane-enclosed sac that transports materials within the cell or between the
cell and its external environment. Vesicles are involved in secretion, uptake of
extracellular materials, and intracellular trafficking between organelles such as the
endoplasmic reticulum, Golgi apparatus, and plasma membrane.")

(defnode *nucleolus* organelle
  :name "Nucleolus"
  :description "A dense, non-membrane-bound structure within the nucleus where ribosomal RNA genes are
transcribed and ribosomal subunits are assembled. The nucleolus forms around specific
chromosomal regions called nucleolar organizer regions containing tandem repeats of
rRNA genes. It is the most prominent structure visible within the interphase nucleus.")

(defnode *cell-membrane* organelle
  :name "Cell Membrane"
  :description "The semipermeable phospholipid bilayer that encloses every cell, forming the boundary
between the intracellular and extracellular environments. The cell membrane contains
embedded proteins that serve as channels, transporters, receptors, and enzymes, and
its fluid mosaic structure allows lateral movement of lipids and proteins within the bilayer.")

(defnode *cytoplasm* organelle
  :name "Cytoplasm"
  :description "The gel-like substance enclosed within the cell membrane, comprising the cytosol and all
organelles except the nucleus. The cytoplasm is the site of many metabolic pathways
including glycolysis, and contains dissolved ions, small molecules, and macromolecules.
It provides the medium in which organelles are suspended and biochemical reactions occur.")

;;; ===========================================================================
;;; 3. Cytoskeleton Components
;;; ===========================================================================

(defnode *actin-filament* organelle
  :name "Actin Filament"
  :description "A thin, flexible helical polymer of actin monomers approximately 7 nanometers in diameter,
also known as a microfilament. Actin filaments are concentrated beneath the plasma membrane
and are essential for cell shape maintenance, amoeboid movement, cytokinesis through
contractile ring formation, and muscle contraction when interacting with myosin.")

(defnode *microtubule* organelle
  :name "Microtubule"
  :description "A hollow cylindrical polymer approximately 25 nanometers in diameter composed of alpha
and beta tubulin heterodimers. Microtubules radiate from the centrosome and are essential
for maintaining cell shape, forming the mitotic spindle during cell division, providing
tracks for intracellular vesicle transport by motor proteins dynein and kinesin.")

(defnode *intermediate-filament* organelle
  :name "Intermediate Filament"
  :description "A class of cytoskeletal filaments approximately 10 nanometers in diameter, intermediate
in size between actin filaments and microtubules. Intermediate filaments provide
mechanical strength and resistance to shear stress, anchoring the nucleus and other
organelles in place. Examples include keratins in epithelial cells and vimentin in mesenchymal cells.")

;;; ===========================================================================
;;; 4. Cellular Processes
;;; ===========================================================================

(defnode *endocytosis* cellular-process
  :name "Endocytosis"
  :description "The process by which cells internalize extracellular materials by engulfing them in
membrane-derived vesicles. During endocytosis, a portion of the plasma membrane invaginates
to form a pocket that pinches off as an intracellular vesicle. This mechanism is essential
for nutrient uptake, receptor regulation, and pathogen defense.")

(defnode *exocytosis* cellular-process
  :name "Exocytosis"
  :description "The process by which intracellular vesicles fuse with the plasma membrane to release
their contents into the extracellular space. Exocytosis is critical for secretion of
hormones, neurotransmitters, and digestive enzymes, as well as insertion of new membrane
proteins and lipids into the plasma membrane during cell growth.")

(defnode *phagocytosis* cellular-process
  :name "Phagocytosis"
  :description "A specialized form of endocytosis in which cells engulf large particles such as bacteria,
dead cells, or cellular debris by extending pseudopodia around the target. The engulfed
material is enclosed in a phagosome that fuses with lysosomes for degradation. Phagocytosis
is primarily carried out by macrophages, neutrophils, and dendritic cells.")

(defnode *pinocytosis* cellular-process
  :name "Pinocytosis"
  :description "A form of endocytosis in which cells non-selectively internalize small volumes of
extracellular fluid along with dissolved solutes through small membrane invaginations.
Also known as cell drinking, pinocytosis occurs constitutively in most cell types and
allows sampling of the extracellular environment without specificity for particular molecules.")

(defnode *osmosis-process* cellular-process
  :name "Osmosis"
  :description "The net movement of water molecules across a selectively permeable membrane from a
region of lower solute concentration to a region of higher solute concentration. Osmosis
is driven by differences in water potential and is critical for maintaining cell volume,
turgor pressure in plant cells, and proper functioning of kidney tubules.")

(defnode *active-transport* cellular-process
  :name "Active Transport"
  :description "The movement of molecules or ions across a cell membrane against their concentration
gradient, requiring the expenditure of metabolic energy in the form of ATP. Active
transport is mediated by specific carrier proteins or pumps embedded in the membrane,
such as the sodium-potassium ATPase, and is essential for maintaining cellular ion gradients.")

(defnode *passive-transport* cellular-process
  :name "Passive Transport"
  :description "The movement of molecules or ions across a cell membrane down their concentration
gradient without the expenditure of metabolic energy. Passive transport includes simple
diffusion through the lipid bilayer, facilitated diffusion through channel or carrier
proteins, and osmosis of water molecules through aquaporins or the membrane itself.")

(defnode *cell-signaling* cellular-process
  :name "Cell Signaling"
  :description "The complex system of communication that governs cellular activities and coordinates
cell actions. Cell signaling involves the production of signaling molecules by one cell,
their transport to target cells, binding to specific receptors, and activation of
intracellular signal transduction cascades that ultimately alter gene expression or cell behavior.")

(defnode *apoptosis* cellular-process
  :name "Apoptosis"
  :description "A form of programmed cell death characterized by a tightly regulated sequence of
morphological changes including cell shrinkage, chromatin condensation, DNA fragmentation,
and formation of apoptotic bodies. Apoptosis eliminates damaged or unnecessary cells
without triggering inflammation and is essential for development, tissue homeostasis, and immune function.")

(defnode *autophagy* cellular-process
  :name "Autophagy"
  :description "A conserved catabolic process in which cytoplasmic components, including damaged organelles
and protein aggregates, are sequestered within double-membrane autophagosomes and delivered
to lysosomes for degradation and recycling. Autophagy serves as a quality control mechanism
and provides nutrients during starvation to sustain essential cellular functions.")

(defnode *cell-adhesion* cellular-process
  :name "Cell Adhesion"
  :description "The process by which cells attach to neighboring cells or the extracellular matrix through
specialized adhesion molecules on their surface. Cell adhesion is mediated by families of
proteins including cadherins, integrins, selectins, and immunoglobulin superfamily members,
and is fundamental to tissue formation, wound healing, and immune cell trafficking.")

(defnode *cell-migration* cellular-process
  :name "Cell Migration"
  :description "The directed movement of cells in response to chemical, mechanical, or electrical stimuli.
Cell migration involves coordinated cycles of leading edge protrusion through actin
polymerization, formation of new adhesions, cell body contraction by actomyosin forces,
and rear detachment. It is essential for embryonic development, wound healing, and immune responses.")

(defnode *cytokinesis* cellular-process
  :name "Cytokinesis"
  :description "The final stage of cell division in which the cytoplasm of a single cell is divided into
two daughter cells. In animal cells, cytokinesis occurs by formation and constriction of
an actomyosin contractile ring at the cleavage furrow. In plant cells, a cell plate forms
from Golgi-derived vesicles that fuse at the center of the dividing cell.")

;;; ===========================================================================
;;; 5. Cell Cycle Phases
;;; ===========================================================================

(defnode *g0-phase* cell-cycle-phase
  :name "G0 Phase"
  :description "A quiescent state in which cells have exited the active cell cycle and ceased dividing.
Cells in G0 phase remain metabolically active but do not replicate their DNA. Some cells
such as neurons and muscle cells remain permanently in G0, while others such as hepatocytes
can re-enter the cell cycle in response to mitogenic signals."
  :order 0)

(defnode *g1-phase* cell-cycle-phase
  :name "G1 Phase"
  :description "The first gap phase of the cell cycle following mitosis, during which the cell grows
in size, synthesizes proteins and organelles, and prepares for DNA replication. The G1
phase contains the restriction point, a critical checkpoint beyond which the cell commits
to entering S phase and completing the cell cycle independent of mitogenic signals."
  :order 1)

(defnode *s-phase* cell-cycle-phase
  :name "S Phase"
  :description "The synthesis phase of the cell cycle during which the entire nuclear genome is replicated,
producing two identical copies of each chromosome. DNA replication initiates at multiple
origins of replication and proceeds bidirectionally. The centrosome also duplicates during
S phase in preparation for mitotic spindle formation."
  :order 2)

(defnode *g2-phase* cell-cycle-phase
  :name "G2 Phase"
  :description "The second gap phase of the cell cycle occurring between DNA replication and mitosis.
During G2, the cell continues to grow and synthesizes proteins necessary for chromosome
condensation and mitotic spindle assembly. The G2/M checkpoint verifies that DNA
replication is complete and undamaged before the cell proceeds to mitosis."
  :order 3)

(defnode *interphase-node* cellular-process
  :name "Interphase"
  :description "The period of the cell cycle between successive mitotic divisions, encompassing G1, S,
and G2 phases. During interphase, the cell performs its normal metabolic functions, grows,
replicates its DNA, and prepares for division. Interphase typically accounts for
approximately ninety percent of the total cell cycle duration.")

(defnode *prophase* cell-cycle-phase
  :name "Prophase"
  :description "The first stage of mitosis during which chromatin condenses into visible chromosomes,
each consisting of two sister chromatids joined at the centromere. The mitotic spindle
begins to form from the centrosomes, which migrate toward opposite poles of the cell.
The nucleolus disappears and the nuclear envelope begins to break down."
  :order 4)

(defnode *metaphase* cell-cycle-phase
  :name "Metaphase"
  :description "The stage of mitosis during which condensed chromosomes align along the metaphase plate
at the cell's equator, with kinetochore microtubules from opposite spindle poles attached
to the two sister chromatids of each chromosome. The spindle assembly checkpoint ensures
that all chromosomes are properly bioriented before anaphase onset."
  :order 5)

(defnode *anaphase* cell-cycle-phase
  :name "Anaphase"
  :description "The stage of mitosis during which sister chromatids separate and move to opposite poles
of the cell. Anaphase A involves shortening of kinetochore microtubules to pull chromatids
poleward, while anaphase B involves elongation of polar microtubules to push the spindle
poles apart, increasing the overall length of the mitotic spindle."
  :order 6)

(defnode *telophase* cell-cycle-phase
  :name "Telophase"
  :description "The final stage of mitosis during which separated chromosomes arrive at opposite poles
and begin to decondense back into diffuse chromatin. The nuclear envelope reassembles
around each set of chromosomes from fragments of the parent nuclear envelope and
endoplasmic reticulum membranes, and the nucleolus reappears in each daughter nucleus."
  :order 7)

;;; ===========================================================================
;;; 6. Meiosis Concepts
;;; ===========================================================================

(defnode *meiosis-concept* cellular-process
  :name "Meiosis"
  :description "A specialized form of cell division that reduces the chromosome number by half, producing
four genetically distinct haploid gametes from a single diploid parent cell. Meiosis
consists of two successive divisions, meiosis I and meiosis II, and introduces genetic
variation through crossing over and independent assortment of homologous chromosomes.")

(defnode *meiosis-i* cellular-process
  :name "Meiosis I"
  :description "The first division of meiosis, known as the reductional division, in which homologous
chromosome pairs are separated into two daughter cells. During prophase I, homologous
chromosomes synapse and undergo crossing over, exchanging genetic material. The key
distinction from mitosis is that homologs rather than sister chromatids are segregated.")

(defnode *meiosis-ii* cellular-process
  :name "Meiosis II"
  :description "The second division of meiosis, known as the equational division, which closely resembles
mitosis in that sister chromatids are separated. Meiosis II proceeds without an intervening
round of DNA replication, resulting in four haploid daughter cells from the two cells
produced by meiosis I. Each resulting gamete carries a unique combination of alleles.")

(defnode *crossing-over* cellular-process
  :name "Crossing Over"
  :description "The reciprocal exchange of genetic material between non-sister chromatids of homologous
chromosomes during prophase I of meiosis. Crossing over occurs at structures called
chiasmata and results in recombinant chromosomes that carry novel combinations of alleles.
This process is a major source of genetic diversity in sexually reproducing organisms.")

(defnode *independent-assortment* cellular-process
  :name "Independent Assortment"
  :description "The principle that alleles of genes on different chromosomes segregate independently of
one another during meiosis. During metaphase I, the orientation of each homologous pair
on the metaphase plate is random, producing two to the n possible chromosome combinations
in gametes, where n is the haploid chromosome number of the organism.")

;;; ===========================================================================
;;; 7. Cell Junctions
;;; ===========================================================================

(defnode *tight-junction* cell-junction
  :name "Tight Junction"
  :description "A type of cell junction that forms a continuous, nearly impermeable seal between adjacent
epithelial or endothelial cells. Tight junctions are composed of transmembrane proteins
including claudins and occludin that create a barrier preventing paracellular diffusion
of solutes and maintaining distinct apical and basolateral membrane domains.")

(defnode *gap-junction* cell-junction
  :name "Gap Junction"
  :description "A type of cell junction that provides direct cytoplasmic communication between adjacent
cells through clusters of intercellular channels called connexons. Each connexon is
composed of six connexin protein subunits that align with connexins on the neighboring
cell to form a pore permeable to ions, second messengers, and small metabolites up to approximately one kilodalton.")

(defnode *desmosome* cell-junction
  :name "Desmosome"
  :description "A strong adhesive junction that anchors adjacent cells together through cadherin family
proteins, desmoglein and desmocollin, whose cytoplasmic domains connect to intermediate
filaments via adapter proteins desmoplakin and plakoglobin. Desmosomes provide mechanical
strength to tissues subject to considerable stretching, such as skin, heart muscle, and bladder.")

(defnode *plasmodesmata* cell-junction
  :name "Plasmodesmata"
  :description "Microscopic channels that traverse the cell walls of plant cells, creating cytoplasmic
bridges that enable direct cell-to-cell communication and transport of molecules. Each
plasmodesma is lined by plasma membrane and typically contains a strand of endoplasmic
reticulum called the desmotubule. They allow passage of small molecules, RNA, and proteins.")

;;; ===========================================================================
;;; 8. Additional Cell Biology Concepts
;;; ===========================================================================

(defnode *cell-theory* cellular-process
  :name "Cell Theory"
  :description "The foundational principle of biology stating that all living organisms are composed of
one or more cells, the cell is the basic unit of life, and all cells arise from
pre-existing cells through division. Developed by Schleiden, Schwann, and Virchow in
the nineteenth century, cell theory remains a cornerstone of modern biological science.")

(defnode *cell-wall-concept* organelle
  :name "Cell Wall"
  :description "A rigid structural layer surrounding the cell membrane in plants, fungi, bacteria, and
some protists, providing mechanical support and protection. Plant cell walls are composed
primarily of cellulose microfibrils embedded in a matrix of hemicellulose and pectin,
while bacterial cell walls contain peptidoglycan and fungal cell walls contain chitin.")

(defnode *cell-differentiation* cellular-process
  :name "Cell Differentiation"
  :description "The process by which a less specialized cell becomes a more specialized cell type with
distinct structure and function through selective gene expression. During differentiation,
cells activate tissue-specific genes while silencing others through epigenetic mechanisms
including DNA methylation and histone modification, without altering the underlying genome.")

(defnode *cell-polarity* cellular-process
  :name "Cell Polarity"
  :description "The asymmetric organization of cellular components along one or more axes, resulting in
functionally distinct domains within the cell. Cell polarity is essential for directed
secretion in epithelial cells, axon specification in neurons, and asymmetric cell division
during development. It is established and maintained by polarity complexes including PAR proteins.")

(defnode *mitosis-concept* cellular-process
  :name "Mitosis"
  :description "The process of nuclear division in eukaryotic cells that distributes replicated chromosomes
equally into two daughter nuclei, each genetically identical to the parent. Mitosis
proceeds through the sequential stages of prophase, prometaphase, metaphase, anaphase,
and telophase, and is typically followed by cytokinesis to produce two complete daughter cells.")

(defnode *binary-fission* cellular-process
  :name "Binary Fission"
  :description "The asexual reproductive process by which prokaryotic cells divide into two genetically
identical daughter cells. During binary fission, the circular chromosome is replicated
and the two copies are segregated to opposite ends of the elongating cell. A septum
of new cell wall and membrane then forms at midcell, dividing the cell into two.")

(defnode *cell-motility* cellular-process
  :name "Cell Motility"
  :description "The ability of cells to move spontaneously or in response to environmental cues using
metabolic energy. Cell motility encompasses diverse mechanisms including amoeboid movement
driven by actin polymerization, ciliary and flagellar beating powered by dynein motors,
and gliding motility. It is essential for embryogenesis, immune surveillance, and wound repair.")

(defnode *membrane-potential* cellular-process
  :name "Membrane Potential"
  :description "The electrical voltage difference across the plasma membrane resulting from the unequal
distribution of ions between the intracellular and extracellular compartments. The resting
membrane potential, typically around negative seventy millivolts in animal cells, is
maintained primarily by the sodium-potassium ATPase and potassium leak channels.")

(defnode *signal-transduction-node* cellular-process
  :name "Signal Transduction"
  :description "The process by which an extracellular signal is converted into an intracellular response
through a cascade of molecular events. Signal transduction typically involves ligand
binding to a cell surface receptor, activation of intracellular mediators such as G
proteins or kinases, amplification through second messengers, and modulation of target protein activity.")

(defnode *receptor-mediated-endocytosis* cellular-process
  :name "Receptor-Mediated Endocytosis"
  :description "A highly specific form of endocytosis in which extracellular ligands bind to specific
receptors concentrated in clathrin-coated pits on the plasma membrane. The coated pit
invaginates and pinches off to form a clathrin-coated vesicle, which then sheds its coat
and fuses with early endosomes. This pathway is used for uptake of cholesterol-carrying LDL particles.")

(defnode *facilitated-diffusion* cellular-process
  :name "Facilitated Diffusion"
  :description "A form of passive transport in which molecules cross the cell membrane with the assistance
of specific transmembrane proteins, either channel proteins or carrier proteins, without
the expenditure of metabolic energy. Facilitated diffusion follows the concentration
gradient and exhibits saturation kinetics, as the rate is limited by the number of available transport proteins.")

(defnode *sodium-potassium-pump* cellular-process
  :name "Sodium-Potassium Pump"
  :description "An integral membrane protein and ATP-driven antiporter that transports three sodium ions
out of the cell and two potassium ions into the cell per cycle. The sodium-potassium
ATPase is responsible for maintaining the electrochemical gradients of sodium and potassium
across the plasma membrane, consuming approximately one-third of a cell's total ATP production.")

(defnode *cell-senescence* cellular-process
  :name "Cell Senescence"
  :description "A state of irreversible cell cycle arrest in which cells remain metabolically active but
permanently cease dividing, often triggered by telomere shortening, DNA damage, or
oncogene activation. Senescent cells secrete a characteristic senescence-associated
secretory phenotype including inflammatory cytokines, and their accumulation is associated with aging.")
