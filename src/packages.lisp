;;;; packages.lisp — Package definitions for the whole-world ontology

(defpackage #:whole-world.core
  (:use #:cl)
  (:export
   ;; --- Classes ---
   #:ontology
   #:ontology-node
   #:edge
   #:relation-type

   ;; --- Node protocol ---
   #:node-id
   #:node-name
   #:node-description
   #:node-properties
   #:get-property
   #:set-property

   ;; --- Edge protocol ---
   #:edge-id
   #:edge-source
   #:edge-target
   #:edge-relation
   #:edge-properties

   ;; --- Relation-type protocol ---
   #:relation-name
   #:relation-inverse
   #:relation-symmetric-p
   #:relation-transitive-p
   #:relation-description

   ;; --- Ontology protocol ---
   #:ontology-name
   #:*ontology*
   #:make-ontology
   #:register-node
   #:unregister-node
   #:register-edge
   #:define-relation
   #:relate
   #:get-node
   #:get-node-by-name

   ;; --- Convenience macros ---
   #:defnode

   ;; --- Query ---
   #:find-nodes
   #:find-edges
   #:find-related
   #:neighbors
   #:outgoing-edges
   #:incoming-edges
   #:nodes-of-type
   #:all-nodes
   #:all-edges
   #:node-count
   #:edge-count
   #:print-node-summary
   #:print-edge-summary))

(defpackage #:whole-world.chemistry
  (:use #:cl #:whole-world.core)
  (:export
   ;; =========================================================================
   ;; Element category classes
   ;; =========================================================================
   #:chemical-element
   #:alkali-metal
   #:alkaline-earth-metal
   #:transition-metal
   #:post-transition-metal
   #:metalloid
   #:reactive-nonmetal
   #:noble-gas
   #:lanthanide
   #:actinide
   #:unknown-category-element

   ;; --- Element accessors ---
   #:atomic-number
   #:element-symbol
   #:atomic-mass
   #:element-group
   #:element-period
   #:element-block
   #:phase-at-stp
   #:electronegativity
   #:electron-configuration

   ;; =========================================================================
   ;; Particle classes
   ;; =========================================================================
   #:particle
   #:fundamental-particle
   #:quark
   #:lepton
   #:gauge-boson
   #:scalar-boson
   #:composite-particle
   #:baryon
   #:meson
   #:subatomic-particle

   ;; =========================================================================
   ;; Bond classes
   ;; =========================================================================
   #:chemical-bond
   #:covalent-bond
   #:ionic-bond
   #:metallic-bond
   #:hydrogen-bond-type
   #:van-der-waals-force
   #:bond-order
   #:bond-energy
   #:bond-length

   ;; =========================================================================
   ;; State of matter classes
   ;; =========================================================================
   #:state-of-matter
   #:phase-transition

   ;; =========================================================================
   ;; Functional group classes
   ;; =========================================================================
   #:functional-group
   #:smarts-pattern

   ;; =========================================================================
   ;; Reaction classes
   ;; =========================================================================
   #:chemical-reaction
   #:synthesis-reaction
   #:decomposition-reaction
   #:single-replacement-reaction
   #:double-replacement-reaction
   #:combustion-reaction
   #:acid-base-reaction
   #:redox-reaction
   #:precipitation-reaction
   #:nuclear-reaction

   ;; =========================================================================
   ;; Compound classes
   ;; =========================================================================
   #:compound
   #:inorganic-compound
   #:organic-compound
   #:ionic-compound
   #:covalent-compound
   #:acid
   #:strong-acid
   #:weak-acid
   #:base-compound
   #:strong-base
   #:weak-base
   #:salt
   #:oxide
   #:hydroxide
   #:hydride
   #:halide
   #:sulfide-compound
   #:carbonate
   #:nitrate-compound
   #:sulfate-compound
   #:phosphate-compound
   #:molecular-formula
   #:molar-mass
   #:common-names
   #:iupac-name

   ;; =========================================================================
   ;; Isotope class
   ;; =========================================================================
   #:isotope
   #:isotope-element
   #:mass-number
   #:neutron-count
   #:atomic-mass-exact
   #:isotope-half-life
   #:isotope-decay-mode
   #:natural-abundance
   #:isotope-spin

   ;; =========================================================================
   ;; Amino acid class
   ;; =========================================================================
   #:amino-acid
   #:three-letter-code
   #:one-letter-code
   #:side-chain-type
   #:essential-p
   #:isoelectric-point
   #:pKa-alpha
   #:pKa-amino
   #:pKa-side-chain

   ;; =========================================================================
   ;; Organic compound class taxonomy
   ;; =========================================================================
   #:organic-compound-class
   #:general-formula
   #:functional-group-ref
   #:naming-suffix

   ;; =========================================================================
   ;; Thermodynamics classes
   ;; =========================================================================
   #:thermodynamic-quantity
   #:thermodynamic-law
   #:thermodynamic-process
   #:thermodynamic-potential
   #:thermodynamic-ensemble
   #:thermodynamic-equation
   #:si-unit
   #:quantity-symbol
   #:equation-string

   ;; =========================================================================
   ;; Kinetics classes
   ;; =========================================================================
   #:kinetic-concept
   #:rate-law-type
   #:reaction-mechanism-type
   #:catalysis-type
   #:reaction-order

   ;; =========================================================================
   ;; Electrochemistry classes
   ;; =========================================================================
   #:electrochemical-concept
   #:electrode-type
   #:electrochemical-cell-type
   #:half-reaction
   #:battery-type
   #:electrochemical-technique
   #:standard-potential
   #:reaction-string
   #:n-electrons

   ;; =========================================================================
   ;; Acid-base classes
   ;; =========================================================================
   #:acid-base-concept
   #:acid-base-theory
   #:ph-indicator
   #:ph-range-low
   #:ph-range-high
   #:acid-color
   #:base-color

   ;; =========================================================================
   ;; Solution chemistry classes
   ;; =========================================================================
   #:solution-concept
   #:concentration-unit
   #:colligative-property
   #:solvent-type
   #:concentration-formula
   #:dielectric-constant
   #:solvent-bp

   ;; =========================================================================
   ;; Spectroscopy and analytical classes
   ;; =========================================================================
   #:analytical-technique
   #:spectroscopic-technique
   #:separation-technique
   #:chromatography-type
   #:radiation-type
   #:wavelength-range
   #:information-provided

   ;; =========================================================================
   ;; Crystal structure classes
   ;; =========================================================================
   #:crystal-system
   #:crystal-structure-type
   #:solid-state-concept
   #:axes-description
   #:angles-description
   #:coordination-number
   #:packing-efficiency

   ;; =========================================================================
   ;; Biochemistry classes
   ;; =========================================================================
   #:biomolecule
   #:nucleobase
   #:nucleoside
   #:nucleotide
   #:sugar
   #:monosaccharide
   #:disaccharide
   #:polysaccharide-molecule
   #:lipid
   #:cofactor
   #:vitamin
   #:metabolic-pathway
   #:enzyme-class
   #:base-type
   #:sugar-carbon-count
   #:sugar-class
   #:lipid-class
   #:vitamin-solubility
   #:ec-number

   ;; =========================================================================
   ;; Laws and principles classes
   ;; =========================================================================
   #:chemical-law
   #:chemical-principle
   #:periodic-trend
   #:trend-across-period
   #:trend-down-group

   ;; =========================================================================
   ;; Lookup functions
   ;; =========================================================================
   #:find-element
   #:find-element-by-symbol
   #:find-element-by-number
   #:find-amino-acid-by-code3
   #:find-amino-acid-by-code1
   #:essential-amino-acids
   #:amino-acids-by-side-chain

   ;; =========================================================================
   ;; Initialization
   ;; =========================================================================
   #:initialize-chemistry))

(defpackage #:whole-world.biology
  (:use #:cl #:whole-world.core)
  (:import-from #:whole-world.chemistry
   ;; Metabolic pathways (for cross-domain edges)
   #:*glycolysis* #:*citric-acid-cycle* #:*oxidative-phosphorylation*
   #:*photosynthesis-pathway* #:*beta-oxidation*
   ;; Nucleobases
   #:*adenine* #:*guanine* #:*cytosine* #:*thymine* #:*uracil*
   ;; Energy carriers
   #:*atp*
   ;; Amino acids
   #:*glycine* #:*alanine* #:*valine* #:*leucine* #:*isoleucine*
   #:*proline* #:*phenylalanine* #:*tryptophan* #:*methionine*
   #:*serine* #:*threonine* #:*asparagine* #:*glutamine*
   #:*tyrosine* #:*cysteine*
   #:*lysine* #:*arginine* #:*histidine*
   #:*aspartic-acid* #:*glutamic-acid*
   ;; Enzyme classes
   #:*oxidoreductases* #:*hydrolases* #:*ligases* #:*transferases*
   ;; Biomolecules
   #:*phospholipid* #:*cholesterol-molecule*
   #:*cellulose-molecule* #:*chitin-molecule*
   #:*d-glucose*
   ;; Vitamins
   #:*vitamin-a* #:*vitamin-c* #:*vitamin-k*
   ;; Initialization
   #:initialize-chemistry)
  (:export
   ;; =========================================================================
   ;; Taxonomy classes
   ;; =========================================================================
   #:taxonomic-rank
   #:taxon
   #:domain-taxon
   #:kingdom-taxon
   #:phylum-taxon
   #:class-taxon
   #:order-taxon
   #:family-taxon
   #:genus-taxon
   #:species-taxon

   ;; --- Taxonomy accessors ---
   #:rank-level
   #:taxon-common-name
   #:taxon-scientific-name
   #:taxon-rank
   #:binomial-name

   ;; =========================================================================
   ;; Cell biology classes
   ;; =========================================================================
   #:cell-type
   #:prokaryotic-cell
   #:eukaryotic-cell
   #:animal-cell
   #:plant-cell
   #:fungal-cell
   #:organelle
   #:cellular-process
   #:cell-cycle-phase
   #:cell-junction

   ;; --- Cell biology accessors ---
   #:phase-order

   ;; =========================================================================
   ;; Genetics classes
   ;; =========================================================================
   #:genetic-concept
   #:gene
   #:chromosome-concept
   #:mutation-type
   #:inheritance-pattern
   #:genetic-technique
   #:epigenetic-mechanism

   ;; =========================================================================
   ;; Molecular biology classes
   ;; =========================================================================
   #:molecular-process
   #:rna-type
   #:protein-structure-level
   #:molecular-machine
   #:dna-repair-mechanism
   #:signaling-pathway

   ;; --- Molecular biology accessors ---
   #:structure-order

   ;; =========================================================================
   ;; Evolution classes
   ;; =========================================================================
   #:evolutionary-concept
   #:evolutionary-mechanism
   #:speciation-type
   #:evolutionary-evidence
   #:phylogenetic-concept
   #:evolutionary-transition

   ;; =========================================================================
   ;; Ecology classes
   ;; =========================================================================
   #:biome
   #:ecosystem-concept
   #:ecological-relationship
   #:trophic-level
   #:biogeochemical-cycle
   #:conservation-concept
   #:population-concept
   #:community-concept

   ;; --- Ecology accessors ---
   #:biome-climate
   #:trophic-position

   ;; =========================================================================
   ;; Anatomy classes
   ;; =========================================================================
   #:tissue-type
   #:epithelial-tissue
   #:connective-tissue
   #:muscle-tissue
   #:nervous-tissue
   #:body-system
   #:organ

   ;; --- Anatomy accessors ---
   #:organ-system

   ;; =========================================================================
   ;; Physiology classes
   ;; =========================================================================
   #:physiological-concept
   #:homeostatic-mechanism
   #:hormone
   #:peptide-hormone
   #:steroid-hormone
   #:amine-hormone
   #:physiological-process
   #:blood-component
   #:receptor-type

   ;; --- Physiology accessors ---
   #:hormone-class
   #:hormone-source
   #:hormone-target

   ;; =========================================================================
   ;; Microbiology classes
   ;; =========================================================================
   #:microorganism
   #:bacterium
   #:virus
   #:fungal-organism
   #:protist
   #:microbial-concept
   #:microbial-metabolism-type
   #:bacterial-structure
   #:viral-structure

   ;; --- Microbiology accessors ---
   #:viral-genome-type
   #:capsid-shape

   ;; =========================================================================
   ;; Plant biology classes
   ;; =========================================================================
   #:plant-tissue
   #:plant-organ
   #:plant-hormone
   #:tropism
   #:plant-reproduction-concept
   #:photosynthesis-variant
   #:plant-cell-structure

   ;; =========================================================================
   ;; Immunology classes
   ;; =========================================================================
   #:immune-concept
   #:immune-cell-type
   #:antibody-class
   #:immune-response-type
   #:immune-barrier
   #:cytokine
   #:immune-disorder

   ;; =========================================================================
   ;; Neuroscience classes
   ;; =========================================================================
   #:neuron-type
   #:neurotransmitter
   #:brain-region
   #:neural-process
   #:sensory-system

   ;; --- Neuroscience accessors ---
   #:neurotransmitter-class
   #:neurotransmitter-action

   ;; =========================================================================
   ;; Developmental biology classes
   ;; =========================================================================
   #:developmental-stage
   #:germ-layer
   #:morphogenetic-process
   #:stem-cell-type
   #:model-organism
   #:developmental-signaling

   ;; --- Developmental biology accessors ---
   #:stage-order
   #:stem-cell-potency
   #:organism-common-name
   #:organism-species

   ;; =========================================================================
   ;; Initialization
   ;; =========================================================================
   #:initialize-biology))

(defpackage #:whole-world.computation
  (:use #:cl #:whole-world.core)
  (:import-from #:whole-world.chemistry
   #:initialize-chemistry)
  (:import-from #:whole-world.biology
   #:initialize-biology)
  (:export
   ;; =========================================================================
   ;; Architecture classes
   ;; =========================================================================
   #:cpu-architecture
   #:cisc-architecture
   #:risc-architecture
   #:vliw-architecture
   #:memory-type
   #:storage-type
   #:bus-type
   #:gpu-architecture
   #:instruction-set
   #:arch-bit-width
   #:arch-vendor

   ;; =========================================================================
   ;; Operating system classes
   ;; =========================================================================
   #:kernel-type
   #:monolithic-kernel
   #:microkernel
   #:hybrid-kernel
   #:process-concept
   #:thread-concept
   #:scheduling-algorithm
   #:memory-management-concept
   #:file-system-type
   #:ipc-mechanism

   ;; =========================================================================
   ;; Networking classes
   ;; =========================================================================
   #:network-layer
   #:osi-layer
   #:tcpip-layer
   #:network-protocol
   #:transport-protocol
   #:application-protocol
   #:routing-protocol
   #:network-device
   #:addressing-concept
   #:osi-layer-number
   #:protocol-port

   ;; =========================================================================
   ;; Programming classes
   ;; =========================================================================
   #:programming-paradigm
   #:programming-language
   #:compiled-language
   #:interpreted-language
   #:jit-compiled-language
   #:data-structure
   #:algorithm-class
   #:compiler-concept
   #:type-system-concept
   #:lang-paradigm
   #:lang-year

   ;; =========================================================================
   ;; Database classes
   ;; =========================================================================
   #:database-model
   #:relational-database
   #:nosql-database
   #:document-database
   #:key-value-store
   #:column-family-store
   #:graph-database
   #:database-concept
   #:normalization-form
   #:index-type

   ;; =========================================================================
   ;; Distributed systems classes
   ;; =========================================================================
   #:distributed-concept
   #:consensus-algorithm
   #:replication-strategy
   #:service-architecture
   #:microservice-pattern
   #:serverless-concept
   #:cloud-service-model

   ;; =========================================================================
   ;; Cryptography classes
   ;; =========================================================================
   #:cryptographic-primitive
   #:symmetric-cipher
   #:block-cipher
   #:stream-cipher
   #:asymmetric-cipher
   #:cryptographic-hash
   #:message-authentication
   #:key-exchange-protocol
   #:public-key-infrastructure
   #:digital-signature-scheme
   #:cryptographic-protocol
   #:cipher-key-length

   ;; =========================================================================
   ;; Software engineering classes
   ;; =========================================================================
   #:design-pattern
   #:creational-pattern
   #:structural-pattern
   #:behavioral-pattern
   #:sdlc-phase
   #:testing-type
   #:devops-practice
   #:version-control-concept
   #:sdlc-phase-order

   ;; =========================================================================
   ;; Threat classes
   ;; =========================================================================
   #:threat-actor
   #:malware-type
   #:file-infector
   #:trojan-type
   #:rootkit-type
   #:ransomware-type
   #:spyware-type
   #:attack-vector
   #:kill-chain-phase
   #:actor-motivation
   #:kill-chain-phase-order

   ;; =========================================================================
   ;; Network security classes
   ;; =========================================================================
   #:network-security-control
   #:firewall-type
   #:ids-ips-type
   #:vpn-type
   #:network-attack-type
   #:denial-of-service-type
   #:interception-attack
   #:network-security-concept

   ;; =========================================================================
   ;; Application security classes
   ;; =========================================================================
   #:web-vulnerability
   #:injection-type
   #:xss-type
   #:auth-vulnerability
   #:application-security-control
   #:secure-coding-practice
   #:owasp-category
   #:vuln-cvss-range
   #:owasp-rank-number

   ;; =========================================================================
   ;; System security classes
   ;; =========================================================================
   #:access-control-model
   #:system-hardening-concept
   #:isolation-mechanism
   #:privilege-escalation-type
   #:vulnerability-class
   #:security-policy-concept

   ;; =========================================================================
   ;; Defensive security classes
   ;; =========================================================================
   #:incident-response-phase
   #:forensics-concept
   #:siem-concept
   #:soc-role
   #:threat-intelligence-concept
   #:monitoring-technique
   #:log-source-type
   #:detection-technique
   #:ir-phase-order

   ;; =========================================================================
   ;; Offensive security classes
   ;; =========================================================================
   #:pentest-phase
   #:red-team-concept
   #:vulnerability-assessment-type
   #:exploit-category
   #:bug-bounty-concept
   #:offensive-tool-type
   #:pentest-phase-order

   ;; =========================================================================
   ;; Identity & access classes
   ;; =========================================================================
   #:authentication-method
   #:password-based-auth
   #:biometric-auth
   #:token-based-auth
   #:authorization-model
   #:identity-federation-protocol
   #:zero-trust-concept
   #:auth-factor-type

   ;; =========================================================================
   ;; Security frameworks classes
   ;; =========================================================================
   #:security-framework
   #:nist-function
   #:mitre-tactic
   #:cis-control
   #:compliance-standard
   #:security-maturity-model
   #:security-audit-concept
   #:risk-management-concept
   #:mitre-tactic-id
   #:nist-function-order

   ;; =========================================================================
   ;; Initialization
   ;; =========================================================================
   #:initialize-computation))

(defpackage #:whole-world.physics
  (:use #:cl #:whole-world.core)
  (:import-from #:whole-world.chemistry
   ;; Particles (for cross-domain force-mediation edges)
   #:*photon* #:*gluon* #:*w-plus-boson* #:*z-boson*
   #:*electron* #:*proton* #:*neutron*
   #:*up-quark* #:*down-quark*
   ;; States of matter (for statistical mechanics links)
   #:*gas* #:*solid* #:*bose-einstein-condensate*
   ;; Chemical bonds (for EM force links)
   #:*single-covalent-bond* #:*ionic-bond-node* #:*metallic-bond-node* #:*hydrogen-bond*
   ;; Electrochemistry (for EM links)
   #:*galvanic-cell* #:*electrolytic-cell*
   ;; Nuclear reactions (for cross-domain links)
   #:*nuclear-fission-node* #:*nuclear-fusion-node* #:*radioactive-decay-node*
   ;; Spectroscopy (for EM spectrum links)
   #:*infrared-spectroscopy* #:*uv-vis-spectroscopy*
   #:*x-ray-crystallography* #:*nmr-spectroscopy*
   ;; Crystal structures / condensed matter (for band theory links)
   #:*band-theory* #:*semiconductor-concept*
   ;; Chemistry laws (for cross-domain links)
   #:*first-law* #:*second-law* #:*third-law*
   #:*pauli-exclusion* #:*heisenberg-uncertainty* #:*aufbau-principle*
   ;; Initialization
   #:initialize-chemistry)
  (:import-from #:whole-world.biology
   #:initialize-biology)
  (:import-from #:whole-world.computation
   #:initialize-computation)
  (:export
   ;; =========================================================================
   ;; Physical quantity / law / constant / unit classes
   ;; =========================================================================
   #:physical-quantity
   #:quantity-symbol
   #:quantity-unit
   #:physical-law
   #:law-formula
   #:physical-constant
   #:constant-value
   #:constant-unit
   #:constant-symbol
   #:physical-unit
   #:unit-symbol
   #:unit-dimension
   #:si-base-unit
   #:si-derived-unit
   #:unit-derivation

   ;; =========================================================================
   ;; Mechanics classes
   ;; =========================================================================
   #:mechanical-concept
   #:force-type
   #:fundamental-force
   #:mediator-particle
   #:relative-strength
   #:effective-range
   #:contact-force
   #:non-contact-force
   #:energy-type
   #:conservation-law
   #:motion-type
   #:simple-machine

   ;; =========================================================================
   ;; Waves & oscillations classes
   ;; =========================================================================
   #:wave-type
   #:mechanical-wave
   #:electromagnetic-wave-type
   #:wavelength-range
   #:frequency-range
   #:matter-wave
   #:wave-phenomenon
   #:oscillation-type

   ;; =========================================================================
   ;; Thermodynamics classes
   ;; =========================================================================
   #:thermodynamic-physics-concept
   #:heat-engine-type
   #:engine-efficiency
   #:statistical-mechanics-concept

   ;; =========================================================================
   ;; Electromagnetism classes
   ;; =========================================================================
   #:em-concept
   #:field-type
   #:circuit-element
   #:circuit-symbol
   #:maxwell-equation
   #:em-induction-concept

   ;; =========================================================================
   ;; Optics classes
   ;; =========================================================================
   #:optical-concept
   #:optical-phenomenon
   #:optical-instrument
   #:lens-type
   #:mirror-type
   #:laser-type
   #:lasing-medium

   ;; =========================================================================
   ;; Quantum mechanics classes
   ;; =========================================================================
   #:quantum-concept
   #:quantum-number-type
   #:qn-symbol
   #:qn-allowed-values
   #:quantum-effect
   #:quantum-model
   #:qm-interpretation

   ;; =========================================================================
   ;; Nuclear & particle physics classes
   ;; =========================================================================
   #:nuclear-concept
   #:decay-mode
   #:nuclear-reaction-type
   #:fundamental-interaction
   #:interaction-mediator
   #:interaction-relative-strength
   #:interaction-range
   #:standard-model-concept

   ;; =========================================================================
   ;; Relativity classes
   ;; =========================================================================
   #:relativity-concept
   #:relativistic-effect
   #:spacetime-concept
   #:gr-concept

   ;; =========================================================================
   ;; Astrophysics classes
   ;; =========================================================================
   #:celestial-object
   #:star-type
   #:planet-type
   #:galaxy-type
   #:nebula-type
   #:compact-object
   #:stellar-evolution-stage
   #:stage-order
   #:cosmological-concept
   #:spectral-class
   #:temperature-range
   #:spectral-color

   ;; =========================================================================
   ;; Fluid mechanics classes
   ;; =========================================================================
   #:fluid-concept
   #:fluid-flow-type
   #:fluid-property
   #:fluid-dynamics-law

   ;; =========================================================================
   ;; Condensed matter classes
   ;; =========================================================================
   #:condensed-matter-concept
   #:band-structure-type
   #:semiconductor-type
   #:magnetic-material-type
   #:superconductor-type
   #:nanomaterial-type

   ;; =========================================================================
   ;; Lookup functions
   ;; =========================================================================
   #:find-constant-by-symbol

   ;; =========================================================================
   ;; Initialization
   ;; =========================================================================
   #:initialize-physics))

(defpackage #:whole-world.mathematics
  (:use #:cl #:whole-world.core)
  (:import-from #:whole-world.chemistry
   ;; Thermodynamic equations (for cross-domain edges)
   #:*gibbs-free-energy* #:*helmholtz-free-energy*
   #:*clausius-clapeyron-equation* #:*vant-hoff-equation*
   #:*boltzmann-entropy-equation*
   ;; Kinetics (for differential equation links)
   #:*first-order-reaction* #:*second-order-reaction*
   #:*reaction-rate* #:*michaelis-menten-kinetics* #:*autocatalysis*
   ;; Crystal structures (for symmetry group links)
   #:*cubic-system* #:*hexagonal-system* #:*bravais-lattice*
   ;; Laws (for symmetry/combinatorics links)
   #:*woodward-hoffmann-rules* #:*le-bel-vant-hoff*
   #:*law-conservation-mass*
   ;; Kinetics / exponential (for exponential distribution links)
   #:*arrhenius-equation* #:*half-life-concept* #:*radioactive-decay-node*
   ;; Spectroscopy (for complex number links)
   #:*impedance-spectroscopy*
   ;; Initialization
   #:initialize-chemistry)
  (:import-from #:whole-world.biology
   ;; Population dynamics
   #:*exponential-growth* #:*logistic-growth*
   ;; Genetics / probability
   #:*hardy-weinberg-principle* #:*hardy-weinberg-equilibrium*
   #:*genetic-drift-concept* #:*genetic-drift-mechanism*
   #:*allele-frequency* #:*polygenic-inheritance*
   #:*mendels-laws*
   ;; Phylogenetics / graph theory
   #:*phylogenetic-tree* #:*food-web* #:*cladistics-concept*
   ;; Information theory
   #:*species-diversity*
   ;; Neuroscience
   #:*action-potential*
   ;; Molecular evolution
   #:*molecular-clock*
   ;; Genetic code
   #:*genetic-code-concept*
   ;; Initialization
   #:initialize-biology)
  (:import-from #:whole-world.computation
   ;; Graph algorithms
   #:*graph-structure* #:*graph-algorithm* #:*ospf-protocol*
   ;; Cryptography (number theory links)
   #:*rsa-cipher* #:*elliptic-curve-crypto* #:*diffie-hellman-exchange*
   #:*dsa-algorithm* #:*elgamal-cipher* #:*secret-sharing-scheme*
   ;; String algorithms (automata links)
   #:*string-matching-algorithm*
   ;; Data structures (Boolean algebra links)
   #:*bitmap-index*
   ;; ML and probabilistic (probability links)
   #:*machine-learning-algorithm* #:*bloom-filter*
   ;; Optimization links
   #:*dynamic-programming* #:*greedy-algorithm* #:*query-optimization*
   ;; Information theory links
   #:*compression-algorithm*
   ;; Functional programming (category theory links)
   #:*functional-paradigm* #:*type-inference*
   ;; Divide and conquer / sorting (recurrence links)
   #:*divide-and-conquer* #:*sorting-algorithm*
   ;; Distributed clocks (order theory links)
   #:*vector-clock* #:*lamport-clock*
   ;; Database theory (relational algebra links)
   #:*sql-language-concept* #:*first-normal-form*
   ;; Complexity / algorithms
   #:*backtracking-algorithm* #:*hashing-algorithm*
   ;; Polynomial algebra / crypto
   #:*poly1305-mac* #:*gcm-mode*
   ;; Initialization
   #:initialize-computation)
  (:import-from #:whole-world.physics
   ;; Differential equations targets
   #:*schrodinger-equation* #:*navier-stokes-equations*
   #:*wave-equation* #:*einstein-field-equations*
   ;; Oscillations
   #:*simple-harmonic-oscillation* #:*damped-oscillation*
   #:*forced-oscillation* #:*coupled-oscillation*
   ;; Maxwell's equations
   #:*gauss-law-electric* #:*gauss-law-magnetic*
   #:*faradays-law-maxwell* #:*ampere-maxwell-law*
   #:*lorentz-force-law* #:*biot-savart-law*
   ;; Symmetry / particle physics
   #:*standard-model* #:*electroweak-unification* #:*supersymmetry*
   #:*bloch-theorem* #:*brillouin-zone* #:*spin-statistics-theorem*
   ;; Relativity / differential geometry
   #:*metric-tensor* #:*geodesic* #:*spacetime-curvature*
   #:*schwarzschild-metric* #:*lorentz-transformation*
   ;; Quantum mechanics
   #:*heisenberg-matrix-mechanics* #:*quantum-superposition* #:*born-rule*
   ;; Statistical mechanics distributions
   #:*maxwell-boltzmann-distribution* #:*fermi-dirac-distribution*
   #:*bose-einstein-distribution* #:*partition-function*
   ;; Wave phenomena
   #:*diffraction-phenomenon* #:*interference-phenomenon*
   #:*large-scale-structure*
   ;; Initialization
   #:initialize-physics)
  (:export
   ;; =========================================================================
   ;; Foundations & Logic classes
   ;; =========================================================================
   #:mathematical-concept
   #:axiom-system
   #:proof-technique
   #:logical-concept
   #:set-theory-concept

   ;; =========================================================================
   ;; Algebra classes
   ;; =========================================================================
   #:algebraic-structure
   #:group-type
   #:ring-type
   #:field-type-math
   #:linear-algebra-concept
   #:algebraic-theorem

   ;; =========================================================================
   ;; Analysis classes
   ;; =========================================================================
   #:analysis-concept
   #:calculus-concept
   #:real-analysis-concept
   #:complex-analysis-concept
   #:functional-analysis-concept
   #:measure-theory-concept

   ;; =========================================================================
   ;; Geometry classes
   ;; =========================================================================
   #:geometry-concept
   #:euclidean-geometry-concept
   #:non-euclidean-geometry
   #:differential-geometry-concept
   #:algebraic-geometry-concept
   #:geometric-object

   ;; =========================================================================
   ;; Topology classes
   ;; =========================================================================
   #:topology-concept
   #:algebraic-topology-concept
   #:topological-invariant
   #:topological-space-type

   ;; =========================================================================
   ;; Number Theory classes
   ;; =========================================================================
   #:number-theory-concept
   #:number-type
   #:prime-concept
   #:diophantine-concept
   #:number-theory-theorem

   ;; =========================================================================
   ;; Discrete Mathematics classes
   ;; =========================================================================
   #:combinatorics-concept
   #:graph-theory-concept
   #:order-theory-concept
   #:automata-theory-concept
   #:boolean-algebra-concept

   ;; =========================================================================
   ;; Probability & Statistics classes
   ;; =========================================================================
   #:probability-concept
   #:probability-distribution
   #:stochastic-process
   #:statistical-concept
   #:statistical-method
   #:information-theory-concept

   ;; =========================================================================
   ;; Differential Equations classes
   ;; =========================================================================
   #:ode-concept
   #:pde-concept
   #:dynamical-system-concept
   #:chaos-theory-concept

   ;; =========================================================================
   ;; Applied Mathematics classes
   ;; =========================================================================
   #:optimization-concept
   #:numerical-method
   #:transform-type
   #:game-theory-concept

   ;; =========================================================================
   ;; Category Theory classes
   ;; =========================================================================
   #:category-theory-concept
   #:categorical-construction
   #:categorical-adjunction

   ;; =========================================================================
   ;; Initialization
   ;; =========================================================================
   #:initialize-mathematics))

(defpackage #:whole-world.philosophy
  (:use #:cl #:whole-world.core)
  (:import-from #:whole-world.chemistry
   ;; Thermodynamics (for emergence/reduction edges)
   #:*gibbs-free-energy* #:*boltzmann-entropy-equation* #:*entropy-quantity*
   ;; Laws (for natural kinds edges)
   #:*law-conservation-mass*
   ;; Kinetics (for philosophy of chemistry edges)
   #:*arrhenius-equation*
   ;; Initialization
   #:initialize-chemistry)
  (:import-from #:whole-world.biology
   ;; Evolution (for teleology/natural kinds edges)
   #:*natural-selection* #:*evolution-concept* #:*adaptation-concept*
   ;; Speciation (for natural kinds edges)
   #:*allopatric-speciation* #:*sympatric-speciation*
   ;; Neuroscience (for consciousness edges)
   #:*action-potential* #:*neuroplasticity* #:*synaptic-transmission*
   ;; Neurotransmitters (for mental states edges)
   #:*dopamine-nt* #:*serotonin-nt*
   ;; Developmental biology (for bioethics edges)
   #:*embryonic-stem-cell* #:*zygote-stage* #:*organogenesis-stage*
   ;; Genetics (for bioethics edges)
   #:*genetic-code-concept* #:*gene-concept*
   ;; Molecular biology (for reductionism edges)
   #:*central-dogma*
   ;; Ecology (for environmental ethics edges)
   #:*biodiversity-concept* #:*extinction-concept* #:*ecosystem-services*
   #:*sustainability-concept* #:*conservation-genetics*
   ;; Initialization
   #:initialize-biology)
  (:import-from #:whole-world.computation
   ;; AI (for philosophy of mind edges)
   #:*machine-learning-algorithm*
   ;; Cryptography (for privacy edges)
   #:*symmetric-encryption-concept* #:*asymmetric-encryption-concept*
   #:*homomorphic-encryption*
   ;; Distributed consensus (for social choice edges)
   #:*paxos-algorithm* #:*raft-algorithm* #:*proof-of-work-consensus*
   ;; Security (for technology ethics edges)
   #:*threat-modeling-concept* #:*vulnerability-scanner-tool*
   ;; Algorithms (for epistemology edges)
   #:*sorting-algorithm* #:*graph-algorithm* #:*dynamic-programming*
   ;; Initialization
   #:initialize-computation)
  (:import-from #:whole-world.physics
   ;; QM interpretations (for realism debates)
   #:*copenhagen-interpretation* #:*many-worlds-interpretation*
   #:*pilot-wave-theory* #:*decoherence-interpretation*
   ;; QM effects (for determinism/consciousness edges)
   #:*uncertainty-principle* #:*quantum-superposition*
   #:*quantum-entanglement* #:*quantum-decoherence*
   ;; QM concepts
   #:*wave-particle-duality* #:*born-rule*
   ;; Spacetime and time (for philosophy of time edges)
   #:*spacetime* #:*time-dilation* #:*light-cone*
   #:*arrow-of-time* #:*minkowski-spacetime*
   ;; Relativity
   #:*einstein-field-equations*
   ;; Reductionism/emergence targets
   #:*standard-model* #:*entropy-physics* #:*second-law-physics*
   ;; Unification theories
   #:*grand-unified-theory* #:*string-theory-concept* #:*supersymmetry*
   ;; Initialization
   #:initialize-physics)
  (:import-from #:whole-world.mathematics
   ;; Logic & foundations (for philosophy of logic edges)
   #:*propositional-logic* #:*predicate-logic* #:*modal-logic*
   #:*completeness-theorem* #:*incompleteness-theorems*
   #:*decidability-concept* #:*consistency-concept*
   ;; Set theory (for ontology edges)
   #:*zfc-axioms* #:*axiom-of-choice* #:*continuum-hypothesis*
   #:*set-concept* #:*cardinality-concept*
   ;; Proof (for reasoning edges)
   #:*direct-proof* #:*proof-by-contradiction* #:*diagonal-argument*
   ;; Game theory (for ethics/political edges)
   #:*nash-equilibrium* #:*prisoners-dilemma*
   #:*zero-sum-game* #:*cooperative-game*
   ;; Probability (for epistemology edges)
   #:*bayes-theorem* #:*probability-axioms* #:*conditional-probability*
   ;; Category theory (for structuralism edges)
   #:*category-concept* #:*functor-concept*
   ;; Initialization
   #:initialize-mathematics)
  (:export
   ;; =========================================================================
   ;; Metaphysics classes
   ;; =========================================================================
   #:metaphysical-concept
   #:ontological-position
   #:substance-theory
   #:causation-theory
   #:identity-theory-metaph
   #:temporal-concept

   ;; =========================================================================
   ;; Epistemology classes
   ;; =========================================================================
   #:epistemological-concept
   #:knowledge-theory
   #:truth-theory
   #:justification-theory
   #:skeptical-position

   ;; =========================================================================
   ;; Ethics classes
   ;; =========================================================================
   #:ethical-theory
   #:normative-framework
   #:metaethical-position
   #:applied-ethics-topic
   #:moral-concept

   ;; =========================================================================
   ;; Philosophy of Mind classes
   ;; =========================================================================
   #:mind-concept
   #:consciousness-theory
   #:mental-state-type
   #:mind-body-position

   ;; =========================================================================
   ;; Aesthetics classes
   ;; =========================================================================
   #:aesthetic-concept
   #:art-theory
   #:aesthetic-category

   ;; =========================================================================
   ;; Philosophy of Science classes
   ;; =========================================================================
   #:philosophy-of-science-concept
   #:scientific-realism-position
   #:explanation-model
   #:demarcation-criterion

   ;; =========================================================================
   ;; Philosophy of Language classes
   ;; =========================================================================
   #:language-philosophy-concept
   #:meaning-theory
   #:reference-theory

   ;; =========================================================================
   ;; Political Philosophy classes
   ;; =========================================================================
   #:political-concept
   #:justice-theory
   #:political-system-type
   #:social-contract-theory

   ;; =========================================================================
   ;; Logic & Reasoning classes
   ;; =========================================================================
   #:philosophical-logic-concept
   #:fallacy-type
   #:paradox
   #:argument-form

   ;; =========================================================================
   ;; Traditions classes
   ;; =========================================================================
   #:philosophical-tradition
   #:philosophical-movement

   ;; =========================================================================
   ;; Initialization
   ;; =========================================================================
   #:initialize-philosophy))

(defpackage #:whole-world.economics
  (:use #:cl #:whole-world.core)
  (:import-from #:whole-world.chemistry
   ;; Thermodynamic concepts (for equilibrium/entropy analogies)
   #:*gibbs-free-energy* #:*entropy-quantity*
   ;; Equilibrium (for market equilibrium analogies)
   #:*equilibrium-constant* #:*le-chatelier-principle*
   ;; Initialization
   #:initialize-chemistry)
  (:import-from #:whole-world.biology
   ;; Ecological economics
   #:*carrying-capacity* #:*competition-relationship*
   #:*mutualism* #:*logistic-growth*
   ;; Environmental economics
   #:*sustainability-concept* #:*ecosystem-services*
   #:*biodiversity-concept*
   ;; Initialization
   #:initialize-biology)
  (:import-from #:whole-world.computation
   ;; Algorithms
   #:*sorting-algorithm* #:*graph-algorithm* #:*dynamic-programming*
   ;; Databases & transactions
   #:*distributed-transactions* #:*eventual-consistency* #:*sql-language*
   ;; Machine learning
   #:*machine-learning-algorithm*
   ;; Cryptography & fintech
   #:*symmetric-encryption-concept* #:*asymmetric-encryption-concept*
   #:*proof-of-work-consensus* #:*sha-256-hash*
   ;; Distributed systems
   #:*gossip-protocol* #:*cap-theorem* #:*api-gateway-pattern*
   ;; Initialization
   #:initialize-computation)
  (:import-from #:whole-world.physics
   ;; Thermodynamic analogies
   #:*entropy-physics* #:*second-law-physics* #:*carnot-engine*
   ;; Conservation & equilibrium
   #:*conservation-of-energy* #:*work-energy-theorem*
   ;; Statistical mechanics
   #:*first-law-physics*
   ;; Initialization
   #:initialize-physics)
  (:import-from #:whole-world.mathematics
   ;; Game theory
   #:*nash-equilibrium* #:*prisoners-dilemma* #:*zero-sum-game*
   #:*cooperative-game* #:*auction-theory*
   ;; Optimization
   #:*linear-programming* #:*convex-optimization* #:*optimal-control*
   ;; Probability & statistics
   #:*expected-value* #:*variance-concept* #:*normal-distribution*
   #:*bayes-theorem* #:*conditional-probability*
   #:*poisson-distribution* #:*exponential-distribution*
   #:*hypothesis-testing* #:*regression-concept*
   ;; Stochastic processes
   #:*brownian-motion* #:*martingale-concept* #:*markov-chain*
   ;; Dynamical systems
   #:*fixed-point-dynamics* #:*bifurcation-concept*
   ;; Initialization
   #:initialize-mathematics)
  (:import-from #:whole-world.philosophy
   ;; Justice & distribution
   #:*distributive-justice* #:*rawlsian-justice*
   #:*veil-of-ignorance* #:*difference-principle*
   ;; Political systems
   #:*libertarianism-political* #:*socialism-concept*
   #:*communism-concept* #:*liberal-democracy*
   ;; Ethics
   #:*utilitarianism* #:*contractualism* #:*moral-realism*
   #:*act-utilitarianism*
   ;; Liberty
   #:*negative-liberty* #:*positive-liberty*
   ;; Social epistemology
   #:*social-epistemology*
   ;; Rationality
   #:*rationalism-tradition*
   ;; Initialization
   #:initialize-philosophy)
  (:export
   ;; =========================================================================
   ;; Microeconomics classes
   ;; =========================================================================
   #:microeconomic-concept
   #:market-structure
   #:consumer-theory-concept
   #:production-concept
   #:welfare-concept

   ;; =========================================================================
   ;; Macroeconomics classes
   ;; =========================================================================
   #:macroeconomic-concept
   #:aggregate-measure
   #:policy-instrument
   #:growth-model
   #:business-cycle-concept

   ;; =========================================================================
   ;; Financial economics classes
   ;; =========================================================================
   #:financial-concept
   #:asset-pricing-model
   #:financial-instrument
   #:risk-concept
   #:banking-concept

   ;; =========================================================================
   ;; Game theory (economics) classes
   ;; =========================================================================
   #:game-theory-econ-concept
   #:mechanism-design-concept
   #:auction-concept
   #:bargaining-concept

   ;; =========================================================================
   ;; International economics classes
   ;; =========================================================================
   #:international-econ-concept
   #:trade-theory
   #:exchange-rate-concept
   #:trade-policy-concept

   ;; =========================================================================
   ;; Labor economics classes
   ;; =========================================================================
   #:labor-concept
   #:wage-theory
   #:human-capital-concept
   #:labor-market-concept

   ;; =========================================================================
   ;; Public economics classes
   ;; =========================================================================
   #:public-econ-concept
   #:public-good-concept
   #:externality-concept
   #:taxation-concept
   #:social-choice-concept

   ;; =========================================================================
   ;; Development economics classes
   ;; =========================================================================
   #:development-concept
   #:poverty-concept
   #:inequality-concept
   #:institutional-concept

   ;; =========================================================================
   ;; Behavioral economics classes
   ;; =========================================================================
   #:behavioral-econ-concept
   #:cognitive-bias-econ
   #:decision-theory-concept
   #:nudge-concept

   ;; =========================================================================
   ;; Economic history & thought classes
   ;; =========================================================================
   #:economic-school
   #:economic-system
   #:economic-event

   ;; =========================================================================
   ;; Econometrics classes
   ;; =========================================================================
   #:econometric-concept
   #:causal-inference-concept
   #:time-series-econ-concept

   ;; =========================================================================
   ;; Initialization
   ;; =========================================================================
   #:initialize-economics
   #:initialize-all))
