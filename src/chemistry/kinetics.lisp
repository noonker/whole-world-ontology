;;;; kinetics.lisp — Chemical kinetics concepts

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Classes
;;; ===========================================================================

(defclass kinetic-concept (ontology-node) ()
  (:documentation "A concept from chemical kinetics."))

(defclass rate-law-type (kinetic-concept)
  ((order :initarg :order :accessor reaction-order :initform nil
    :documentation "Overall reaction order (integer or keyword)."))
  (:documentation "A type of rate law classified by reaction order."))

(defclass reaction-mechanism-type (kinetic-concept) ()
  (:documentation "A named type of reaction mechanism."))

(defclass catalysis-type (kinetic-concept) ()
  (:documentation "A type of catalysis."))

;;; ===========================================================================
;;; Fundamental kinetics concepts
;;; ===========================================================================

(defnode *reaction-rate* kinetic-concept
  :name "Reaction rate"
  :description "Rate of change of concentration of a reactant or product with time.
r = -d[A]/dt = (1/a) d[product]/dt. Units: mol/(L·s).")

(defnode *rate-constant* kinetic-concept
  :name "Rate constant"
  :description "Proportionality constant k in the rate law. Depends on temperature
via the Arrhenius equation: k = A exp(-Ea/RT). Units vary with reaction order.")

(defnode *rate-law-concept* kinetic-concept
  :name "Rate law"
  :description "Mathematical expression relating reaction rate to concentrations.
rate = k[A]^m[B]^n. Exponents are determined experimentally, not from stoichiometry.")

(defnode *half-life-concept* kinetic-concept
  :name "Half-life"
  :description "Time for reactant concentration to decrease by half.
For first-order: t½ = ln(2)/k = 0.693/k, independent of initial concentration.")

(defnode *transition-state-theory* kinetic-concept
  :name "Transition state theory"
  :description "Reactants form an activated complex (transition state) at the energy maximum
along the reaction coordinate. Rate depends on the partition function of the transition state.")

(defnode *collision-theory* kinetic-concept
  :name "Collision theory"
  :description "Reactions occur when molecules collide with sufficient energy (≥ Ea) and
proper orientation. Rate ∝ collision frequency × fraction with sufficient energy × steric factor.")

(defnode *reaction-coordinate* kinetic-concept
  :name "Reaction coordinate"
  :description "A one-dimensional path representing the progress of a reaction from reactants
through the transition state to products. Energy plotted vs. reaction coordinate gives the energy profile.")

(defnode *pre-exponential-factor* kinetic-concept
  :name "Pre-exponential factor (A)"
  :description "Frequency factor in the Arrhenius equation. Related to collision frequency
and steric factor. Units same as rate constant.")

;;; ===========================================================================
;;; Rate law types by order
;;; ===========================================================================

(defnode *zero-order-reaction* rate-law-type
  :name "Zero-order reaction"
  :description "Rate = k, independent of concentration. [A] = [A]₀ - kt.
t½ = [A]₀/(2k). Often surface-catalyzed or enzyme-saturated reactions."
  :order 0)

(defnode *first-order-reaction* rate-law-type
  :name "First-order reaction"
  :description "Rate = k[A]. ln[A] = ln[A]₀ - kt. t½ = 0.693/k.
Radioactive decay, many unimolecular decompositions."
  :order 1)

(defnode *second-order-reaction* rate-law-type
  :name "Second-order reaction"
  :description "Rate = k[A]² or k[A][B]. 1/[A] = 1/[A]₀ + kt. t½ = 1/(k[A]₀).
Many bimolecular reactions."
  :order 2)

(defnode *pseudo-first-order* rate-law-type
  :name "Pseudo-first-order reaction"
  :description "A second-order reaction where one reactant is in large excess, so its
concentration is effectively constant. rate = k'[A] where k' = k[B]₀."
  :order 1)

(defnode *mixed-order-reaction* rate-law-type
  :name "Mixed/fractional order reaction"
  :description "Reaction with non-integer overall order. Often indicates a complex mechanism
with multiple elementary steps."
  :order nil)

;;; ===========================================================================
;;; Reaction mechanisms
;;; ===========================================================================

(defnode *elementary-reaction* reaction-mechanism-type
  :name "Elementary reaction"
  :description "A single-step reaction occurring in one collision event. The rate law
can be written directly from stoichiometry. Molecularity = number of reactant particles.")

(defnode *unimolecular-reaction* reaction-mechanism-type
  :name "Unimolecular reaction"
  :description "Elementary step involving one molecule. First order. Examples: isomerization,
decomposition. Lindemann mechanism explains pressure dependence.")

(defnode *bimolecular-reaction* reaction-mechanism-type
  :name "Bimolecular reaction"
  :description "Elementary step involving collision of two molecules. Second order.
Most common type of elementary reaction.")

(defnode *termolecular-reaction* reaction-mechanism-type
  :name "Termolecular reaction"
  :description "Elementary step involving simultaneous collision of three molecules.
Extremely rare; most 'termolecular' reactions proceed via two bimolecular steps.")

(defnode *chain-reaction-mechanism* reaction-mechanism-type
  :name "Chain reaction"
  :description "Mechanism with initiation, propagation, and termination steps involving
reactive intermediates (radicals). Examples: combustion, polymerization, H2 + Cl2.")

(defnode *sn1-mechanism* reaction-mechanism-type
  :name "SN1 mechanism"
  :description "Unimolecular nucleophilic substitution. Two steps: (1) leaving group departs
forming carbocation, (2) nucleophile attacks. Rate = k[substrate]. Racemization.")

(defnode *sn2-mechanism* reaction-mechanism-type
  :name "SN2 mechanism"
  :description "Bimolecular nucleophilic substitution. Concerted backside attack.
Rate = k[substrate][nucleophile]. Inversion of configuration (Walden inversion).")

(defnode *e1-mechanism* reaction-mechanism-type
  :name "E1 mechanism"
  :description "Unimolecular elimination. Two steps: (1) leaving group departs forming carbocation,
(2) base removes proton. Zaitsev's rule favors more substituted alkene.")

(defnode *e2-mechanism* reaction-mechanism-type
  :name "E2 mechanism"
  :description "Bimolecular elimination. Concerted: base removes proton while leaving group
departs. Anti-periplanar geometry required. Rate = k[substrate][base].")

(defnode *electrophilic-aromatic-sub* reaction-mechanism-type
  :name "Electrophilic aromatic substitution"
  :description "Aromatic ring attacks electrophile; forms arenium ion intermediate then
loses H+. Includes halogenation, nitration, sulfonation, Friedel-Crafts.")

(defnode *nucleophilic-aromatic-sub* reaction-mechanism-type
  :name "Nucleophilic aromatic substitution"
  :description "Nucleophile attacks electron-poor aromatic ring (requires electron-withdrawing groups).
Addition-elimination (Meisenheimer complex) or elimination-addition (benzyne).")

(defnode *radical-mechanism* reaction-mechanism-type
  :name "Radical mechanism"
  :description "Involves homolytic bond cleavage and radical intermediates. Initiation (radical
formation), propagation (chain-carrying steps), termination (radical combination).")

(defnode *concerted-mechanism* reaction-mechanism-type
  :name "Concerted (pericyclic) mechanism"
  :description "Single step with cyclic transition state. No intermediates. Includes Diels-Alder,
Cope/Claisen rearrangements, electrocyclic reactions. Governed by Woodward-Hoffmann rules.")

;;; ===========================================================================
;;; Catalysis types
;;; ===========================================================================

(defnode *homogeneous-catalysis* catalysis-type
  :name "Homogeneous catalysis"
  :description "Catalyst in the same phase as reactants. Examples: acid catalysis, enzyme
catalysis in solution, transition-metal complex catalysis (Wilkinson's, Grubbs).")

(defnode *heterogeneous-catalysis* catalysis-type
  :name "Heterogeneous catalysis"
  :description "Catalyst in a different phase from reactants (typically solid catalyst, gas/liquid
reactants). Steps: adsorption, surface reaction, desorption. Haber process, catalytic converters.")

(defnode *enzyme-catalysis* catalysis-type
  :name "Enzyme catalysis"
  :description "Biological catalysis by proteins. Michaelis-Menten kinetics: v = Vmax[S]/(Km + [S]).
Extraordinary specificity and rate enhancement (up to 10^17-fold).")

(defnode *acid-catalysis-type* catalysis-type
  :name "Acid catalysis"
  :description "Proton donation from an acid accelerates the reaction. Specific acid catalysis
depends on [H+]; general acid catalysis involves proton transfer in the rate-determining step.")

(defnode *base-catalysis-type* catalysis-type
  :name "Base catalysis"
  :description "Proton removal by a base accelerates the reaction. Analogous to acid catalysis.")

(defnode *autocatalysis* catalysis-type
  :name "Autocatalysis"
  :description "A product of the reaction acts as catalyst, leading to sigmoidal (S-shaped)
concentration-time curves. Example: Mn2+ in permanganate titration of oxalate.")

(defnode *photocatalysis* catalysis-type
  :name "Photocatalysis"
  :description "Light absorption by a catalyst (e.g. TiO2) generates reactive species
(electron-hole pairs) that drive chemical reactions. Used in water splitting, pollutant degradation.")

;;; ===========================================================================
;;; Michaelis-Menten and enzyme kinetics concepts
;;; ===========================================================================

(defnode *michaelis-menten-kinetics* kinetic-concept
  :name "Michaelis-Menten kinetics"
  :description "v = Vmax[S]/(Km + [S]). Describes enzyme-catalyzed reactions.
Km = Michaelis constant (substrate concentration at half Vmax).
Vmax = maximum rate when enzyme is saturated.")

(defnode *competitive-inhibition* kinetic-concept
  :name "Competitive inhibition"
  :description "Inhibitor binds the enzyme active site, competing with substrate.
Increases apparent Km; Vmax unchanged. Overcome by excess substrate.")

(defnode *noncompetitive-inhibition* kinetic-concept
  :name "Noncompetitive inhibition"
  :description "Inhibitor binds at a site other than the active site, reducing catalytic
efficiency. Km unchanged; Vmax decreased. Not overcome by excess substrate.")

(defnode *uncompetitive-inhibition* kinetic-concept
  :name "Uncompetitive inhibition"
  :description "Inhibitor binds only to the enzyme-substrate complex. Both apparent Km
and Vmax decrease by the same factor.")

(defnode *allosteric-regulation* kinetic-concept
  :name "Allosteric regulation"
  :description "Binding of an effector molecule at a site other than the active site modulates
enzyme activity. Positive (activating) or negative (inhibiting). Sigmoidal kinetics.")
