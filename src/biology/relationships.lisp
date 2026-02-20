;;;; relationships.lisp — Biology domain relationships (edges) and initialization

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; Define biology-specific relation types
;;; ===========================================================================

(defun define-biology-relations ()
  "Define all relation types specific to the biology domain."
  ;; Habitat / distribution
  (define-relation :lives-in
    :inverse :habitat-of
    :description "Organism lives in or inhabits a biome or ecosystem")
  ;; Predation
  (define-relation :preys-on
    :inverse :preyed-upon-by
    :description "Predator–prey relationship")
  ;; Symbiosis
  (define-relation :symbiotic-with
    :symmetric t
    :description "Two organisms in a symbiotic association")
  ;; Parasitism
  (define-relation :parasite-of
    :inverse :host-of
    :description "Parasitic relationship")
  ;; Ancestry
  (define-relation :ancestor-of
    :inverse :descendant-of :transitive t
    :description "Evolutionary ancestor–descendant lineage")
  ;; Development
  (define-relation :develops-from
    :inverse :develops-into
    :description "Developmental origin relationship")
  ;; Gene expression
  (define-relation :expresses
    :inverse :expressed-by
    :description "Cell or tissue expresses a gene product")
  ;; Genetic encoding
  (define-relation :encodes
    :inverse :encoded-by
    :description "Gene encodes a protein or RNA")
  ;; Regulation
  (define-relation :regulates
    :inverse :regulated-by
    :description "Regulatory relationship (hormone, TF, etc.)")
  ;; Anatomical location
  (define-relation :located-in
    :inverse :contains
    :description "Anatomical containment or location")
  ;; Innervation
  (define-relation :innervated-by
    :inverse :innervates
    :description "Neural innervation of a tissue or organ")
  ;; Secretion
  (define-relation :secretes
    :inverse :secreted-by
    :description "Gland or cell secretes a substance")
  ;; Infection
  (define-relation :infects
    :inverse :infected-by
    :description "Pathogen infects a host organism or tissue")
  ;; Pollination
  (define-relation :pollinates
    :inverse :pollinated-by
    :description "Pollinator–plant relationship")
  ;; Feeding
  (define-relation :feeds-on
    :inverse :food-for
    :description "Trophic feeding relationship")
  ;; Membership
  (define-relation :member-of
    :inverse :has-member
    :description "Membership in a taxonomic or functional group")
  ;; Causation
  (define-relation :causes
    :inverse :caused-by
    :description "Causal relationship between biological entities")
  ;; Homology
  (define-relation :homologous-to
    :symmetric t
    :description "Structures sharing common evolutionary origin")
  ;; Analogy
  (define-relation :analogous-to
    :symmetric t
    :description "Structures with similar function but different evolutionary origin")
  ;; Differentiation
  (define-relation :differentiates-into
    :inverse :differentiates-from
    :description "Cell differentiation pathway"))

;;; ===========================================================================
;;; Node registration functions
;;; ===========================================================================

(defun register-all-taxonomy-nodes ()
  "Register all taxonomy nodes in the current ontology."
  (dolist (node (list *rank-domain* *rank-kingdom* *rank-phylum* *rank-class*
                      *rank-order* *rank-family* *rank-genus* *rank-species*
                      *domain-bacteria* *domain-archaea* *domain-eukarya*
                      *kingdom-animalia* *kingdom-plantae* *kingdom-fungi*
                      *kingdom-protista* *kingdom-chromista*
                      *phylum-chordata* *phylum-arthropoda* *phylum-mollusca*
                      *phylum-annelida* *phylum-cnidaria* *phylum-porifera*
                      *phylum-echinodermata* *phylum-nematoda*
                      *phylum-platyhelminthes* *phylum-tardigrada*
                      *division-magnoliophyta* *division-pinophyta*
                      *division-pteridophyta* *division-bryophyta*
                      *class-mammalia* *class-aves* *class-reptilia*
                      *class-amphibia* *class-actinopterygii* *class-chondrichthyes*
                      *class-insecta* *class-arachnida* *class-crustacea* *class-myriapoda*
                      *order-primates* *order-carnivora* *order-rodentia*
                      *order-cetacea* *order-chiroptera* *order-artiodactyla*
                      *order-proboscidea* *order-lagomorpha*
                      *order-coleoptera* *order-lepidoptera* *order-hymenoptera*
                      *order-diptera* *order-hemiptera*
                      *order-passeriformes* *order-accipitriformes* *order-psittaciformes*
                      *family-hominidae* *family-felidae* *family-canidae*
                      *family-bovidae* *family-cervidae*
                      *family-rosaceae* *family-fabaceae* *family-poaceae*
                      *family-asteraceae* *family-orchidaceae*
                      *species-homo-sapiens* *species-escherichia-coli*
                      *species-drosophila-melanogaster* *species-mus-musculus*
                      *species-saccharomyces-cerevisiae* *species-arabidopsis-thaliana*
                      *species-caenorhabditis-elegans* *species-danio-rerio*
                      *species-pan-troglodytes*))
    (register-node *ontology* node)))

(defun register-all-cell-biology-nodes ()
  "Register all cell biology nodes in the current ontology."
  (dolist (node (list *prokaryotic-cell-node* *eukaryotic-cell-node*
                      *animal-cell-node* *plant-cell-node*
                      *fungal-cell-node* *protist-cell-node*
                      *red-blood-cell* *neuron-cell*
                      *nucleus-organelle* *mitochondrion*
                      *endoplasmic-reticulum-rough* *endoplasmic-reticulum-smooth*
                      *golgi-apparatus* *ribosome* *lysosome* *peroxisome*
                      *vacuole* *chloroplast* *centriole* *cytoskeleton-node*
                      *vesicle* *nucleolus* *cell-membrane* *cytoplasm*
                      *actin-filament* *microtubule* *intermediate-filament*
                      *endocytosis* *exocytosis* *phagocytosis* *pinocytosis*
                      *osmosis-process* *active-transport* *passive-transport*
                      *cell-signaling* *apoptosis* *autophagy*
                      *cell-adhesion* *cell-migration* *cytokinesis*
                      *g0-phase* *g1-phase* *s-phase* *g2-phase*
                      *interphase-node* *prophase* *metaphase* *anaphase* *telophase*
                      *meiosis-concept* *meiosis-i* *meiosis-ii*
                      *crossing-over* *independent-assortment*
                      *tight-junction* *gap-junction* *desmosome* *plasmodesmata*
                      *cell-theory* *cell-wall-concept* *cell-differentiation*
                      *cell-polarity* *mitosis-concept* *binary-fission*
                      *cell-motility* *membrane-potential*
                      *signal-transduction-node* *receptor-mediated-endocytosis*
                      *facilitated-diffusion* *sodium-potassium-pump*
                      *cell-senescence*))
    (register-node *ontology* node)))

(defun register-all-genetics-nodes ()
  "Register all genetics nodes in the current ontology."
  (dolist (node (list *gene-concept* *allele-concept* *locus-concept*
                      *genotype-concept* *phenotype-concept*
                      *dominant-allele* *recessive-allele* *codominant-alleles*
                      *chromosome-node* *autosome* *sex-chromosome*
                      *homologous-chromosomes* *sister-chromatids*
                      *centromere-concept* *telomere-concept* *karyotype-concept*
                      *point-mutation* *substitution-mutation*
                      *insertion-mutation* *deletion-mutation*
                      *frameshift-mutation* *missense-mutation*
                      *nonsense-mutation* *silent-mutation*
                      *chromosomal-mutation* *translocation-mutation*
                      *mendelian-inheritance* *autosomal-dominant*
                      *autosomal-recessive* *x-linked-inheritance*
                      *incomplete-dominance* *codominance-pattern*
                      *polygenic-inheritance* *epistasis-concept*
                      *pcr-technique* *gel-electrophoresis* *dna-sequencing*
                      *crispr-cas9* *molecular-cloning*
                      *southern-blot* *northern-blot* *western-blot*
                      *gene-therapy* *genetic-engineering-concept*
                      *dna-methylation* *histone-modification*
                      *genomic-imprinting* *x-inactivation* *chromatin-remodeling*
                      *genetic-code-concept* *codon-concept* *anticodon-concept*
                      *mendels-laws* *linkage-concept* *recombination-concept*
                      *genetic-mapping*
                      *hardy-weinberg-principle* *genetic-drift-concept*
                      *gene-flow-concept* *bottleneck-effect-genetics*
                      *founder-effect-genetics* *allele-frequency*))
    (register-node *ontology* node)))

(defun register-all-molecular-biology-nodes ()
  "Register all molecular biology nodes in the current ontology."
  (dolist (node (list *central-dogma* *dna-replication* *transcription-process*
                      *translation-process* *reverse-transcription*
                      *messenger-rna* *transfer-rna* *ribosomal-rna*
                      *micro-rna* *small-interfering-rna* *long-noncoding-rna*
                      *small-nuclear-rna* *piwi-interacting-rna*
                      *primary-structure* *secondary-structure*
                      *tertiary-structure* *quaternary-structure*
                      *alpha-helix* *beta-sheet* *random-coil*
                      *ribosome-machine* *spliceosome* *proteasome*
                      *chaperone-complex* *dna-helicase* *dna-polymerase*
                      *rna-polymerase* *telomerase-complex*
                      *base-excision-repair* *nucleotide-excision-repair*
                      *mismatch-repair* *homologous-recombination-repair*
                      *non-homologous-end-joining* *direct-repair*
                      *gene-regulation-concept* *promoter-concept*
                      *enhancer-concept* *silencer-concept*
                      *transcription-factor-concept* *operon-concept*
                      *lac-operon* *trp-operon*
                      *chromatin-concept* *euchromatin* *heterochromatin*
                      *histone-concept* *nucleosome-concept*
                      *phosphorylation* *glycosylation* *ubiquitination*
                      *acetylation-process* *methylation-process*
                      *signal-transduction-concept* *mapk-pathway*
                      *wnt-pathway* *notch-pathway* *hedgehog-pathway*
                      *second-messenger-concept*))
    (register-node *ontology* node)))

(defun register-all-evolution-nodes ()
  "Register all evolution nodes in the current ontology."
  (dolist (node (list *natural-selection* *evolution-concept* *adaptation-concept*
                      *fitness-concept* *descent-with-modification*
                      *common-ancestor* *convergent-evolution* *divergent-evolution*
                      *mutation-mechanism* *genetic-drift-mechanism*
                      *gene-flow-mechanism* *sexual-selection*
                      *artificial-selection* *kin-selection* *group-selection*
                      *natural-selection-mechanism* *coevolution* *adaptive-radiation*
                      *allopatric-speciation* *sympatric-speciation*
                      *parapatric-speciation* *peripatric-speciation*
                      *hybrid-speciation*
                      *fossil-record* *comparative-anatomy*
                      *comparative-embryology* *molecular-evidence*
                      *biogeography-evidence* *vestigial-structures*
                      *homologous-structures* *analogous-structures*
                      *phylogenetic-tree* *cladistics-concept*
                      *monophyletic-group* *paraphyletic-group*
                      *polyphyletic-group* *molecular-clock*
                      *last-universal-common-ancestor* *synapomorphy*
                      *outgroup-concept*
                      *origin-of-life* *prokaryote-to-eukaryote*
                      *origin-of-multicellularity* *colonization-of-land*
                      *origin-of-photosynthesis* *cambrian-explosion*
                      *origin-of-flight* *origin-of-flowering-plants*
                      *mass-extinction-concept* *endosymbiosis-theory*
                      *hardy-weinberg-equilibrium* *bottleneck-effect*
                      *founder-effect* *allele-frequency-concept*
                      *selection-pressure*))
    (register-node *ontology* node)))

(defun register-all-ecology-nodes ()
  "Register all ecology nodes in the current ontology."
  (dolist (node (list *tropical-rainforest* *temperate-forest* *boreal-forest*
                      *tropical-savanna* *temperate-grassland* *desert-biome*
                      *tundra-biome* *chaparral-biome* *taiga-biome* *montane-biome*
                      *freshwater-biome* *marine-biome* *coral-reef-biome*
                      *estuary-biome* *deep-sea-biome* *wetland-biome*
                      *producer-level* *primary-consumer* *secondary-consumer*
                      *tertiary-consumer* *decomposer-level*
                      *mutualism* *commensalism* *parasitism-relationship*
                      *predation* *competition-relationship* *herbivory*
                      *amensalism* *mimicry-concept* *symbiosis-concept*
                      *allelopathy*
                      *food-web* *food-chain-concept* *ecological-niche*
                      *ecological-succession* *primary-succession*
                      *secondary-succession* *climax-community*
                      *keystone-species* *ecosystem-engineer* *ecological-pyramid*
                      *carbon-cycle* *nitrogen-cycle* *phosphorus-cycle*
                      *water-cycle-concept* *sulfur-cycle*
                      *carrying-capacity* *exponential-growth* *logistic-growth*
                      *population-density* *r-selected-species* *k-selected-species*
                      *metapopulation* *population-bottleneck*
                      *age-structure* *survivorship-curve*
                      *species-diversity* *species-richness* *trophic-cascade*
                      *competitive-exclusion* *resource-partitioning*
                      *island-biogeography*
                      *biodiversity-concept* *habitat-fragmentation*
                      *invasive-species-concept* *endangered-species-concept*
                      *extinction-concept* *conservation-genetics*
                      *habitat-restoration* *biodiversity-hotspot*
                      *ecosystem-services* *sustainability-concept*
                      *primary-productivity* *net-primary-productivity*
                      *gross-primary-productivity* *biomass-concept*
                      *energy-flow* *nutrient-cycling*))
    (register-node *ontology* node)))

(defun register-all-anatomy-nodes ()
  "Register all anatomy nodes in the current ontology."
  (dolist (node (list *simple-squamous-epithelium* *simple-cuboidal-epithelium*
                      *simple-columnar-epithelium* *stratified-squamous-epithelium*
                      *pseudostratified-epithelium*
                      *loose-connective-tissue* *dense-connective-tissue*
                      *adipose-tissue* *cartilage-tissue* *bone-tissue* *blood-tissue*
                      *skeletal-muscle-tissue* *cardiac-muscle-tissue*
                      *smooth-muscle-tissue*
                      *nervous-tissue-node* *neuroglial-tissue*
                      *skeletal-system* *muscular-system* *nervous-system*
                      *endocrine-system* *cardiovascular-system* *lymphatic-system*
                      *respiratory-system* *digestive-system* *urinary-system*
                      *reproductive-system* *integumentary-system*
                      *bone-organ* *joint-organ* *ligament* *tendon*
                      *heart-organ* *artery* *vein* *capillary-vessel* *aorta*
                      *lung* *trachea* *bronchus* *alveolus* *diaphragm-organ*
                      *mouth-organ* *esophagus* *stomach-organ*
                      *small-intestine* *large-intestine*
                      *liver-organ* *pancreas-organ* *gallbladder*
                      *brain-organ* *spinal-cord* *peripheral-nerve* *ganglion*
                      *pituitary-gland* *thyroid-gland* *adrenal-gland*
                      *parathyroid-gland* *pineal-gland* *thymus-gland*
                      *hypothalamus-organ*
                      *kidney* *ureter* *urinary-bladder* *nephron*
                      *ovary-organ* *testis-organ* *uterus* *placenta*
                      *mammary-gland* *prostate-gland*
                      *spleen* *lymph-node* *tonsil* *bone-marrow*
                      *skin-organ* *hair-organ* *nail-organ*
                      *eye-organ* *ear-organ* *nose-organ* *tongue-organ*
                      *retina* *cochlea*))
    (register-node *ontology* node)))

(defun register-all-physiology-nodes ()
  "Register all physiology nodes in the current ontology."
  (dolist (node (list *thermoregulation* *osmoregulation*
                      *blood-glucose-regulation* *blood-pressure-regulation*
                      *ph-homeostasis* *calcium-homeostasis*
                      *insulin* *glucagon* *growth-hormone*
                      *adh-vasopressin* *oxytocin* *parathyroid-hormone*
                      *calcitonin* *erythropoietin*
                      *cortisol* *aldosterone* *testosterone*
                      *estrogen* *progesterone* *vitamin-d-hormone*
                      *epinephrine* *norepinephrine* *thyroxine* *melatonin*
                      *breathing-process* *digestion-process*
                      *absorption-process* *circulation-process*
                      *filtration-process* *peristalsis*
                      *muscle-contraction* *nerve-impulse* *gas-exchange*
                      *urine-formation* *blood-clotting* *inflammatory-response*
                      *red-blood-cells* *white-blood-cells* *platelets*
                      *plasma-component* *hemoglobin-component* *fibrinogen*
                      *albumin-protein* *neutrophil-blood*
                      *lymphocyte-blood* *monocyte-blood*
                      *g-protein-coupled-receptor* *tyrosine-kinase-receptor*
                      *ion-channel-receptor* *nuclear-receptor* *toll-like-receptor*
                      *negative-feedback* *positive-feedback*
                      *action-potential-concept* *resting-potential*
                      *refractory-period* *cardiac-cycle*
                      *respiratory-volumes* *glomerular-filtration*
                      *basal-metabolic-rate* *fever-response*
                      *wound-healing* *acid-base-balance*))
    (register-node *ontology* node)))

(defun register-all-microbiology-nodes ()
  "Register all microbiology nodes in the current ontology."
  (dolist (node (list *escherichia-coli-bacterium* *staphylococcus-aureus*
                      *streptococcus-pneumoniae* *mycobacterium-tuberculosis*
                      *bacillus-subtilis* *clostridium-botulinum*
                      *helicobacter-pylori* *rhizobium-bacterium*
                      *cyanobacteria-node* *lactobacillus-node*
                      *pseudomonas-aeruginosa* *salmonella-node*
                      *influenza-virus* *hiv-virus* *sars-cov-2*
                      *bacteriophage-t4* *ebola-virus* *rabies-virus*
                      *herpes-simplex* *tobacco-mosaic-virus*
                      *hepatitis-b-virus* *human-papillomavirus*
                      *saccharomyces-cerevisiae-fungus* *aspergillus-node*
                      *penicillium-node* *candida-albicans* *agaricus-bisporus*
                      *amoeba-node* *paramecium-node* *plasmodium-node*
                      *euglena-node* *diatom-node*
                      *cell-wall-peptidoglycan* *flagellum-structure*
                      *pilus-structure* *capsule-structure*
                      *endospore* *plasmid-structure* *biofilm-concept*
                      *capsid-structure* *viral-envelope*
                      *spike-protein-structure* *viral-genome-structure*
                      *reverse-transcriptase-structure*
                      *aerobic-respiration* *anaerobic-respiration*
                      *fermentation-concept* *chemosynthesis*
                      *nitrogen-fixation* *denitrification*
                      *nitrification* *methanogenesis*
                      *gram-positive* *gram-negative*
                      *antibiotic-resistance* *quorum-sensing*
                      *horizontal-gene-transfer* *conjugation-concept*
                      *transduction-concept* *transformation-concept*
                      *koch-postulates* *microbiome-concept*
                      *prion-concept* *viroid-concept*
                      *lytic-cycle* *lysogenic-cycle*
                      *zoonosis-concept* *normal-flora*))
    (register-node *ontology* node)))

(defun register-all-plant-biology-nodes ()
  "Register all plant biology nodes in the current ontology."
  (dolist (node (list *meristematic-tissue* *dermal-tissue* *ground-tissue*
                      *vascular-tissue* *xylem-tissue* *phloem-tissue*
                      *parenchyma* *collenchyma*
                      *root-organ* *stem-organ* *leaf-organ* *flower-organ*
                      *fruit-organ* *seed-organ* *bark-organ*
                      *cell-wall-plant* *chloroplast-structure*
                      *central-vacuole* *plasmodesmata-structure*
                      *tonoplast* *amyloplast*
                      *auxin* *gibberellin* *cytokinin-hormone*
                      *abscisic-acid* *ethylene-hormone* *brassinosteroid*
                      *phototropism* *gravitropism* *thigmotropism*
                      *hydrotropism* *chemotropism*
                      *pollination-concept* *double-fertilization*
                      *seed-dispersal* *alternation-of-generations*
                      *sporophyte* *gametophyte*
                      *vegetative-reproduction* *flower-structure*
                      *c3-photosynthesis* *c4-photosynthesis*
                      *cam-photosynthesis* *light-reactions*
                      *transpiration* *translocation-plant*
                      *germination* *dormancy-concept*
                      *photoperiodism* *vernalization*
                      *abscission* *senescence-plant*
                      *stomata-concept* *guard-cell* *root-hair*
                      *mycorrhiza* *nitrogen-fixation-plant* *companion-cell*))
    (register-node *ontology* node)))

(defun register-all-immunology-nodes ()
  "Register all immunology nodes in the current ontology."
  (dolist (node (list *innate-immunity* *complement-system*
                      *inflammation-concept* *phagocytosis-immune*
                      *natural-killer-cells* *pattern-recognition-receptors*
                      *adaptive-immunity* *humoral-immunity*
                      *cell-mediated-immunity* *clonal-selection*
                      *immunological-memory* *antigen-presentation*
                      *b-lymphocyte* *t-helper-cell* *cytotoxic-t-cell*
                      *regulatory-t-cell* *macrophage* *dendritic-cell*
                      *neutrophil-immune* *eosinophil* *basophil* *mast-cell*
                      *immunoglobulin-g* *immunoglobulin-m*
                      *immunoglobulin-a* *immunoglobulin-e* *immunoglobulin-d*
                      *primary-immune-response* *secondary-immune-response*
                      *allergic-response* *anaphylaxis*
                      *graft-rejection* *vaccination-concept*
                      *skin-barrier* *mucous-membrane*
                      *stomach-acid-barrier* *lysozyme-barrier*
                      *microbiome-barrier*
                      *interleukin-concept* *interferon-concept*
                      *tumor-necrosis-factor* *chemokine-concept*
                      *colony-stimulating-factor* *transforming-growth-factor*
                      *autoimmune-disease* *immunodeficiency*
                      *hypersensitivity* *hiv-aids*
                      *lupus-disease* *rheumatoid-arthritis*
                      *antigen-concept* *epitope-concept*
                      *mhc-class-i* *mhc-class-ii*
                      *t-cell-receptor* *antibody-concept*
                      *opsonization* *tolerance-concept* *passive-immunity*))
    (register-node *ontology* node)))

(defun register-all-neuroscience-nodes ()
  "Register all neuroscience nodes in the current ontology."
  (dolist (node (list *sensory-neuron* *motor-neuron* *interneuron*
                      *pyramidal-neuron* *purkinje-neuron*
                      *bipolar-neuron* *unipolar-neuron* *multipolar-neuron*
                      *glutamate-nt* *gaba-nt* *glycine-nt*
                      *acetylcholine-nt* *dopamine-nt* *serotonin-nt*
                      *norepinephrine-nt* *histamine-nt*
                      *endorphin-nt* *substance-p*
                      *nitric-oxide-nt* *adenosine-nt*
                      *frontal-lobe* *parietal-lobe* *temporal-lobe*
                      *occipital-lobe* *prefrontal-cortex* *motor-cortex*
                      *hippocampus* *amygdala* *thalamus* *hypothalamus-brain*
                      *basal-ganglia* *cerebellum* *brainstem* *medulla-oblongata*
                      *corpus-callosum* *limbic-system*
                      *reticular-formation* *substantia-nigra*
                      *action-potential* *synaptic-transmission*
                      *long-term-potentiation* *long-term-depression*
                      *neuroplasticity* *myelination* *saltatory-conduction*
                      *neuromuscular-junction-process* *reflex-arc*
                      *neural-integration*
                      *visual-system* *auditory-system* *somatosensory-system*
                      *olfactory-system* *gustatory-system*
                      *vestibular-system* *proprioceptive-system*
                      *synapse-concept* *axon-concept* *dendrite-concept*
                      *myelin-sheath* *blood-brain-barrier*
                      *glial-cells* *astrocyte-concept*
                      *oligodendrocyte-concept* *schwann-cell-concept*
                      *microglia-concept*))
    (register-node *ontology* node)))

(defun register-all-developmental-biology-nodes ()
  "Register all developmental biology nodes in the current ontology."
  (dolist (node (list *zygote-stage* *cleavage-stage* *morula-stage*
                      *blastula-stage* *gastrula-stage* *neurula-stage*
                      *organogenesis-stage* *fetal-stage*
                      *larval-stage* *metamorphosis-stage*
                      *ectoderm* *mesoderm* *endoderm*
                      *gastrulation* *neurulation* *segmentation-process*
                      *pattern-formation* *axis-formation* *limb-development*
                      *angiogenesis* *apoptosis-developmental*
                      *epithelial-mesenchymal-transition*
                      *cell-migration-developmental*
                      *totipotent-stem-cell* *pluripotent-stem-cell*
                      *multipotent-stem-cell* *induced-pluripotent-stem-cell*
                      *embryonic-stem-cell*
                      *drosophila-model* *c-elegans-model* *zebrafish-model*
                      *xenopus-model* *mouse-model* *chick-model*
                      *arabidopsis-model* *yeast-model*
                      *wnt-signaling-dev* *hedgehog-signaling-dev*
                      *notch-signaling-dev* *bmp-signaling*
                      *fgf-signaling* *retinoic-acid-signaling*
                      *induction-concept* *competence-concept*
                      *determination-concept* *differentiation-concept*
                      *morphogen-gradient* *homeotic-genes*
                      *hox-genes* *maternal-effect-genes*))
    (register-node *ontology* node)))

;;; ===========================================================================
;;; Taxonomy hierarchy edges
;;; ===========================================================================

(defun relate-taxonomy-hierarchy ()
  "Create :member-of edges for the taxonomic hierarchy."
  ;; Domains → rank
  (dolist (d (list *domain-bacteria* *domain-archaea* *domain-eukarya*))
    (relate d :member-of *rank-domain*))

  ;; Kingdoms → domains
  (relate *kingdom-animalia* :member-of *domain-eukarya*)
  (relate *kingdom-plantae*  :member-of *domain-eukarya*)
  (relate *kingdom-fungi*    :member-of *domain-eukarya*)
  (relate *kingdom-protista* :member-of *domain-eukarya*)
  (relate *kingdom-chromista* :member-of *domain-eukarya*)

  ;; Animal phyla → Animalia
  (dolist (p (list *phylum-chordata* *phylum-arthropoda* *phylum-mollusca*
                   *phylum-annelida* *phylum-cnidaria* *phylum-porifera*
                   *phylum-echinodermata* *phylum-nematoda*
                   *phylum-platyhelminthes* *phylum-tardigrada*))
    (relate p :member-of *kingdom-animalia*))

  ;; Plant divisions → Plantae
  (dolist (d (list *division-magnoliophyta* *division-pinophyta*
                   *division-pteridophyta* *division-bryophyta*))
    (relate d :member-of *kingdom-plantae*))

  ;; Chordate classes → Chordata
  (dolist (c (list *class-mammalia* *class-aves* *class-reptilia*
                   *class-amphibia* *class-actinopterygii* *class-chondrichthyes*))
    (relate c :member-of *phylum-chordata*))

  ;; Arthropod classes → Arthropoda
  (dolist (c (list *class-insecta* *class-arachnida* *class-crustacea* *class-myriapoda*))
    (relate c :member-of *phylum-arthropoda*))

  ;; Mammalian orders → Mammalia
  (dolist (o (list *order-primates* *order-carnivora* *order-rodentia*
                   *order-cetacea* *order-chiroptera* *order-artiodactyla*
                   *order-proboscidea* *order-lagomorpha*))
    (relate o :member-of *class-mammalia*))

  ;; Insect orders → Insecta
  (dolist (o (list *order-coleoptera* *order-lepidoptera* *order-hymenoptera*
                   *order-diptera* *order-hemiptera*))
    (relate o :member-of *class-insecta*))

  ;; Bird orders → Aves
  (dolist (o (list *order-passeriformes* *order-accipitriformes* *order-psittaciformes*))
    (relate o :member-of *class-aves*))

  ;; Families → orders
  (relate *family-hominidae* :member-of *order-primates*)
  (relate *family-felidae*   :member-of *order-carnivora*)
  (relate *family-canidae*   :member-of *order-carnivora*)
  (relate *family-bovidae*   :member-of *order-artiodactyla*)
  (relate *family-cervidae*  :member-of *order-artiodactyla*)
  (relate *family-rosaceae*  :member-of *division-magnoliophyta*)
  (relate *family-fabaceae*  :member-of *division-magnoliophyta*)
  (relate *family-poaceae*   :member-of *division-magnoliophyta*)
  (relate *family-asteraceae* :member-of *division-magnoliophyta*)
  (relate *family-orchidaceae* :member-of *division-magnoliophyta*)

  ;; Species → families/domains
  (relate *species-homo-sapiens*            :member-of *family-hominidae*)
  (relate *species-pan-troglodytes*         :member-of *family-hominidae*)
  (relate *species-mus-musculus*            :member-of *order-rodentia*)
  (relate *species-drosophila-melanogaster* :member-of *order-diptera*)
  (relate *species-danio-rerio*             :member-of *class-actinopterygii*)
  (relate *species-escherichia-coli*        :member-of *domain-bacteria*)
  (relate *species-saccharomyces-cerevisiae* :member-of *kingdom-fungi*)
  (relate *species-arabidopsis-thaliana*    :member-of *family-rosaceae*)
  (relate *species-caenorhabditis-elegans*  :member-of *phylum-nematoda*))

;;; ===========================================================================
;;; Cell biology edges
;;; ===========================================================================

(defun relate-cell-biology ()
  "Create edges for cell biology relationships."
  ;; Organelles located in eukaryotic cells
  (dolist (org (list *nucleus-organelle* *mitochondrion*
                     *endoplasmic-reticulum-rough* *endoplasmic-reticulum-smooth*
                     *golgi-apparatus* *ribosome* *lysosome* *peroxisome*
                     *cytoskeleton-node* *vesicle* *cell-membrane* *cytoplasm*))
    (relate org :located-in *eukaryotic-cell-node*))

  ;; Plant-specific organelles
  (relate *chloroplast*  :located-in *plant-cell-node*)
  (relate *vacuole*      :located-in *plant-cell-node*)
  (relate *cell-wall-concept* :located-in *plant-cell-node*)

  ;; Ribosome in prokaryotes too
  (relate *ribosome* :located-in *prokaryotic-cell-node*)

  ;; Nucleolus inside nucleus
  (relate *nucleolus* :located-in *nucleus-organelle*)

  ;; Centriole in animal cells
  (relate *centriole* :located-in *animal-cell-node*)

  ;; Cytoskeleton components
  (relate *actin-filament*      :has-part *cytoskeleton-node*)
  (relate *microtubule*         :has-part *cytoskeleton-node*)
  (relate *intermediate-filament* :has-part *cytoskeleton-node*)

  ;; Mitochondria — endosymbiosis link
  (relate *mitochondrion* :participates-in *aerobic-respiration*)

  ;; Cell cycle: sequential phases
  (relate *g1-phase* :develops-into *s-phase*)
  (relate *s-phase*  :develops-into *g2-phase*)
  (relate *g2-phase* :develops-into *prophase*)
  (relate *prophase* :develops-into *metaphase*)
  (relate *metaphase* :develops-into *anaphase*)
  (relate *anaphase* :develops-into *telophase*)

  ;; Meiosis links
  (relate *meiosis-i* :has-part *crossing-over*)
  (relate *meiosis-ii* :develops-from *meiosis-i*))

;;; ===========================================================================
;;; Molecular biology edges
;;; ===========================================================================

(defun relate-molecular-biology ()
  "Create edges for molecular biology relationships."
  ;; Central dogma flow
  (relate *dna-replication*    :has-part *central-dogma*)
  (relate *transcription-process* :has-part *central-dogma*)
  (relate *translation-process*  :has-part *central-dogma*)

  ;; Molecular machines and their processes
  (relate *ribosome-machine*   :participates-in *translation-process*)
  (relate *spliceosome*        :participates-in *transcription-process*)
  (relate *dna-polymerase*     :participates-in *dna-replication*)
  (relate *rna-polymerase*     :participates-in *transcription-process*)
  (relate *dna-helicase*       :participates-in *dna-replication*)
  (relate *telomerase-complex* :participates-in *dna-replication*)

  ;; RNA types and central dogma
  (relate *messenger-rna* :participates-in *translation-process*)
  (relate *transfer-rna*  :participates-in *translation-process*)
  (relate *ribosomal-rna* :participates-in *translation-process*)
  (relate *small-nuclear-rna* :participates-in *transcription-process*)

  ;; Regulatory RNA
  (relate *micro-rna*            :regulates *translation-process*)
  (relate *small-interfering-rna* :regulates *translation-process*)

  ;; Protein structure hierarchy
  (relate *primary-structure*   :develops-into *secondary-structure*)
  (relate *secondary-structure* :develops-into *tertiary-structure*)
  (relate *tertiary-structure*  :develops-into *quaternary-structure*)
  (relate *alpha-helix*  :has-part *secondary-structure*)
  (relate *beta-sheet*   :has-part *secondary-structure*)

  ;; Gene regulation
  (relate *promoter-concept*    :regulates *transcription-process*)
  (relate *enhancer-concept*    :regulates *transcription-process*)
  (relate *silencer-concept*    :regulates *transcription-process*)
  (relate *transcription-factor-concept* :regulates *transcription-process*)

  ;; Chromatin organization
  (relate *histone-concept*    :has-part *nucleosome-concept*)
  (relate *nucleosome-concept* :has-part *chromatin-concept*)
  (relate *euchromatin*  :has-part *chromatin-concept*)
  (relate *heterochromatin* :has-part *chromatin-concept*))

;;; ===========================================================================
;;; Anatomy and physiology edges
;;; ===========================================================================

(defun relate-anatomy-physiology ()
  "Create edges connecting organs to body systems and physiological processes."
  ;; Organs → body systems
  (dolist (pair (list (list *bone-organ* *skeletal-system*)
                      (list *joint-organ* *skeletal-system*)
                      (list *ligament* *skeletal-system*)
                      (list *tendon* *skeletal-system*)
                      (list *heart-organ* *cardiovascular-system*)
                      (list *artery* *cardiovascular-system*)
                      (list *vein* *cardiovascular-system*)
                      (list *capillary-vessel* *cardiovascular-system*)
                      (list *aorta* *cardiovascular-system*)
                      (list *lung* *respiratory-system*)
                      (list *trachea* *respiratory-system*)
                      (list *bronchus* *respiratory-system*)
                      (list *alveolus* *respiratory-system*)
                      (list *diaphragm-organ* *respiratory-system*)
                      (list *mouth-organ* *digestive-system*)
                      (list *esophagus* *digestive-system*)
                      (list *stomach-organ* *digestive-system*)
                      (list *small-intestine* *digestive-system*)
                      (list *large-intestine* *digestive-system*)
                      (list *liver-organ* *digestive-system*)
                      (list *pancreas-organ* *digestive-system*)
                      (list *gallbladder* *digestive-system*)
                      (list *brain-organ* *nervous-system*)
                      (list *spinal-cord* *nervous-system*)
                      (list *peripheral-nerve* *nervous-system*)
                      (list *ganglion* *nervous-system*)
                      (list *pituitary-gland* *endocrine-system*)
                      (list *thyroid-gland* *endocrine-system*)
                      (list *adrenal-gland* *endocrine-system*)
                      (list *parathyroid-gland* *endocrine-system*)
                      (list *pineal-gland* *endocrine-system*)
                      (list *thymus-gland* *endocrine-system*)
                      (list *hypothalamus-organ* *endocrine-system*)
                      (list *kidney* *urinary-system*)
                      (list *ureter* *urinary-system*)
                      (list *urinary-bladder* *urinary-system*)
                      (list *nephron* *urinary-system*)
                      (list *ovary-organ* *reproductive-system*)
                      (list *testis-organ* *reproductive-system*)
                      (list *uterus* *reproductive-system*)
                      (list *spleen* *lymphatic-system*)
                      (list *lymph-node* *lymphatic-system*)
                      (list *tonsil* *lymphatic-system*)
                      (list *bone-marrow* *lymphatic-system*)
                      (list *skin-organ* *integumentary-system*)))
    (relate (first pair) :located-in (second pair)))

  ;; Hormones secreted by glands
  (relate *pituitary-gland*   :secretes *growth-hormone*)
  (relate *pituitary-gland*   :secretes *adh-vasopressin*)
  (relate *pituitary-gland*   :secretes *oxytocin*)
  (relate *thyroid-gland*     :secretes *thyroxine*)
  (relate *thyroid-gland*     :secretes *calcitonin*)
  (relate *adrenal-gland*     :secretes *cortisol*)
  (relate *adrenal-gland*     :secretes *aldosterone*)
  (relate *adrenal-gland*     :secretes *epinephrine*)
  (relate *adrenal-gland*     :secretes *norepinephrine*)
  (relate *parathyroid-gland* :secretes *parathyroid-hormone*)
  (relate *pineal-gland*      :secretes *melatonin*)
  (relate *pancreas-organ*    :secretes *insulin*)
  (relate *pancreas-organ*    :secretes *glucagon*)
  (relate *testis-organ*      :secretes *testosterone*)
  (relate *ovary-organ*       :secretes *estrogen*)
  (relate *ovary-organ*       :secretes *progesterone*)
  (relate *kidney*            :secretes *erythropoietin*)

  ;; Hormones regulate homeostatic processes
  (relate *insulin*  :regulates *blood-glucose-regulation*)
  (relate *glucagon* :regulates *blood-glucose-regulation*)
  (relate *adh-vasopressin* :regulates *osmoregulation*)
  (relate *aldosterone*     :regulates *blood-pressure-regulation*)
  (relate *parathyroid-hormone* :regulates *calcium-homeostasis*)
  (relate *calcitonin*      :regulates *calcium-homeostasis*)
  (relate *thyroxine*       :regulates *thermoregulation*))

;;; ===========================================================================
;;; Ecology edges
;;; ===========================================================================

(defun relate-ecology ()
  "Create edges for ecological relationships."
  ;; Trophic levels in food chains
  (relate *producer-level*    :feeds-on *decomposer-level*
          :properties '((:note . "Nutrient cycling")))
  (relate *primary-consumer*  :feeds-on *producer-level*)
  (relate *secondary-consumer* :feeds-on *primary-consumer*)
  (relate *tertiary-consumer* :feeds-on *secondary-consumer*)

  ;; Ecological relationships are types of symbiosis
  (relate *mutualism*   :has-part *symbiosis-concept*)
  (relate *commensalism* :has-part *symbiosis-concept*)
  (relate *parasitism-relationship* :has-part *symbiosis-concept*)

  ;; Succession
  (relate *primary-succession*  :develops-into *secondary-succession*)
  (relate *secondary-succession* :develops-into *climax-community*)

  ;; Biogeochemical cycles in ecosystems
  (dolist (cycle (list *carbon-cycle* *nitrogen-cycle* *phosphorus-cycle*
                       *water-cycle-concept* *sulfur-cycle*))
    (relate cycle :participates-in *nutrient-cycling*)))

;;; ===========================================================================
;;; Microbiology edges
;;; ===========================================================================

(defun relate-microbiology ()
  "Create edges for microbiology relationships."
  ;; Bacteria → domain
  (dolist (b (list *escherichia-coli-bacterium* *staphylococcus-aureus*
                   *streptococcus-pneumoniae* *mycobacterium-tuberculosis*
                   *bacillus-subtilis* *clostridium-botulinum*
                   *helicobacter-pylori* *rhizobium-bacterium*
                   *cyanobacteria-node* *lactobacillus-node*
                   *pseudomonas-aeruginosa* *salmonella-node*))
    (relate b :member-of *domain-bacteria*))

  ;; Gram classification
  (relate *escherichia-coli-bacterium* :exhibits-property *gram-negative*)
  (relate *pseudomonas-aeruginosa*     :exhibits-property *gram-negative*)
  (relate *helicobacter-pylori*        :exhibits-property *gram-negative*)
  (relate *salmonella-node*            :exhibits-property *gram-negative*)
  (relate *staphylococcus-aureus*      :exhibits-property *gram-positive*)
  (relate *streptococcus-pneumoniae*   :exhibits-property *gram-positive*)
  (relate *bacillus-subtilis*          :exhibits-property *gram-positive*)
  (relate *clostridium-botulinum*      :exhibits-property *gram-positive*)
  (relate *lactobacillus-node*         :exhibits-property *gram-positive*)

  ;; Pathogen infections
  (relate *mycobacterium-tuberculosis* :infects *lung*)
  (relate *helicobacter-pylori*        :infects *stomach-organ*)
  (relate *streptococcus-pneumoniae*   :infects *lung*)
  (relate *salmonella-node*            :infects *small-intestine*)
  (relate *influenza-virus*  :infects *lung*)
  (relate *hiv-virus*        :infects *t-helper-cell*)
  (relate *sars-cov-2*       :infects *lung*)
  (relate *rabies-virus*     :infects *brain-organ*)
  (relate *hepatitis-b-virus* :infects *liver-organ*)

  ;; Rhizobium — nitrogen fixation symbiosis
  (relate *rhizobium-bacterium* :symbiotic-with *family-fabaceae*)
  (relate *rhizobium-bacterium* :participates-in *nitrogen-fixation*)

  ;; Cyanobacteria — photosynthesis
  (relate *cyanobacteria-node* :participates-in *origin-of-photosynthesis*)

  ;; Viral life cycles
  (relate *bacteriophage-t4* :participates-in *lytic-cycle*)
  (relate *herpes-simplex*   :participates-in *lysogenic-cycle*)
  (relate *hiv-virus*        :participates-in *reverse-transcription*))

;;; ===========================================================================
;;; Evolution edges
;;; ===========================================================================

(defun relate-evolution ()
  "Create edges for evolutionary relationships."
  ;; Natural selection is the primary mechanism
  (relate *natural-selection-mechanism* :has-part *evolution-concept*)
  (relate *mutation-mechanism*          :has-part *evolution-concept*)
  (relate *genetic-drift-mechanism*     :has-part *evolution-concept*)
  (relate *gene-flow-mechanism*         :has-part *evolution-concept*)

  ;; Speciation driven by mechanisms
  (dolist (s (list *allopatric-speciation* *sympatric-speciation*
                   *parapatric-speciation* *peripatric-speciation*))
    (relate *natural-selection-mechanism* :causes s))

  ;; Endosymbiosis theory → eukaryote origin
  (relate *endosymbiosis-theory* :causes *prokaryote-to-eukaryote*)

  ;; Homologous vs analogous structures
  (relate *homologous-structures* :caused-by *divergent-evolution*)
  (relate *analogous-structures*  :caused-by *convergent-evolution*)

  ;; Major transitions in sequence
  (relate *origin-of-life*         :ancestor-of *prokaryote-to-eukaryote*)
  (relate *prokaryote-to-eukaryote* :ancestor-of *origin-of-multicellularity*)
  (relate *origin-of-multicellularity* :ancestor-of *colonization-of-land*))

;;; ===========================================================================
;;; Immunology edges
;;; ===========================================================================

(defun relate-immunology ()
  "Create edges for immunology relationships."
  ;; Immune cells — location
  (dolist (cell (list *b-lymphocyte* *t-helper-cell* *cytotoxic-t-cell*
                      *regulatory-t-cell*))
    (relate cell :located-in *lymph-node*)
    (relate cell :participates-in *adaptive-immunity*))

  (dolist (cell (list *macrophage* *dendritic-cell* *neutrophil-immune*
                      *eosinophil* *basophil* *mast-cell*))
    (relate cell :participates-in *innate-immunity*))

  ;; Natural killer cells bridge innate and adaptive
  (relate *natural-killer-cells* :participates-in *innate-immunity*)

  ;; B cells secrete antibodies
  (relate *b-lymphocyte* :secretes *antibody-concept*)

  ;; Antibody classes
  (dolist (ig (list *immunoglobulin-g* *immunoglobulin-m*
                    *immunoglobulin-a* *immunoglobulin-e* *immunoglobulin-d*))
    (relate ig :has-part *humoral-immunity*))

  ;; Cytokines regulate immune responses
  (dolist (cyt (list *interleukin-concept* *interferon-concept*
                     *tumor-necrosis-factor* *chemokine-concept*))
    (relate cyt :regulates *inflammatory-response*))

  ;; HIV causes AIDS
  (relate *hiv-virus* :causes *hiv-aids*)
  (relate *hiv-aids*  :has-part *immunodeficiency*))

;;; ===========================================================================
;;; Neuroscience edges
;;; ===========================================================================

(defun relate-neuroscience ()
  "Create edges for neuroscience relationships."
  ;; Brain regions in brain
  (dolist (region (list *frontal-lobe* *parietal-lobe* *temporal-lobe*
                        *occipital-lobe* *prefrontal-cortex* *motor-cortex*
                        *hippocampus* *amygdala* *thalamus* *hypothalamus-brain*
                        *basal-ganglia* *cerebellum* *brainstem*
                        *medulla-oblongata* *corpus-callosum*
                        *limbic-system* *substantia-nigra*))
    (relate region :located-in *brain-organ*))

  ;; Sensory systems innervate brain regions
  (relate *visual-system*        :innervates *occipital-lobe*)
  (relate *auditory-system*      :innervates *temporal-lobe*)
  (relate *somatosensory-system* :innervates *parietal-lobe*)
  (relate *olfactory-system*     :innervates *temporal-lobe*)

  ;; Neurotransmitters and brain regions
  (relate *dopamine-nt*      :secreted-by *substantia-nigra*)
  (relate *serotonin-nt*     :regulates *limbic-system*)
  (relate *acetylcholine-nt* :participates-in *neuromuscular-junction-process*)

  ;; Hippocampus and memory
  (relate *hippocampus* :participates-in *long-term-potentiation*)

  ;; Glial cells support neurons
  (relate *oligodendrocyte-concept* :participates-in *myelination*)
  (relate *schwann-cell-concept*    :participates-in *myelination*)
  (relate *myelin-sheath*           :participates-in *saltatory-conduction*))

;;; ===========================================================================
;;; Plant biology edges
;;; ===========================================================================

(defun relate-plant-biology ()
  "Create edges for plant biology relationships."
  ;; Plant tissues in organs
  (relate *xylem-tissue*  :located-in *stem-organ*)
  (relate *phloem-tissue* :located-in *stem-organ*)
  (relate *dermal-tissue* :located-in *leaf-organ*)
  (relate *meristematic-tissue* :located-in *root-organ*)

  ;; Hormones regulate tropisms
  (relate *auxin* :regulates *phototropism*)
  (relate *auxin* :regulates *gravitropism*)
  (relate *gibberellin* :regulates *germination*)
  (relate *abscisic-acid* :regulates *dormancy-concept*)
  (relate *ethylene-hormone* :regulates *abscission*)
  (relate *cytokinin-hormone* :regulates *cell-differentiation*)

  ;; Photosynthesis variants
  (relate *c3-photosynthesis* :has-part *light-reactions*)
  (relate *c4-photosynthesis* :has-part *light-reactions*)
  (relate *cam-photosynthesis* :has-part *light-reactions*)
  (relate *chloroplast* :participates-in *c3-photosynthesis*)

  ;; Stomata and transpiration
  (relate *stomata-concept* :regulates *transpiration*)
  (relate *guard-cell* :regulates *stomata-concept*)

  ;; Mycorrhiza — mutualism
  (relate *mycorrhiza* :symbiotic-with *root-organ*))

;;; ===========================================================================
;;; Developmental biology edges
;;; ===========================================================================

(defun relate-developmental-biology ()
  "Create edges for developmental biology relationships."
  ;; Developmental stage sequence
  (relate *zygote-stage*   :develops-into *cleavage-stage*)
  (relate *cleavage-stage* :develops-into *morula-stage*)
  (relate *morula-stage*   :develops-into *blastula-stage*)
  (relate *blastula-stage* :develops-into *gastrula-stage*)
  (relate *gastrula-stage* :develops-into *neurula-stage*)
  (relate *neurula-stage*  :develops-into *organogenesis-stage*)
  (relate *organogenesis-stage* :develops-into *fetal-stage*)

  ;; Germ layers form during gastrulation
  (relate *ectoderm* :develops-from *gastrula-stage*)
  (relate *mesoderm* :develops-from *gastrula-stage*)
  (relate *endoderm* :develops-from *gastrula-stage*)

  ;; Germ layers give rise to tissues
  (relate *ectoderm* :develops-into *nervous-tissue-node*)
  (relate *ectoderm* :develops-into *skin-organ*)
  (relate *mesoderm* :develops-into *skeletal-muscle-tissue*)
  (relate *mesoderm* :develops-into *bone-tissue*)
  (relate *mesoderm* :develops-into *blood-tissue*)
  (relate *endoderm* :develops-into *simple-columnar-epithelium*)

  ;; Stem cell differentiation
  (relate *totipotent-stem-cell*  :differentiates-into *pluripotent-stem-cell*)
  (relate *pluripotent-stem-cell* :differentiates-into *multipotent-stem-cell*)
  (relate *embryonic-stem-cell*   :differentiates-into *ectoderm*)
  (relate *embryonic-stem-cell*   :differentiates-into *mesoderm*)
  (relate *embryonic-stem-cell*   :differentiates-into *endoderm*)

  ;; Developmental signaling
  (relate *wnt-signaling-dev*      :regulates *axis-formation*)
  (relate *hedgehog-signaling-dev* :regulates *pattern-formation*)
  (relate *notch-signaling-dev*    :regulates *cell-differentiation*)
  (relate *bmp-signaling*          :regulates *gastrulation*)
  (relate *retinoic-acid-signaling* :regulates *limb-development*)
  (relate *hox-genes* :regulates *segmentation-process*))

;;; ===========================================================================
;;; Cross-domain edges (biology ↔ chemistry)
;;; ===========================================================================

(defun relate-cross-domain ()
  "Create edges linking biology nodes to chemistry nodes."
  ;; Metabolic pathways are located in organelles
  (relate *mitochondrion* :contains *citric-acid-cycle*)
  (relate *mitochondrion* :contains *oxidative-phosphorylation*)
  (relate *mitochondrion* :contains *beta-oxidation*)
  (relate *chloroplast*   :contains *photosynthesis-pathway*)
  (relate *cytoplasm*     :contains *glycolysis*)

  ;; Amino acids → protein structure
  (dolist (aa (list *glycine* *alanine* *valine* *leucine* *isoleucine*
                    *proline* *phenylalanine* *tryptophan* *methionine*
                    *serine* *threonine* *asparagine* *glutamine*
                    *tyrosine* *cysteine*
                    *lysine* *arginine* *histidine*
                    *aspartic-acid* *glutamic-acid*))
    (relate aa :participates-in *translation-process*))

  ;; Nucleobases → DNA/RNA
  (relate *adenine*  :participates-in *dna-replication*)
  (relate *guanine*  :participates-in *dna-replication*)
  (relate *cytosine* :participates-in *dna-replication*)
  (relate *thymine*  :participates-in *dna-replication*)
  (relate *uracil*   :participates-in *transcription-process*)

  ;; ATP energy coupling
  (relate *atp* :participates-in *active-transport*)
  (relate *atp* :participates-in *muscle-contraction*)
  (relate *atp* :participates-in *dna-replication*)

  ;; Enzyme classes catalyze biological processes
  (relate *oxidoreductases* :catalyzes *aerobic-respiration*)
  (relate *hydrolases*      :catalyzes *digestion-process*)
  (relate *ligases*         :catalyzes *dna-replication*)
  (relate *transferases*    :catalyzes *phosphorylation*)

  ;; Vitamins and cofactors
  (relate *vitamin-d-hormone* :derived-from *cholesterol-molecule*)
  (relate *vitamin-k*  :participates-in *blood-clotting*)
  (relate *vitamin-c*  :participates-in *wound-healing*)
  (relate *vitamin-a*  :participates-in *visual-system*)

  ;; Key biomolecules in biological processes
  (relate *phospholipid*       :has-part *cell-membrane*)
  (relate *cholesterol-molecule* :has-part *cell-membrane*)
  (relate *cellulose-molecule* :has-part *cell-wall-plant*)
  (relate *chitin-molecule*    :has-part *cell-wall-peptidoglycan*)

  ;; Hemoglobin and iron
  (relate *hemoglobin-component* :participates-in *gas-exchange*)

  ;; Glucose and metabolism
  (relate *d-glucose* :participates-in *blood-glucose-regulation*))

;;; ===========================================================================
;;; Master initialization functions
;;; ===========================================================================

(defun initialize-biology ()
  "Initialize the biology domain: define biology relations, register all nodes,
and create all edges. Must be called AFTER initialize-chemistry."
  ;; 1. Define biology-specific relation types
  (define-biology-relations)

  ;; 2. Register all biology nodes
  (register-all-taxonomy-nodes)
  (register-all-cell-biology-nodes)
  (register-all-genetics-nodes)
  (register-all-molecular-biology-nodes)
  (register-all-evolution-nodes)
  (register-all-ecology-nodes)
  (register-all-anatomy-nodes)
  (register-all-physiology-nodes)
  (register-all-microbiology-nodes)
  (register-all-plant-biology-nodes)
  (register-all-immunology-nodes)
  (register-all-neuroscience-nodes)
  (register-all-developmental-biology-nodes)

  ;; 3. Create all biology edges
  (relate-taxonomy-hierarchy)
  (relate-cell-biology)
  (relate-molecular-biology)
  (relate-anatomy-physiology)
  (relate-ecology)
  (relate-microbiology)
  (relate-evolution)
  (relate-immunology)
  (relate-neuroscience)
  (relate-plant-biology)
  (relate-developmental-biology)

  ;; 4. Cross-domain edges (biology ↔ chemistry)
  (relate-cross-domain)

  ;; Report
  (format t "~&Biology domain initialized: ~A~%" *ontology*)
  *ontology*)

