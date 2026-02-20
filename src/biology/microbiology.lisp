;;;; microbiology.lisp — Bacteria, viruses, fungi, protists, microbial concepts

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; 1. Bacteria
;;; ===========================================================================

(defnode *escherichia-coli-bacterium* bacterium
  :name "Escherichia coli"
  :description "A gram-negative, facultatively anaerobic, rod-shaped bacterium commonly
found in the lower intestine of warm-blooded organisms. Most strains are harmless
and form part of the normal gut flora, but some serotypes such as O157:H7 can cause
serious food poisoning and produce Shiga-like toxins.")

(defnode *staphylococcus-aureus* bacterium
  :name "Staphylococcus aureus"
  :description "A gram-positive, round-shaped bacterium frequently found in the nose,
respiratory tract, and on the skin. It is a leading cause of skin infections,
pneumonia, and bloodstream infections, and methicillin-resistant strains (MRSA)
pose a significant threat in healthcare settings.")

(defnode *streptococcus-pneumoniae* bacterium
  :name "Streptococcus pneumoniae"
  :description "A gram-positive, lancet-shaped diplococcus and a major human pathogenic
bacterium. It is the leading cause of bacterial pneumonia, meningitis, and otitis
media, and possesses a polysaccharide capsule that is its primary virulence factor,
enabling it to evade phagocytosis by the host immune system.")

(defnode *mycobacterium-tuberculosis* bacterium
  :name "Mycobacterium tuberculosis"
  :description "An acid-fast, obligate aerobic bacterium and the causative agent of
tuberculosis. Its waxy mycolic acid-rich cell wall confers resistance to many
antibiotics and harsh environmental conditions, and it can persist in a latent
state within host macrophages for decades before reactivation.")

(defnode *bacillus-subtilis* bacterium
  :name "Bacillus subtilis"
  :description "A gram-positive, rod-shaped, endospore-forming bacterium commonly found
in soil and the gastrointestinal tract of ruminants and humans. It serves as a
model organism for studying bacterial chromosome replication and cell
differentiation, and is widely used in industrial enzyme production.")

(defnode *clostridium-botulinum* bacterium
  :name "Clostridium botulinum"
  :description "A gram-positive, anaerobic, spore-forming rod-shaped bacterium that
produces botulinum toxin, the most potent neurotoxin known. The toxin blocks
acetylcholine release at neuromuscular junctions causing flaccid paralysis, and
is the causative agent of botulism from contaminated food sources.")

(defnode *helicobacter-pylori* bacterium
  :name "Helicobacter pylori"
  :description "A gram-negative, microaerophilic, spiral-shaped bacterium that colonizes
the human stomach lining. It produces urease to neutralize gastric acid, enabling
survival in the acidic environment, and is the primary cause of peptic ulcers and
a major risk factor for gastric adenocarcinoma.")

(defnode *rhizobium-bacterium* bacterium
  :name "Rhizobium"
  :description "A genus of gram-negative soil bacteria that form symbiotic nitrogen-fixing
associations with leguminous plants. They colonize root hair cells, inducing the
formation of root nodules where atmospheric dinitrogen is converted to ammonia
by the enzyme nitrogenase, providing essential bioavailable nitrogen to the host plant.")

(defnode *cyanobacteria-node* bacterium
  :name "Cyanobacteria"
  :description "A phylum of photosynthetic gram-negative bacteria capable of oxygenic
photosynthesis using water as an electron donor. They were responsible for the
Great Oxidation Event approximately 2.4 billion years ago and are believed to be
the ancestors of chloroplasts through primary endosymbiosis.")

(defnode *lactobacillus-node* bacterium
  :name "Lactobacillus"
  :description "A genus of gram-positive, facultatively anaerobic, rod-shaped bacteria
that produce lactic acid as their major metabolic end product of carbohydrate
fermentation. They are important members of the human vaginal and intestinal
microbiota and are widely used in the production of yogurt, cheese, and other
fermented foods.")

(defnode *pseudomonas-aeruginosa* bacterium
  :name "Pseudomonas aeruginosa"
  :description "A gram-negative, obligately aerobic, rod-shaped bacterium with remarkable
metabolic versatility and intrinsic antibiotic resistance. It is a major
opportunistic pathogen in immunocompromised individuals and patients with cystic
fibrosis, forming persistent biofilms in the lungs that are extremely difficult
to eradicate.")

(defnode *salmonella-node* bacterium
  :name "Salmonella"
  :description "A genus of gram-negative, facultatively anaerobic, rod-shaped bacteria
belonging to the family Enterobacteriaceae. They are a leading cause of foodborne
gastroenteritis worldwide and can invade intestinal epithelial cells using a type
III secretion system, with some serovars such as S. typhi causing systemic typhoid
fever.")

;;; ===========================================================================
;;; 2. Viruses
;;; ===========================================================================

(defnode *influenza-virus* virus
  :name "Influenza Virus"
  :description "An orthomyxovirus with a segmented negative-sense single-stranded RNA
genome responsible for seasonal flu epidemics and occasional pandemics. Its surface
glycoproteins hemagglutinin and neuraminidase undergo antigenic drift and shift,
enabling immune evasion and the emergence of novel pandemic strains."
  :genome-type :ssRNA-negative
  :capsid :helical)

(defnode *hiv-virus* virus
  :name "Human Immunodeficiency Virus"
  :description "A lentivirus that infects CD4+ T helper cells, macrophages, and dendritic
cells, leading to progressive immune system failure and the clinical syndrome known
as AIDS. It uses reverse transcriptase to integrate its RNA genome into the host
DNA as a provirus, establishing a latent reservoir that makes eradication extremely
challenging."
  :genome-type :retrovirus
  :capsid :icosahedral)

(defnode *sars-cov-2* virus
  :name "SARS-CoV-2"
  :description "A betacoronavirus with a large positive-sense single-stranded RNA genome
and a lipid envelope studded with spike glycoproteins. It binds the human ACE2
receptor to gain cellular entry, causes COVID-19 ranging from asymptomatic
infection to severe acute respiratory distress, and has demonstrated significant
capacity for mutation and immune evasion."
  :genome-type :ssRNA-positive
  :capsid :enveloped)

(defnode *bacteriophage-t4* virus
  :name "Bacteriophage T4"
  :description "A large, tailed double-stranded DNA bacteriophage that infects Escherichia
coli. It has a complex morphology consisting of an icosahedral head, a contractile
tail sheath, baseplate, and tail fibers, and has served as a foundational model
system for understanding DNA replication, recombination, and gene regulation."
  :genome-type :dsDNA
  :capsid :complex)

(defnode *ebola-virus* virus
  :name "Ebola Virus"
  :description "A filovirus with a negative-sense single-stranded RNA genome that causes
Ebola virus disease, characterized by severe hemorrhagic fever with fatality rates
up to 90 percent. It spreads through direct contact with bodily fluids of infected
individuals and produces the glycoprotein GP that mediates cell entry and contributes
to vascular dysfunction."
  :genome-type :ssRNA-negative
  :capsid :helical)

(defnode *rabies-virus* virus
  :name "Rabies Virus"
  :description "A bullet-shaped rhabdovirus with a negative-sense single-stranded RNA
genome that causes fatal encephalitis in mammals. It travels retrogradely along
peripheral nerves to the central nervous system, and once clinical symptoms appear,
the infection is almost invariably fatal, making post-exposure prophylaxis
critically time-sensitive."
  :genome-type :ssRNA-negative
  :capsid :helical)

(defnode *herpes-simplex* virus
  :name "Herpes Simplex Virus"
  :description "A double-stranded DNA virus of the family Herpesviridae that establishes
lifelong latent infection in sensory nerve ganglia. HSV-1 typically causes orofacial
lesions while HSV-2 primarily causes genital herpes, and periodic reactivation from
latency results in recurrent episodes of vesicular lesions at or near the site of
initial infection."
  :genome-type :dsDNA
  :capsid :icosahedral)

(defnode *tobacco-mosaic-virus* virus
  :name "Tobacco Mosaic Virus"
  :description "A positive-sense single-stranded RNA virus with a rigid rod-shaped helical
capsid that infects tobacco and other solanaceous plants. It was the first virus
to be discovered, crystallized, and visualized by electron microscopy, and has
served as a model system for understanding viral self-assembly and structure for
over a century."
  :genome-type :ssRNA-positive
  :capsid :helical)

(defnode *hepatitis-b-virus* virus
  :name "Hepatitis B Virus"
  :description "A partially double-stranded DNA virus of the family Hepadnaviridae that
infects hepatocytes and causes acute and chronic hepatitis. It replicates through
an RNA intermediate using its own reverse transcriptase, and chronic infection
significantly increases the risk of liver cirrhosis and hepatocellular carcinoma."
  :genome-type :dsDNA
  :capsid :icosahedral)

(defnode *human-papillomavirus* virus
  :name "Human Papillomavirus"
  :description "A small, non-enveloped double-stranded DNA virus that infects epithelial
cells of the skin and mucous membranes. High-risk types such as HPV-16 and HPV-18
produce the oncoproteins E6 and E7 that inactivate the tumor suppressors p53 and
Rb respectively, and are the primary causative agents of cervical cancer and other
anogenital malignancies."
  :genome-type :dsDNA
  :capsid :icosahedral)

;;; ===========================================================================
;;; 3. Fungi
;;; ===========================================================================

(defnode *saccharomyces-cerevisiae-fungus* fungal-organism
  :name "Saccharomyces cerevisiae"
  :description "A unicellular ascomycete fungus commonly known as baker's or brewer's
yeast. It is one of the most extensively studied eukaryotic model organisms, was
the first eukaryote to have its genome fully sequenced, and is indispensable in
baking, brewing, and winemaking through its capacity for ethanol fermentation.")

(defnode *aspergillus-node* fungal-organism
  :name "Aspergillus"
  :description "A genus of filamentous ascomycete fungi found ubiquitously in soil and
decaying organic matter. While some species such as A. niger are industrially
important for citric acid production, others like A. fumigatus are opportunistic
pathogens causing invasive aspergillosis in immunocompromised patients, and
A. flavus produces the potent carcinogen aflatoxin.")

(defnode *penicillium-node* fungal-organism
  :name "Penicillium"
  :description "A genus of ascomycete fungi notable for their role in the production of
the antibiotic penicillin, first discovered by Alexander Fleming in 1928 from
P. notatum. Species in this genus are also important in food production, with
P. roqueforti and P. camemberti used in the ripening of blue cheeses and
Camembert respectively.")

(defnode *candida-albicans* fungal-organism
  :name "Candida albicans"
  :description "A dimorphic fungus that is part of the normal human microbiota of the
mouth, gut, and vaginal tract. It can switch between yeast and hyphal growth forms,
and under conditions of immune suppression or microbiome disruption, it becomes an
opportunistic pathogen causing candidiasis ranging from superficial mucosal
infections to life-threatening systemic disease.")

(defnode *agaricus-bisporus* fungal-organism
  :name "Agaricus bisporus"
  :description "A basidiomycete fungus that is the most widely cultivated edible mushroom
in the world, marketed as white button, cremini, or portobello depending on its
maturity stage. It is a saprotrophic organism that decomposes organic matter in
composted substrates and is an important source of dietary protein, fiber, and
B vitamins.")

;;; ===========================================================================
;;; 4. Protists
;;; ===========================================================================

(defnode *amoeba-node* protist
  :name "Amoeba"
  :description "A large genus of unicellular eukaryotes characterized by their ability
to alter body shape through the extension and retraction of pseudopodia. They
move and feed by phagocytosis, engulfing bacteria and other particles, and
reproduce asexually by binary fission. Some species such as Entamoeba histolytica
are significant human pathogens causing amoebic dysentery.")

(defnode *paramecium-node* protist
  :name "Paramecium"
  :description "A genus of ciliated unicellular protists found in freshwater environments,
characterized by their slipper-shaped morphology and complex subcellular
organization. They possess two types of nuclei, a macronucleus for gene expression
and a micronucleus for genetic exchange during conjugation, and use thousands of
coordinated cilia for locomotion and feeding.")

(defnode *plasmodium-node* protist
  :name "Plasmodium"
  :description "A genus of apicomplexan parasitic protists transmitted by Anopheles
mosquitoes that cause malaria in humans and other vertebrates. The parasite
undergoes a complex life cycle alternating between the mosquito vector and the
vertebrate host, invading liver cells and then erythrocytes where asexual
replication produces the periodic fevers characteristic of the disease.")

(defnode *euglena-node* protist
  :name "Euglena"
  :description "A genus of flagellated unicellular protists found predominantly in
freshwater habitats. They are mixotrophic, capable of both autotrophic nutrition
via chloroplasts acquired through secondary endosymbiosis and heterotrophic
feeding when light is unavailable, and possess a distinctive red eyespot or
stigma used for phototaxis.")

(defnode *diatom-node* protist
  :name "Diatom"
  :description "A major group of unicellular photosynthetic algae enclosed within
intricate silica cell walls called frustules. They are responsible for
approximately 20 percent of global oxygen production and form the base of many
aquatic food webs, and their fossilized remains accumulate as diatomaceous earth
used in filtration, abrasives, and insecticides.")

;;; ===========================================================================
;;; 5. Bacterial Structures
;;; ===========================================================================

(defnode *cell-wall-peptidoglycan* bacterial-structure
  :name "Peptidoglycan Cell Wall"
  :description "A rigid mesh-like polymer composed of sugars and amino acids that forms
the cell wall of most bacteria. It consists of alternating units of
N-acetylglucosamine and N-acetylmuramic acid cross-linked by short peptide
bridges, providing structural integrity and protection against osmotic lysis.
It is the target of beta-lactam antibiotics such as penicillin.")

(defnode *flagellum-structure* bacterial-structure
  :name "Bacterial Flagellum"
  :description "A whip-like appendage that provides motility to many bacterial species.
It consists of a basal body embedded in the cell envelope, a hook region, and a
long helical filament composed of the protein flagellin. The basal body contains
a rotary motor powered by the proton motive force, capable of spinning at
hundreds of revolutions per second.")

(defnode *pilus-structure* bacterial-structure
  :name "Pilus"
  :description "A hair-like proteinaceous appendage found on the surface of many bacteria,
shorter and thinner than flagella. Type IV pili mediate twitching motility and
surface adhesion, while sex pili (F pili) are essential for bacterial conjugation,
enabling the transfer of plasmid DNA between donor and recipient cells through
direct cell-to-cell contact.")

(defnode *capsule-structure* bacterial-structure
  :name "Bacterial Capsule"
  :description "A well-organized layer of polysaccharide or polypeptide that surrounds
the cell wall of many pathogenic bacteria. The capsule serves as a major virulence
factor by inhibiting phagocytosis and complement-mediated killing, and its
antigenic diversity forms the basis for serotyping schemes used in epidemiological
surveillance.")

(defnode *endospore* bacterial-structure
  :name "Endospore"
  :description "A highly resistant dormant structure formed by certain gram-positive
bacteria, notably Bacillus and Clostridium species, in response to environmental
stress. Endospores are extraordinarily resistant to heat, UV radiation, desiccation,
and chemical disinfectants, and can remain viable for centuries, germinating when
favorable conditions return.")

(defnode *plasmid-structure* bacterial-structure
  :name "Plasmid"
  :description "A small, circular, extrachromosomal DNA molecule capable of autonomous
replication within a bacterial cell. Plasmids often carry genes conferring
selective advantages such as antibiotic resistance, virulence factors, or
metabolic capabilities, and can be transferred between bacteria by conjugation,
serving as major vectors for horizontal gene transfer.")

(defnode *biofilm-concept* bacterial-structure
  :name "Biofilm"
  :description "A structured community of bacterial cells enclosed in a self-produced
matrix of extracellular polymeric substances including polysaccharides, proteins,
and DNA. Biofilms adhere to biotic and abiotic surfaces, exhibit increased
resistance to antibiotics and host immune defenses compared to planktonic cells,
and are implicated in chronic infections and medical device contamination.")

;;; ===========================================================================
;;; 6. Viral Structures
;;; ===========================================================================

(defnode *capsid-structure* viral-structure
  :name "Viral Capsid"
  :description "The protein shell that encloses and protects the viral nucleic acid genome.
Capsids are assembled from multiple copies of one or a few protein subunits called
capsomeres, arranged in either icosahedral or helical symmetry. The capsid also
plays roles in host cell recognition, attachment, and genome delivery during the
infection process.")

(defnode *viral-envelope* viral-structure
  :name "Viral Envelope"
  :description "A lipid bilayer membrane derived from the host cell that surrounds the
capsid of many animal viruses. It is acquired during budding from the host cell
membrane and is studded with virus-encoded glycoproteins that mediate receptor
binding and membrane fusion. Enveloped viruses are generally more susceptible to
inactivation by detergents and desiccation than non-enveloped viruses.")

(defnode *spike-protein-structure* viral-structure
  :name "Spike Protein"
  :description "A class of viral surface glycoproteins that protrude from the viral
envelope and mediate attachment to and fusion with host cell membranes. The
SARS-CoV-2 spike protein binds the ACE2 receptor via its receptor-binding domain
and undergoes conformational changes that drive membrane fusion, making it the
primary target of neutralizing antibodies and vaccine design.")

(defnode *viral-genome-structure* viral-structure
  :name "Viral Genome"
  :description "The nucleic acid molecule that encodes the genetic information of a virus,
which may be DNA or RNA, single-stranded or double-stranded, linear or circular,
and segmented or non-segmented. Viral genomes range in size from approximately
1.7 kilobases in circoviruses to over 1.2 megabases in pandoraviruses, and encode
the proteins necessary for replication, assembly, and host manipulation.")

(defnode *reverse-transcriptase-structure* viral-structure
  :name "Reverse Transcriptase"
  :description "An RNA-dependent DNA polymerase encoded by retroviruses and some other
genetic elements that synthesizes complementary DNA from an RNA template. It is
essential for the retroviral life cycle, enabling integration of the viral genome
into host chromosomal DNA, and its error-prone nature contributes to the high
mutation rate and genetic diversity of retroviruses such as HIV.")

;;; ===========================================================================
;;; 7. Microbial Metabolism Types
;;; ===========================================================================

(defnode *aerobic-respiration* microbial-metabolism-type
  :name "Aerobic Respiration"
  :description "A metabolic process in which organic substrates are completely oxidized
to carbon dioxide and water using molecular oxygen as the terminal electron
acceptor. It occurs via glycolysis, the citric acid cycle, and the electron
transport chain, yielding up to 38 molecules of ATP per glucose molecule, making
it the most energetically efficient form of cellular respiration.")

(defnode *anaerobic-respiration* microbial-metabolism-type
  :name "Anaerobic Respiration"
  :description "A form of cellular respiration that uses an electron transport chain with
a terminal electron acceptor other than molecular oxygen, such as nitrate, sulfate,
or ferric iron. It is less energetically efficient than aerobic respiration but
enables microbial growth in anoxic environments including deep soils, aquatic
sediments, and the mammalian gut.")

(defnode *fermentation-concept* microbial-metabolism-type
  :name "Fermentation"
  :description "An anaerobic metabolic process in which organic compounds serve as both
electron donors and acceptors, generating ATP solely through substrate-level
phosphorylation. Common types include lactic acid fermentation by Lactobacillus
and ethanol fermentation by Saccharomyces cerevisiae, both of which are
industrially important in food and beverage production.")

(defnode *chemosynthesis* microbial-metabolism-type
  :name "Chemosynthesis"
  :description "A metabolic pathway in which energy is derived from the oxidation of
inorganic compounds such as hydrogen sulfide, ammonia, or ferrous iron rather
than from sunlight. Chemosynthetic bacteria and archaea form the base of food
webs at deep-sea hydrothermal vents and cold seeps, sustaining entire ecosystems
independent of photosynthetic primary production.")

(defnode *nitrogen-fixation* microbial-metabolism-type
  :name "Nitrogen Fixation"
  :description "The biological reduction of atmospheric dinitrogen gas to ammonia,
catalyzed by the oxygen-sensitive enzyme complex nitrogenase. This process is
carried out by free-living diazotrophs such as Azotobacter and by symbiotic
bacteria such as Rhizobium in legume root nodules, and is essential for
converting inert atmospheric nitrogen into biologically usable forms.")

(defnode *denitrification* microbial-metabolism-type
  :name "Denitrification"
  :description "A microbial process in which nitrate is sequentially reduced to nitrite,
nitric oxide, nitrous oxide, and ultimately molecular dinitrogen gas under
anaerobic conditions. Performed by facultative anaerobes such as Pseudomonas and
Paracoccus, it returns fixed nitrogen to the atmosphere and is a critical component
of the global nitrogen cycle.")

(defnode *nitrification* microbial-metabolism-type
  :name "Nitrification"
  :description "A two-step aerobic process in which ammonia is first oxidized to nitrite
by ammonia-oxidizing bacteria such as Nitrosomonas, and nitrite is subsequently
oxidized to nitrate by nitrite-oxidizing bacteria such as Nitrobacter. This
chemolithoautotrophic process is essential for nitrogen cycling in soils and
wastewater treatment systems.")

(defnode *methanogenesis* microbial-metabolism-type
  :name "Methanogenesis"
  :description "A form of anaerobic metabolism unique to methanogenic archaea in which
methane is produced as a metabolic byproduct from substrates such as carbon
dioxide and hydrogen, acetate, or methanol. Methanogens inhabit strictly anoxic
environments including wetlands, ruminant digestive tracts, and landfills, and
are significant contributors to global methane emissions.")

;;; ===========================================================================
;;; 8. Microbial Concepts
;;; ===========================================================================

(defnode *gram-positive* microbial-concept
  :name "Gram-Positive Bacteria"
  :description "A classification of bacteria that retain the crystal violet stain in the
Gram staining procedure due to their thick peptidoglycan cell wall layer. Gram-
positive bacteria possess a single lipid membrane surrounded by a thick
peptidoglycan layer containing teichoic and lipoteichoic acids, and include
clinically important genera such as Staphylococcus, Streptococcus, and Bacillus.")

(defnode *gram-negative* microbial-concept
  :name "Gram-Negative Bacteria"
  :description "A classification of bacteria that do not retain crystal violet stain and
instead take up the counterstain safranin, appearing pink or red. They possess a
thin peptidoglycan layer sandwiched between an inner cytoplasmic membrane and an
outer membrane containing lipopolysaccharide, which functions as an endotoxin and
contributes to pathogenicity and intrinsic antibiotic resistance.")

(defnode *antibiotic-resistance* microbial-concept
  :name "Antibiotic Resistance"
  :description "The ability of bacteria to survive and proliferate in the presence of
antibiotic concentrations that would normally inhibit or kill susceptible strains.
Resistance mechanisms include enzymatic drug inactivation, target site modification,
efflux pump overexpression, and reduced membrane permeability, and can be acquired
through mutation or horizontal gene transfer.")

(defnode *quorum-sensing* microbial-concept
  :name "Quorum Sensing"
  :description "A cell-to-cell communication mechanism in which bacteria produce, release,
and detect small signaling molecules called autoinducers to coordinate gene
expression in a population-density-dependent manner. It regulates diverse
behaviors including biofilm formation, bioluminescence, virulence factor
production, and competence for DNA uptake.")

(defnode *horizontal-gene-transfer* microbial-concept
  :name "Horizontal Gene Transfer"
  :description "The transmission of genetic material between organisms by mechanisms other
than vertical inheritance from parent to offspring. In bacteria, the three main
mechanisms are conjugation, transduction, and transformation, and horizontal gene
transfer plays a central role in the rapid spread of antibiotic resistance genes
and the evolution of microbial genomes.")

(defnode *conjugation-concept* microbial-concept
  :name "Bacterial Conjugation"
  :description "A mechanism of horizontal gene transfer in which DNA is transferred from
a donor bacterium to a recipient through direct cell-to-cell contact via a
conjugative pilus. The process is typically mediated by a fertility plasmid that
encodes the transfer machinery, and can mobilize both plasmid DNA and chromosomal
DNA when the plasmid integrates into the chromosome as an Hfr donor.")

(defnode *transduction-concept* microbial-concept
  :name "Transduction"
  :description "A mechanism of horizontal gene transfer in which bacterial DNA is
transferred from one cell to another by a bacteriophage. In generalized
transduction, random fragments of host DNA are accidentally packaged into phage
particles, while in specialized transduction, specific bacterial genes adjacent
to the prophage integration site are excised and transferred along with phage DNA.")

(defnode *transformation-concept* microbial-concept
  :name "Bacterial Transformation"
  :description "A mechanism of horizontal gene transfer in which bacteria take up free
extracellular DNA from their environment and incorporate it into their genome
by homologous recombination. Natural competence for transformation is a genetically
programmed physiological state that is regulated by environmental signals and
quorum sensing in species such as Streptococcus pneumoniae and Bacillus subtilis.")

(defnode *koch-postulates* microbial-concept
  :name "Koch's Postulates"
  :description "A set of four criteria established by Robert Koch in 1884 to determine
the causative agent of an infectious disease. They require that the microorganism
be found in all cases of the disease, isolated in pure culture, reproduce the
disease when inoculated into a healthy host, and be re-isolated from the
experimentally infected host.")

(defnode *microbiome-concept* microbial-concept
  :name "Microbiome"
  :description "The collective community of microorganisms, including bacteria, archaea,
fungi, and viruses, that inhabit a particular environment such as the human body.
The human microbiome, comprising trillions of microbial cells, plays essential
roles in nutrient metabolism, immune system development, pathogen exclusion, and
has been implicated in conditions ranging from obesity to neurological disorders.")

;;; ===========================================================================
;;; 9. Additional Microbial Concepts
;;; ===========================================================================

(defnode *prion-concept* microbial-concept
  :name "Prion"
  :description "An infectious agent composed entirely of misfolded protein, devoid of any
nucleic acid genome. Prions propagate by inducing normal cellular prion protein to
adopt the pathological conformation, forming insoluble amyloid aggregates that
cause fatal neurodegenerative diseases such as Creutzfeldt-Jakob disease in humans,
bovine spongiform encephalopathy in cattle, and scrapie in sheep.")

(defnode *viroid-concept* microbial-concept
  :name "Viroid"
  :description "A small, circular, single-stranded RNA pathogen that infects plants
without encoding any proteins. Viroids are the smallest known infectious agents,
ranging from 246 to 401 nucleotides, and replicate using host RNA polymerases.
They cause disease by interfering with host gene regulation through RNA silencing
pathways, resulting in economically significant crop diseases.")

(defnode *lytic-cycle* microbial-concept
  :name "Lytic Cycle"
  :description "A viral replication strategy in which the bacteriophage or virus
commandeers the host cell's biosynthetic machinery to produce viral components,
assembles new virions, and lyses the host cell to release progeny particles. The
lytic cycle results in the destruction of the host cell and typically proceeds
through the stages of adsorption, penetration, biosynthesis, assembly, and release.")

(defnode *lysogenic-cycle* microbial-concept
  :name "Lysogenic Cycle"
  :description "A viral replication strategy in which the phage genome integrates into
the host chromosome as a prophage and is replicated passively along with the
host DNA during cell division. The lysogenic state can persist for many bacterial
generations until environmental stressors trigger induction, excision of the
prophage, and entry into the lytic cycle.")

(defnode *zoonosis-concept* microbial-concept
  :name "Zoonosis"
  :description "An infectious disease that is transmitted from animals to humans, either
through direct contact, vectors, or contaminated food and water. Zoonotic
pathogens include viruses such as influenza and rabies, bacteria such as
Salmonella, and parasites such as Plasmodium, and an estimated 60 percent of
known human infectious diseases are of zoonotic origin.")

(defnode *normal-flora* microbial-concept
  :name "Normal Flora"
  :description "The diverse assemblage of microorganisms that colonize the surfaces and
cavities of the healthy human body, including the skin, oral cavity,
gastrointestinal tract, and urogenital tract. The normal flora provides
colonization resistance against pathogens, aids in nutrient synthesis including
vitamin K and certain B vitamins, and plays a critical role in the development
and modulation of the host immune system.")
