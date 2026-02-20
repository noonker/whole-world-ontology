;;;; electromagnetism.lisp — Electric/magnetic fields, Maxwell's equations,
;;;;   circuits, EM induction, circuit elements

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Electric and magnetic fields
;;; ===========================================================================

(defnode *electric-field* field-type
  :name "Electric field"
  :description "Vector field surrounding electric charges. Force per unit positive test charge.
E = F/q = kQ/r² (point charge). Sources: charges. Divergence: ∇·E = ρ/ε₀.")

(defnode *magnetic-field* field-type
  :name "Magnetic field"
  :description "Vector field produced by moving charges and magnetic dipoles.
B field (Tesla). No magnetic monopoles: ∇·B = 0. Lorentz force: F = qv × B.")

(defnode *gravitational-field* field-type
  :name "Gravitational field"
  :description "Vector field surrounding massive objects. g = F/m = GM/r².
Conservative field; ∇ × g = 0.")

(defnode *electromagnetic-field* field-type
  :name "Electromagnetic field"
  :description "Unified field combining electric and magnetic fields.
Described by Maxwell's equations. Propagates as electromagnetic waves at speed c.")

;;; ===========================================================================
;;; EM concepts
;;; ===========================================================================

(defnode *electric-potential* em-concept
  :name "Electric potential"
  :description "Potential energy per unit charge. V = kQ/r (point charge). Scalar field.
E = −∇V. Equipotential surfaces are perpendicular to field lines.")

(defnode *capacitance-concept* em-concept
  :name "Capacitance"
  :description "Ability to store electric charge. C = Q/V. For parallel plates: C = ε₀A/d.
Energy stored: U = ½CV².")

(defnode *inductance-concept* em-concept
  :name "Inductance"
  :description "Property opposing changes in current. Self-inductance: V = −L dI/dt.
Mutual inductance: basis of transformers. Energy stored: U = ½LI².")

(defnode *electric-current* em-concept
  :name "Electric current"
  :description "Flow of electric charge. I = dQ/dt. Conventional current: positive charge direction.
Drift velocity typically mm/s; signal propagates near c.")

(defnode *electric-resistance* em-concept
  :name "Electrical resistance"
  :description "Opposition to current flow. R = V/I (Ohm's law). R = ρL/A.
Temperature dependent: metals increase, semiconductors decrease.")

(defnode *magnetic-flux* em-concept
  :name "Magnetic flux"
  :description "Total magnetic field through a surface. Φ = ∫B·dA = BA cos θ (uniform field).
Change in flux induces EMF (Faraday's law).")

(defnode *electromotive-force-concept* em-concept
  :name "Electromotive force (EMF)"
  :description "Energy per unit charge supplied by a source. Not actually a force.
EMF = ∫E·dl around closed loop. Sources: batteries, generators, thermocouples.")

;;; ===========================================================================
;;; Maxwell's equations
;;; ===========================================================================

(defnode *gauss-law-electric* maxwell-equation
  :name "Gauss's law (electric)"
  :description "Electric flux through a closed surface is proportional to the enclosed charge.
Integral form: ∮E·dA = Q_enc/ε₀."
  :formula "∇·E = ρ/ε₀")

(defnode *gauss-law-magnetic* maxwell-equation
  :name "Gauss's law (magnetic)"
  :description "Magnetic flux through any closed surface is zero.
No magnetic monopoles exist."
  :formula "∇·B = 0")

(defnode *faradays-law-maxwell* maxwell-equation
  :name "Faraday's law (Maxwell)"
  :description "A changing magnetic flux induces an electric field.
Basis of electromagnetic induction."
  :formula "∇ × E = −∂B/∂t")

(defnode *ampere-maxwell-law* maxwell-equation
  :name "Ampère-Maxwell law"
  :description "Magnetic fields are produced by currents and changing electric fields.
Maxwell's addition of the displacement current term completed the equations."
  :formula "∇ × B = μ₀J + μ₀ε₀ ∂E/∂t")

;;; ===========================================================================
;;; EM induction concepts
;;; ===========================================================================

(defnode *faradays-law-induction* em-induction-concept
  :name "Faraday's law of induction"
  :description "The induced EMF in a circuit equals the negative rate of change of
magnetic flux through the circuit. EMF = −dΦ/dt. Basis of generators and transformers.")

(defnode *lenz-law* em-induction-concept
  :name "Lenz's law"
  :description "The direction of induced current opposes the change in flux that caused it.
Consequence of conservation of energy. Determines sign in Faraday's law.")

(defnode *self-inductance* em-induction-concept
  :name "Self-inductance"
  :description "Inductance of a coil due to its own changing current.
EMF = −L dI/dt. Opposes changes in current.")

(defnode *mutual-inductance* em-induction-concept
  :name "Mutual inductance"
  :description "Inductance coupling between two coils. EMF₂ = −M dI₁/dt.
Basis of transformers. M = k√(L₁L₂).")

(defnode *eddy-currents* em-induction-concept
  :name "Eddy currents"
  :description "Circulating currents induced in bulk conductors by changing magnetic fields.
Cause resistive heating (induction cooking) and magnetic braking.")

;;; ===========================================================================
;;; Circuit elements
;;; ===========================================================================

(defnode *resistor* circuit-element
  :name "Resistor"
  :description "Component that resists current flow. V = IR (Ohm's law).
Dissipates power: P = I²R = V²/R."
  :circuit-symbol "R")

(defnode *capacitor* circuit-element
  :name "Capacitor"
  :description "Component that stores energy in an electric field between two plates.
C = Q/V. Blocks DC, passes AC. Impedance: Z = 1/(jωC)."
  :circuit-symbol "C")

(defnode *inductor* circuit-element
  :name "Inductor"
  :description "Component that stores energy in a magnetic field via a coil.
V = L dI/dt. Passes DC, impedes AC. Impedance: Z = jωL."
  :circuit-symbol "L")

(defnode *diode* circuit-element
  :name "Diode"
  :description "Semiconductor device allowing current in one direction. p-n junction.
Forward voltage drop ≈ 0.6V (Si). Rectification, signal detection, voltage regulation."
  :circuit-symbol "D")

(defnode *transistor* circuit-element
  :name "Transistor"
  :description "Semiconductor device for switching and amplification. BJT: current-controlled.
MOSFET: voltage-controlled. Basis of all digital logic and integrated circuits."
  :circuit-symbol "Q")

(defnode *battery* circuit-element
  :name "Battery (ideal voltage source)"
  :description "Source of constant EMF. Ideal: no internal resistance.
Real: V_terminal = EMF − Ir_internal."
  :circuit-symbol "V")

(defnode *transformer* circuit-element
  :name "Transformer"
  :description "Device transferring electrical energy between circuits via mutual induction.
V₂/V₁ = N₂/N₁. Steps voltage up or down. P₁ = P₂ (ideal)."
  :circuit-symbol "T")

;;; ===========================================================================
;;; Circuit laws
;;; ===========================================================================

(defnode *ohms-law* physical-law
  :name "Ohm's law"
  :description "Voltage across a conductor is proportional to current, for constant resistance."
  :formula "V = IR")

(defnode *kirchhoffs-voltage-law* physical-law
  :name "Kirchhoff's voltage law (KVL)"
  :description "The sum of all voltages around any closed loop in a circuit is zero.
Conservation of energy in circuits."
  :formula "ΣV = 0 (around closed loop)")

(defnode *kirchhoffs-current-law* physical-law
  :name "Kirchhoff's current law (KCL)"
  :description "The sum of currents entering any junction equals the sum leaving.
Conservation of charge at a node."
  :formula "ΣI_in = ΣI_out (at junction)")

(defnode *coulombs-law* physical-law
  :name "Coulomb's law"
  :description "Force between two point charges is proportional to the product of charges
and inversely proportional to the square of the distance."
  :formula "F = ke q₁q₂/r²")

(defnode *biot-savart-law* physical-law
  :name "Biot-Savart law"
  :description "Magnetic field produced by a steady current element.
Relates current to the magnetic field it produces."
  :formula "dB = (μ₀/4π) I dl × r̂ / r²")

(defnode *lorentz-force-law* physical-law
  :name "Lorentz force law"
  :description "Total electromagnetic force on a charged particle."
  :formula "F = q(E + v × B)")

(defnode *lenz-law-physics* physical-law
  :name "Lenz's law"
  :description "Induced current flows in a direction that opposes the change producing it."
  :formula "EMF = −dΦ/dt (sign convention)")

(defnode *joule-heating-law* physical-law
  :name "Joule's first law (heating)"
  :description "Power dissipated as heat in a resistor."
  :formula "P = I²R = V²/R = IV")
