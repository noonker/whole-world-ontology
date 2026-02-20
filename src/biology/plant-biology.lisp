;;;; plant-biology.lisp — Plant tissues, organs, hormones, tropisms, reproduction

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; 1. Plant Tissues
;;; ===========================================================================

(defnode *meristematic-tissue* plant-tissue
  :name "Meristematic Tissue"
  :description "Undifferentiated plant tissue composed of actively dividing cells found at
root tips, shoot apices, and lateral cambia. Meristematic cells are small, thin-walled,
and densely cytoplasmic, serving as the source of all new cells for plant growth
and enabling both primary elongation and secondary thickening.")

(defnode *dermal-tissue* plant-tissue
  :name "Dermal Tissue"
  :description "The outer protective covering of the plant body, comprising the epidermis
in primary growth and the periderm in secondary growth. Dermal tissue secretes a waxy
cuticle to reduce water loss, bears trichomes and stomata, and acts as the first line
of defense against pathogens, herbivores, and ultraviolet radiation.")

(defnode *ground-tissue* plant-tissue
  :name "Ground Tissue"
  :description "The bulk tissue system of the plant body occupying the space between
dermal and vascular tissues. Ground tissue is composed of parenchyma, collenchyma,
and sclerenchyma cells that collectively perform photosynthesis, storage of
carbohydrates and water, and structural support.")

(defnode *vascular-tissue* plant-tissue
  :name "Vascular Tissue"
  :description "The conducting tissue system of plants consisting of xylem and phloem,
responsible for long-distance transport of water, minerals, and photosynthetic
products. Vascular tissue forms a continuous network throughout the plant body and
also provides mechanical support, particularly in woody species.")

(defnode *xylem-tissue* plant-tissue
  :name "Xylem"
  :description "The principal water-conducting vascular tissue of plants, composed of
tracheids, vessel elements, fibers, and parenchyma. Xylem transports water and
dissolved minerals from roots to aerial organs via transpiration-driven tension,
and its lignified secondary walls provide critical structural support.")

(defnode *phloem-tissue* plant-tissue
  :name "Phloem"
  :description "The sugar-conducting vascular tissue of plants, composed of sieve
elements, companion cells, phloem fibers, and parenchyma. Phloem translocates
sucrose and other organic solutes from photosynthetic source tissues to
metabolically active sinks according to the pressure-flow hypothesis.")

(defnode *parenchyma* plant-tissue
  :name "Parenchyma"
  :description "The most abundant and versatile plant tissue, consisting of thin-walled,
loosely packed cells that retain the capacity for cell division. Parenchyma cells
carry out photosynthesis in leaves as mesophyll, store starch in roots and tubers,
and participate in wound healing and regeneration.")

(defnode *collenchyma* plant-tissue
  :name "Collenchyma"
  :description "A structural plant tissue composed of elongated living cells with
unevenly thickened primary walls rich in pectin and cellulose. Collenchyma provides
flexible mechanical support to growing organs such as young stems and petioles,
allowing them to bend without breaking.")

;;; ===========================================================================
;;; 2. Plant Organs
;;; ===========================================================================

(defnode *root-organ* plant-organ
  :name "Root"
  :description "The descending organ of a vascular plant that anchors the plant in the
substrate and absorbs water and dissolved minerals from the soil. Roots may also
function in carbohydrate storage, vegetative propagation, and symbiotic associations
with mycorrhizal fungi and nitrogen-fixing bacteria.")

(defnode *stem-organ* plant-organ
  :name "Stem"
  :description "The ascending structural axis of a vascular plant that supports leaves,
flowers, and fruits while housing the vascular conduits connecting roots to shoots.
Stems exhibit node-internode organization, may be modified for storage, climbing,
or photosynthesis, and undergo secondary growth in woody species.")

(defnode *leaf-organ* plant-organ
  :name "Leaf"
  :description "The principal photosynthetic organ of vascular plants, typically consisting
of a flattened blade and a petiole. Leaves contain mesophyll tissue rich in
chloroplasts, a network of veins for transport, and stomata for gas exchange,
collectively optimizing the capture of light energy for carbon fixation.")

(defnode *flower-organ* plant-organ
  :name "Flower"
  :description "The reproductive structure of angiosperms, composed of whorls of
modified leaves including sepals, petals, stamens, and carpels. Flowers facilitate
sexual reproduction through pollination and fertilization, and their diverse
morphologies reflect coevolution with specific animal pollinators or wind dispersal.")

(defnode *fruit-organ* plant-organ
  :name "Fruit"
  :description "The mature ovary of an angiosperm that encloses and protects developing
seeds following fertilization. Fruits exhibit enormous morphological diversity and
facilitate seed dispersal by wind, water, or animals through adaptations such as
fleshy pericarps, hooks, wings, and explosive dehiscence mechanisms.")

(defnode *seed-organ* plant-organ
  :name "Seed"
  :description "The mature fertilized ovule of a seed plant, containing an embryo,
stored nutrients in the endosperm or cotyledons, and a protective seed coat.
Seeds enable plants to disperse offspring across space and time, surviving
unfavorable conditions through dormancy until germination is triggered.")

(defnode *bark-organ* plant-organ
  :name "Bark"
  :description "The collective outer tissues of a woody stem or root external to the
vascular cambium, comprising the periderm and secondary phloem. Bark protects
underlying tissues from desiccation, mechanical damage, pathogens, and temperature
extremes, and its structure varies widely among tree species.")

;;; ===========================================================================
;;; 3. Plant Cell Structures
;;; ===========================================================================

(defnode *cell-wall-plant* plant-cell-structure
  :name "Plant Cell Wall"
  :description "A rigid extracellular matrix surrounding the plasma membrane of plant
cells, composed primarily of cellulose microfibrils embedded in a matrix of
hemicelluloses, pectins, and structural proteins. The cell wall provides mechanical
support, determines cell shape, and resists turgor pressure to maintain tissue rigidity.")

(defnode *chloroplast-structure* plant-cell-structure
  :name "Chloroplast"
  :description "A double-membrane-bound organelle of plant and algal cells that carries
out photosynthesis, converting light energy into chemical energy stored in sugars.
Chloroplasts contain thylakoid membranes organized into grana where the light
reactions occur, and a stroma where the Calvin cycle fixes carbon dioxide.")

(defnode *central-vacuole* plant-cell-structure
  :name "Central Vacuole"
  :description "A large, fluid-filled organelle occupying up to ninety percent of a
mature plant cell's volume, bounded by the tonoplast membrane. The central vacuole
maintains turgor pressure for cell rigidity, stores ions, metabolites, and pigments,
sequesters toxic compounds, and plays a role in cell expansion during growth.")

(defnode *plasmodesmata-structure* plant-cell-structure
  :name "Plasmodesmata"
  :description "Microscopic membrane-lined channels that traverse the cell walls of
adjacent plant cells, creating cytoplasmic continuity known as the symplast.
Plasmodesmata enable the intercellular transport of water, small solutes, signaling
molecules, and transcription factors, and are dynamically regulated in development.")

(defnode *tonoplast* plant-cell-structure
  :name "Tonoplast"
  :description "The single-membrane boundary of the plant central vacuole, containing
numerous transport proteins including proton pumps, ion channels, and aquaporins.
The tonoplast maintains the electrochemical gradient that drives solute accumulation
in the vacuole and is essential for turgor regulation and cellular homeostasis.")

(defnode *amyloplast* plant-cell-structure
  :name "Amyloplast"
  :description "A non-pigmented plastid specialized for the synthesis and long-term
storage of starch granules in plant tissues such as roots, tubers, and endosperm.
Amyloplasts also function as statoliths in root cap cells, sedimenting under
gravity to trigger the signal transduction cascade underlying gravitropism.")

;;; ===========================================================================
;;; 4. Plant Hormones
;;; ===========================================================================

(defnode *auxin* plant-hormone
  :name "Auxin"
  :description "A class of phytohormones, principally indole-3-acetic acid, that
regulate cell elongation, apical dominance, root initiation, and tropic responses.
Auxin is synthesized primarily in young leaves and shoot apices and is distributed
through polar transport, creating concentration gradients that direct patterning.")

(defnode *gibberellin* plant-hormone
  :name "Gibberellin"
  :description "A large family of tetracyclic diterpenoid phytohormones that promote
stem elongation, seed germination, flowering, and fruit development. Gibberellins
act by destabilizing DELLA repressor proteins, thereby derepressing growth-related
gene expression, and are commercially used to produce seedless grapes.")

(defnode *cytokinin-hormone* plant-hormone
  :name "Cytokinin"
  :description "A class of adenine-derived phytohormones that promote cell division,
shoot branching, chloroplast maturation, and delay of leaf senescence. Cytokinins
are synthesized predominantly in root tips and transported acropetally in the xylem,
acting antagonistically to auxin in regulating shoot-to-root growth ratios.")

(defnode *abscisic-acid* plant-hormone
  :name "Abscisic Acid"
  :description "A sesquiterpenoid phytohormone that mediates plant responses to drought,
salinity, and other abiotic stresses by inducing stomatal closure and promoting
seed dormancy. Despite its name, abscisic acid plays only a minor role in abscission
and is now recognized primarily as a stress-signaling molecule.")

(defnode *ethylene-hormone* plant-hormone
  :name "Ethylene"
  :description "A gaseous two-carbon phytohormone that promotes fruit ripening, flower
senescence, leaf abscission, and the triple response in seedlings. Ethylene is
synthesized from S-adenosylmethionine via the intermediate ACC and diffuses freely
through cell membranes, enabling rapid intercellular and interorgan signaling.")

(defnode *brassinosteroid* plant-hormone
  :name "Brassinosteroid"
  :description "A class of polyhydroxylated steroidal phytohormones, with brassinolide
as the most active form, that promote cell expansion, vascular differentiation,
and stress tolerance. Brassinosteroids signal through the receptor kinase BRI1 and
work synergistically with auxin to regulate a wide range of developmental processes.")

;;; ===========================================================================
;;; 5. Tropisms
;;; ===========================================================================

(defnode *phototropism* tropism
  :name "Phototropism"
  :description "The directional growth response of a plant organ toward or away from a
light source, mediated by the lateral redistribution of auxin. Phototropins serve as
the blue-light photoreceptors that initiate the signaling cascade, causing differential
cell elongation on the shaded versus illuminated sides of the stem.")

(defnode *gravitropism* tropism
  :name "Gravitropism"
  :description "The directional growth response of plant organs to gravity, with roots
growing downward as positive gravitropism and shoots growing upward as negative
gravitropism. The starch-statolith hypothesis posits that sedimentation of amyloplasts
in columella cells triggers asymmetric auxin distribution and differential growth.")

(defnode *thigmotropism* tropism
  :name "Thigmotropism"
  :description "The directional growth response of a plant to sustained mechanical contact
with a solid object, exemplified by the coiling of tendrils around supports. Touch
stimulation activates mechanosensitive ion channels and calcium signaling, leading to
differential cell elongation or contraction on opposite sides of the organ.")

(defnode *hydrotropism* tropism
  :name "Hydrotropism"
  :description "The directional growth response of plant roots toward regions of higher
moisture content in the soil, enabling efficient water acquisition. Hydrotropism
involves the perception of water potential gradients by the root cap and subsequent
modulation of auxin distribution that overrides the gravitropic response.")

(defnode *chemotropism* tropism
  :name "Chemotropism"
  :description "The directional growth response of a plant organ toward or away from a
chemical stimulus, most notably exhibited by pollen tubes growing toward ovules in
response to chemical attractants. Chemotropic guidance ensures precise delivery of
sperm cells and involves calcium gradients, reactive oxygen species, and LURE peptides.")

;;; ===========================================================================
;;; 6. Plant Reproduction
;;; ===========================================================================

(defnode *pollination-concept* plant-reproduction-concept
  :name "Pollination"
  :description "The transfer of pollen grains from the anther to the stigma of a flower,
a prerequisite for fertilization in seed plants. Pollination may be mediated by wind,
water, insects, birds, or bats, and plants have evolved diverse floral adaptations
including color, scent, and nectar rewards to attract specific pollinators.")

(defnode *double-fertilization* plant-reproduction-concept
  :name "Double Fertilization"
  :description "A reproductive process unique to angiosperms in which one sperm cell
fuses with the egg cell to form the diploid zygote while a second sperm cell fuses
with the two polar nuclei to produce the triploid endosperm. Double fertilization
ensures that nutritive endosperm tissue develops only when an embryo is present.")

(defnode *seed-dispersal* plant-reproduction-concept
  :name "Seed Dispersal"
  :description "The movement of seeds away from the parent plant, reducing competition
and enabling colonization of new habitats. Dispersal mechanisms include wind transport
of winged or plumed seeds, animal ingestion of fleshy fruits, adhesion via hooks or
barbs, ballistic ejection, and flotation on water currents.")

(defnode *alternation-of-generations* plant-reproduction-concept
  :name "Alternation of Generations"
  :description "The life cycle pattern in which plants alternate between a multicellular
diploid sporophyte generation that produces spores by meiosis and a multicellular
haploid gametophyte generation that produces gametes by mitosis. The relative
dominance of each generation varies across major plant lineages.")

(defnode *sporophyte* plant-reproduction-concept
  :name "Sporophyte"
  :description "The diploid multicellular phase of the plant life cycle that arises from
the fusion of gametes and produces haploid spores through meiosis in sporangia.
In vascular plants the sporophyte is the dominant, conspicuous generation, comprising
the familiar plant body of roots, stems, leaves, and reproductive structures.")

(defnode *gametophyte* plant-reproduction-concept
  :name "Gametophyte"
  :description "The haploid multicellular phase of the plant life cycle that produces
gametes through mitosis. In bryophytes the gametophyte is the dominant free-living
generation, whereas in seed plants it is highly reduced to the pollen grain carrying
male gametes and the embryo sac harboring the egg cell within the ovule.")

(defnode *vegetative-reproduction* plant-reproduction-concept
  :name "Vegetative Reproduction"
  :description "Asexual reproduction in plants through the growth and fragmentation of
vegetative structures such as stolons, rhizomes, tubers, bulbs, and adventitious
buds. Vegetative reproduction produces genetically identical offspring, allows rapid
colonization of favorable environments, and bypasses the need for pollination.")

(defnode *flower-structure* plant-reproduction-concept
  :name "Flower Structure"
  :description "The organized arrangement of floral organs in concentric whorls: the
protective calyx of sepals, the attractive corolla of petals, the male androecium
of stamens producing pollen, and the female gynoecium of carpels enclosing ovules.
Floral organ identity is governed by the combinatorial ABC model of gene expression.")

;;; ===========================================================================
;;; 7. Photosynthesis Variants
;;; ===========================================================================

(defnode *c3-photosynthesis* photosynthesis-variant
  :name "C3 Photosynthesis"
  :description "The most common carbon fixation pathway, in which ribulose-1,5-bisphosphate
carboxylase/oxygenase directly fixes atmospheric CO2 into a three-carbon compound,
3-phosphoglycerate, in the Calvin cycle. C3 plants, including rice, wheat, and most
trees, are susceptible to photorespiration under hot and dry conditions.")

(defnode *c4-photosynthesis* photosynthesis-variant
  :name "C4 Photosynthesis"
  :description "A carbon-concentrating mechanism in which CO2 is initially fixed into the
four-carbon compound oxaloacetate by PEP carboxylase in mesophyll cells, then shuttled
to bundle-sheath cells where it is released and refixed by RuBisCO. C4 photosynthesis,
found in maize and sugarcane, greatly reduces photorespiration in warm climates.")

(defnode *cam-photosynthesis* photosynthesis-variant
  :name "CAM Photosynthesis"
  :description "Crassulacean acid metabolism, a carbon fixation strategy in which stomata
open at night to fix CO2 into malic acid stored in the vacuole, and close during the
day while malic acid is decarboxylated to supply CO2 to the Calvin cycle. CAM
conserves water and is prevalent in succulent plants of arid environments.")

(defnode *light-reactions* photosynthesis-variant
  :name "Light Reactions"
  :description "The energy-capturing phase of photosynthesis occurring in the thylakoid
membranes, in which photosystems I and II absorb light energy to drive the linear
electron transport chain, producing NADPH and generating a proton gradient that powers
ATP synthase. Oxygen is released as a byproduct of water photolysis at photosystem II.")

;;; ===========================================================================
;;; 8. Plant Processes and Concepts
;;; ===========================================================================

(defnode *transpiration* plant-reproduction-concept
  :name "Transpiration"
  :description "The evaporative loss of water vapor from aerial plant surfaces, predominantly
through open stomata in leaves. Transpiration drives the cohesion-tension mechanism
that pulls water upward through the xylem, facilitates mineral transport from the
soil, and provides evaporative cooling to leaf surfaces.")

(defnode *translocation-plant* plant-reproduction-concept
  :name "Translocation"
  :description "The long-distance transport of organic solutes, principally sucrose,
through the phloem from photosynthetic source organs to metabolically active sinks
such as roots, fruits, and developing seeds. Translocation is driven by osmotically
generated pressure gradients as described by the Munch pressure-flow hypothesis.")

(defnode *germination* plant-reproduction-concept
  :name "Germination"
  :description "The physiological process by which a dormant seed resumes active growth,
beginning with water imbibition, activation of hydrolytic enzymes, and mobilization
of stored reserves, culminating in radicle emergence through the seed coat.
Germination requires favorable temperature, moisture, and sometimes light or cold.")

(defnode *dormancy-concept* plant-reproduction-concept
  :name "Dormancy"
  :description "A state of suspended growth and reduced metabolic activity in seeds, buds,
or whole plants that enables survival during unfavorable environmental conditions.
Dormancy may be enforced by the external environment or by internal hormonal and
genetic mechanisms, with abscisic acid playing a central regulatory role.")

(defnode *photoperiodism* plant-reproduction-concept
  :name "Photoperiodism"
  :description "The physiological response of plants to the relative lengths of day and
night, most notably controlling the timing of flowering. Short-day plants flower
when nights exceed a critical length, long-day plants when nights are shorter, and
the phytochrome system serves as the molecular clock sensing these light-dark cycles.")

(defnode *vernalization* plant-reproduction-concept
  :name "Vernalization"
  :description "The acquisition of competence to flower through prolonged exposure to cold
temperatures, ensuring that winter annuals and biennials bloom in spring rather than
autumn. Vernalization involves epigenetic silencing of the floral repressor FLC through
histone modification, a process that is reset in the next sexual generation.")

(defnode *abscission* plant-reproduction-concept
  :name "Abscission"
  :description "The programmed shedding of plant organs such as leaves, flowers, and
fruits through the formation of a specialized abscission zone at the base of the
organ. Cell wall-degrading enzymes weaken the separation layer, and a protective
layer of suberin seals the wound, with ethylene promoting and auxin inhibiting the process.")

(defnode *senescence-plant* plant-reproduction-concept
  :name "Plant Senescence"
  :description "The final developmental stage of plant organs or the whole plant, involving
the orderly dismantling of cellular components and the remobilization of nutrients
to surviving tissues or developing seeds. Senescence is an active, genetically
controlled process regulated by hormones including ethylene and cytokinins.")

;;; ===========================================================================
;;; 9. Additional Plant Concepts
;;; ===========================================================================

(defnode *stomata-concept* plant-cell-structure
  :name "Stomata"
  :description "Microscopic pores on the leaf epidermis, each bounded by a pair of
specialized guard cells, that regulate gas exchange between the plant interior and
the atmosphere. Stomata open to admit CO2 for photosynthesis and close to conserve
water, balancing carbon gain against transpirational water loss.")

(defnode *guard-cell* plant-cell-structure
  :name "Guard Cell"
  :description "A specialized kidney-shaped or dumbbell-shaped epidermal cell that flanks
each stomatal pore, controlling its aperture through reversible changes in turgor
pressure. Guard cells integrate signals from light, CO2 concentration, humidity,
and abscisic acid to regulate stomatal opening and closing.")

(defnode *root-hair* plant-cell-structure
  :name "Root Hair"
  :description "A tubular outgrowth of a root epidermal cell that dramatically increases
the absorptive surface area of the root system for uptake of water and mineral
nutrients from the soil. Root hairs are ephemeral, continually produced near the
root tip as older ones die back further from the zone of elongation.")

(defnode *mycorrhiza* plant-reproduction-concept
  :name "Mycorrhiza"
  :description "A mutualistic symbiotic association between plant roots and soil fungi in
which the fungal partner enhances the uptake of phosphorus and other nutrients through
its extensive hyphal network in exchange for photosynthetic carbon. Mycorrhizal
associations are found in over ninety percent of terrestrial plant species.")

(defnode *nitrogen-fixation-plant* plant-reproduction-concept
  :name "Nitrogen Fixation in Plants"
  :description "The biological conversion of atmospheric dinitrogen into ammonia carried
out by symbiotic bacteria, most notably rhizobia housed in specialized root nodules
of legumes. The nitrogenase enzyme complex catalyzes this energetically costly
reaction, providing the plant with a critical source of bioavailable nitrogen.")

(defnode *companion-cell* plant-cell-structure
  :name "Companion Cell"
  :description "A specialized parenchyma cell in the phloem that is intimately connected
to an adjacent sieve-tube element through numerous plasmodesmata. Companion cells
are metabolically active and supply the enucleate sieve element with proteins, ATP,
and signaling molecules essential for phloem loading, unloading, and maintenance.")
