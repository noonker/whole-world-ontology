;;;; whole-world.asd — A whole-world ontology in Common Lisp / CLOS

(asdf:defsystem #:whole-world
  :description "A whole-world ontology using CLOS"
  :version "0.2.0"
  :license "MIT"
  :serial t
  :components
  ((:file "src/packages")
   (:module "src/core"
    :components
    ((:file "ontology")
     (:file "query")))
   (:module "src/chemistry"
    :components
    (;; Foundation: class hierarchy and base data
     (:file "classes")
     (:file "elements")
     (:file "particles")
     (:file "bonds")
     (:file "states")
     (:file "functional-groups")
     (:file "reactions")
     ;; Compounds and derived entities (load after classes & elements)
     (:file "compounds")
     (:file "isotopes")              ; references element vars
     (:file "amino-acids")           ; inherits from organic-compound
     (:file "organic-classes")       ; references functional-group vars
     ;; Physical chemistry domains
     (:file "thermodynamics")
     (:file "kinetics")
     (:file "electrochemistry")
     (:file "acid-base")
     (:file "solutions")
     ;; Analytical, structural, biochemical, laws
     (:file "spectroscopy")
     (:file "crystal-structures")
     (:file "biochemistry")
     (:file "laws")
     ;; Master wiring (must be last)
     (:file "relationships")))
   (:module "src/biology"
    :components
    (;; Foundation: class hierarchy
     (:file "classes")
     ;; Organism classification
     (:file "taxonomy")
     ;; Cell structure and processes
     (:file "cell-biology")
     ;; Molecular-level biology
     (:file "molecular-biology")
     ;; Heredity and gene technology
     (:file "genetics")
     ;; Evolutionary biology
     (:file "evolution")
     ;; Ecosystems and conservation
     (:file "ecology")
     ;; Body structure
     (:file "anatomy")
     ;; Body function
     (:file "physiology")
     ;; Microscopic life
     (:file "microbiology")
     ;; Plant biology
     (:file "plant-biology")
     ;; Immune system
     (:file "immunology")
     ;; Nervous system
     (:file "neuroscience")
     ;; Development and embryology
     (:file "developmental-biology")
     ;; Master wiring (must be last)
     (:file "relationships")))
   (:module "src/computation"
    :components
    (;; Foundation: class hierarchy
     (:file "classes")
     ;; Foundation computation
     (:file "architecture")
     (:file "operating-systems")
     (:file "networking")
     (:file "programming")
     (:file "databases")
     (:file "distributed-systems")
     (:file "cryptography")
     (:file "software-engineering")
     ;; Cybersecurity focus
     (:file "threats")
     (:file "network-security")
     (:file "application-security")
     (:file "system-security")
     (:file "defensive-security")
     (:file "offensive-security")
     (:file "identity-access")
     (:file "security-frameworks")
     ;; Master wiring (must be last)
     (:file "relationships")))
   (:module "src/physics"
    :components
    (;; Foundation: class hierarchy
     (:file "classes")
     ;; Constants and units (no dependencies on other physics files)
     (:file "constants-units")
     ;; Classical mechanics (foundation of physics)
     (:file "mechanics")
     ;; Waves and oscillations (depends on mechanical concepts)
     (:file "waves-oscillations")
     ;; Thermodynamics (builds on energy/conservation from mechanics)
     (:file "thermodynamics")
     ;; Electromagnetism (fields, circuits, Maxwell)
     (:file "electromagnetism")
     ;; Optics (builds on EM waves)
     (:file "optics")
     ;; Quantum mechanics (builds on waves, particles)
     (:file "quantum-mechanics")
     ;; Nuclear and particle physics (builds on QM, forces)
     (:file "nuclear-particle")
     ;; Relativity (builds on mechanics, EM)
     (:file "relativity")
     ;; Astrophysics (integrates many prior concepts)
     (:file "astrophysics")
     ;; Fluid mechanics (extends mechanics)
     (:file "fluid-mechanics")
     ;; Condensed matter (integrates QM, EM, thermo)
     (:file "condensed-matter")
     ;; Master wiring (must be last)
     (:file "relationships")))
   (:module "src/mathematics"
    :components
    (;; Foundation: class hierarchy
     (:file "classes")
     ;; Logic, set theory, proof techniques
     (:file "foundations")
     ;; Abstract algebra and linear algebra
     (:file "algebra")
     ;; Calculus, real/complex analysis, functional analysis, measure theory
     (:file "analysis")
     ;; Euclidean, non-Euclidean, differential, algebraic geometry
     (:file "geometry")
     ;; Point-set topology, algebraic topology, invariants
     (:file "topology")
     ;; Primes, congruences, Diophantine equations
     (:file "number-theory")
     ;; Combinatorics, graph theory, automata, Boolean algebra
     (:file "discrete-math")
     ;; Probability, distributions, stochastic processes, statistics
     (:file "probability-statistics")
     ;; ODEs, PDEs, dynamical systems, chaos
     (:file "differential-equations")
     ;; Optimization, numerical methods, transforms, game theory
     (:file "applied-math")
     ;; Categories, functors, adjunctions, monads
     (:file "category-theory")
     ;; Master wiring (must be last)
     (:file "relationships")))
   (:module "src/philosophy"
    :components
    (;; Foundation: class hierarchy
     (:file "classes")
     ;; Metaphysics: ontology, substance, causation, free will, identity, time
     (:file "metaphysics")
     ;; Epistemology: knowledge, truth, justification, skepticism, perception
     (:file "epistemology")
     ;; Ethics: normative, metaethics, applied ethics, moral concepts
     (:file "ethics")
     ;; Philosophy of mind: consciousness, qualia, mind-body, AI philosophy
     (:file "philosophy-of-mind")
     ;; Aesthetics: art theories, aesthetic categories, applied aesthetics
     (:file "aesthetics")
     ;; Philosophy of science: demarcation, realism, explanation, reduction
     (:file "philosophy-of-science")
     ;; Philosophy of language: meaning, reference, speech acts
     (:file "philosophy-of-language")
     ;; Political philosophy: justice, liberty, social contract, authority
     (:file "political-philosophy")
     ;; Logic and reasoning: philosophical logic, fallacies, paradoxes
     (:file "logic-and-reasoning")
     ;; Traditions: ancient through contemporary movements
     (:file "traditions")
     ;; Master wiring (must be last)
     (:file "relationships")))
   (:module "src/economics"
    :components
    (;; Foundation: class hierarchy
     (:file "classes")
     ;; Microeconomics: supply/demand, consumer theory, production, markets
     (:file "microeconomics")
     ;; Macroeconomics: GDP, policy, growth, business cycles, money
     (:file "macroeconomics")
     ;; Financial economics: asset pricing, portfolios, derivatives, risk, banking
     (:file "financial-economics")
     ;; Game theory: strategic interaction, mechanism design, auctions, bargaining
     (:file "game-theory-econ")
     ;; International economics: trade, exchange rates, balance of payments
     (:file "international-economics")
     ;; Labor economics: wages, human capital, labor markets, institutions
     (:file "labor-economics")
     ;; Public economics: public goods, externalities, taxation, social choice
     (:file "public-economics")
     ;; Development economics: poverty, inequality, growth, institutions
     (:file "development-economics")
     ;; Behavioral economics: bounded rationality, biases, prospect theory, nudges
     (:file "behavioral-economics")
     ;; Economic history: schools, systems, events
     (:file "economic-history")
     ;; Econometrics: estimation, causal inference, time series, panel data
     (:file "econometrics")
     ;; Master wiring (must be last)
     (:file "relationships")))))
