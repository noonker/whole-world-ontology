;;;; solutions.lisp — Solution chemistry and colligative properties

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Classes
;;; ===========================================================================

(defclass solution-concept (ontology-node) ()
  (:documentation "A concept from solution chemistry."))

(defclass concentration-unit (solution-concept)
  ((formula-string :initarg :formula :accessor concentration-formula :initform nil))
  (:documentation "A unit or measure of concentration."))

(defclass colligative-property (solution-concept) ()
  (:documentation "A property that depends on solute particle count, not identity."))

(defclass solvent-type (ontology-node)
  ((dielectric-constant :initarg :dielectric :accessor dielectric-constant :initform nil)
   (boiling-point-value :initarg :bp :accessor solvent-bp :initform nil)
   (melting-point-value :initarg :mp :accessor solvent-mp :initform nil))
  (:documentation "A common solvent with key physical properties."))

;;; ===========================================================================
;;; Solution types
;;; ===========================================================================

(defnode *solution-concept-node* solution-concept
  :name "Solution"
  :description "A homogeneous mixture of two or more substances. The solvent is the major
component; the solute is dissolved in it. Can be gaseous, liquid, or solid.")

(defnode *saturated-solution* solution-concept
  :name "Saturated solution"
  :description "Solution containing the maximum amount of dissolved solute at a given temperature
and pressure. In dynamic equilibrium: rate of dissolution = rate of crystallization.")

(defnode *unsaturated-solution* solution-concept
  :name "Unsaturated solution"
  :description "Solution containing less than the maximum amount of solute that can dissolve.
More solute can be added and will dissolve.")

(defnode *supersaturated-solution* solution-concept
  :name "Supersaturated solution"
  :description "Metastable solution containing more dissolved solute than equilibrium allows.
Created by cooling a saturated solution. Crystallizes upon seeding or disturbance.")

(defnode *ideal-solution* solution-concept
  :name "Ideal solution"
  :description "Solution obeying Raoult's law at all compositions. ΔHmix = 0, ΔVmix = 0.
Solute-solvent interactions equal solute-solute and solvent-solvent interactions.")

(defnode *colloid* solution-concept
  :name "Colloid"
  :description "Heterogeneous mixture with particles 1-1000 nm. Tyndall effect (light scattering).
Types: sol, gel, emulsion, foam, aerosol. Examples: milk, fog, paint, blood.")

(defnode *suspension-concept* solution-concept
  :name "Suspension"
  :description "Heterogeneous mixture with particles > 1000 nm. Settles over time.
Filtered easily. Examples: muddy water, flour in water.")

(defnode *electrolyte-concept* solution-concept
  :name "Electrolyte"
  :description "Substance that dissociates into ions in solution, conducting electricity.
Strong electrolytes fully dissociate (NaCl, HCl); weak electrolytes partially (CH3COOH).")

(defnode *nonelectrolyte* solution-concept
  :name "Nonelectrolyte"
  :description "Substance that dissolves without forming ions. Does not conduct electricity.
Examples: glucose, ethanol, urea.")

;;; ===========================================================================
;;; Concentration units
;;; ===========================================================================

(defnode *molarity* concentration-unit
  :name "Molarity (M)"
  :description "Moles of solute per liter of solution. M = n/V. Most common concentration unit
in chemistry. Temperature-dependent (volume changes with T)."
  :formula "M = mol solute / L solution")

(defnode *molality* concentration-unit
  :name "Molality (m)"
  :description "Moles of solute per kilogram of solvent. m = n/kg. Temperature-independent.
Preferred for colligative property calculations."
  :formula "m = mol solute / kg solvent")

(defnode *mole-fraction* concentration-unit
  :name "Mole fraction (χ)"
  :description "Ratio of moles of one component to total moles. χA = nA/(nA + nB + ...).
Dimensionless, always between 0 and 1. Used in Raoult's law."
  :formula "χ = n_i / n_total")

(defnode *mass-percent* concentration-unit
  :name "Mass percent (w/w%)"
  :description "Mass of solute per 100 g of solution. Independent of temperature."
  :formula "w/w% = (mass solute / mass solution) × 100")

(defnode *parts-per-million* concentration-unit
  :name "Parts per million (ppm)"
  :description "mg solute per kg solution (for dilute aqueous ≈ mg/L). Used for trace analysis,
environmental monitoring, water quality."
  :formula "ppm = mg solute / kg solution")

(defnode *normality* concentration-unit
  :name "Normality (N)"
  :description "Number of gram equivalents per liter. Equivalent weight depends on reaction type
(acid-base: per H+; redox: per electron). N = M × equivalents per mole."
  :formula "N = equivalents / L solution")

;;; ===========================================================================
;;; Colligative properties
;;; ===========================================================================

(defnode *boiling-point-elevation* colligative-property
  :name "Boiling point elevation"
  :description "ΔTb = i·Kb·m. Adding nonvolatile solute raises the boiling point.
Kb for water = 0.512 °C/m. Van 't Hoff factor i accounts for dissociation.")

(defnode *freezing-point-depression* colligative-property
  :name "Freezing point depression"
  :description "ΔTf = i·Kf·m. Adding solute lowers the freezing point.
Kf for water = 1.86 °C/m. Used in antifreeze, road salt, ice cream making.")

(defnode *osmotic-pressure-concept* colligative-property
  :name "Osmotic pressure"
  :description "π = iMRT. Minimum pressure needed to prevent osmosis through a semipermeable
membrane. Used to determine molar mass of macromolecules. Drives biological processes.")

(defnode *vapor-pressure-lowering* colligative-property
  :name "Vapor pressure lowering"
  :description "ΔP = χsolute · P°solvent (Raoult's law). Adding nonvolatile solute lowers
vapor pressure. Basis for the other three colligative properties.")

;;; ===========================================================================
;;; Solubility concepts
;;; ===========================================================================

(defnode *solubility-concept* solution-concept
  :name "Solubility"
  :description "Maximum amount of solute that dissolves in a given amount of solvent at a given
temperature. Depends on temperature (usually increases for solids), pressure (gases: Henry's law).")

(defnode *ksp-concept* solution-concept
  :name "Solubility product (Ksp)"
  :description "Equilibrium constant for dissolution of a sparingly soluble ionic compound.
For AB: Ksp = [A+][B-]. If Q > Ksp, precipitation occurs. Temperature dependent.")

(defnode *like-dissolves-like* solution-concept
  :name "Like dissolves like"
  :description "Polar solutes dissolve in polar solvents; nonpolar solutes dissolve in nonpolar solvents.
Governed by intermolecular forces: similar IMFs between solute and solvent favor dissolution.")

(defnode *common-ion-effect* solution-concept
  :name "Common ion effect"
  :description "Adding an ion already present in solution shifts equilibrium, decreasing solubility
of a sparingly soluble salt. Application of Le Chatelier's principle to Ksp equilibria.")

(defnode *solvation-concept* solution-concept
  :name "Solvation"
  :description "Process by which solvent molecules surround and interact with solute particles.
Hydration is solvation in water. Releases energy (ΔHsolvation). Ion-dipole forces for ionic solutes.")

;;; ===========================================================================
;;; Common solvents
;;; ===========================================================================

(defnode *water-solvent* solvent-type
  :name "Water (solvent)"
  :description "Universal solvent. Highly polar (ε = 80.1). BP 100°C, MP 0°C.
Excellent for ionic and polar compounds. Hydrogen bonding network."
  :dielectric 80.1 :bp 100.0 :mp 0.0)

(defnode *ethanol-solvent* solvent-type
  :name "Ethanol (solvent)"
  :description "Polar protic solvent. ε = 24.5. BP 78.4°C. Miscible with water.
Dissolves both polar and moderately nonpolar compounds."
  :dielectric 24.5 :bp 78.4 :mp -114.1)

(defnode *acetone-solvent* solvent-type
  :name "Acetone (solvent)"
  :description "Polar aprotic solvent. ε = 20.7. BP 56.1°C. Miscible with water.
Good for dissolving organic compounds. Common laboratory solvent."
  :dielectric 20.7 :bp 56.1 :mp -94.7)

(defnode *dmso-solvent* solvent-type
  :name "DMSO (solvent)"
  :description "Polar aprotic solvent. ε = 46.7. BP 189°C. Excellent for SN2 reactions
(no H-bond donation to nucleophile). Penetrates skin."
  :dielectric 46.7 :bp 189.0 :mp 19.0)

(defnode *dmf-solvent* solvent-type
  :name "DMF (solvent)"
  :description "Polar aprotic solvent. ε = 36.7. BP 153°C. Common in peptide synthesis
and polymer chemistry."
  :dielectric 36.7 :bp 153.0 :mp -61.0)

(defnode *hexane-solvent* solvent-type
  :name "Hexane (solvent)"
  :description "Nonpolar solvent. ε = 1.9. BP 69°C. Dissolves fats, oils, greases.
Common in extraction and chromatography."
  :dielectric 1.9 :bp 69.0 :mp -95.0)

(defnode *dichloromethane-solvent* solvent-type
  :name "Dichloromethane (solvent)"
  :description "Moderately polar solvent (ε = 8.9). BP 40°C. Dense (sinks in water).
Common extraction solvent. Good for dissolving a wide range of organic compounds."
  :dielectric 8.9 :bp 39.6 :mp -96.7)

(defnode *thf-solvent* solvent-type
  :name "THF (solvent)"
  :description "Polar aprotic ether solvent. ε = 7.5. BP 66°C. Miscible with water.
Common in organolithium and Grignard reactions. Forms peroxides on storage."
  :dielectric 7.5 :bp 66.0 :mp -108.4)

(defnode *toluene-solvent* solvent-type
  :name "Toluene (solvent)"
  :description "Nonpolar aromatic solvent. ε = 2.4. BP 111°C.
Good for dissolving aromatic and nonpolar compounds. Less toxic than benzene."
  :dielectric 2.4 :bp 110.6 :mp -95.0)

(defnode *diethyl-ether-solvent* solvent-type
  :name "Diethyl ether (solvent)"
  :description "Low-polarity ether solvent. ε = 4.3. BP 34.6°C. Very volatile, highly flammable.
Classic extraction solvent. Good for Grignard reactions."
  :dielectric 4.3 :bp 34.6 :mp -116.3)
