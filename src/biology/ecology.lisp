;;;; ecology.lisp — Biomes, ecosystems, ecological relationships, trophic levels, conservation

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; 1. Terrestrial Biomes
;;; ===========================================================================

(defnode *tropical-rainforest* biome
  :name "Tropical Rainforest"
  :description "Dense, species-rich forest biome found near the equator, characterized by
high annual rainfall exceeding 2000 mm, warm temperatures year-round, and extraordinary
biodiversity. Tropical rainforests contain more than half of the world's terrestrial
species and play a critical role in global carbon and water cycles."
  :climate :tropical)

(defnode *temperate-forest* biome
  :name "Temperate Forest"
  :description "Forest biome occurring at mid-latitudes with well-defined seasons, moderate
precipitation, and a mix of deciduous and evergreen tree species. Temperate forests
experience distinct growing seasons and undergo dramatic seasonal changes, with
deciduous varieties shedding leaves in autumn to conserve water during cold winters."
  :climate :temperate)

(defnode *boreal-forest* biome
  :name "Boreal Forest"
  :description "Vast subarctic forest biome dominated by coniferous trees such as spruce,
fir, and pine, forming a circumpolar band across northern North America and Eurasia.
Boreal forests experience long, harsh winters and short growing seasons, and represent
one of the largest terrestrial biomes, storing enormous quantities of carbon in soils."
  :climate :subarctic)

(defnode *tropical-savanna* biome
  :name "Tropical Savanna"
  :description "Grassland biome with scattered trees found in tropical and subtropical
regions, characterized by distinct wet and dry seasons. Savannas support large
populations of grazing herbivores and their predators, and are maintained by periodic
fires that prevent encroachment by dense forest vegetation."
  :climate :tropical)

(defnode *temperate-grassland* biome
  :name "Temperate Grassland"
  :description "Biome dominated by grasses and herbaceous plants with few trees, found in
continental interiors at mid-latitudes. Temperate grasslands include prairies, steppes,
and pampas, and are characterized by hot summers, cold winters, and moderate
precipitation insufficient to support dense forest growth."
  :climate :temperate)

(defnode *desert-biome* biome
  :name "Desert"
  :description "Arid biome receiving less than 250 mm of annual precipitation, found across
all continents. Desert organisms exhibit remarkable adaptations for water conservation,
thermoregulation, and drought tolerance. Despite harsh conditions, deserts harbor
specialized communities of plants, animals, and microorganisms."
  :climate :arid)

(defnode *tundra-biome* biome
  :name "Tundra"
  :description "Treeless polar biome characterized by permafrost, extremely low temperatures,
short growing seasons, and low biodiversity. Tundra vegetation consists primarily of
mosses, lichens, sedges, and dwarf shrubs. This biome is highly sensitive to climate
change, with thawing permafrost releasing stored greenhouse gases."
  :climate :polar)

(defnode *chaparral-biome* biome
  :name "Chaparral"
  :description "Shrubland biome found in Mediterranean climate regions, characterized by hot,
dry summers and mild, wet winters. Chaparral vegetation consists of dense, drought-adapted
evergreen shrubs with sclerophyllous leaves. Fire is a natural and essential ecological
process in this biome, shaping community structure and species composition."
  :climate :mediterranean)

(defnode *taiga-biome* biome
  :name "Taiga"
  :description "The world's largest terrestrial biome, spanning subarctic regions with cold
climates and dominated by dense stands of coniferous trees. The taiga experiences extreme
seasonal temperature variation, with winter temperatures dropping below minus forty degrees.
Its acidic, nutrient-poor soils support a relatively low diversity of plant species."
  :climate :subarctic)

(defnode *montane-biome* biome
  :name "Montane Biome"
  :description "High-altitude biome exhibiting distinct elevational zonation of vegetation,
from montane forests at lower elevations to alpine meadows and barren rock near summits.
Montane ecosystems experience rapid changes in temperature, precipitation, and atmospheric
pressure over short vertical distances, creating diverse microhabitats."
  :climate :alpine)

;;; ===========================================================================
;;; 2. Aquatic Biomes
;;; ===========================================================================

(defnode *freshwater-biome* biome
  :name "Freshwater Biome"
  :description "Aquatic biome encompassing rivers, streams, lakes, and ponds with low salt
concentration, typically below 0.5 parts per thousand. Freshwater ecosystems cover less
than one percent of Earth's surface yet support a disproportionately high fraction of
global biodiversity, providing critical habitat and ecosystem services."
  :climate :freshwater)

(defnode *marine-biome* biome
  :name "Marine Biome"
  :description "The largest biome on Earth, covering approximately seventy-one percent of the
planet's surface and containing saltwater with an average salinity of thirty-five parts per
thousand. Marine ecosystems range from shallow coastal waters to the abyssal deep and
support an immense diversity of life, from microscopic phytoplankton to the largest whales."
  :climate :marine)

(defnode *coral-reef-biome* biome
  :name "Coral Reef"
  :description "Highly productive tropical marine biome built by colonies of coral polyps that
secrete calcium carbonate skeletons, forming complex three-dimensional structures.
Coral reefs are among the most biodiverse ecosystems on Earth, often called the
rainforests of the sea, yet they are extremely vulnerable to ocean warming and acidification."
  :climate :tropical)

(defnode *estuary-biome* biome
  :name "Estuary"
  :description "Transitional aquatic biome where freshwater rivers meet and mix with saltwater
from the ocean, creating a gradient of salinity conditions. Estuaries are among the most
productive ecosystems on Earth, serving as critical nursery habitats for many commercially
important fish and shellfish species."
  :climate :marine)

(defnode *deep-sea-biome* biome
  :name "Deep Sea"
  :description "Marine biome existing below the photic zone at depths exceeding 200 meters,
characterized by perpetual darkness, extreme pressure, and near-freezing temperatures.
Deep-sea ecosystems include hydrothermal vents and cold seeps that support chemosynthetic
communities independent of solar energy, fundamentally altering our understanding of life."
  :climate :marine)

(defnode *wetland-biome* biome
  :name "Wetland"
  :description "Biome characterized by soil saturation with water either permanently or
seasonally, including marshes, swamps, bogs, and fens. Wetlands provide disproportionately
valuable ecosystem services including water filtration, flood control, carbon sequestration,
and habitat for migratory birds and amphibians."
  :climate :freshwater)

;;; ===========================================================================
;;; 3. Trophic Levels
;;; ===========================================================================

(defnode *producer-level* trophic-level
  :name "Producer"
  :description "The first trophic level occupied by autotrophic organisms, primarily
photosynthetic plants, algae, and cyanobacteria, that convert inorganic compounds into
organic matter using solar energy. Producers form the foundation of virtually all food
webs and fix the energy that flows through the entire ecosystem."
  :position 1)

(defnode *primary-consumer* trophic-level
  :name "Primary Consumer"
  :description "The second trophic level consisting of herbivorous organisms that feed
directly on producers. Primary consumers include grazing mammals, leaf-eating insects,
and zooplankton that consume phytoplankton. They transfer roughly ten percent of the
energy stored in producers to higher trophic levels."
  :position 2)

(defnode *secondary-consumer* trophic-level
  :name "Secondary Consumer"
  :description "The third trophic level occupied by carnivorous or omnivorous organisms that
feed on primary consumers. Secondary consumers include insectivorous birds, small predatory
fish, and many amphibians. They play a key role in regulating herbivore populations and
shaping community structure through top-down control."
  :position 3)

(defnode *tertiary-consumer* trophic-level
  :name "Tertiary Consumer"
  :description "The fourth trophic level comprising apex or near-apex predators that feed on
secondary consumers. Tertiary consumers include large raptors, sharks, and big cats, and
typically exist in relatively small populations due to the progressive loss of energy
at each trophic transfer, roughly following the ten percent rule."
  :position 4)

(defnode *decomposer-level* trophic-level
  :name "Decomposer"
  :description "Organisms occupying a foundational trophic position that break down dead
organic matter and waste products, returning nutrients to the soil and atmosphere. Key
decomposers include fungi, bacteria, and detritivores such as earthworms. Without
decomposers, nutrient cycling would cease and ecosystems would collapse."
  :position 0)

;;; ===========================================================================
;;; 4. Ecological Relationships
;;; ===========================================================================

(defnode *mutualism* ecological-relationship
  :name "Mutualism"
  :description "An interspecific interaction in which both participating species derive a net
benefit from the association. Examples include pollination mutualisms between flowering
plants and their pollinators, mycorrhizal associations between fungi and plant roots,
and the symbiosis between nitrogen-fixing bacteria and leguminous plants.")

(defnode *commensalism* ecological-relationship
  :name "Commensalism"
  :description "An ecological relationship in which one organism benefits while the other is
neither significantly helped nor harmed. Examples include epiphytic plants growing on tree
branches for access to light, barnacles attaching to whale skin for transport, and small
fish sheltering among the tentacles of jellyfish.")

(defnode *parasitism-relationship* ecological-relationship
  :name "Parasitism"
  :description "An interspecific interaction in which one organism, the parasite, benefits at
the expense of another organism, the host, by deriving nutrition or other resources from it.
Parasites include ectoparasites like ticks and endoparasites like tapeworms, and they
profoundly influence host population dynamics, behavior, and evolution.")

(defnode *predation* ecological-relationship
  :name "Predation"
  :description "An ecological interaction in which one organism, the predator, captures and
consumes another organism, the prey. Predation is a major selective force driving the
evolution of antipredator adaptations such as camouflage, warning coloration, and defensive
behaviors, and it plays a crucial role in regulating prey populations.")

(defnode *competition-relationship* ecological-relationship
  :name "Competition"
  :description "An interaction between organisms that vie for the same limited resources, such
as food, space, light, or mates. Competition can occur between individuals of the same
species (intraspecific) or between different species (interspecific), and it is a key
driver of natural selection, niche differentiation, and community structure.")

(defnode *herbivory* ecological-relationship
  :name "Herbivory"
  :description "An ecological interaction in which an organism feeds on plant tissues, including
leaves, stems, roots, seeds, or fruits. Herbivory exerts strong selective pressure on plants,
driving the evolution of chemical defenses such as tannins and alkaloids, structural defenses
like thorns and trichomes, and indirect defenses that attract predators of herbivores.")

(defnode *amensalism* ecological-relationship
  :name "Amensalism"
  :description "An interspecific interaction in which one organism is negatively affected while
the other experiences no significant effect. Classic examples include large trees shading out
understory plants and the production of allelopathic chemicals by certain species. Amensalism
is sometimes considered an incidental byproduct of normal organismal activities.")

(defnode *mimicry-concept* ecological-relationship
  :name "Mimicry"
  :description "An ecological and evolutionary phenomenon in which one species evolves to
resemble another species or an object in its environment to gain a selective advantage.
Batesian mimicry involves a palatable species mimicking a toxic model, while Mullerian
mimicry involves multiple toxic species converging on a shared warning signal.")

(defnode *symbiosis-concept* ecological-relationship
  :name "Symbiosis"
  :description "A broad term describing any close, long-term biological interaction between two
different species living in intimate association. Symbiotic relationships include mutualism,
commensalism, and parasitism. The term emphasizes the physical closeness and duration of the
interaction rather than the nature of the benefit or harm involved.")

(defnode *allelopathy* ecological-relationship
  :name "Allelopathy"
  :description "A biological phenomenon in which an organism produces biochemical compounds
that inhibit the growth, survival, or reproduction of neighboring organisms. Allelopathic
chemicals are commonly produced by plants and released through root exudation, leaf litter
decomposition, or volatilization, and they influence species composition in plant communities.")

;;; ===========================================================================
;;; 5. Ecosystem Concepts
;;; ===========================================================================

(defnode *food-web* ecosystem-concept
  :name "Food Web"
  :description "A complex network of interconnected food chains representing the feeding
relationships among all organisms in an ecosystem. Unlike simple food chains, food webs
capture the reality that most organisms consume and are consumed by multiple species,
creating a resilient trophic structure with redundant energy pathways.")

(defnode *food-chain-concept* ecosystem-concept
  :name "Food Chain"
  :description "A linear sequence of organisms through which nutrients and energy pass as one
organism eats another, from producers through successive levels of consumers. Each link in
the food chain represents a trophic transfer with an approximate ninety percent loss of
usable energy, limiting the number of viable trophic levels.")

(defnode *ecological-niche* ecosystem-concept
  :name "Ecological Niche"
  :description "The multidimensional set of environmental conditions, resources, and
interactions that define the role and position of a species within its ecosystem. The
fundamental niche encompasses all conditions under which a species can survive, while
the realized niche reflects actual conditions constrained by competition and other biotic
interactions.")

(defnode *ecological-succession* ecosystem-concept
  :name "Ecological Succession"
  :description "The process of directional change in community composition and ecosystem
structure over time following a disturbance or the colonization of new habitat. Succession
involves predictable shifts in species dominance, increasing structural complexity, and
changes in nutrient cycling as the community progresses toward a mature state.")

(defnode *primary-succession* ecosystem-concept
  :name "Primary Succession"
  :description "Ecological succession that occurs on newly exposed substrates where no soil
or biological community previously existed, such as bare rock, lava flows, or glacial till.
Pioneer species like lichens and mosses colonize first, gradually building soil through
weathering and organic matter accumulation over decades to centuries.")

(defnode *secondary-succession* ecosystem-concept
  :name "Secondary Succession"
  :description "Ecological succession that occurs in areas where an existing community has been
disturbed or removed but soil and seed banks remain intact. Secondary succession proceeds
more rapidly than primary succession because the substrate retains nutrients, seeds, and
root systems that facilitate regrowth and recolonization.")

(defnode *climax-community* ecosystem-concept
  :name "Climax Community"
  :description "The relatively stable, self-perpetuating community that represents the
theoretical endpoint of ecological succession in a given environment. The concept of a
single climax state has largely been replaced by the recognition of multiple stable states
and the understanding that disturbance regimes maintain dynamic equilibria in most ecosystems.")

(defnode *keystone-species* ecosystem-concept
  :name "Keystone Species"
  :description "A species that has a disproportionately large effect on its ecosystem relative
to its abundance, such that its removal would fundamentally alter community structure and
function. Classic examples include sea otters maintaining kelp forest ecosystems by
controlling sea urchin populations and wolves regulating ungulate herbivory in Yellowstone.")

(defnode *ecosystem-engineer* ecosystem-concept
  :name "Ecosystem Engineer"
  :description "An organism that creates, significantly modifies, or destroys a habitat,
thereby influencing resource availability for other species. Beavers are quintessential
ecosystem engineers, transforming streams into wetlands through dam construction, while
earthworms engineer soil structure through burrowing and organic matter processing.")

(defnode *ecological-pyramid* ecosystem-concept
  :name "Ecological Pyramid"
  :description "A graphical representation of the trophic structure of an ecosystem showing
the relative amounts of energy, biomass, or numbers of organisms at each trophic level.
Energy pyramids are always upright due to thermodynamic losses at each transfer, while
biomass and number pyramids can occasionally be inverted in certain aquatic ecosystems.")

;;; ===========================================================================
;;; 6. Biogeochemical Cycles
;;; ===========================================================================

(defnode *carbon-cycle* biogeochemical-cycle
  :name "Carbon Cycle"
  :description "The biogeochemical cycle by which carbon is exchanged among the atmosphere,
oceans, terrestrial biosphere, and lithosphere through processes including photosynthesis,
respiration, decomposition, and combustion. Human activities, particularly fossil fuel
burning and deforestation, have significantly perturbed this cycle, driving climate change.")

(defnode *nitrogen-cycle* biogeochemical-cycle
  :name "Nitrogen Cycle"
  :description "The biogeochemical cycle describing the transformations of nitrogen through
its various chemical forms, including nitrogen fixation, nitrification, assimilation,
ammonification, and denitrification. Despite nitrogen gas comprising seventy-eight percent
of the atmosphere, biologically available nitrogen is often a limiting nutrient in ecosystems.")

(defnode *phosphorus-cycle* biogeochemical-cycle
  :name "Phosphorus Cycle"
  :description "The biogeochemical cycle of phosphorus through the lithosphere, hydrosphere,
and biosphere, notable for lacking a significant atmospheric component. Phosphorus is
released from rocks through weathering and cycles through organisms as a component of
nucleic acids, ATP, and cell membranes, often serving as the primary limiting nutrient
in freshwater ecosystems.")

(defnode *water-cycle-concept* biogeochemical-cycle
  :name "Water Cycle"
  :description "The continuous cycling of water through evaporation, transpiration,
condensation, precipitation, and runoff across Earth's atmosphere, surface, and subsurface.
The water cycle is driven by solar energy and gravity, and it is intimately linked to
energy transfer, nutrient transport, and the maintenance of all living systems on the planet.")

(defnode *sulfur-cycle* biogeochemical-cycle
  :name "Sulfur Cycle"
  :description "The biogeochemical cycle describing the movement of sulfur through the
atmosphere, lithosphere, hydrosphere, and biosphere. Sulfur enters the atmosphere through
volcanic emissions and fossil fuel combustion, and cycles through ecosystems as a component
of amino acids and proteins. Excess atmospheric sulfur dioxide contributes to acid rain.")

;;; ===========================================================================
;;; 7. Population Ecology
;;; ===========================================================================

(defnode *carrying-capacity* population-concept
  :name "Carrying Capacity"
  :description "The maximum population size of a species that an environment can sustain
indefinitely given the available resources including food, water, habitat, and other
necessities. Carrying capacity is denoted by K in ecological models and fluctuates in
response to environmental changes, resource availability, and interspecific interactions.")

(defnode *exponential-growth* population-concept
  :name "Exponential Growth"
  :description "A pattern of population increase in which the growth rate is proportional to
the current population size, producing a characteristic J-shaped curve. Exponential growth
occurs when resources are unlimited and environmental resistance is negligible, a condition
that cannot persist indefinitely in natural populations.")

(defnode *logistic-growth* population-concept
  :name "Logistic Growth"
  :description "A model of population growth that incorporates density-dependent limitations,
producing an S-shaped or sigmoidal growth curve that levels off as the population approaches
carrying capacity. The logistic equation modifies exponential growth by a term reflecting
the proportion of unused carrying capacity available for population expansion.")

(defnode *population-density* population-concept
  :name "Population Density"
  :description "The number of individuals of a species per unit area or volume, serving as
a fundamental measure in population ecology. Population density influences the frequency
of intraspecific interactions, disease transmission rates, resource competition intensity,
and the strength of density-dependent regulatory mechanisms.")

(defnode *r-selected-species* population-concept
  :name "r-Selected Species"
  :description "Species characterized by life history strategies that maximize the intrinsic
rate of population increase, typically exhibiting rapid reproduction, small body size, short
generation times, and minimal parental investment. These species thrive in unpredictable
or disturbed environments and are often early colonizers in ecological succession.")

(defnode *k-selected-species* population-concept
  :name "K-Selected Species"
  :description "Species characterized by life history strategies that maximize competitive
ability near carrying capacity, typically exhibiting slow reproduction, large body size,
long lifespans, and extensive parental investment. These species predominate in stable,
predictable environments and are often found in late-successional communities.")

(defnode *metapopulation* population-concept
  :name "Metapopulation"
  :description "A set of spatially separated populations of the same species that interact
through dispersal, immigration, and emigration among discrete habitat patches. Metapopulation
dynamics involve local extinction and recolonization events, and the long-term persistence
of the metapopulation depends on the balance between these processes across the landscape.")

(defnode *population-bottleneck* population-concept
  :name "Population Bottleneck"
  :description "A sharp reduction in population size due to environmental events such as
natural disasters, disease, or habitat destruction, resulting in a dramatic loss of genetic
diversity. Bottleneck effects can persist for many generations, reducing adaptive potential
and increasing vulnerability to inbreeding depression and genetic drift.")

(defnode *age-structure* population-concept
  :name "Age Structure"
  :description "The distribution of individuals among different age classes within a
population, typically represented as a population pyramid. Age structure reflects past
demographic events, predicts future population growth trajectories, and provides insight
into reproductive potential, mortality patterns, and population momentum.")

(defnode *survivorship-curve* population-concept
  :name "Survivorship Curve"
  :description "A graphical representation of the proportion of individuals in a cohort that
survive to each age, revealing species-specific mortality patterns. Type I curves show low
early mortality with most death occurring in old age, Type II curves show constant mortality
rates, and Type III curves show high juvenile mortality with few individuals reaching maturity.")

;;; ===========================================================================
;;; 8. Community Ecology
;;; ===========================================================================

(defnode *species-diversity* community-concept
  :name "Species Diversity"
  :description "A measure of the variety of species in a community that incorporates both
species richness and the evenness of their relative abundances. Higher species diversity
is generally associated with greater ecosystem stability, productivity, and resilience
to perturbation, as quantified by indices such as Shannon-Wiener and Simpson's diversity.")

(defnode *species-richness* community-concept
  :name "Species Richness"
  :description "The total number of different species present in a given community or
ecosystem, representing the simplest measure of biodiversity. Species richness tends to
increase with area, decrease with latitude, and vary with habitat heterogeneity, resource
availability, and disturbance history.")

(defnode *trophic-cascade* community-concept
  :name "Trophic Cascade"
  :description "An indirect ecological effect in which changes at one trophic level propagate
through the food web to influence organisms at nonadjacent trophic levels. Classic examples
include the reintroduction of wolves in Yellowstone, which reduced elk browsing and allowed
riparian vegetation to recover, ultimately altering river channel morphology.")

(defnode *competitive-exclusion* community-concept
  :name "Competitive Exclusion"
  :description "The ecological principle stating that two species competing for the same
limiting resource cannot stably coexist; one will inevitably outcompete and exclude the
other. Also known as Gause's principle, it implies that coexisting species must differ
in some aspect of their ecological niche to avoid complete competitive overlap.")

(defnode *resource-partitioning* community-concept
  :name "Resource Partitioning"
  :description "The evolutionary and ecological process by which coexisting species divide
shared resources along one or more niche dimensions, such as food size, foraging location,
or activity time. Resource partitioning reduces interspecific competition and promotes
species coexistence, and it is often invoked to explain patterns of niche differentiation.")

(defnode *island-biogeography* community-concept
  :name "Island Biogeography"
  :description "The ecological theory developed by MacArthur and Wilson explaining patterns
of species richness on islands as a dynamic equilibrium between immigration and extinction
rates. Species richness increases with island area and decreases with distance from the
mainland, and the theory has been widely applied to habitat fragments and nature reserves.")

;;; ===========================================================================
;;; 9. Conservation Biology
;;; ===========================================================================

(defnode *biodiversity-concept* conservation-concept
  :name "Biodiversity"
  :description "The variety of life at all levels of biological organization, encompassing
genetic diversity within species, species diversity within communities, and ecosystem
diversity across landscapes. Biodiversity underpins ecosystem functioning, provides
essential ecosystem services, and is declining globally at unprecedented rates due to
human activities.")

(defnode *habitat-fragmentation* conservation-concept
  :name "Habitat Fragmentation"
  :description "The process by which large, continuous habitats are divided into smaller,
isolated patches by human activities such as agriculture, urbanization, and road
construction. Fragmentation reduces habitat area, increases edge effects, disrupts
dispersal corridors, and isolates populations, leading to elevated extinction risk.")

(defnode *invasive-species-concept* conservation-concept
  :name "Invasive Species"
  :description "Non-native organisms introduced to a new environment where they establish,
proliferate, and cause ecological or economic harm. Invasive species often lack natural
predators in their new range, outcompete native species for resources, alter habitat
structure, and are recognized as one of the leading drivers of global biodiversity loss.")

(defnode *endangered-species-concept* conservation-concept
  :name "Endangered Species"
  :description "A species facing a very high risk of extinction in the wild in the near
future, as assessed by criteria including population size decline, geographic range
reduction, and quantitative extinction probability analysis. The IUCN Red List provides
the most widely recognized framework for classifying species' conservation status.")

(defnode *extinction-concept* conservation-concept
  :name "Extinction"
  :description "The complete disappearance of a species when its last individual dies,
representing an irreversible loss of evolutionary lineage and genetic information. The
current rate of species extinction is estimated to be one hundred to one thousand times
higher than the natural background rate, driven primarily by habitat loss and climate change.")

(defnode *conservation-genetics* conservation-concept
  :name "Conservation Genetics"
  :description "The application of genetic theory and techniques to the preservation of
biological diversity, addressing issues such as loss of genetic variation in small
populations, inbreeding depression, genetic drift, and gene flow disruption. Conservation
genetics informs captive breeding programs, translocation strategies, and population
management plans.")

(defnode *habitat-restoration* conservation-concept
  :name "Habitat Restoration"
  :description "The process of assisting the recovery of degraded, damaged, or destroyed
ecosystems to reestablish their ecological structure, function, and species composition.
Restoration ecology applies principles of succession, disturbance ecology, and landscape
ecology to design and implement projects ranging from wetland reconstruction to forest
replanting.")

(defnode *biodiversity-hotspot* conservation-concept
  :name "Biodiversity Hotspot"
  :description "A biogeographic region with a significant reservoir of species diversity that
is under threat from human activities, defined by having at least fifteen hundred endemic
vascular plant species and having lost at least seventy percent of its original habitat.
The thirty-six recognized hotspots cover just 2.5 percent of land but harbor over half of
all endemic plant species.")

(defnode *ecosystem-services* conservation-concept
  :name "Ecosystem Services"
  :description "The direct and indirect benefits that human populations derive from ecosystem
functions, categorized as provisioning services like food and water, regulating services
like climate and flood control, cultural services like recreation and aesthetics, and
supporting services like nutrient cycling and soil formation.")

(defnode *sustainability-concept* conservation-concept
  :name "Sustainability"
  :description "The principle of meeting present human needs without compromising the ability
of future generations to meet their own needs, integrating ecological, economic, and social
considerations. In ecology, sustainability involves maintaining ecosystem processes,
biodiversity, and natural resource stocks within their capacity for self-renewal.")

;;; ===========================================================================
;;; 10. Additional Ecosystem Concepts
;;; ===========================================================================

(defnode *primary-productivity* ecosystem-concept
  :name "Primary Productivity"
  :description "The rate at which autotrophic organisms convert solar or chemical energy into
organic biomass through photosynthesis or chemosynthesis. Primary productivity is the
fundamental energetic basis of all ecosystems and varies dramatically across biomes, being
highest in tropical rainforests and coral reefs and lowest in deserts and deep oceans.")

(defnode *net-primary-productivity* ecosystem-concept
  :name "Net Primary Productivity"
  :description "The rate of organic matter accumulation by autotrophs after accounting for
their own respiratory energy expenditure, representing the energy actually available to
consumers and decomposers. Net primary productivity equals gross primary productivity minus
autotrophic respiration and is the primary determinant of ecosystem carrying capacity.")

(defnode *gross-primary-productivity* ecosystem-concept
  :name "Gross Primary Productivity"
  :description "The total rate of carbon fixation by autotrophic organisms in an ecosystem,
including the organic matter subsequently consumed by the producers' own cellular
respiration. Gross primary productivity represents the total energy captured from sunlight
before any metabolic costs are subtracted.")

(defnode *biomass-concept* ecosystem-concept
  :name "Biomass"
  :description "The total mass of living biological organisms in a given area, ecosystem, or
trophic level at a specific point in time, typically expressed as dry weight per unit area.
Biomass distribution across trophic levels generally decreases at higher levels due to
energy losses, though exceptions occur in some aquatic ecosystems with rapid producer turnover.")

(defnode *energy-flow* ecosystem-concept
  :name "Energy Flow"
  :description "The unidirectional transfer of energy through an ecosystem, beginning with
solar radiation captured by producers and passing through successive trophic levels via
consumption. Energy flow obeys the laws of thermodynamics, with approximately ninety percent
of energy lost as heat at each trophic transfer, fundamentally constraining ecosystem
structure.")

(defnode *nutrient-cycling* ecosystem-concept
  :name "Nutrient Cycling"
  :description "The movement and transformation of essential chemical elements through the
biotic and abiotic components of an ecosystem, driven by biological, geological, and
chemical processes. Unlike the unidirectional flow of energy, nutrients are recycled
repeatedly, and their availability often limits primary productivity and shapes community
composition.")
