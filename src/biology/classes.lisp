;;;; classes.lisp — CLOS class hierarchy for the biology domain
;;;;
;;;; The class hierarchy encodes the primary taxonomic (is-a) relationships.
;;;; Additional cross-cutting relationships are captured as edges in
;;;; relationships.lisp.

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; TAXONOMY — classification of organisms
;;; ===========================================================================

(defclass taxonomic-rank (ontology-node)
  ((rank-level
    :initarg :level
    :accessor rank-level
    :initform nil
    :documentation "Numeric level: 1=domain … 8=species."))
  (:documentation "A level in the Linnaean taxonomic hierarchy."))

(defclass taxon (ontology-node)
  ((common-name
    :initarg :common-name
    :accessor taxon-common-name
    :initform nil
    :documentation "Vernacular name, e.g. \"mammals\".")
   (scientific-name
    :initarg :scientific-name
    :accessor taxon-scientific-name
    :initform nil
    :documentation "Formal Latin binomial or uninomial.")
   (rank
    :initarg :rank
    :accessor taxon-rank
    :initform nil
    :documentation "Keyword for the rank: :domain, :kingdom, :phylum, etc."))
  (:documentation "A named group of organisms at some taxonomic rank."))

(defclass domain-taxon (taxon) ()
  (:documentation "Highest taxonomic rank: Bacteria, Archaea, Eukarya."))

(defclass kingdom-taxon (taxon) ()
  (:documentation "Major subdivision of a domain: Animalia, Plantae, Fungi, etc."))

(defclass phylum-taxon (taxon) ()
  (:documentation "Major body-plan division within a kingdom."))

(defclass class-taxon (taxon) ()
  (:documentation "Subdivision within a phylum."))

(defclass order-taxon (taxon) ()
  (:documentation "Subdivision within a class."))

(defclass family-taxon (taxon) ()
  (:documentation "Subdivision within an order."))

(defclass genus-taxon (taxon) ()
  (:documentation "Subdivision within a family."))

(defclass species-taxon (taxon)
  ((binomial-name
    :initarg :binomial
    :accessor binomial-name
    :initform nil
    :documentation "Binomial name, e.g. \"Homo sapiens\"."))
  (:documentation "The fundamental unit of biological classification."))

;;; ===========================================================================
;;; CELL BIOLOGY
;;; ===========================================================================

(defclass cell-type (ontology-node) ()
  (:documentation "A type of biological cell."))

(defclass prokaryotic-cell (cell-type) ()
  (:documentation "Cell lacking a membrane-bound nucleus."))

(defclass eukaryotic-cell (cell-type) ()
  (:documentation "Cell with a membrane-bound nucleus and organelles."))

(defclass animal-cell (eukaryotic-cell) ()
  (:documentation "Eukaryotic cell of an animal — no cell wall, has centrioles."))

(defclass plant-cell (eukaryotic-cell) ()
  (:documentation "Eukaryotic cell of a plant — cellulose wall, chloroplasts, central vacuole."))

(defclass fungal-cell (eukaryotic-cell) ()
  (:documentation "Eukaryotic cell of a fungus — chitin cell wall."))

(defclass organelle (ontology-node) ()
  (:documentation "A membrane-bound or non-membrane-bound structure within a cell."))

(defclass cellular-process (ontology-node) ()
  (:documentation "A biological process occurring at the cellular level."))

(defclass cell-cycle-phase (ontology-node)
  ((phase-order
    :initarg :order
    :accessor phase-order
    :initform nil
    :documentation "Numeric order within the cell cycle."))
  (:documentation "A phase of the eukaryotic cell cycle."))

(defclass cell-junction (ontology-node) ()
  (:documentation "A structure connecting adjacent cells."))

;;; ===========================================================================
;;; GENETICS
;;; ===========================================================================

(defclass genetic-concept (ontology-node) ()
  (:documentation "A general concept in genetics."))

(defclass gene (ontology-node) ()
  (:documentation "A unit of heredity encoded in DNA."))

(defclass chromosome-concept (ontology-node) ()
  (:documentation "A concept related to chromosomal structure or behavior."))

(defclass mutation-type (ontology-node) ()
  (:documentation "A class of genetic mutation."))

(defclass inheritance-pattern (ontology-node) ()
  (:documentation "A pattern of genetic inheritance."))

(defclass genetic-technique (ontology-node) ()
  (:documentation "A technique used in genetics or genetic engineering."))

(defclass epigenetic-mechanism (ontology-node) ()
  (:documentation "A heritable change in gene expression without altering the DNA sequence."))

;;; ===========================================================================
;;; MOLECULAR BIOLOGY
;;; ===========================================================================

(defclass molecular-process (ontology-node) ()
  (:documentation "A molecular-level biological process."))

(defclass rna-type (ontology-node) ()
  (:documentation "A functional class of RNA molecule."))

(defclass protein-structure-level (ontology-node)
  ((structure-order
    :initarg :order
    :accessor structure-order
    :initform nil
    :documentation "Hierarchy level: 1=primary … 4=quaternary."))
  (:documentation "A level of protein structural organization."))

(defclass molecular-machine (ontology-node) ()
  (:documentation "A multi-subunit molecular complex that performs mechanical work."))

(defclass dna-repair-mechanism (ontology-node) ()
  (:documentation "A mechanism for repairing DNA damage."))

(defclass signaling-pathway (ontology-node) ()
  (:documentation "A cell-signaling cascade."))

;;; ===========================================================================
;;; EVOLUTION
;;; ===========================================================================

(defclass evolutionary-concept (ontology-node) ()
  (:documentation "A concept in evolutionary biology."))

(defclass evolutionary-mechanism (ontology-node) ()
  (:documentation "A mechanism driving evolutionary change."))

(defclass speciation-type (ontology-node) ()
  (:documentation "A mode by which new species arise."))

(defclass evolutionary-evidence (ontology-node) ()
  (:documentation "A category of evidence for evolution."))

(defclass phylogenetic-concept (ontology-node) ()
  (:documentation "A concept in phylogenetics and cladistics."))

(defclass evolutionary-transition (ontology-node) ()
  (:documentation "A major transition in the history of life."))

;;; ===========================================================================
;;; ECOLOGY
;;; ===========================================================================

(defclass biome (ontology-node)
  ((climate-type
    :initarg :climate
    :accessor biome-climate
    :initform nil
    :documentation "Keyword for the dominant climate, e.g. :tropical, :temperate."))
  (:documentation "A major ecological community type defined by climate and vegetation."))

(defclass ecosystem-concept (ontology-node) ()
  (:documentation "A concept related to ecosystem structure or function."))

(defclass ecological-relationship (ontology-node) ()
  (:documentation "A type of ecological interaction between organisms."))

(defclass trophic-level (ontology-node)
  ((trophic-position
    :initarg :position
    :accessor trophic-position
    :initform nil
    :documentation "Numeric position in the food chain: 1=producer, 2=primary consumer, etc."))
  (:documentation "A feeding level in a food chain or food web."))

(defclass biogeochemical-cycle (ontology-node) ()
  (:documentation "A cycle of a chemical element through biotic and abiotic compartments."))

(defclass conservation-concept (ontology-node) ()
  (:documentation "A concept in conservation biology."))

(defclass population-concept (ontology-node) ()
  (:documentation "A concept in population ecology."))

(defclass community-concept (ontology-node) ()
  (:documentation "A concept in community ecology."))

;;; ===========================================================================
;;; ANATOMY
;;; ===========================================================================

(defclass tissue-type (ontology-node) ()
  (:documentation "One of the four primary tissue types."))

(defclass epithelial-tissue (tissue-type) ()
  (:documentation "Tissue that covers body surfaces and lines cavities."))

(defclass connective-tissue (tissue-type) ()
  (:documentation "Tissue that supports, connects, or separates other tissues and organs."))

(defclass muscle-tissue (tissue-type) ()
  (:documentation "Tissue specialized for contraction and force generation."))

(defclass nervous-tissue (tissue-type) ()
  (:documentation "Tissue specialized for electrical signal transmission."))

(defclass body-system (ontology-node) ()
  (:documentation "An organ system of the animal body."))

(defclass organ (ontology-node)
  ((system-ref
    :initarg :system
    :accessor organ-system
    :initform nil
    :documentation "Keyword for the primary body system this organ belongs to."))
  (:documentation "A structure composed of multiple tissue types that performs a specific function."))

;;; ===========================================================================
;;; PHYSIOLOGY
;;; ===========================================================================

(defclass physiological-concept (ontology-node) ()
  (:documentation "A concept in physiology."))

(defclass homeostatic-mechanism (ontology-node) ()
  (:documentation "A mechanism for maintaining internal physiological balance."))

(defclass hormone (ontology-node)
  ((hormone-type
    :initarg :hormone-type
    :accessor hormone-class
    :initform nil
    :documentation ":peptide, :steroid, :amine, or :eicosanoid.")
   (source-gland
    :initarg :source
    :accessor hormone-source
    :initform nil
    :documentation "Primary gland or tissue of origin.")
   (target-tissue
    :initarg :target
    :accessor hormone-target
    :initform nil
    :documentation "Primary target tissue or organ."))
  (:documentation "A chemical messenger produced by endocrine glands or tissues."))

(defclass peptide-hormone (hormone) ()
  (:documentation "Hormone composed of amino acid chains — water-soluble, binds surface receptors."))

(defclass steroid-hormone (hormone) ()
  (:documentation "Hormone derived from cholesterol — lipid-soluble, binds nuclear receptors."))

(defclass amine-hormone (hormone) ()
  (:documentation "Hormone derived from tyrosine or tryptophan."))

(defclass physiological-process (ontology-node) ()
  (:documentation "A process or function of an organ system."))

(defclass blood-component (ontology-node) ()
  (:documentation "A cellular or molecular component of blood."))

(defclass receptor-type (ontology-node) ()
  (:documentation "A type of biological receptor."))

;;; ===========================================================================
;;; MICROBIOLOGY
;;; ===========================================================================

(defclass microorganism (ontology-node) ()
  (:documentation "A microscopic organism."))

(defclass bacterium (microorganism) ()
  (:documentation "A prokaryotic microorganism in domain Bacteria."))

(defclass virus (microorganism)
  ((genome-type
    :initarg :genome-type
    :accessor viral-genome-type
    :initform nil
    :documentation ":dsDNA, :ssDNA, :dsRNA, :ssRNA-positive, :ssRNA-negative, :retrovirus.")
   (capsid-shape
    :initarg :capsid
    :accessor capsid-shape
    :initform nil
    :documentation ":icosahedral, :helical, :complex, :enveloped."))
  (:documentation "An obligate intracellular parasite with a DNA or RNA genome."))

(defclass fungal-organism (microorganism) ()
  (:documentation "A fungal microorganism — yeast or mold form."))

(defclass protist (microorganism) ()
  (:documentation "A eukaryotic microorganism not classified as animal, plant, or fungus."))

(defclass microbial-concept (ontology-node) ()
  (:documentation "A concept in microbiology."))

(defclass microbial-metabolism-type (ontology-node) ()
  (:documentation "A type of microbial energy metabolism."))

(defclass bacterial-structure (ontology-node) ()
  (:documentation "A structural feature specific to bacteria."))

(defclass viral-structure (ontology-node) ()
  (:documentation "A structural component of a virus."))

;;; ===========================================================================
;;; PLANT BIOLOGY
;;; ===========================================================================

(defclass plant-tissue (ontology-node) ()
  (:documentation "A type of plant tissue."))

(defclass plant-organ (ontology-node) ()
  (:documentation "A major organ of a vascular plant."))

(defclass plant-hormone (ontology-node) ()
  (:documentation "A plant growth regulator (phytohormone)."))

(defclass tropism (ontology-node) ()
  (:documentation "A directional growth response of a plant to an environmental stimulus."))

(defclass plant-reproduction-concept (ontology-node) ()
  (:documentation "A concept in plant reproductive biology."))

(defclass photosynthesis-variant (ontology-node) ()
  (:documentation "A variant of photosynthetic carbon fixation."))

(defclass plant-cell-structure (ontology-node) ()
  (:documentation "A structure unique to or characteristic of plant cells."))

;;; ===========================================================================
;;; IMMUNOLOGY
;;; ===========================================================================

(defclass immune-concept (ontology-node) ()
  (:documentation "A concept in immunology."))

(defclass immune-cell-type (ontology-node) ()
  (:documentation "A type of immune system cell."))

(defclass antibody-class (ontology-node) ()
  (:documentation "A class (isotype) of immunoglobulin."))

(defclass immune-response-type (ontology-node) ()
  (:documentation "A type of immune response."))

(defclass immune-barrier (ontology-node) ()
  (:documentation "A physical or chemical barrier of innate immunity."))

(defclass cytokine (ontology-node) ()
  (:documentation "A small signaling protein in the immune system."))

(defclass immune-disorder (ontology-node) ()
  (:documentation "A disorder of the immune system."))

;;; ===========================================================================
;;; NEUROSCIENCE
;;; ===========================================================================

(defclass neuron-type (ontology-node) ()
  (:documentation "A type of neuron classified by structure or function."))

(defclass neurotransmitter (ontology-node)
  ((nt-type
    :initarg :nt-type
    :accessor neurotransmitter-class
    :initform nil
    :documentation ":amino-acid, :monoamine, :peptide, :acetylcholine, :purine, or :gas.")
   (action
    :initarg :action
    :accessor neurotransmitter-action
    :initform nil
    :documentation ":excitatory, :inhibitory, or :modulatory."))
  (:documentation "A chemical messenger at synapses."))

(defclass brain-region (ontology-node) ()
  (:documentation "A region of the brain."))

(defclass neural-process (ontology-node) ()
  (:documentation "A process in the nervous system."))

(defclass sensory-system (ontology-node) ()
  (:documentation "A sensory modality and its neural pathway."))

;;; ===========================================================================
;;; DEVELOPMENTAL BIOLOGY
;;; ===========================================================================

(defclass developmental-stage (ontology-node)
  ((stage-order
    :initarg :order
    :accessor stage-order
    :initform nil
    :documentation "Numeric order in the developmental sequence."))
  (:documentation "A stage in embryonic or post-embryonic development."))

(defclass germ-layer (ontology-node) ()
  (:documentation "A primary tissue layer in the early embryo."))

(defclass morphogenetic-process (ontology-node) ()
  (:documentation "A process that shapes tissues and organs during development."))

(defclass stem-cell-type (ontology-node)
  ((potency
    :initarg :potency
    :accessor stem-cell-potency
    :initform nil
    :documentation ":totipotent, :pluripotent, :multipotent, :oligopotent, or :unipotent."))
  (:documentation "A type of stem cell classified by differentiation potential."))

(defclass model-organism (ontology-node)
  ((common-name
    :initarg :common-name
    :accessor organism-common-name
    :initform nil)
   (species-name
    :initarg :species
    :accessor organism-species
    :initform nil))
  (:documentation "An organism widely used in biological research."))

(defclass developmental-signaling (ontology-node) ()
  (:documentation "A signaling pathway with key roles in embryonic development."))
