;;;; nuclear-particle.lisp — Nuclear forces, radioactive decay, fission/fusion,
;;;;   standard model, fundamental forces

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Fundamental interactions (detailed)
;;; ===========================================================================

(defnode *strong-interaction* fundamental-interaction
  :name "Strong interaction"
  :description "Strongest fundamental force; binds quarks (via color charge) and nucleons
(residual strong force). Described by Quantum Chromodynamics (QCD). Exhibits confinement:
quarks never found free. Asymptotic freedom at high energies."
  :mediator "Gluon (8 types)"
  :relative-strength "1"
  :range "~10⁻¹⁵ m (confinement)")

(defnode *electromagnetic-interaction* fundamental-interaction
  :name "Electromagnetic interaction"
  :description "Acts on electrically charged particles. Described by Quantum Electrodynamics
(QED), the most precisely tested theory in physics. Responsible for chemistry, light,
electronics."
  :mediator "Photon"
  :relative-strength "1/137"
  :range "Infinite (1/r²)")

(defnode *weak-interaction* fundamental-interaction
  :name "Weak interaction"
  :description "Responsible for beta decay, neutrino interactions, and quark flavor changes.
Unified with EM in the electroweak theory (Glashow-Weinberg-Salam). Parity violation."
  :mediator "W± and Z⁰ bosons"
  :relative-strength "10⁻⁶"
  :range "~10⁻¹⁸ m")

(defnode *gravitational-interaction* fundamental-interaction
  :name "Gravitational interaction"
  :description "Weakest fundamental force; acts on all particles with mass/energy.
Described classically by General Relativity. Quantum theory of gravity is an open problem.
Hypothetical mediator: graviton."
  :mediator "Graviton (hypothetical)"
  :relative-strength "6 × 10⁻³⁹"
  :range "Infinite (1/r²)")

;;; ===========================================================================
;;; Radioactive decay modes
;;; ===========================================================================

(defnode *alpha-decay* decay-mode
  :name "Alpha decay"
  :description "Emission of a helium-4 nucleus (2p + 2n). Reduces Z by 2, A by 4.
Occurs in heavy nuclei (Z > 82). Low penetrating power; stopped by paper.
Quantum tunneling through Coulomb barrier.")

(defnode *beta-minus-decay* decay-mode
  :name "Beta-minus decay"
  :description "A neutron converts to a proton, emitting an electron and antineutrino.
n → p + e⁻ + ν̄e. Increases Z by 1, A unchanged. Mediated by W⁻ boson.")

(defnode *beta-plus-decay* decay-mode
  :name "Beta-plus decay (positron emission)"
  :description "A proton converts to a neutron, emitting a positron and neutrino.
p → n + e⁺ + νe. Decreases Z by 1. Requires excess protons. Used in PET scans.")

(defnode *gamma-emission* decay-mode
  :name "Gamma emission"
  :description "Emission of a high-energy photon from an excited nucleus.
No change in Z or A. Extremely penetrating; stopped by thick lead or concrete.")

(defnode *electron-capture* decay-mode
  :name "Electron capture"
  :description "An inner orbital electron is captured by the nucleus: p + e⁻ → n + νe.
Decreases Z by 1. Competing process with β⁺ decay.")

(defnode *neutron-emission* decay-mode
  :name "Neutron emission"
  :description "Emission of a free neutron from a very neutron-rich nucleus.
Decreases A by 1, Z unchanged. Important in nuclear reactors (delayed neutrons).")

(defnode *spontaneous-fission* decay-mode
  :name "Spontaneous fission"
  :description "Spontaneous splitting of a heavy nucleus into two lighter nuclei plus neutrons.
Significant for transuranic elements (Cf-252). Competes with alpha decay.")

;;; ===========================================================================
;;; Nuclear reaction types
;;; ===========================================================================

(defnode *nuclear-fission* nuclear-reaction-type
  :name "Nuclear fission"
  :description "Splitting of a heavy nucleus into lighter nuclei, releasing energy
and neutrons. Chain reaction possible when k ≥ 1 (criticality). U-235, Pu-239.
Energy per fission ≈ 200 MeV. Basis of nuclear power and weapons.")

(defnode *nuclear-fusion* nuclear-reaction-type
  :name "Nuclear fusion"
  :description "Combining light nuclei to form a heavier nucleus, releasing enormous energy.
Powers the Sun (pp chain, CNO cycle). Requires temperatures > 10⁷ K to overcome Coulomb
barrier. Deuterium-tritium reaction most accessible: D + T → He-4 + n + 17.6 MeV.")

(defnode *nuclear-transmutation* nuclear-reaction-type
  :name "Nuclear transmutation"
  :description "Conversion of one element to another through nuclear reactions.
First achieved by Rutherford (1919): N-14 + α → O-17 + p.
Modern: particle accelerators create superheavy elements.")

(defnode *spallation* nuclear-reaction-type
  :name "Spallation"
  :description "High-energy particle strikes a nucleus, ejecting many nucleons.
Used in neutron sources (SNS) and cosmic ray interactions.")

;;; ===========================================================================
;;; Nuclear concepts
;;; ===========================================================================

(defnode *binding-energy* nuclear-concept
  :name "Nuclear binding energy"
  :description "Energy required to disassemble a nucleus into separate nucleons.
B = Δm·c². Binding energy per nucleon peaks at Fe-56 (~8.8 MeV/nucleon).
Fusion of light nuclei and fission of heavy nuclei both release energy.")

(defnode *mass-defect* nuclear-concept
  :name "Mass defect"
  :description "Difference between the mass of a nucleus and the sum of its constituent
nucleon masses. Δm = Z·mp + N·mn − M_nucleus. Related to binding energy: B = Δmc².")

(defnode *liquid-drop-model* nuclear-concept
  :name "Liquid drop model"
  :description "Semi-empirical model treating the nucleus as a drop of incompressible
nuclear fluid. Bethe-Weizsäcker mass formula with volume, surface, Coulomb,
asymmetry, and pairing terms.")

(defnode *nuclear-shell-model* nuclear-concept
  :name "Nuclear shell model"
  :description "Nucleons fill energy levels analogous to electron shells in atoms.
Magic numbers: 2, 8, 20, 28, 50, 82, 126. Nuclei with magic N or Z are extra stable.")

(defnode *radioactive-half-life* nuclear-concept
  :name "Radioactive half-life"
  :description "Time for half the atoms in a sample to decay. N(t) = N₀ exp(−λt).
t½ = ln 2 / λ. Ranges from femtoseconds to billions of years.")

(defnode *critical-mass* nuclear-concept
  :name "Critical mass"
  :description "Minimum mass of fissile material needed for a self-sustaining chain reaction.
Depends on geometry, density, purity, and neutron reflectors.
U-235: ~52 kg (bare sphere). Pu-239: ~10 kg.")

(defnode *nuclear-cross-section* nuclear-concept
  :name "Nuclear cross section"
  :description "Effective target area for a nuclear reaction. Measured in barns (1 b = 10⁻²⁴ cm²).
σ depends on projectile energy, target nucleus, and reaction type.")

;;; ===========================================================================
;;; Standard Model concepts
;;; ===========================================================================

(defnode *standard-model* standard-model-concept
  :name "Standard Model of particle physics"
  :description "The theory describing all known fundamental particles and three of the four
forces (electromagnetic, weak, strong). Gauge group: SU(3) × SU(2) × U(1).
Does not include gravity. 17 fundamental particles: 6 quarks, 6 leptons, 4 gauge bosons,
1 Higgs boson.")

(defnode *higgs-mechanism* standard-model-concept
  :name "Higgs mechanism"
  :description "Mechanism by which particles acquire mass through interaction with the Higgs field.
Gauge bosons W± and Z acquire mass; photon and gluon remain massless.
Confirmed by discovery of Higgs boson at LHC (2012).")

(defnode *quark-confinement* standard-model-concept
  :name "Quark confinement"
  :description "Quarks cannot be isolated; they are always found in bound states (hadrons).
The strong force increases with distance (unlike other forces).
Color-neutral states only: qqq (baryons) and qq̄ (mesons).")

(defnode *asymptotic-freedom* standard-model-concept
  :name "Asymptotic freedom"
  :description "At very short distances (high energies), quarks behave as nearly free particles.
The strong coupling constant decreases at high energies.
Gross, Politzer, Wilczek (2004 Nobel Prize).")

(defnode *electroweak-unification* standard-model-concept
  :name "Electroweak unification"
  :description "Electromagnetic and weak forces are different aspects of a single electroweak
interaction at high energies (above ~100 GeV). SU(2) × U(1) gauge theory.
Glashow, Weinberg, Salam (1979 Nobel Prize).")

(defnode *cp-violation* standard-model-concept
  :name "CP violation"
  :description "Violation of the combined charge-parity symmetry. Observed in kaon and B-meson
decays. Essential for explaining matter-antimatter asymmetry in the universe.
CKM matrix in quark sector; PMNS matrix in neutrino sector.")

(defnode *generation-concept* standard-model-concept
  :name "Particle generations"
  :description "Fundamental fermions are organized into three generations of increasing mass.
1st: (u,d,e,νe), 2nd: (c,s,μ,νμ), 3rd: (t,b,τ,ντ). Ordinary matter is first generation.
Why exactly three generations is unexplained.")

(defnode *antimatter-concept* standard-model-concept
  :name "Antimatter"
  :description "Every particle has an antiparticle with opposite quantum numbers.
Predicted by Dirac equation (1928); positron discovered (1932).
Matter-antimatter annihilation: complete conversion to energy (E = 2mc²).")

;;; ===========================================================================
;;; Beyond the Standard Model (concepts)
;;; ===========================================================================

(defnode *grand-unified-theory* standard-model-concept
  :name "Grand Unified Theory (GUT)"
  :description "Hypothetical unification of strong, weak, and electromagnetic forces into
a single force at very high energies (~10¹⁶ GeV). Predicts proton decay.
SU(5), SO(10) models. No experimental confirmation yet.")

(defnode *supersymmetry* standard-model-concept
  :name "Supersymmetry (SUSY)"
  :description "Proposed symmetry between fermions and bosons; each particle has a superpartner.
Could solve the hierarchy problem, provide dark matter candidates, and enable
gauge coupling unification. No superpartners found at LHC so far.")

(defnode *string-theory-concept* standard-model-concept
  :name "String theory"
  :description "Framework where fundamental objects are 1D strings rather than 0D points.
Requires extra spatial dimensions (10 or 11 total). Naturally includes gravity.
M-theory unifies five string theories. Landscape of 10⁵⁰⁰ solutions.")
