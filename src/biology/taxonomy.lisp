;;;; taxonomy.lisp — Taxonomic ranks, domains, kingdoms, phyla, classes, orders, families

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; Section 1: Taxonomic Ranks
;;; ===========================================================================

(defnode *rank-domain* taxonomic-rank
  :name "Domain"
  :description "The highest taxonomic rank in biological classification, introduced by
Carl Woese in 1990. Domains divide all cellular life into three fundamental lineages
based on ribosomal RNA structure and membrane biochemistry: Bacteria, Archaea, and
Eukarya."
  :level 1)

(defnode *rank-kingdom* taxonomic-rank
  :name "Kingdom"
  :description "The second-highest taxonomic rank, grouping organisms by fundamental
body plans, nutritional strategies, and cellular organization. Traditional systems
recognized five or six kingdoms; modern molecular phylogenetics continues to refine
kingdom-level boundaries, particularly among protists."
  :level 2)

(defnode *rank-phylum* taxonomic-rank
  :name "Phylum"
  :description "A major taxonomic rank grouping organisms that share a common body plan
or fundamental structural organization. In botany the equivalent rank is called a
division. Most extant animal phyla appeared during the Cambrian explosion approximately
540 million years ago."
  :level 3)

(defnode *rank-class* taxonomic-rank
  :name "Class"
  :description "A taxonomic rank below phylum and above order, grouping organisms that
share a broad suite of morphological and physiological characteristics. Linnaeus
originally used class as the highest subdivision of the animal and plant kingdoms in
his Systema Naturae of 1735."
  :level 4)

(defnode *rank-order* taxonomic-rank
  :name "Order"
  :description "A taxonomic rank below class and above family, clustering related
families that share derived evolutionary features. Orders often correspond to
ecologically or morphologically coherent radiations, such as Carnivora among mammals
or Coleoptera among insects."
  :level 5)

(defnode *rank-family* taxonomic-rank
  :name "Family"
  :description "A taxonomic rank below order and above genus, typically ending in -idae
for animals and -aceae for plants. Families group genera that share a relatively recent
common ancestor and a recognizable suite of shared derived characters."
  :level 6)

(defnode *rank-genus* taxonomic-rank
  :name "Genus"
  :description "A taxonomic rank below family and above species, forming the first part
of the binomial name. A genus groups species that are closely related through common
descent and typically share a distinctive combination of morphological, genetic, and
ecological traits."
  :level 7)

(defnode *rank-species* taxonomic-rank
  :name "Species"
  :description "The fundamental unit of biological classification, typically defined as
a group of organisms capable of interbreeding to produce fertile offspring under natural
conditions. The biological species concept is complemented by phylogenetic and
morphological species concepts for asexual and fossil organisms."
  :level 8)

;;; ===========================================================================
;;; Section 2: Domains of Life
;;; ===========================================================================

(defnode *domain-bacteria* domain-taxon
  :name "Bacteria"
  :description "The most abundant and metabolically diverse domain of life, comprising
unicellular prokaryotes with peptidoglycan cell walls and ester-linked membrane lipids.
Bacteria inhabit virtually every environment on Earth and play indispensable roles in
nutrient cycling, decomposition, and symbiosis. Estimated at over 10 million species."
  :common-name "Bacteria"
  :scientific-name "Bacteria"
  :rank :domain)

(defnode *domain-archaea* domain-taxon
  :name "Archaea"
  :description "A domain of prokaryotic organisms distinguished from Bacteria by their
unique ether-linked membrane lipids, distinctive ribosomal RNA sequences, and absence
of peptidoglycan in cell walls. Archaea include extremophiles thriving in hot springs,
hypersaline lakes, and deep-sea vents, as well as abundant mesophilic marine and soil
lineages."
  :common-name "Archaea"
  :scientific-name "Archaea"
  :rank :domain)

(defnode *domain-eukarya* domain-taxon
  :name "Eukarya"
  :description "The domain encompassing all organisms whose cells contain a membrane-bound
nucleus and organelles including mitochondria and, in photosynthetic lineages, chloroplasts.
Eukarya arose through endosymbiotic events and diversified into animals, plants, fungi,
and a vast array of protistan lineages."
  :common-name "Eukaryotes"
  :scientific-name "Eukaryota"
  :rank :domain)

;;; ===========================================================================
;;; Section 3: Kingdoms
;;; ===========================================================================

(defnode *kingdom-animalia* kingdom-taxon
  :name "Animalia"
  :description "The kingdom of multicellular, heterotrophic eukaryotes that lack cell
walls, obtain nutrition by ingestion, and typically possess nervous and muscular systems
enabling locomotion. Animalia encompasses over 1.5 million described species across
approximately 35 phyla, from sponges to vertebrates."
  :common-name "Animals"
  :scientific-name "Animalia"
  :rank :kingdom)

(defnode *kingdom-plantae* kingdom-taxon
  :name "Plantae"
  :description "The kingdom of multicellular, photosynthetic eukaryotes characterized by
cellulose cell walls, chloroplasts containing chlorophylls a and b, and an alternation of
generations life cycle. Plantae includes approximately 400,000 described species of land
plants and green algae that form the primary producers of most terrestrial ecosystems."
  :common-name "Plants"
  :scientific-name "Plantae"
  :rank :kingdom)

(defnode *kingdom-fungi* kingdom-taxon
  :name "Fungi"
  :description "The kingdom of heterotrophic eukaryotes that obtain nutrients through
absorptive nutrition, possess chitin-rich cell walls, and reproduce via spores. Fungi
include approximately 150,000 described species with estimates of 2-4 million total,
encompassing yeasts, molds, mushrooms, and lichens. They serve as critical decomposers
and form mycorrhizal symbioses with most land plants."
  :common-name "Fungi"
  :scientific-name "Fungi"
  :rank :kingdom)

(defnode *kingdom-protista* kingdom-taxon
  :name "Protista"
  :description "A paraphyletic assemblage of predominantly unicellular eukaryotes that do
not fit neatly into Animalia, Plantae, or Fungi. Protista encompasses enormous diversity
including amoebae, ciliates, flagellates, and various algal lineages. Modern taxonomy
distributes these organisms across multiple supergroups, but the kingdom remains useful
as an informal grouping."
  :common-name "Protists"
  :scientific-name "Protista"
  :rank :kingdom)

(defnode *kingdom-chromista* kingdom-taxon
  :name "Chromista"
  :description "A kingdom proposed by Cavalier-Smith encompassing eukaryotes with
chloroplasts derived from secondary endosymbiosis of red algae, including brown algae,
diatoms, oomycetes, and cryptophytes. Chromista contains over 140,000 described species
and plays a major role in marine primary productivity and global carbon cycling."
  :common-name "Chromists"
  :scientific-name "Chromista"
  :rank :kingdom)

;;; ===========================================================================
;;; Section 4: Animal Phyla
;;; ===========================================================================

(defnode *phylum-chordata* phylum-taxon
  :name "Chordata"
  :description "A phylum of animals defined by four synapomorphies present at some stage
of development: a notochord, dorsal hollow nerve cord, pharyngeal slits, and a post-anal
tail. Chordata includes approximately 80,000 species spanning tunicates, lancelets, and
vertebrates, the last of which dominate most large-bodied terrestrial and aquatic niches."
  :common-name "Chordates"
  :scientific-name "Chordata"
  :rank :phylum)

(defnode *phylum-arthropoda* phylum-taxon
  :name "Arthropoda"
  :description "The most species-rich animal phylum, comprising over 1.2 million described
species with an estimated 5-10 million total. Arthropods are characterized by a chitinous
exoskeleton, segmented bodies, and jointed appendages. They include insects, arachnids,
crustaceans, and myriapods, and occupy virtually every terrestrial and aquatic habitat."
  :common-name "Arthropods"
  :scientific-name "Arthropoda"
  :rank :phylum)

(defnode *phylum-mollusca* phylum-taxon
  :name "Mollusca"
  :description "The second-largest animal phylum with approximately 85,000 described
species including snails, bivalves, cephalopods, and chitons. Molluscs are characterized
by a muscular foot, a visceral mass, and a mantle that typically secretes a calcareous
shell. They exhibit remarkable diversity in form, from sessile oysters to highly
intelligent octopuses."
  :common-name "Molluscs"
  :scientific-name "Mollusca"
  :rank :phylum)

(defnode *phylum-annelida* phylum-taxon
  :name "Annelida"
  :description "A phylum of segmented worms comprising approximately 22,000 species
including earthworms, polychaetes, and leeches. Annelids are characterized by true
metamerism with repeated body segments each containing elements of the circulatory,
nervous, and excretory systems. They play vital roles in soil aeration and marine
benthic ecosystems."
  :common-name "Segmented Worms"
  :scientific-name "Annelida"
  :rank :phylum)

(defnode *phylum-cnidaria* phylum-taxon
  :name "Cnidaria"
  :description "A phylum of radially symmetrical aquatic animals possessing specialized
stinging cells called cnidocytes. Cnidaria includes approximately 11,000 species of
jellyfish, corals, sea anemones, and hydroids. They exhibit two basic body forms—the
sessile polyp and the free-swimming medusa—and coral species build the reef ecosystems
that support extraordinary marine biodiversity."
  :common-name "Cnidarians"
  :scientific-name "Cnidaria"
  :rank :phylum)

(defnode *phylum-porifera* phylum-taxon
  :name "Porifera"
  :description "The phylum of sponges, comprising approximately 9,000 species of sessile,
filter-feeding animals that lack true tissues and organs. Porifera are among the most
basal animal lineages, with bodies permeated by a system of pores and channels through
which water is pumped by flagellated choanocytes for feeding and gas exchange."
  :common-name "Sponges"
  :scientific-name "Porifera"
  :rank :phylum)

(defnode *phylum-echinodermata* phylum-taxon
  :name "Echinodermata"
  :description "A phylum of exclusively marine animals exhibiting pentaradial symmetry
in adults and a unique water vascular system used for locomotion, feeding, and respiration.
Echinodermata includes approximately 7,000 living species of sea stars, sea urchins,
brittle stars, sea cucumbers, and crinoids. They are the closest invertebrate relatives
of chordates."
  :common-name "Echinoderms"
  :scientific-name "Echinodermata"
  :rank :phylum)

(defnode *phylum-nematoda* phylum-taxon
  :name "Nematoda"
  :description "A phylum of unsegmented roundworms with approximately 25,000 described
species and an estimated total exceeding 500,000. Nematodes are characterized by a
pseudocoelom, a cuticle that is periodically molted, and longitudinal muscles only.
They are among the most abundant animals on Earth, inhabiting soils, freshwater, marine
sediments, and the tissues of virtually every plant and animal as parasites."
  :common-name "Roundworms"
  :scientific-name "Nematoda"
  :rank :phylum)

(defnode *phylum-platyhelminthes* phylum-taxon
  :name "Platyhelminthes"
  :description "A phylum of soft-bodied, dorsoventrally flattened worms with approximately
20,000 species including free-living planarians and parasitic flukes and tapeworms.
Platyhelminthes lack a body cavity and a dedicated circulatory or respiratory system,
relying on diffusion across their flattened body surface. Parasitic members cause
significant human and veterinary diseases."
  :common-name "Flatworms"
  :scientific-name "Platyhelminthes"
  :rank :phylum)

(defnode *phylum-tardigrada* phylum-taxon
  :name "Tardigrada"
  :description "A phylum of microscopic, eight-legged invertebrates renowned for their
extraordinary ability to survive extreme conditions through cryptobiosis, enduring
temperatures near absolute zero, intense radiation, vacuum, and extreme pressures.
Approximately 1,300 described species inhabit moss, lichen, soil, and aquatic sediments
worldwide."
  :common-name "Tardigrades"
  :scientific-name "Tardigrada"
  :rank :phylum)

;;; ===========================================================================
;;; Section 5: Plant Divisions (phylum-equivalent)
;;; ===========================================================================

(defnode *division-magnoliophyta* phylum-taxon
  :name "Magnoliophyta"
  :description "The flowering plants, comprising the largest and most diverse division of
land plants with approximately 300,000 described species. Angiosperms are characterized
by flowers, double fertilization producing endosperm, and seeds enclosed within a carpel
that matures into a fruit. They dominate most terrestrial ecosystems and include nearly
all major crop species."
  :common-name "Flowering Plants"
  :scientific-name "Magnoliophyta"
  :rank :phylum)

(defnode *division-pinophyta* phylum-taxon
  :name "Pinophyta"
  :description "The conifers, a division of approximately 630 species of gymnosperm trees
and shrubs bearing seed cones and needle-like or scale-like evergreen leaves. Pinophyta
includes pines, spruces, firs, cedars, and redwoods, and dominates boreal forests and
many montane habitats. They are of immense economic importance for timber and paper
production."
  :common-name "Conifers"
  :scientific-name "Pinophyta"
  :rank :phylum)

(defnode *division-pteridophyta* phylum-taxon
  :name "Pteridophyta"
  :description "The ferns and fern allies, a division of vascular plants that reproduce
via spores rather than seeds. Pteridophyta comprises approximately 10,500 species
characterized by large, divided fronds called megaphylls and a conspicuous alternation
of generations with a dominant sporophyte. They thrive primarily in moist, shaded
habitats and were dominant land plants during the Carboniferous period."
  :common-name "Ferns"
  :scientific-name "Pteridophyta"
  :rank :phylum)

(defnode *division-bryophyta* phylum-taxon
  :name "Bryophyta"
  :description "The mosses, a division of small, non-vascular land plants comprising
approximately 12,000 species. Bryophytes lack true roots, stems, and leaves, instead
possessing analogous structures, and have a dominant gametophyte generation. They play
important ecological roles in moisture retention, soil formation, and as pioneer species
colonizing bare rock and disturbed surfaces."
  :common-name "Mosses"
  :scientific-name "Bryophyta"
  :rank :phylum)

;;; ===========================================================================
;;; Section 6: Chordate Classes
;;; ===========================================================================

(defnode *class-mammalia* class-taxon
  :name "Mammalia"
  :description "The class of warm-blooded vertebrates characterized by mammary glands that
produce milk for nourishing young, hair or fur, three middle ear ossicles, and a neocortex
region of the brain. Mammalia comprises approximately 6,400 living species divided among
monotremes, marsupials, and placental mammals, occupying terrestrial, aquatic, and aerial
habitats worldwide."
  :common-name "Mammals"
  :scientific-name "Mammalia"
  :rank :class)

(defnode *class-aves* class-taxon
  :name "Aves"
  :description "The class of feathered, endothermic vertebrates with forelimbs modified
into wings, lightweight hollow bones, a keeled sternum for flight muscle attachment, and
a high metabolic rate. Aves encompasses approximately 10,800 living species found on
every continent, from hummingbirds weighing less than 2 grams to ostriches exceeding
100 kilograms."
  :common-name "Birds"
  :scientific-name "Aves"
  :rank :class)

(defnode *class-reptilia* class-taxon
  :name "Reptilia"
  :description "A class of ectothermic, amniotic vertebrates characterized by scales or
scutes, lungs for respiration, and internal fertilization. Reptilia includes approximately
11,700 living species of turtles, lizards, snakes, crocodilians, and the tuatara.
Phylogenetically, birds are nested within Reptilia, though they are traditionally
treated as a separate class."
  :common-name "Reptiles"
  :scientific-name "Reptilia"
  :rank :class)

(defnode *class-amphibia* class-taxon
  :name "Amphibia"
  :description "A class of ectothermic tetrapod vertebrates that typically undergo
metamorphosis from aquatic larvae to terrestrial or semi-aquatic adults. Amphibia
comprises approximately 8,400 species of frogs, salamanders, and caecilians. Their
permeable skin serves in gas exchange and makes them highly sensitive to environmental
pollutants, rendering them important bioindicators."
  :common-name "Amphibians"
  :scientific-name "Amphibia"
  :rank :class)

(defnode *class-actinopterygii* class-taxon
  :name "Actinopterygii"
  :description "The ray-finned fishes, comprising the largest class of vertebrates with
over 30,000 described species—more than half of all living vertebrates. Actinopterygii
are characterized by bony fin rays and a swim bladder for buoyancy control. They
dominate virtually all freshwater and marine habitats, from abyssal trenches to
ephemeral desert pools."
  :common-name "Ray-finned Fishes"
  :scientific-name "Actinopterygii"
  :rank :class)

(defnode *class-chondrichthyes* class-taxon
  :name "Chondrichthyes"
  :description "The cartilaginous fishes, a class of approximately 1,200 species including
sharks, rays, skates, and chimaeras. Chondrichthyes are characterized by skeletons
composed of cartilage rather than bone, placoid scales, multiple gill slits, and
electroreceptive ampullae of Lorenzini. Many species are apex predators playing critical
roles in marine ecosystem regulation."
  :common-name "Cartilaginous Fishes"
  :scientific-name "Chondrichthyes"
  :rank :class)

;;; ===========================================================================
;;; Section 7: Arthropod Classes
;;; ===========================================================================

(defnode *class-insecta* class-taxon
  :name "Insecta"
  :description "The most species-rich class of animals, comprising over 1 million described
species with estimates of 5-10 million total. Insects are characterized by three-part
bodies (head, thorax, abdomen), six jointed legs, compound eyes, and typically one or
two pairs of wings. They serve essential ecological roles as pollinators, decomposers,
and food sources across virtually all terrestrial ecosystems."
  :common-name "Insects"
  :scientific-name "Insecta"
  :rank :class)

(defnode *class-arachnida* class-taxon
  :name "Arachnida"
  :description "A class of joint-legged arthropods comprising approximately 112,000
described species including spiders, scorpions, ticks, mites, and harvestmen. Arachnids
are characterized by eight legs, chelicerae instead of mandibles, absence of antennae,
and a body divided into a prosoma and opisthosoma. Many species are important predators
of insects or ectoparasites of vertebrates."
  :common-name "Arachnids"
  :scientific-name "Arachnida"
  :rank :class)

(defnode *class-crustacea* class-taxon
  :name "Crustacea"
  :description "A large and diverse subphylum traditionally treated as a class,
encompassing approximately 70,000 described species of crabs, lobsters, shrimp, barnacles,
copepods, and isopods. Crustaceans are primarily aquatic arthropods characterized by
biramous appendages, two pairs of antennae, and a carapace. Marine copepods and krill
are among the most abundant animals on Earth."
  :common-name "Crustaceans"
  :scientific-name "Crustacea"
  :rank :class)

(defnode *class-myriapoda* class-taxon
  :name "Myriapoda"
  :description "A subphylum of arthropods traditionally treated as a class, comprising
approximately 16,000 species of centipedes, millipedes, symphylans, and pauropods.
Myriapods are characterized by elongated, segmented bodies with numerous legs—one pair
per segment in centipedes and two pairs per segment in millipedes. They are predominantly
terrestrial, inhabiting leaf litter and soil."
  :common-name "Myriapods"
  :scientific-name "Myriapoda"
  :rank :class)

;;; ===========================================================================
;;; Section 8: Mammalian Orders
;;; ===========================================================================

(defnode *order-primates* order-taxon
  :name "Primates"
  :description "An order of mammals comprising approximately 500 species of prosimians,
monkeys, and apes, including humans. Primates are characterized by forward-facing eyes
providing stereoscopic vision, grasping hands with opposable thumbs, large brains
relative to body size, and complex social behavior. They are predominantly arboreal and
concentrated in tropical and subtropical forests."
  :common-name "Primates"
  :scientific-name "Primates"
  :rank :order)

(defnode *order-carnivora* order-taxon
  :name "Carnivora"
  :description "An order of placental mammals comprising approximately 290 species of cats,
dogs, bears, weasels, seals, and their relatives. Carnivora are united by the possession
of specialized carnassial teeth adapted for shearing meat, though dietary habits range
from obligate carnivory in felids to omnivory in bears and herbivory in pandas."
  :common-name "Carnivorans"
  :scientific-name "Carnivora"
  :rank :order)

(defnode *order-rodentia* order-taxon
  :name "Rodentia"
  :description "The largest order of mammals, comprising over 2,500 species—approximately
40 percent of all mammal species. Rodents are characterized by a single pair of
continuously growing incisors in each jaw that must be kept short through gnawing. They
occupy nearly every terrestrial habitat and include mice, rats, squirrels, beavers,
porcupines, and capybaras."
  :common-name "Rodents"
  :scientific-name "Rodentia"
  :rank :order)

(defnode *order-cetacea* order-taxon
  :name "Cetacea"
  :description "An order of fully aquatic marine mammals comprising approximately 90
species of whales, dolphins, and porpoises. Cetaceans are characterized by streamlined
fusiform bodies, paddle-shaped forelimbs, vestigial hind limbs, and a horizontal tail
fluke for propulsion. They evolved from terrestrial artiodactyl ancestors and include
the blue whale, the largest animal ever known to have existed."
  :common-name "Whales and Dolphins"
  :scientific-name "Cetacea"
  :rank :order)

(defnode *order-chiroptera* order-taxon
  :name "Chiroptera"
  :description "The second-largest order of mammals, comprising over 1,400 species of
bats—the only mammals capable of sustained powered flight. Chiropterans are characterized
by forelimbs modified into membranous wings, echolocation abilities in most species, and
nocturnal habits. They play vital ecological roles as pollinators, seed dispersers, and
insect predators."
  :common-name "Bats"
  :scientific-name "Chiroptera"
  :rank :order)

(defnode *order-artiodactyla* order-taxon
  :name "Artiodactyla"
  :description "The even-toed ungulates, an order of approximately 550 species including
pigs, hippos, camels, deer, cattle, antelope, sheep, and goats. Artiodactyls bear weight
equally on the third and fourth toes and many possess a specialized multi-chambered
stomach for fermenting plant material. Modern classifications often include cetaceans
within this order as Cetartiodactyla."
  :common-name "Even-toed Ungulates"
  :scientific-name "Artiodactyla"
  :rank :order)

(defnode *order-proboscidea* order-taxon
  :name "Proboscidea"
  :description "An order of large mammals represented today by only three living species
of elephants: the African bush elephant, African forest elephant, and Asian elephant.
Proboscideans are characterized by a muscular trunk derived from the nose and upper lip,
elongated tusks derived from incisor teeth, and massive columnar limbs. They are the
largest living terrestrial animals and exhibit complex social behavior and cognition."
  :common-name "Elephants"
  :scientific-name "Proboscidea"
  :rank :order)

(defnode *order-lagomorpha* order-taxon
  :name "Lagomorpha"
  :description "An order of mammals comprising approximately 90 species of rabbits, hares,
and pikas. Lagomorphs were formerly grouped with rodents but are distinguished by having
two pairs of upper incisors (the second pair being small peg-like teeth behind the first),
a fenestrated maxilla, and a fully herbivorous diet. They are found on every continent
except Antarctica."
  :common-name "Rabbits and Hares"
  :scientific-name "Lagomorpha"
  :rank :order)

;;; ===========================================================================
;;; Section 9: Insect Orders
;;; ===========================================================================

(defnode *order-coleoptera* order-taxon
  :name "Coleoptera"
  :description "The beetles, comprising the largest order of insects with over 400,000
described species—roughly 25 percent of all known animal species. Coleoptera are
characterized by hardened forewings called elytra that protect the membranous hindwings.
They occupy nearly every terrestrial and freshwater habitat and exhibit extraordinary
diversity in body form, diet, and ecological strategy."
  :common-name "Beetles"
  :scientific-name "Coleoptera"
  :rank :order)

(defnode *order-lepidoptera* order-taxon
  :name "Lepidoptera"
  :description "The butterflies and moths, an order of approximately 180,000 described
species characterized by two pairs of large, scale-covered wings and a coiled proboscis
for feeding on nectar. Lepidoptera undergo complete metamorphosis through egg, larva
(caterpillar), pupa (chrysalis or cocoon), and adult stages. They are critical
pollinators and include many agricultural pest species."
  :common-name "Butterflies and Moths"
  :scientific-name "Lepidoptera"
  :rank :order)

(defnode *order-hymenoptera* order-taxon
  :name "Hymenoptera"
  :description "An order of approximately 155,000 described species including ants, bees,
wasps, and sawflies. Hymenoptera are characterized by two pairs of membranous wings
coupled in flight, a narrow waist in the suborder Apocrita, and a haplodiploid sex
determination system. Eusocial species such as honeybees and leafcutter ants exhibit
among the most complex social organizations in the animal kingdom."
  :common-name "Ants, Bees, and Wasps"
  :scientific-name "Hymenoptera"
  :rank :order)

(defnode *order-diptera* order-taxon
  :name "Diptera"
  :description "The true flies, an order of approximately 150,000 described species
characterized by a single pair of functional forewings and hind wings reduced to
knob-like halteres used as gyroscopic balancing organs. Diptera includes mosquitoes,
house flies, fruit flies, and midges. Many species are medically important as vectors
of diseases including malaria, dengue, and sleeping sickness."
  :common-name "True Flies"
  :scientific-name "Diptera"
  :rank :order)

(defnode *order-hemiptera* order-taxon
  :name "Hemiptera"
  :description "The true bugs, an order of approximately 80,000 described species
characterized by piercing-sucking mouthparts formed into a beak-like rostrum. Hemiptera
includes cicadas, aphids, leafhoppers, shield bugs, and bed bugs. Many species are
significant agricultural pests that feed on plant sap or transmit plant pathogens, while
others are predatory and serve as biological control agents."
  :common-name "True Bugs"
  :scientific-name "Hemiptera"
  :rank :order)

;;; ===========================================================================
;;; Section 10: Bird Orders
;;; ===========================================================================

(defnode *order-passeriformes* order-taxon
  :name "Passeriformes"
  :description "The perching birds, comprising the largest order of birds with over 6,500
species—more than half of all living bird species. Passeriformes are characterized by an
anisodactyl toe arrangement with three toes forward and one back, adapted for perching on
branches. The suborder Oscines (songbirds) possesses a complex syrinx enabling elaborate
vocalizations and includes sparrows, finches, crows, and warblers."
  :common-name "Perching Birds"
  :scientific-name "Passeriformes"
  :rank :order)

(defnode *order-accipitriformes* order-taxon
  :name "Accipitriformes"
  :description "An order of diurnal birds of prey comprising approximately 260 species of
eagles, hawks, kites, harriers, Old World vultures, and the osprey. Accipitriformes are
characterized by powerful hooked beaks, strong talons, keen binocular vision, and broad
wings suited for soaring flight. They occupy apex predator and scavenger niches across
every continent except Antarctica."
  :common-name "Hawks and Eagles"
  :scientific-name "Accipitriformes"
  :rank :order)

(defnode *order-psittaciformes* order-taxon
  :name "Psittaciformes"
  :description "An order of approximately 400 species of parrots, macaws, cockatoos, and
lorikeets, distributed primarily in tropical and subtropical regions. Psittaciformes are
characterized by a strong curved bill, an upright stance, zygodactyl feet with two toes
forward and two back, and exceptional cognitive abilities. Many species are noted for
vocal mimicry and tool use."
  :common-name "Parrots"
  :scientific-name "Psittaciformes"
  :rank :order)

;;; ===========================================================================
;;; Section 11: Families
;;; ===========================================================================

(defnode *family-hominidae* family-taxon
  :name "Hominidae"
  :description "The great apes, a family of large-bodied primates comprising orangutans,
gorillas, chimpanzees, bonobos, and humans. Hominidae are characterized by large brain
size relative to body mass, absence of a tail, complex social structures, and high
cognitive abilities including tool use and cultural transmission. Humans are the only
extant species with fully bipedal locomotion."
  :common-name "Great Apes"
  :scientific-name "Hominidae"
  :rank :family)

(defnode *family-felidae* family-taxon
  :name "Felidae"
  :description "The cat family, comprising approximately 37 species of obligate carnivores
ranging from the 2-kilogram rusty-spotted cat to the 300-kilogram Siberian tiger. Felidae
are characterized by retractile claws, powerful jaw muscles, binocular vision, and a
shortened digestive tract adapted to a meat-only diet. They are solitary ambush predators
found on every continent except Antarctica and Australia (excluding introductions)."
  :common-name "Cats"
  :scientific-name "Felidae"
  :rank :family)

(defnode *family-canidae* family-taxon
  :name "Canidae"
  :description "The dog family, comprising approximately 36 species of wolves, foxes,
jackals, coyotes, and domestic dogs. Canidae are characterized by non-retractile claws,
elongated muzzles with a keen sense of smell, digitigrade locomotion, and often complex
social pack structures. They are distributed worldwide and exhibit diverse hunting
strategies from cooperative pack hunting to solitary pursuit."
  :common-name "Dogs and Wolves"
  :scientific-name "Canidae"
  :rank :family)

(defnode *family-bovidae* family-taxon
  :name "Bovidae"
  :description "The largest family of ruminant ungulates, comprising approximately 140
species of cattle, antelope, sheep, goats, and their relatives. Bovidae are characterized
by unbranched, permanent hollow horns present in at least the males, a four-chambered
stomach for cellulose digestion, and cloven hooves. They are ecologically dominant
herbivores across African savannas, Asian steppes, and montane habitats."
  :common-name "Bovids"
  :scientific-name "Bovidae"
  :rank :family)

(defnode *family-cervidae* family-taxon
  :name "Cervidae"
  :description "The deer family, comprising approximately 55 species distributed across
the Americas, Europe, and Asia. Cervidae are characterized by branched deciduous antlers
grown and shed annually, typically by males only (with the exception of caribou). They
occupy diverse habitats from arctic tundra to tropical forests and include species ranging
from the 10-kilogram pudu to the 800-kilogram moose."
  :common-name "Deer"
  :scientific-name "Cervidae"
  :rank :family)

(defnode *family-rosaceae* family-taxon
  :name "Rosaceae"
  :description "The rose family, a large and economically important plant family comprising
approximately 4,800 species across 90 genera. Rosaceae includes roses, apples, pears,
cherries, plums, peaches, strawberries, raspberries, and almonds. Members are
characterized by five-petaled flowers with numerous stamens and are distributed primarily
in temperate regions of the Northern Hemisphere."
  :common-name "Rose Family"
  :scientific-name "Rosaceae"
  :rank :family)

(defnode *family-fabaceae* family-taxon
  :name "Fabaceae"
  :description "The legume family, comprising approximately 19,500 species across 750
genera, making it the third-largest angiosperm family. Fabaceae members are characterized
by compound leaves, a distinctive papilionaceous flower in many species, and fruit in the
form of a pod (legume). Many species harbor nitrogen-fixing Rhizobium bacteria in root
nodules, making them critical for soil fertility and agriculture."
  :common-name "Legumes"
  :scientific-name "Fabaceae"
  :rank :family)

(defnode *family-poaceae* family-taxon
  :name "Poaceae"
  :description "The grass family, comprising approximately 12,000 species and forming the
fifth-largest plant family. Poaceae members are characterized by hollow stems (culms),
narrow alternate leaves with parallel venation, and reduced wind-pollinated flowers.
Grasses dominate savannas, prairies, and steppes, and include the world's most important
cereal crops: wheat, rice, maize, barley, oats, and sugarcane."
  :common-name "Grasses"
  :scientific-name "Poaceae"
  :rank :family)

(defnode *family-asteraceae* family-taxon
  :name "Asteraceae"
  :description "The daisy or composite family, the largest family of flowering plants with
approximately 32,000 species across 1,900 genera. Asteraceae are characterized by
composite flower heads (capitula) in which many small florets are densely packed to
resemble a single flower. The family includes sunflowers, daisies, chrysanthemums,
dandelions, lettuce, and artichokes, and is distributed worldwide."
  :common-name "Daisies and Sunflowers"
  :scientific-name "Asteraceae"
  :rank :family)

(defnode *family-orchidaceae* family-taxon
  :name "Orchidaceae"
  :description "The orchid family, comprising approximately 28,000 species across 760
genera, making it one of the two largest families of flowering plants. Orchidaceae are
characterized by bilaterally symmetrical flowers with a specialized lip (labellum),
fused stamens and pistil forming a column, and minute dust-like seeds lacking endosperm.
They exhibit remarkable pollination strategies including mimicry and deception."
  :common-name "Orchids"
  :scientific-name "Orchidaceae"
  :rank :family)

;;; ===========================================================================
;;; Section 12: Key Species (Model Organisms and Notable Species)
;;; ===========================================================================

(defnode *species-homo-sapiens* species-taxon
  :name "Homo sapiens"
  :description "Anatomically modern humans, the only extant species of the genus Homo.
Homo sapiens evolved in Africa approximately 300,000 years ago and subsequently dispersed
across every continent. Characterized by an exceptionally large and complex brain enabling
language, abstract thought, and cumulative culture, humans have transformed global
ecosystems and become the dominant ecological force on Earth."
  :common-name "Human"
  :scientific-name "Homo sapiens"
  :binomial "Homo sapiens"
  :rank :species)

(defnode *species-escherichia-coli* species-taxon
  :name "Escherichia coli"
  :description "A Gram-negative, rod-shaped bacterium commonly found in the lower
intestine of warm-blooded organisms. E. coli strain K-12 is the most widely studied
prokaryotic model organism in molecular biology and biotechnology, fundamental to our
understanding of gene regulation, DNA replication, and recombinant DNA technology. Most
strains are harmless commensals, though some cause serious foodborne illness."
  :common-name "E. coli"
  :scientific-name "Escherichia coli"
  :binomial "Escherichia coli"
  :rank :species)

(defnode *species-drosophila-melanogaster* species-taxon
  :name "Drosophila melanogaster"
  :description "The common fruit fly, a premier model organism in genetics since Thomas
Hunt Morgan's pioneering work in the early twentieth century. Its short generation time,
large chromosome number amenable to cytogenetic analysis, and extensive genetic toolkit
have made it indispensable for studying developmental biology, neurobiology, and gene
regulation. Approximately 60 percent of its genes have human orthologs."
  :common-name "Fruit Fly"
  :scientific-name "Drosophila melanogaster"
  :binomial "Drosophila melanogaster"
  :rank :species)

(defnode *species-mus-musculus* species-taxon
  :name "Mus musculus"
  :description "The house mouse, the most widely used mammalian model organism in
biomedical research. Mus musculus shares approximately 85 percent of its protein-coding
genes with humans, and thousands of inbred, knockout, and transgenic strains have been
developed for studying human diseases, immunology, and pharmacology. Its genome was fully
sequenced in 2002."
  :common-name "House Mouse"
  :scientific-name "Mus musculus"
  :binomial "Mus musculus"
  :rank :species)

(defnode *species-saccharomyces-cerevisiae* species-taxon
  :name "Saccharomyces cerevisiae"
  :description "Baker's or brewer's yeast, a single-celled fungus that is the most
extensively studied eukaryotic microorganism. S. cerevisiae was the first eukaryote to
have its genome fully sequenced in 1996 and serves as a model for cell cycle regulation,
signal transduction, and gene expression. It has been used in bread baking, brewing, and
winemaking for thousands of years."
  :common-name "Baker's Yeast"
  :scientific-name "Saccharomyces cerevisiae"
  :binomial "Saccharomyces cerevisiae"
  :rank :species)

(defnode *species-arabidopsis-thaliana* species-taxon
  :name "Arabidopsis thaliana"
  :description "The thale cress, a small flowering plant in the mustard family that serves
as the primary model organism in plant biology. Its small genome of approximately 135
megabases, short generation time of six weeks, and ease of genetic transformation have
made it indispensable for research in plant development, hormone signaling, pathogen
defense, and photobiology."
  :common-name "Thale Cress"
  :scientific-name "Arabidopsis thaliana"
  :binomial "Arabidopsis thaliana"
  :rank :species)

(defnode *species-caenorhabditis-elegans* species-taxon
  :name "Caenorhabditis elegans"
  :description "A free-living, transparent nematode approximately 1 millimeter in length
that is a foundational model organism for developmental biology, neuroscience, and aging
research. C. elegans has a fixed cell lineage of exactly 959 somatic cells in the adult
hermaphrodite, a fully mapped 302-neuron nervous system connectome, and was the first
multicellular organism to have its genome completely sequenced in 1998."
  :common-name "Roundworm"
  :scientific-name "Caenorhabditis elegans"
  :binomial "Caenorhabditis elegans"
  :rank :species)

(defnode *species-danio-rerio* species-taxon
  :name "Danio rerio"
  :description "The zebrafish, a small tropical freshwater fish native to South Asia that
has become a major vertebrate model organism. Its transparent embryos, rapid external
development, genetic tractability, and high fecundity make it ideal for studying vertebrate
development, organogenesis, and disease. Approximately 70 percent of human genes have at
least one zebrafish ortholog."
  :common-name "Zebrafish"
  :scientific-name "Danio rerio"
  :binomial "Danio rerio"
  :rank :species)

(defnode *species-pan-troglodytes* species-taxon
  :name "Pan troglodytes"
  :description "The common chimpanzee, the closest living relative of Homo sapiens with
approximately 98.7 percent DNA sequence identity. Pan troglodytes inhabits tropical
forests and savannas across equatorial Africa and exhibits complex social structures,
tool use, cooperative hunting, and cultural traditions transmitted across generations.
They are classified as Endangered by the IUCN due to habitat loss and poaching."
  :common-name "Chimpanzee"
  :scientific-name "Pan troglodytes"
  :binomial "Pan troglodytes"
  :rank :species)
