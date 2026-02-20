;;;; thermodynamics.lisp — Thermodynamic concepts, quantities, and laws

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Classes
;;; ===========================================================================

(defclass thermodynamic-quantity (ontology-node)
  ((si-unit :initarg :unit :accessor si-unit :initform nil
    :documentation "SI unit string, e.g. \"J/mol\", \"J/(mol·K)\".")
   (symbol-string :initarg :sym :accessor quantity-symbol :initform nil
    :documentation "Standard symbol, e.g. \"ΔH\", \"S\"."))
  (:documentation "A thermodynamic state function or process quantity."))

(defclass thermodynamic-law (ontology-node) ()
  (:documentation "A fundamental law of thermodynamics."))

(defclass thermodynamic-process (ontology-node) ()
  (:documentation "A type of thermodynamic process."))

(defclass thermodynamic-potential (thermodynamic-quantity) ()
  (:documentation "A thermodynamic potential (energy-like state function)."))

(defclass thermodynamic-ensemble (ontology-node) ()
  (:documentation "A statistical-mechanical ensemble."))

;;; ===========================================================================
;;; Laws of thermodynamics
;;; ===========================================================================

(defnode *zeroth-law* thermodynamic-law
  :name "Zeroth law of thermodynamics"
  :description "If two systems are each in thermal equilibrium with a third, they are in
thermal equilibrium with each other. Establishes temperature as a transitive relation.")

(defnode *first-law* thermodynamic-law
  :name "First law of thermodynamics"
  :description "Energy cannot be created or destroyed, only transformed. ΔU = q + w.
The change in internal energy equals heat added plus work done on the system.")

(defnode *second-law* thermodynamic-law
  :name "Second law of thermodynamics"
  :description "The total entropy of an isolated system can only increase over time.
Heat flows spontaneously from hot to cold. No heat engine is 100% efficient.")

(defnode *third-law* thermodynamic-law
  :name "Third law of thermodynamics"
  :description "The entropy of a perfect crystal at absolute zero is exactly zero.
It is impossible to reach absolute zero in a finite number of steps.")

;;; ===========================================================================
;;; State functions and quantities
;;; ===========================================================================

(defnode *internal-energy* thermodynamic-potential
  :name "Internal energy"
  :description "Total microscopic kinetic and potential energy of a system. Symbol: U."
  :sym "U" :unit "J")

(defnode *enthalpy* thermodynamic-potential
  :name "Enthalpy"
  :description "H = U + PV. Heat content at constant pressure. ΔH < 0 exothermic, ΔH > 0 endothermic."
  :sym "H" :unit "J")

(defnode *entropy-quantity* thermodynamic-quantity
  :name "Entropy"
  :description "Measure of microscopic disorder / number of accessible microstates.
S = kB ln Ω. Governs spontaneity via the second law."
  :sym "S" :unit "J/K")

(defnode *gibbs-free-energy* thermodynamic-potential
  :name "Gibbs free energy"
  :description "G = H - TS. Determines spontaneity at constant T and P.
ΔG < 0 spontaneous, ΔG = 0 equilibrium, ΔG > 0 non-spontaneous."
  :sym "G" :unit "J")

(defnode *helmholtz-free-energy* thermodynamic-potential
  :name "Helmholtz free energy"
  :description "A = U - TS. Maximum work extractable at constant T and V."
  :sym "A" :unit "J")

(defnode *chemical-potential* thermodynamic-quantity
  :name "Chemical potential"
  :description "μ = (∂G/∂n)T,P. The partial molar Gibbs energy. Drives diffusion and
phase equilibria; chemical equilibrium when Σ μi νi = 0."
  :sym "μ" :unit "J/mol")

(defnode *heat-capacity-cp* thermodynamic-quantity
  :name "Heat capacity at constant pressure"
  :description "Cp = (∂H/∂T)P. Amount of heat required to raise temperature by 1 K at constant P."
  :sym "Cp" :unit "J/(mol·K)")

(defnode *heat-capacity-cv* thermodynamic-quantity
  :name "Heat capacity at constant volume"
  :description "Cv = (∂U/∂T)V. Amount of heat required to raise temperature by 1 K at constant V."
  :sym "Cv" :unit "J/(mol·K)")

(defnode *standard-enthalpy-of-formation* thermodynamic-quantity
  :name "Standard enthalpy of formation"
  :description "ΔHf°: enthalpy change when 1 mol of compound is formed from its elements
in their standard states. Zero for elements in standard state."
  :sym "ΔHf°" :unit "kJ/mol")

(defnode *standard-entropy* thermodynamic-quantity
  :name "Standard molar entropy"
  :description "S°: absolute entropy of 1 mol of substance at 298.15 K and 1 bar."
  :sym "S°" :unit "J/(mol·K)")

(defnode *standard-gibbs-energy-of-formation* thermodynamic-quantity
  :name "Standard Gibbs energy of formation"
  :description "ΔGf°: Gibbs energy change when 1 mol of compound is formed from elements
in standard states."
  :sym "ΔGf°" :unit "kJ/mol")

(defnode *bond-dissociation-energy* thermodynamic-quantity
  :name "Bond dissociation energy"
  :description "Energy required to homolytically cleave a specific bond in a molecule."
  :sym "BDE" :unit "kJ/mol")

(defnode *lattice-energy* thermodynamic-quantity
  :name "Lattice energy"
  :description "Energy released when gaseous ions form an ionic solid. Governs solubility
and melting point of ionic compounds. Estimated by the Born-Landé equation."
  :sym "U_lattice" :unit "kJ/mol")

(defnode *ionization-energy* thermodynamic-quantity
  :name "Ionization energy"
  :description "Minimum energy to remove an electron from a gaseous atom/ion.
Increases across a period, decreases down a group."
  :sym "IE" :unit "kJ/mol")

(defnode *electron-affinity* thermodynamic-quantity
  :name "Electron affinity"
  :description "Energy change when an electron is added to a gaseous atom.
Most negative (most favorable) for halogens."
  :sym "EA" :unit "kJ/mol")

(defnode *activation-energy* thermodynamic-quantity
  :name "Activation energy"
  :description "Minimum energy required for reactants to reach the transition state.
Ea in the Arrhenius equation k = A·exp(-Ea/RT)."
  :sym "Ea" :unit "kJ/mol")

(defnode *equilibrium-constant* thermodynamic-quantity
  :name "Equilibrium constant"
  :description "K = exp(-ΔG°/RT). Ratio of product to reactant activities at equilibrium.
K >> 1 favors products, K << 1 favors reactants."
  :sym "K" :unit "dimensionless")

(defnode *reaction-quotient* thermodynamic-quantity
  :name "Reaction quotient"
  :description "Q: same form as K but for non-equilibrium conditions. If Q < K, reaction
proceeds forward; if Q > K, reaction proceeds in reverse."
  :sym "Q" :unit "dimensionless")

;;; ===========================================================================
;;; Thermodynamic processes
;;; ===========================================================================

(defnode *isothermal-process* thermodynamic-process
  :name "Isothermal process"
  :description "Process at constant temperature (ΔT = 0). For ideal gas: ΔU = 0, q = -w.")

(defnode *adiabatic-process* thermodynamic-process
  :name "Adiabatic process"
  :description "Process with no heat exchange (q = 0). ΔU = w. Rapid expansions/compressions.")

(defnode *isobaric-process* thermodynamic-process
  :name "Isobaric process"
  :description "Process at constant pressure (ΔP = 0). q = ΔH. Most bench chemistry.")

(defnode *isochoric-process* thermodynamic-process
  :name "Isochoric (isovolumetric) process"
  :description "Process at constant volume (ΔV = 0). w = 0, q = ΔU. Bomb calorimetry.")

(defnode *reversible-process* thermodynamic-process
  :name "Reversible process"
  :description "Idealized process occurring through a continuous sequence of equilibrium states.
Maximum work obtained; entropy change of universe = 0.")

(defnode *irreversible-process* thermodynamic-process
  :name "Irreversible process"
  :description "Real process with net entropy production. All spontaneous processes are irreversible.")

(defnode *carnot-cycle* thermodynamic-process
  :name "Carnot cycle"
  :description "Ideal thermodynamic cycle: two isothermal + two adiabatic steps.
Maximum efficiency η = 1 - Tc/Th.")

;;; ===========================================================================
;;; Key thermodynamic relations and equations (as concept nodes)
;;; ===========================================================================

(defclass thermodynamic-equation (ontology-node)
  ((equation-string :initarg :equation :accessor equation-string :initform nil))
  (:documentation "A named thermodynamic equation or relation."))

(defnode *hess-law* thermodynamic-equation
  :name "Hess's law"
  :description "The total enthalpy change of a reaction is independent of the pathway.
ΔH is a state function; add ΔH values of intermediate steps."
  :equation "ΔH_rxn = Σ ΔHf°(products) - Σ ΔHf°(reactants)")

(defnode *gibbs-helmholtz-equation* thermodynamic-equation
  :name "Gibbs-Helmholtz equation"
  :description "Relates Gibbs energy to enthalpy and entropy."
  :equation "ΔG = ΔH - TΔS")

(defnode *clausius-clapeyron-equation* thermodynamic-equation
  :name "Clausius-Clapeyron equation"
  :description "Relates vapor pressure to temperature along a phase boundary."
  :equation "d(ln P)/dT = ΔH_vap / (RT²)")

(defnode *vant-hoff-equation* thermodynamic-equation
  :name "Van 't Hoff equation"
  :description "Temperature dependence of the equilibrium constant."
  :equation "d(ln K)/dT = ΔH° / (RT²)")

(defnode *boltzmann-entropy-equation* thermodynamic-equation
  :name "Boltzmann entropy formula"
  :description "Statistical definition of entropy relating macrostate to microstates."
  :equation "S = kB ln Ω")

(defnode *nernst-equation* thermodynamic-equation
  :name "Nernst equation"
  :description "Relates cell potential to standard potential and reaction quotient."
  :equation "E = E° - (RT/nF) ln Q")

(defnode *arrhenius-equation* thermodynamic-equation
  :name "Arrhenius equation"
  :description "Temperature dependence of reaction rate constants."
  :equation "k = A exp(-Ea/RT)")

(defnode *ideal-gas-law* thermodynamic-equation
  :name "Ideal gas law"
  :description "Equation of state for ideal gases."
  :equation "PV = nRT")

(defnode *van-der-waals-equation* thermodynamic-equation
  :name "Van der Waals equation"
  :description "Equation of state for real gases accounting for molecular volume and intermolecular forces."
  :equation "(P + a/V²)(V - b) = RT")

(defnode *raoults-law* thermodynamic-equation
  :name "Raoult's law"
  :description "Vapor pressure of an ideal solution component equals mole fraction times pure vapor pressure."
  :equation "P_i = x_i · P_i°")

(defnode *henrys-law* thermodynamic-equation
  :name "Henry's law"
  :description "Solubility of a gas in a liquid is proportional to partial pressure above the liquid."
  :equation "C = kH · P")

;;; ===========================================================================
;;; Statistical mechanical ensembles
;;; ===========================================================================

(defnode *microcanonical-ensemble* thermodynamic-ensemble
  :name "Microcanonical ensemble (NVE)"
  :description "Isolated system: fixed N, V, E. All accessible microstates equally probable.")

(defnode *canonical-ensemble* thermodynamic-ensemble
  :name "Canonical ensemble (NVT)"
  :description "System in thermal contact with heat bath: fixed N, V, T.
Probability ∝ exp(-E/kBT). Partition function Z = Σ exp(-Ei/kBT).")

(defnode *grand-canonical-ensemble* thermodynamic-ensemble
  :name "Grand canonical ensemble (μVT)"
  :description "System exchanges energy and particles with reservoir: fixed μ, V, T.
Grand partition function Ξ = Σ exp(-(E-μN)/kBT).")

(defnode *isothermal-isobaric-ensemble* thermodynamic-ensemble
  :name "Isothermal-isobaric ensemble (NPT)"
  :description "Fixed N, P, T. Most relevant to bench chemistry.
Partition function Δ = Σ exp(-(E+PV)/kBT).")
