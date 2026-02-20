;;;; quantum-mechanics.lisp — QM postulates, quantum numbers, quantum effects,
;;;;   Schrodinger equation, interpretations

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Quantum numbers
;;; ===========================================================================

(defnode *principal-quantum-number* quantum-number-type
  :name "Principal quantum number"
  :description "Determines the energy level and size of the orbital.
n = 1, 2, 3, ... Higher n means higher energy and larger orbital."
  :qn-symbol "n"
  :qn-values "1, 2, 3, ... (positive integers)")

(defnode *angular-momentum-quantum-number* quantum-number-type
  :name "Angular momentum (azimuthal) quantum number"
  :description "Determines the shape of the orbital and orbital angular momentum.
l = 0 (s), 1 (p), 2 (d), 3 (f). L = ℏ√(l(l+1))."
  :qn-symbol "l"
  :qn-values "0, 1, 2, ..., n−1")

(defnode *magnetic-quantum-number* quantum-number-type
  :name "Magnetic quantum number"
  :description "Determines the orientation of the orbital in space.
Governs the z-component of angular momentum: Lz = mlℏ."
  :qn-symbol "ml"
  :qn-values "−l, −l+1, ..., 0, ..., l−1, l")

(defnode *spin-quantum-number* quantum-number-type
  :name "Spin quantum number"
  :description "Intrinsic angular momentum of a particle.
Electrons: s = 1/2, ms = ±1/2. S = ℏ√(s(s+1))."
  :qn-symbol "ms"
  :qn-values "+1/2, −1/2 (for electrons)")

;;; ===========================================================================
;;; Quantum effects / phenomena
;;; ===========================================================================

(defnode *quantum-tunneling* quantum-effect
  :name "Quantum tunneling"
  :description "A particle can pass through a potential barrier it classically could not
surmount. Probability decreases exponentially with barrier width and height.
Enables alpha decay, scanning tunneling microscope, tunnel diodes.")

(defnode *quantum-entanglement* quantum-effect
  :name "Quantum entanglement"
  :description "Quantum state of two or more particles cannot be described independently.
Measurement on one instantly determines the other regardless of distance.
EPR paradox, Bell's theorem, basis of quantum computing and cryptography.")

(defnode *quantum-superposition* quantum-effect
  :name "Quantum superposition"
  :description "A quantum system can exist in multiple states simultaneously until measured.
|ψ⟩ = α|0⟩ + β|1⟩. Measurement collapses the state. Schrodinger's cat thought experiment.")

(defnode *wave-particle-duality* quantum-effect
  :name "Wave-particle duality"
  :description "Quantum entities exhibit both wave-like and particle-like behavior depending
on the experiment. Double-slit experiment: interference (wave), detector (particle).
Complementarity principle (Bohr).")

(defnode *uncertainty-principle* quantum-effect
  :name "Heisenberg uncertainty principle"
  :description "Fundamental limit on the precision of simultaneous measurements of
conjugate variables. Not a measurement limitation but an intrinsic property of nature.
Δx·Δp ≥ ℏ/2. Also ΔE·Δt ≥ ℏ/2.")

(defnode *quantum-decoherence* quantum-effect
  :name "Quantum decoherence"
  :description "Loss of quantum coherence through interaction with the environment.
Superpositions become classical mixtures. Explains the quantum-to-classical transition.
Timescale depends on system size and environmental coupling.")

(defnode *zero-point-energy* quantum-effect
  :name "Zero-point energy"
  :description "Minimum energy of a quantum system, even at absolute zero.
Harmonic oscillator: E₀ = ½ℏω. Consequence of the uncertainty principle.
Casimir effect is a manifestation of vacuum zero-point energy.")

(defnode *quantum-zeno-effect* quantum-effect
  :name "Quantum Zeno effect"
  :description "Frequent measurement of a quantum system inhibits its evolution.
'A watched pot never boils.' The system is repeatedly projected back to its initial state.")

(defnode *photoelectric-effect* quantum-effect
  :name "Photoelectric effect"
  :description "Emission of electrons from a surface when illuminated by light of sufficient
frequency. E = hν − φ (work function). Einstein's explanation (1905) confirmed photon
concept; wave theory could not explain threshold frequency or instantaneous emission.")

(defnode *compton-scattering* quantum-effect
  :name "Compton scattering"
  :description "Scattering of a photon by a charged particle (usually electron) with
decrease in photon energy (increase in wavelength). Δλ = (h/mc)(1 − cos θ).
Confirmed particle nature of light.")

;;; ===========================================================================
;;; Quantum models / formulations
;;; ===========================================================================

(defnode *bohr-model* quantum-model
  :name "Bohr model"
  :description "Semi-classical model of the hydrogen atom (1913). Electrons orbit in quantized
energy levels: En = −13.6/n² eV. Correctly predicts hydrogen spectrum.
Fails for multi-electron atoms.")

(defnode *schrodinger-equation* quantum-model
  :name "Schrödinger equation"
  :description "Fundamental equation of non-relativistic quantum mechanics. The wave function
ψ(r,t) contains all information about a quantum system.
Time-dependent: iℏ ∂ψ/∂t = Ĥψ. Time-independent: Ĥψ = Eψ.")

(defnode *heisenberg-matrix-mechanics* quantum-model
  :name "Heisenberg matrix mechanics"
  :description "First complete formulation of quantum mechanics (1925).
Physical observables are matrices; states are column vectors.
Equivalent to wave mechanics (proven by Dirac, von Neumann).")

(defnode *dirac-equation* quantum-model
  :name "Dirac equation"
  :description "Relativistic quantum mechanical equation for spin-1/2 particles.
Predicted the existence of antimatter (positron). Naturally incorporates spin.
(iγμ∂μ − m)ψ = 0.")

(defnode *feynman-path-integral* quantum-model
  :name "Feynman path integral"
  :description "Formulation of QM where amplitude is sum over all possible paths.
⟨x_f|x_i⟩ = ∫ exp(iS/ℏ) Dx. Classical path dominates in the ℏ→0 limit.
Foundation of quantum field theory.")

;;; ===========================================================================
;;; QM interpretations
;;; ===========================================================================

(defnode *copenhagen-interpretation* qm-interpretation
  :name "Copenhagen interpretation"
  :description "Orthodox interpretation: wave function collapses upon measurement.
No definite properties before observation. Born rule gives probabilities.
Complementarity principle. Most widely taught.")

(defnode *many-worlds-interpretation* qm-interpretation
  :name "Many-worlds interpretation"
  :description "No wave function collapse; every quantum measurement causes the universe
to branch into multiple non-interacting worlds. All outcomes are realized.
Proposed by Everett (1957). Avoids measurement problem.")

(defnode *pilot-wave-theory* qm-interpretation
  :name "Pilot wave (de Broglie-Bohm) theory"
  :description "Deterministic interpretation: particles have definite positions guided
by a 'pilot wave' (the wave function). Nonlocal. Reproduces all QM predictions.
Makes the same predictions as standard QM.")

(defnode *decoherence-interpretation* qm-interpretation
  :name "Decoherence program"
  :description "Not a full interpretation but explains how classical behavior emerges
from quantum mechanics through environmental interaction. Compatible with
multiple interpretations.")

;;; ===========================================================================
;;; Quantum mechanical principles and equations
;;; ===========================================================================

(defnode *born-rule* quantum-concept
  :name "Born rule"
  :description "The probability of finding a particle at position x is |ψ(x)|².
Connects the wave function to physical predictions. Fundamental postulate of QM.")

(defnode *pauli-exclusion-physics* quantum-concept
  :name "Pauli exclusion principle (physics)"
  :description "No two identical fermions can simultaneously occupy the same quantum state.
Explains the electron shell structure, periodic table, and stability of matter.")

(defnode *correspondence-principle* quantum-concept
  :name "Correspondence principle"
  :description "Quantum mechanics must reproduce classical mechanics in the limit
of large quantum numbers. As n → ∞ or ℏ → 0, QM → CM. Bohr's guiding principle.")

(defnode *ehrenfest-theorem* physical-law
  :name "Ehrenfest theorem"
  :description "Quantum expectation values obey classical equations of motion.
d⟨p⟩/dt = −⟨∂V/∂x⟩. Bridge between quantum and classical mechanics."
  :formula "d⟨x⟩/dt = ⟨p⟩/m")

(defnode *spin-statistics-theorem* quantum-concept
  :name "Spin-statistics theorem"
  :description "Particles with integer spin (bosons) obey Bose-Einstein statistics;
particles with half-integer spin (fermions) obey Fermi-Dirac statistics.
Deep consequence of relativistic quantum field theory.")

(defnode *bell-theorem* quantum-concept
  :name "Bell's theorem"
  :description "No local hidden variable theory can reproduce all predictions of QM.
Bell inequalities violated experimentally (Aspect, 1982; loophole-free, 2015).
Quantum mechanics is fundamentally nonlocal.")
