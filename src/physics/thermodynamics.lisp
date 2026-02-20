;;;; thermodynamics.lisp — Laws of thermodynamics, heat engines, entropy,
;;;;   statistical mechanics, Carnot cycle
;;;;
;;;; Physics-specific thermodynamic concepts that complement the chemistry
;;;; thermodynamics file.  Cross-domain edges are created in relationships.lisp.

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Laws of thermodynamics (physics perspective)
;;; ===========================================================================

(defnode *zeroth-law-physics* thermodynamic-physics-concept
  :name "Zeroth law of thermodynamics (physics)"
  :description "If system A is in thermal equilibrium with system C, and system B is in
thermal equilibrium with system C, then A and B are in thermal equilibrium with each other.
Establishes temperature as a well-defined quantity.")

(defnode *first-law-physics* physical-law
  :name "First law of thermodynamics (physics)"
  :description "Energy is conserved: dU = δQ − δW. The change in internal energy equals
heat added minus work done by the system."
  :formula "dU = δQ − δW")

(defnode *second-law-physics* physical-law
  :name "Second law of thermodynamics (physics)"
  :description "The total entropy of an isolated system never decreases. Equivalent
formulations: Clausius (no spontaneous heat flow cold→hot), Kelvin-Planck (no perfect
heat engine), Caratheodory (adiabatic inaccessibility)."
  :formula "ΔS_universe ≥ 0")

(defnode *third-law-physics* physical-law
  :name "Third law of thermodynamics (physics)"
  :description "The entropy of a perfect crystal approaches zero as temperature approaches
absolute zero. Consequence: absolute zero is unattainable in a finite number of steps."
  :formula "lim(T→0) S = 0")

;;; ===========================================================================
;;; Heat engines
;;; ===========================================================================

(defnode *carnot-engine* heat-engine-type
  :name "Carnot engine"
  :description "Ideal heat engine operating on two isothermal and two adiabatic steps.
Maximum possible efficiency between two temperature reservoirs."
  :efficiency "η = 1 − Tc/Th")

(defnode *otto-cycle* heat-engine-type
  :name "Otto cycle"
  :description "Idealized cycle for gasoline internal combustion engines.
Two isochoric and two adiabatic steps."
  :efficiency "η = 1 − (1/r^(γ−1))")

(defnode *diesel-cycle* heat-engine-type
  :name "Diesel cycle"
  :description "Idealized cycle for diesel engines. Compression ignition.
One isobaric, one isochoric, and two adiabatic steps."
  :efficiency "η = 1 − (rc^γ − 1)/(γ(rc − 1)r^(γ−1))")

(defnode *stirling-engine* heat-engine-type
  :name "Stirling cycle"
  :description "Closed-cycle heat engine with two isothermal and two isochoric steps
with regeneration. Theoretically can achieve Carnot efficiency."
  :efficiency "η = 1 − Tc/Th (with perfect regeneration)")

(defnode *rankine-cycle* heat-engine-type
  :name "Rankine cycle"
  :description "Idealized cycle for steam power plants. Involves pump, boiler, turbine,
and condenser. Working fluid undergoes phase changes."
  :efficiency "η < 1 − Tc/Th (irreversibilities)")

(defnode *refrigeration-cycle* heat-engine-type
  :name "Refrigeration cycle"
  :description "Reversed heat engine cycle; moves heat from cold to hot reservoir.
Coefficient of performance COP = Qc/W. Vapor-compression most common.")

(defnode *heat-pump* heat-engine-type
  :name "Heat pump"
  :description "Device using work to transfer heat from cold to hot reservoir.
COPheat = Qh/W = COPrefrig + 1. More efficient than resistance heating.")

;;; ===========================================================================
;;; Entropy and the arrow of time
;;; ===========================================================================

(defnode *entropy-physics* thermodynamic-physics-concept
  :name "Entropy (physics)"
  :description "Macroscopic: dS = δQ_rev/T. Microscopic: S = kB ln Ω.
Measures disorder, information loss, or the number of accessible microstates.
Entropy increase gives the thermodynamic arrow of time.")

(defnode *arrow-of-time* thermodynamic-physics-concept
  :name "Arrow of time"
  :description "The asymmetry of time arising from the second law. Past has lower entropy
than future. Connected to cosmological initial conditions (low-entropy Big Bang).")

(defnode *maxwells-demon* thermodynamic-physics-concept
  :name "Maxwell's demon"
  :description "Thought experiment: an intelligent being sorting fast and slow molecules
to decrease entropy. Resolved by Landauer's principle: information erasure dissipates heat.
kBT ln 2 per bit erased.")

(defnode *heat-death* thermodynamic-physics-concept
  :name "Heat death of the universe"
  :description "Hypothetical end state: the universe reaches maximum entropy (thermodynamic
equilibrium). No free energy remains to do work. No temperature gradients.")

;;; ===========================================================================
;;; Statistical mechanics concepts
;;; ===========================================================================

(defnode *equipartition-theorem* statistical-mechanics-concept
  :name "Equipartition theorem"
  :description "Each quadratic degree of freedom contributes ½kBT to the average energy.
Monatomic ideal gas: 3 translational → E = (3/2)kBT per molecule.")

(defnode *maxwell-boltzmann-distribution* statistical-mechanics-concept
  :name "Maxwell-Boltzmann distribution"
  :description "Speed distribution of particles in an ideal gas at thermal equilibrium.
f(v) = 4π(m/2πkBT)^(3/2) v² exp(−mv²/2kBT). Classical limit.")

(defnode *fermi-dirac-distribution* statistical-mechanics-concept
  :name "Fermi-Dirac distribution"
  :description "Quantum statistical distribution for fermions (half-integer spin).
f(E) = 1/(exp((E−μ)/kBT) + 1). Obeys Pauli exclusion; explains metals, white dwarfs.")

(defnode *bose-einstein-distribution* statistical-mechanics-concept
  :name "Bose-Einstein distribution"
  :description "Quantum statistical distribution for bosons (integer spin).
f(E) = 1/(exp((E−μ)/kBT) − 1). Multiple particles can occupy same state; BEC possible.")

(defnode *partition-function* statistical-mechanics-concept
  :name "Partition function"
  :description "Z = Σ exp(−Ei/kBT). Central quantity in statistical mechanics from which
all thermodynamic quantities can be derived. F = −kBT ln Z.")

(defnode *ergodic-hypothesis* statistical-mechanics-concept
  :name "Ergodic hypothesis"
  :description "Time average of a system equals ensemble average over all microstates.
Justifies use of statistical ensembles. Not always valid (glasses, spin glasses).")

(defnode *fluctuation-dissipation-theorem* statistical-mechanics-concept
  :name "Fluctuation-dissipation theorem"
  :description "Relates spontaneous fluctuations in equilibrium to the system's response
to external perturbations. Einstein relation: D = μkBT.")

;;; ===========================================================================
;;; Thermodynamic laws and equations (physics)
;;; ===========================================================================

(defnode *stefan-boltzmann-law* physical-law
  :name "Stefan-Boltzmann law"
  :description "Total radiated power per unit area of a black body is proportional
to the fourth power of its absolute temperature."
  :formula "P/A = σT⁴")

(defnode *wiens-displacement-law* physical-law
  :name "Wien's displacement law"
  :description "The wavelength at which a black body's spectral radiance is maximum
is inversely proportional to temperature."
  :formula "λ_max = b/T")

(defnode *plancks-law* physical-law
  :name "Planck's law"
  :description "Spectral radiance of a black body as a function of wavelength and temperature.
Resolved the ultraviolet catastrophe; birth of quantum mechanics."
  :formula "B(λ,T) = (2hc²/λ⁵) · 1/(exp(hc/λkBT) − 1)")

(defnode *fouriers-law* physical-law
  :name "Fourier's law of heat conduction"
  :description "Heat flux is proportional to the negative temperature gradient."
  :formula "q = −κ∇T")
