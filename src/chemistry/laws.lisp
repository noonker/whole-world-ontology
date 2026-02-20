;;;; laws.lisp — Fundamental chemical laws, principles, and rules

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Classes
;;; ===========================================================================

(defclass chemical-law (ontology-node) ()
  (:documentation "A fundamental law of chemistry."))

(defclass chemical-principle (ontology-node) ()
  (:documentation "A guiding principle or rule in chemistry."))

(defclass periodic-trend (ontology-node)
  ((direction-across :initarg :across :accessor trend-across-period :initform nil
    :documentation "Trend moving left-to-right across a period.")
   (direction-down :initarg :down :accessor trend-down-group :initform nil
    :documentation "Trend moving top-to-bottom down a group."))
  (:documentation "A trend observed across the periodic table."))

;;; ===========================================================================
;;; Fundamental chemical laws
;;; ===========================================================================

(defnode *law-conservation-mass* chemical-law
  :name "Law of conservation of mass"
  :description "Mass is neither created nor destroyed in a chemical reaction. Total mass of
reactants equals total mass of products. (Lavoisier, 1789). Foundation of stoichiometry.")

(defnode *law-definite-proportions* chemical-law
  :name "Law of definite proportions"
  :description "A given chemical compound always contains the same elements in the same
proportions by mass, regardless of source or method of preparation. (Proust, 1799).")

(defnode *law-multiple-proportions* chemical-law
  :name "Law of multiple proportions"
  :description "When two elements form more than one compound, the ratios of masses of one
element that combine with a fixed mass of the other are small whole numbers. (Dalton, 1803).")

(defnode *law-combining-volumes* chemical-law
  :name "Gay-Lussac's law of combining volumes"
  :description "At constant T and P, volumes of reacting gases and gaseous products are in
small whole-number ratios. Led to Avogadro's hypothesis.")

(defnode *avogadros-law* chemical-law
  :name "Avogadro's law"
  :description "Equal volumes of gases at the same T and P contain equal numbers of molecules.
V ∝ n at constant T, P. NA = 6.022 × 10^23 mol^-1.")

(defnode *daltons-law* chemical-law
  :name "Dalton's law of partial pressures"
  :description "Total pressure of a gas mixture equals the sum of partial pressures.
Ptotal = P1 + P2 + ... + Pn. Each gas behaves independently.")

(defnode *boyles-law* chemical-law
  :name "Boyle's law"
  :description "At constant temperature, the volume of a gas is inversely proportional to
its pressure. PV = constant. P1V1 = P2V2.")

(defnode *charles-law* chemical-law
  :name "Charles's law"
  :description "At constant pressure, the volume of a gas is directly proportional to its
absolute temperature. V/T = constant. V1/T1 = V2/T2.")

(defnode *grahams-law* chemical-law
  :name "Graham's law of effusion"
  :description "Rate of effusion of a gas is inversely proportional to the square root of its
molar mass. r1/r2 = √(M2/M1). Lighter gases effuse faster.")

(defnode *faradays-laws* chemical-law
  :name "Faraday's laws of electrolysis"
  :description "1st: Mass deposited ∝ charge passed. 2nd: Mass deposited ∝ equivalent weight.
m = (MIt)/(nF). Links electricity to stoichiometry.")

(defnode *law-mass-action* chemical-law
  :name "Law of mass action"
  :description "Rate of a reaction is proportional to the product of active masses (concentrations)
of reactants raised to stoichiometric powers. Basis of equilibrium constant expression.
(Guldberg & Waage, 1864).")

;;; ===========================================================================
;;; Chemical principles and rules
;;; ===========================================================================

(defnode *le-chatelier-principle* chemical-principle
  :name "Le Chatelier's principle"
  :description "If a system at equilibrium is subjected to a change in concentration, temperature,
or pressure, the equilibrium shifts to counteract the change. Predicts direction of equilibrium shift.")

(defnode *aufbau-principle* chemical-principle
  :name "Aufbau principle"
  :description "Electrons fill orbitals starting from the lowest energy. Filling order:
1s, 2s, 2p, 3s, 3p, 4s, 3d, 4p, 5s, 4d, ... (Madelung's rule). Explains periodic table structure.")

(defnode *pauli-exclusion* chemical-principle
  :name "Pauli exclusion principle"
  :description "No two electrons in an atom can have the same four quantum numbers.
Consequence: maximum 2 electrons per orbital (with opposite spins).")

(defnode *hunds-rule* chemical-principle
  :name "Hund's rule"
  :description "Electrons fill degenerate orbitals singly (with parallel spins) before pairing.
Maximizes total spin. Explains paramagnetism of O2 and many transition metal ions.")

(defnode *heisenberg-uncertainty* chemical-principle
  :name "Heisenberg uncertainty principle"
  :description "It is impossible to simultaneously know both the exact position and momentum
of a particle. Δx·Δp ≥ ℏ/2. Fundamental limit, not a measurement limitation.")

(defnode *octet-rule* chemical-principle
  :name "Octet rule"
  :description "Atoms tend to gain, lose, or share electrons to achieve 8 electrons in their
valence shell (noble gas configuration). Exceptions: H (duet), B (sextet), expanded octets (d orbitals).")

(defnode *vsepr-theory* chemical-principle
  :name "VSEPR theory"
  :description "Valence Shell Electron Pair Repulsion: electron pairs around a central atom
arrange to minimize repulsion. Predicts molecular geometry: linear, trigonal planar, tetrahedral,
trigonal bipyramidal, octahedral. Lone pairs occupy more space than bonding pairs.")

(defnode *markovnikov-rule* chemical-principle
  :name "Markovnikov's rule"
  :description "In HX addition to an alkene, H adds to the carbon with more H atoms
(less substituted), X to the more substituted carbon. 'The rich get richer.'
Explained by carbocation stability. Anti-Markovnikov: radical addition reverses selectivity.")

(defnode *zaitsev-rule* chemical-principle
  :name "Zaitsev's rule"
  :description "In elimination reactions, the major product is the more substituted
(more stable) alkene. Thermodynamic product control. Hofmann elimination gives opposite selectivity.")

(defnode *le-bel-vant-hoff* chemical-principle
  :name "Le Bel-van 't Hoff rule"
  :description "A carbon atom bonded to four different groups is a stereocenter (chiral center),
giving rise to two enantiomers. n stereocenters → up to 2^n stereoisomers.")

(defnode *woodward-hoffmann-rules* chemical-principle
  :name "Woodward-Hoffmann rules"
  :description "Conservation of orbital symmetry governs pericyclic reactions. Thermal vs.
photochemical reactions have different allowed/forbidden modes (conrotatory vs. disrotatory,
suprafacial vs. antarafacial).")

(defnode *curtin-hammett-principle* chemical-principle
  :name "Curtin-Hammett principle"
  :description "For rapidly interconverting conformers, the product ratio is determined by
the difference in transition state energies, not the conformer populations.")

(defnode *hammonds-postulate* chemical-principle
  :name "Hammond's postulate"
  :description "The transition state of a reaction step resembles the species (reactant or
product) nearest in energy. Exothermic steps: early TS (reactant-like).
Endothermic steps: late TS (product-like).")

(defnode *chatelier-braun* chemical-principle
  :name "Principle of microscopic reversibility"
  :description "At equilibrium, every elementary reaction proceeds at the same rate in both
directions. The mechanism of the forward reaction is the exact reverse of the backward reaction.")

;;; ===========================================================================
;;; Periodic trends
;;; ===========================================================================

(defnode *atomic-radius-trend* periodic-trend
  :name "Atomic radius trend"
  :description "Atomic radius generally decreases across a period (increasing Zeff pulls
electrons closer) and increases down a group (new electron shells)."
  :across "Decreases left→right" :down "Increases top→bottom")

(defnode *ionization-energy-trend* periodic-trend
  :name "Ionization energy trend"
  :description "First ionization energy generally increases across a period (harder to remove
from higher Zeff) and decreases down a group (outer electrons farther from nucleus)."
  :across "Increases left→right" :down "Decreases top→bottom")

(defnode *electronegativity-trend* periodic-trend
  :name "Electronegativity trend"
  :description "Electronegativity generally increases across a period and decreases down a group.
Fluorine is the most electronegative element (χ = 3.98). Francium is the least."
  :across "Increases left→right" :down "Decreases top→bottom")

(defnode *electron-affinity-trend* periodic-trend
  :name "Electron affinity trend"
  :description "Electron affinity (magnitude) generally increases across a period (becomes more
negative/favorable) and decreases down a group. Halogens have most negative EA."
  :across "Becomes more negative left→right" :down "Becomes less negative top→bottom")

(defnode *metallic-character-trend* periodic-trend
  :name "Metallic character trend"
  :description "Metallic character decreases across a period (more nonmetallic) and increases
down a group. Metals in lower-left, nonmetals in upper-right of periodic table."
  :across "Decreases left→right" :down "Increases top→bottom")
