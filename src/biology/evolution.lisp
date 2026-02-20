;;;; evolution.lisp — Evolutionary mechanisms, speciation, evidence, phylogenetics

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; 1. Core Evolutionary Concepts
;;; ===========================================================================

(defnode *natural-selection* evolutionary-concept
  :name "Natural Selection"
  :description "The differential survival and reproduction of individuals due to differences
in phenotype. Natural selection acts on heritable variation within populations, favoring
traits that enhance an organism's fitness in a given environment. First articulated by
Charles Darwin and Alfred Russel Wallace as the primary mechanism of adaptive evolution.")

(defnode *evolution-concept* evolutionary-concept
  :name "Evolution"
  :description "The change in heritable characteristics of biological populations over
successive generations. Evolution occurs through processes including natural selection,
genetic drift, mutation, and gene flow, resulting in diversity at every level of biological
organization from individual organisms to species and beyond.")

(defnode *adaptation-concept* evolutionary-concept
  :name "Adaptation"
  :description "A trait or feature of an organism that has been shaped by natural selection
to perform a specific function that enhances survival or reproduction. Adaptations arise
through the gradual accumulation of beneficial mutations over many generations and reflect
the fit between organisms and their environments.")

(defnode *fitness-concept* evolutionary-concept
  :name "Fitness"
  :description "A measure of an organism's ability to survive and reproduce in a particular
environment, often quantified as the relative contribution of an individual's genotype to
the next generation. Fitness is context-dependent and encompasses both survival and
reproductive success, forming the currency upon which natural selection operates.")

(defnode *descent-with-modification* evolutionary-concept
  :name "Descent with Modification"
  :description "The Darwinian principle that species change over time, give rise to new
species, and share a common ancestor. Each generation inherits traits from its predecessors
with slight modifications, leading to the gradual divergence of lineages and the
hierarchical pattern of relatedness observed among all living organisms.")

(defnode *common-ancestor* evolutionary-concept
  :name "Common Ancestor"
  :description "An ancestral organism or population from which two or more descendant
lineages have diverged. The concept of common ancestry is fundamental to evolutionary
biology, providing the basis for phylogenetic classification and the expectation that
related species share homologous structures, genes, and developmental pathways.")

(defnode *convergent-evolution* evolutionary-concept
  :name "Convergent Evolution"
  :description "The independent evolution of similar features in species of different
lineages that occupy similar environments or ecological niches. Convergent evolution
produces analogous structures, such as the wings of bats and birds, that are functionally
similar but arise from distinct developmental and genetic origins.")

(defnode *divergent-evolution* evolutionary-concept
  :name "Divergent Evolution"
  :description "The process by which closely related species evolve increasingly different
traits over time as they adapt to different environments or ecological niches. Divergent
evolution produces homologous structures that share a common developmental origin but may
differ markedly in form and function, as seen in the vertebrate forelimb.")

;;; ===========================================================================
;;; 2. Evolutionary Mechanisms
;;; ===========================================================================

(defnode *mutation-mechanism* evolutionary-mechanism
  :name "Mutation"
  :description "A heritable change in the nucleotide sequence of DNA that introduces new
genetic variation into a population. Mutations arise from errors in DNA replication,
exposure to mutagens, or mobile genetic elements, and range from single-nucleotide
substitutions to large chromosomal rearrangements. Most mutations are neutral or
deleterious, but occasionally they confer a selective advantage.")

(defnode *genetic-drift-mechanism* evolutionary-mechanism
  :name "Genetic Drift"
  :description "The random fluctuation of allele frequencies in a population due to
stochastic sampling effects during reproduction. Genetic drift is most pronounced in
small populations, where chance events can lead to the fixation or loss of alleles
regardless of their effect on fitness, thereby reducing genetic diversity over time.")

(defnode *gene-flow-mechanism* evolutionary-mechanism
  :name "Gene Flow"
  :description "The transfer of genetic material from one population to another through
migration and subsequent interbreeding. Gene flow tends to homogenize allele frequencies
between populations, counteracting the divergence produced by natural selection and
genetic drift, and can introduce novel alleles into a recipient population.")

(defnode *sexual-selection* evolutionary-mechanism
  :name "Sexual Selection"
  :description "A mode of natural selection in which individuals with certain traits have
an advantage in attracting mates or competing for access to mates. Sexual selection
operates through mate choice and intrasexual competition, and can drive the evolution of
elaborate ornaments, displays, and weapons that may reduce survival but increase
reproductive success.")

(defnode *artificial-selection* evolutionary-mechanism
  :name "Artificial Selection"
  :description "The intentional breeding of organisms by humans to produce desired traits
in domesticated species. Artificial selection has shaped crops, livestock, and companion
animals over thousands of years, demonstrating the power of selective pressure to drive
rapid phenotypic change and serving as a key analogy in Darwin's argument for natural
selection.")

(defnode *kin-selection* evolutionary-mechanism
  :name "Kin Selection"
  :description "A form of natural selection that favors the reproductive success of an
organism's relatives, even at a cost to the organism's own survival and reproduction.
Formalized by W.D. Hamilton through inclusive fitness theory, kin selection explains the
evolution of altruistic behaviors in social species, where helping relatives propagates
shared alleles.")

(defnode *group-selection* evolutionary-mechanism
  :name "Group Selection"
  :description "A proposed evolutionary mechanism in which natural selection acts on
groups of organisms rather than on individuals. Under group selection, groups with
cooperative or altruistic members may outcompete groups composed of selfish individuals.
The concept remains controversial, with many biologists favoring individual or kin
selection as more parsimonious explanations for apparent group-level adaptations.")

(defnode *natural-selection-mechanism* evolutionary-mechanism
  :name "Natural Selection as Mechanism"
  :description "The mechanistic process by which heritable traits that improve survival
and reproduction become more common in successive generations of a population. Operating
through differential fitness, natural selection requires variation, heritability, and a
struggle for existence, and is the only evolutionary mechanism that consistently produces
adaptive change.")

(defnode *coevolution* evolutionary-mechanism
  :name "Coevolution"
  :description "The reciprocal evolutionary change between interacting species, driven by
natural selection that each imposes on the other. Coevolution shapes predator-prey arms
races, pollinator-plant mutualisms, and host-parasite dynamics, leading to tightly coupled
adaptations such as the matching morphologies of flowers and their specific pollinators.")

(defnode *adaptive-radiation* evolutionary-mechanism
  :name "Adaptive Radiation"
  :description "The rapid diversification of a single ancestral lineage into many
ecologically distinct species, typically triggered by the availability of new resources,
the colonization of new habitats, or the extinction of competitors. Classic examples
include Darwin's finches in the Galapagos and the cichlid fishes of the East African
Great Lakes.")

;;; ===========================================================================
;;; 3. Speciation Types
;;; ===========================================================================

(defnode *allopatric-speciation* speciation-type
  :name "Allopatric Speciation"
  :description "Speciation that occurs when a population is divided by a geographic
barrier such as a mountain range, river, or ocean, preventing gene flow between the
resulting subpopulations. Over time, genetic drift and divergent natural selection cause
the isolated populations to accumulate differences sufficient to establish reproductive
isolation.")

(defnode *sympatric-speciation* speciation-type
  :name "Sympatric Speciation"
  :description "Speciation that occurs without geographic isolation, where new species
arise within the range of the ancestral population. Sympatric speciation may be driven
by ecological specialization, polyploidy in plants, or assortative mating, and remains
one of the most debated topics in evolutionary biology regarding its prevalence in nature.")

(defnode *parapatric-speciation* speciation-type
  :name "Parapatric Speciation"
  :description "Speciation that occurs when populations are partially geographically
separated, with a narrow zone of contact where limited gene flow occurs. Divergent
selection across an environmental gradient can maintain distinct populations despite
ongoing hybridization at the contact zone, eventually leading to complete reproductive
isolation.")

(defnode *peripatric-speciation* speciation-type
  :name "Peripatric Speciation"
  :description "A form of speciation in which a small peripheral population becomes
isolated from the main population at the edge of its range. The small founder population
may undergo rapid genetic change through genetic drift and intense selection pressures
in a novel environment, diverging quickly from the parent population to form a new
species.")

(defnode *hybrid-speciation* speciation-type
  :name "Hybrid Speciation"
  :description "Speciation resulting from the hybridization of two distinct species,
producing offspring that are reproductively isolated from both parent species. Hybrid
speciation is most commonly documented in plants through allopolyploidy, where genome
duplication following hybridization creates an instant reproductive barrier, but it also
occurs in some animal lineages.")

;;; ===========================================================================
;;; 4. Evidence for Evolution
;;; ===========================================================================

(defnode *fossil-record* evolutionary-evidence
  :name "Fossil Record"
  :description "The totality of preserved remains, traces, and impressions of organisms
from past geological ages. The fossil record documents the history of life on Earth,
revealing patterns of origination, diversification, and extinction, and providing direct
evidence for morphological change and the succession of life forms through deep time.")

(defnode *comparative-anatomy* evolutionary-evidence
  :name "Comparative Anatomy"
  :description "The study of similarities and differences in the anatomy of different
species, providing evidence for common descent and divergent evolution. Comparative anatomy
reveals homologous structures that share a common developmental origin, vestigial organs
that have lost their original function, and the underlying unity of body plans within
major taxonomic groups.")

(defnode *comparative-embryology* evolutionary-evidence
  :name "Comparative Embryology"
  :description "The study of similarities in embryonic development across different species
as evidence for evolutionary relationships. Closely related organisms often exhibit
remarkably similar early developmental stages, reflecting shared developmental programs
inherited from common ancestors, even when adult forms differ substantially in morphology
and ecology.")

(defnode *molecular-evidence* evolutionary-evidence
  :name "Molecular Evidence"
  :description "Evidence for evolution derived from the comparison of DNA sequences,
protein sequences, and genome organization across species. Molecular data reveal the
degree of genetic relatedness between organisms, confirm phylogenetic relationships
established by morphological data, and provide a quantitative basis for estimating
divergence times through molecular clock analyses.")

(defnode *biogeography-evidence* evolutionary-evidence
  :name "Biogeography"
  :description "The study of the geographic distribution of species as evidence for
evolutionary processes. Biogeographic patterns, such as the unique faunas of oceanic
islands and the correspondence between continental drift and species distributions,
reflect the interplay of dispersal, vicariance, and local adaptation in shaping the
diversity of life across the planet.")

(defnode *vestigial-structures* evolutionary-evidence
  :name "Vestigial Structures"
  :description "Anatomical features that have lost most or all of their original function
through the course of evolution but are retained in the organism's body plan. Examples
include the human appendix, the pelvic bones of whales, and the reduced eyes of cave
fish. Vestigial structures provide compelling evidence of descent from ancestors in which
these features were fully functional.")

(defnode *homologous-structures* evolutionary-evidence
  :name "Homologous Structures"
  :description "Anatomical features in different species that share a common developmental
and evolutionary origin, regardless of their current function. The forelimbs of mammals,
for example, display the same underlying skeletal architecture whether adapted for grasping,
flying, swimming, or running, reflecting inheritance from a shared tetrapod ancestor.")

(defnode *analogous-structures* evolutionary-evidence
  :name "Analogous Structures"
  :description "Anatomical features in different species that serve similar functions but
evolved independently, lacking a common structural origin. The wings of insects and birds
are a classic example, having arisen through convergent evolution in response to similar
selective pressures for flight rather than through inheritance from a common winged
ancestor.")

;;; ===========================================================================
;;; 5. Phylogenetic Concepts
;;; ===========================================================================

(defnode *phylogenetic-tree* phylogenetic-concept
  :name "Phylogenetic Tree"
  :description "A branching diagram that represents the evolutionary relationships among
species or other taxonomic groups based on shared ancestry. Phylogenetic trees are
constructed from morphological, molecular, or genomic data, with branch points representing
speciation events and branch lengths often proportional to the amount of evolutionary
change or time elapsed.")

(defnode *cladistics-concept* phylogenetic-concept
  :name "Cladistics"
  :description "A method of biological classification that groups organisms based on shared
derived characteristics, or synapomorphies, to reconstruct their evolutionary relationships.
Developed by Willi Hennig, cladistics produces hierarchical classifications that reflect
phylogeny, using parsimony or other optimality criteria to identify the most likely
pattern of branching descent.")

(defnode *monophyletic-group* phylogenetic-concept
  :name "Monophyletic Group"
  :description "A taxonomic group, or clade, that includes an ancestor and all of its
descendants. Monophyletic groups are the only groupings considered natural in cladistic
classification, as they reflect a single complete branch of the tree of life. Examples
include Mammalia and Aves, each defined by a unique set of shared derived characters.")

(defnode *paraphyletic-group* phylogenetic-concept
  :name "Paraphyletic Group"
  :description "A taxonomic group that includes a common ancestor and some, but not all,
of its descendants. Paraphyletic groups are defined by the exclusion of one or more
descendant clades and are generally considered artificial in cladistic taxonomy. The
traditional class Reptilia is paraphyletic because it excludes birds, which are
phylogenetically nested within it.")

(defnode *polyphyletic-group* phylogenetic-concept
  :name "Polyphyletic Group"
  :description "A taxonomic group whose members are derived from two or more ancestral
lineages that do not share an immediate common ancestor included in the group. Polyphyletic
groups arise from convergent evolution and are universally rejected in modern systematics
as they do not reflect true evolutionary relationships. An example is the former grouping
of all warm-blooded animals.")

(defnode *molecular-clock* phylogenetic-concept
  :name "Molecular Clock"
  :description "A technique for estimating the time of divergence between species by
comparing the number of molecular differences in DNA or protein sequences. The molecular
clock hypothesis assumes that mutations accumulate at a roughly constant rate over time,
allowing calibration with fossil dates to estimate when lineages diverged, though rate
variation among lineages requires careful statistical modeling.")

(defnode *last-universal-common-ancestor* phylogenetic-concept
  :name "Last Universal Common Ancestor"
  :description "The hypothetical organism from which all current life on Earth descends,
estimated to have lived approximately 3.5 to 4.0 billion years ago. Often abbreviated
as LUCA, this ancestor is inferred from the universal features shared by all extant life,
including the genetic code, ribosomal RNA, and core metabolic pathways, suggesting a
single origin of life.")

(defnode *synapomorphy* phylogenetic-concept
  :name "Synapomorphy"
  :description "A shared derived character state that distinguishes a clade from other
organisms and serves as evidence of common ancestry in cladistic analysis. Synapomorphies
are the defining features of monophyletic groups; for example, the presence of feathers
is a synapomorphy uniting birds with their closest dinosaurian relatives within the
clade Theropoda.")

(defnode *outgroup-concept* phylogenetic-concept
  :name "Outgroup"
  :description "A taxon that is closely related to but not part of the group under study,
used in phylogenetic analysis to determine which character states are ancestral and which
are derived. By comparing the ingroup with the outgroup, systematists can polarize
characters and root the phylogenetic tree, establishing the direction of evolutionary
change.")

;;; ===========================================================================
;;; 6. Major Evolutionary Transitions
;;; ===========================================================================

(defnode *origin-of-life* evolutionary-transition
  :name "Origin of Life"
  :description "The transition from prebiotic chemistry to the first self-replicating
biological systems, thought to have occurred approximately 3.8 to 4.1 billion years ago.
Hypotheses for the origin of life include the RNA world, hydrothermal vent chemistry,
and prebiotic synthesis of organic molecules, though the precise sequence of events
remains one of the deepest unsolved problems in biology.")

(defnode *prokaryote-to-eukaryote* evolutionary-transition
  :name "Prokaryote to Eukaryote Transition"
  :description "The major evolutionary transition in which simple prokaryotic cells gave
rise to complex eukaryotic cells possessing a membrane-bound nucleus, endomembrane system,
and organelles such as mitochondria and chloroplasts. This transition, occurring roughly
1.5 to 2.0 billion years ago, involved endosymbiosis and enabled dramatic increases in
cellular complexity and organismal diversity.")

(defnode *origin-of-multicellularity* evolutionary-transition
  :name "Origin of Multicellularity"
  :description "The evolutionary transition from unicellular to multicellular life, which
has occurred independently in at least twenty-five lineages including animals, plants,
fungi, and various algae. Multicellularity requires mechanisms for cell adhesion, cell
communication, and cellular differentiation, enabling the evolution of complex body plans
and the division of labor among specialized cell types.")

(defnode *colonization-of-land* evolutionary-transition
  :name "Colonization of Land"
  :description "The transition of life from aquatic to terrestrial environments, involving
major adaptations to desiccation, gravity, gas exchange, and reproduction outside water.
Plants colonized land approximately 470 million years ago, followed by arthropods and
vertebrates. This transition required innovations such as vascular tissue in plants, lungs
in vertebrates, and waterproof integuments in both.")

(defnode *origin-of-photosynthesis* evolutionary-transition
  :name "Origin of Photosynthesis"
  :description "The evolution of the ability to convert light energy into chemical energy,
first as anoxygenic photosynthesis in ancient bacteria and later as oxygenic photosynthesis
in cyanobacteria. The advent of oxygenic photosynthesis approximately 2.4 billion years
ago triggered the Great Oxidation Event, fundamentally transforming Earth's atmosphere
and enabling the evolution of aerobic life.")

(defnode *cambrian-explosion* evolutionary-transition
  :name "Cambrian Explosion"
  :description "The geologically rapid appearance of most major animal phyla in the fossil
record approximately 541 million years ago, during the early Cambrian period. Within a
span of roughly 20 to 25 million years, nearly all modern animal body plans emerged,
accompanied by dramatic increases in ecological complexity, predation, and biomineralization,
though the precise triggers remain actively debated.")

(defnode *origin-of-flight* evolutionary-transition
  :name "Origin of Flight"
  :description "The independent evolution of powered flight in insects, pterosaurs, birds,
and bats, representing one of the most remarkable examples of convergent evolution. Each
lineage evolved distinct anatomical solutions for generating lift and thrust, from the
membranous wings of insects to the feathered forelimbs of birds, enabling access to aerial
niches and driving major radiations within each group.")

(defnode *origin-of-flowering-plants* evolutionary-transition
  :name "Origin of Flowering Plants"
  :description "The evolutionary appearance of angiosperms, or flowering plants, during
the early Cretaceous period approximately 130 million years ago. Angiosperms rapidly
diversified to become the dominant land plants, evolving innovations such as flowers,
double fertilization, and enclosed seeds. Their coevolution with animal pollinators
drove extraordinary diversification in both plant and animal lineages.")

(defnode *mass-extinction-concept* evolutionary-transition
  :name "Mass Extinction"
  :description "Episodes in Earth's history during which a significant proportion of
species went extinct in a geologically brief interval. The five major mass extinctions,
including the end-Permian and end-Cretaceous events, profoundly reshaped the trajectory
of life by eliminating dominant groups and opening ecological opportunities for survivors,
thereby catalyzing subsequent adaptive radiations.")

(defnode *endosymbiosis-theory* evolutionary-transition
  :name "Endosymbiosis Theory"
  :description "The theory, championed by Lynn Margulis, that mitochondria and chloroplasts
originated as free-living prokaryotes that were engulfed by an ancestral eukaryotic cell
and subsequently became obligate intracellular symbionts. Evidence for endosymbiosis
includes the double membranes, circular DNA, and bacterial-like ribosomes of these
organelles, as well as phylogenetic analyses linking them to alpha-proteobacteria and
cyanobacteria respectively.")

;;; ===========================================================================
;;; 7. Population Genetics Concepts
;;; ===========================================================================

(defnode *hardy-weinberg-equilibrium* evolutionary-concept
  :name "Hardy-Weinberg Equilibrium"
  :description "A principle stating that allele and genotype frequencies in a population
remain constant from generation to generation in the absence of evolutionary influences
such as mutation, migration, selection, and genetic drift. The Hardy-Weinberg model serves
as a null hypothesis in population genetics, providing a baseline against which to detect
the action of evolutionary forces.")

(defnode *bottleneck-effect* evolutionary-concept
  :name "Bottleneck Effect"
  :description "A dramatic reduction in population size caused by a catastrophic event
such as a natural disaster, disease, or habitat destruction, resulting in a loss of
genetic diversity. The surviving population carries only a subset of the original gene
pool, and subsequent generations may exhibit reduced adaptive potential and increased
vulnerability to further environmental change.")

(defnode *founder-effect* evolutionary-concept
  :name "Founder Effect"
  :description "A form of genetic drift that occurs when a small group of individuals
establishes a new population isolated from the original, carrying only a fraction of
the ancestral population's genetic variation. The founder effect can lead to allele
frequencies in the new population that differ markedly from those of the source population,
sometimes resulting in high prevalence of otherwise rare traits.")

(defnode *allele-frequency-concept* evolutionary-concept
  :name "Allele Frequency"
  :description "The relative proportion of a particular allele among all copies of a gene
in a population. Changes in allele frequency over time constitute the microevolutionary
process and are driven by natural selection, genetic drift, mutation, and gene flow.
Allele frequency analysis is fundamental to population genetics and provides a quantitative
framework for studying evolutionary change.")

(defnode *selection-pressure* evolutionary-concept
  :name "Selection Pressure"
  :description "Any environmental factor or combination of factors that influences the
differential survival and reproduction of individuals within a population, thereby driving
natural selection. Selection pressures include predation, competition for resources,
disease, climate, and mate availability, and determine which phenotypes are favored in a
given ecological context.")
