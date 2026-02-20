;;;; constants-units.lisp — Physical constants and SI units
;;;;
;;;; Fundamental constants of nature and the International System of Units.

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Fundamental physical constants
;;; ===========================================================================

(defnode *speed-of-light* physical-constant
  :name "Speed of light in vacuum"
  :description "The speed of light in vacuum; a defining constant of the SI.
Exact value: 299,792,458 m/s."
  :value 299792458.0d0
  :unit "m/s"
  :symbol "c")

(defnode *planck-constant* physical-constant
  :name "Planck constant"
  :description "Fundamental constant relating energy and frequency of a photon.
E = hν. Exact value since 2019 SI redefinition."
  :value 6.62607015d-34
  :unit "J·s"
  :symbol "h")

(defnode *reduced-planck-constant* physical-constant
  :name "Reduced Planck constant"
  :description "h-bar = h/(2π). Ubiquitous in quantum mechanics."
  :value 1.054571817d-34
  :unit "J·s"
  :symbol "ℏ")

(defnode *gravitational-constant* physical-constant
  :name "Gravitational constant"
  :description "The constant of proportionality in Newton's law of universal gravitation.
F = GMm/r². Least precisely measured fundamental constant."
  :value 6.67430d-11
  :unit "m³/(kg·s²)"
  :symbol "G")

(defnode *boltzmann-constant* physical-constant
  :name "Boltzmann constant"
  :description "Relates average kinetic energy of particles in a gas to temperature.
E = (3/2)kT. Exact value since 2019 SI redefinition."
  :value 1.380649d-23
  :unit "J/K"
  :symbol "kB")

(defnode *elementary-charge* physical-constant
  :name "Elementary charge"
  :description "The electric charge carried by a single proton.
Exact value since 2019 SI redefinition."
  :value 1.602176634d-19
  :unit "C"
  :symbol "e")

(defnode *avogadro-constant* physical-constant
  :name "Avogadro constant"
  :description "Number of entities per mole. Exact value since 2019 SI redefinition."
  :value 6.02214076d23
  :unit "mol⁻¹"
  :symbol "NA")

(defnode *vacuum-permittivity* physical-constant
  :name "Vacuum permittivity"
  :description "Electric constant; permittivity of free space.
Appears in Coulomb's law and Maxwell's equations."
  :value 8.8541878128d-12
  :unit "F/m"
  :symbol "ε₀")

(defnode *vacuum-permeability* physical-constant
  :name "Vacuum permeability"
  :description "Magnetic constant; permeability of free space.
μ₀ = 4π × 10⁻⁷ H/m (exact before 2019, now derived)."
  :value 1.25663706212d-6
  :unit "H/m"
  :symbol "μ₀")

(defnode *electron-mass* physical-constant
  :name "Electron mass"
  :description "Rest mass of the electron."
  :value 9.1093837015d-31
  :unit "kg"
  :symbol "me")

(defnode *proton-mass* physical-constant
  :name "Proton mass"
  :description "Rest mass of the proton."
  :value 1.67262192369d-27
  :unit "kg"
  :symbol "mp")

(defnode *neutron-mass* physical-constant
  :name "Neutron mass"
  :description "Rest mass of the neutron."
  :value 1.67492749804d-27
  :unit "kg"
  :symbol "mn")

(defnode *fine-structure-constant* physical-constant
  :name "Fine-structure constant"
  :description "Dimensionless constant characterizing the strength of the electromagnetic
interaction. α = e²/(4πε₀ℏc) ≈ 1/137."
  :value 7.2973525693d-3
  :unit "dimensionless"
  :symbol "α")

(defnode *stefan-boltzmann-constant* physical-constant
  :name "Stefan-Boltzmann constant"
  :description "Constant in the Stefan-Boltzmann law: total power radiated by a
black body per unit area is σT⁴."
  :value 5.670374419d-8
  :unit "W/(m²·K⁴)"
  :symbol "σ")

(defnode *coulomb-constant* physical-constant
  :name "Coulomb constant"
  :description "Constant of proportionality in Coulomb's law. ke = 1/(4πε₀)."
  :value 8.9875517923d9
  :unit "N·m²/C²"
  :symbol "ke")

(defnode *gas-constant* physical-constant
  :name "Molar gas constant"
  :description "The gas constant R = NA·kB. Appears in the ideal gas law PV = nRT."
  :value 8.314462618d0
  :unit "J/(mol·K)"
  :symbol "R")

(defnode *wien-displacement-constant* physical-constant
  :name "Wien displacement constant"
  :description "Constant in Wien's displacement law: λmax = b/T."
  :value 2.897771955d-3
  :unit "m·K"
  :symbol "b")

(defnode *rydberg-constant* physical-constant
  :name "Rydberg constant"
  :description "Constant relating to atomic spectra; R∞ = me·e⁴/(8ε₀²h³c)."
  :value 1.0973731568160d7
  :unit "m⁻¹"
  :symbol "R∞")

(defnode *bohr-radius* physical-constant
  :name "Bohr radius"
  :description "The most probable distance between the proton and electron in a
ground-state hydrogen atom."
  :value 5.29177210903d-11
  :unit "m"
  :symbol "a₀")

(defnode *bohr-magneton* physical-constant
  :name "Bohr magneton"
  :description "Natural unit of magnetic moment for an electron."
  :value 9.2740100783d-24
  :unit "J/T"
  :symbol "μB")

(defnode *nuclear-magneton* physical-constant
  :name "Nuclear magneton"
  :description "Natural unit of magnetic moment for nucleons."
  :value 5.0507837461d-27
  :unit "J/T"
  :symbol "μN")

(defnode *planck-length* physical-constant
  :name "Planck length"
  :description "Natural unit of length; scale at which quantum gravity effects become significant.
lP = √(ℏG/c³) ≈ 1.616 × 10⁻³⁵ m."
  :value 1.616255d-35
  :unit "m"
  :symbol "lP")

(defnode *planck-time* physical-constant
  :name "Planck time"
  :description "Natural unit of time; tP = lP/c ≈ 5.391 × 10⁻⁴⁴ s."
  :value 5.391247d-44
  :unit "s"
  :symbol "tP")

(defnode *planck-mass* physical-constant
  :name "Planck mass"
  :description "Natural unit of mass; mP = √(ℏc/G) ≈ 2.176 × 10⁻⁸ kg."
  :value 2.176434d-8
  :unit "kg"
  :symbol "mP")

(defnode *planck-temperature* physical-constant
  :name "Planck temperature"
  :description "Natural unit of temperature; TP = mP·c²/kB ≈ 1.416 × 10³² K."
  :value 1.416784d32
  :unit "K"
  :symbol "TP")

;;; ===========================================================================
;;; SI base units (7)
;;; ===========================================================================

(defnode *meter* si-base-unit
  :name "Metre"
  :description "SI base unit of length. Defined by fixing the speed of light c."
  :symbol "m"
  :dimension :length)

(defnode *kilogram* si-base-unit
  :name "Kilogram"
  :description "SI base unit of mass. Defined by fixing the Planck constant h."
  :symbol "kg"
  :dimension :mass)

(defnode *second-unit* si-base-unit
  :name "Second"
  :description "SI base unit of time. Defined by the caesium-133 hyperfine transition frequency."
  :symbol "s"
  :dimension :time)

(defnode *ampere* si-base-unit
  :name "Ampere"
  :description "SI base unit of electric current. Defined by fixing the elementary charge e."
  :symbol "A"
  :dimension :electric-current)

(defnode *kelvin-unit* si-base-unit
  :name "Kelvin"
  :description "SI base unit of thermodynamic temperature. Defined by fixing the Boltzmann constant kB."
  :symbol "K"
  :dimension :temperature)

(defnode *mole-unit* si-base-unit
  :name "Mole"
  :description "SI base unit of amount of substance. Defined by fixing the Avogadro constant NA."
  :symbol "mol"
  :dimension :amount-of-substance)

(defnode *candela* si-base-unit
  :name "Candela"
  :description "SI base unit of luminous intensity."
  :symbol "cd"
  :dimension :luminous-intensity)

;;; ===========================================================================
;;; SI derived units (selected)
;;; ===========================================================================

(defnode *newton-unit* si-derived-unit
  :name "Newton"
  :description "SI unit of force. 1 N = 1 kg·m/s²."
  :symbol "N"
  :dimension :force
  :derivation "kg·m/s²")

(defnode *joule-unit* si-derived-unit
  :name "Joule"
  :description "SI unit of energy. 1 J = 1 N·m = 1 kg·m²/s²."
  :symbol "J"
  :dimension :energy
  :derivation "kg·m²/s²")

(defnode *watt-unit* si-derived-unit
  :name "Watt"
  :description "SI unit of power. 1 W = 1 J/s = 1 kg·m²/s³."
  :symbol "W"
  :dimension :power
  :derivation "kg·m²/s³")

(defnode *pascal-unit* si-derived-unit
  :name "Pascal"
  :description "SI unit of pressure. 1 Pa = 1 N/m² = 1 kg/(m·s²)."
  :symbol "Pa"
  :dimension :pressure
  :derivation "kg/(m·s²)")

(defnode *coulomb-unit* si-derived-unit
  :name "Coulomb"
  :description "SI unit of electric charge. 1 C = 1 A·s."
  :symbol "C"
  :dimension :electric-charge
  :derivation "A·s")

(defnode *volt-unit* si-derived-unit
  :name "Volt"
  :description "SI unit of electric potential. 1 V = 1 W/A = 1 kg·m²/(A·s³)."
  :symbol "V"
  :dimension :electric-potential
  :derivation "kg·m²/(A·s³)")

(defnode *ohm-unit* si-derived-unit
  :name "Ohm"
  :description "SI unit of electrical resistance. 1 Ω = 1 V/A."
  :symbol "Ω"
  :dimension :resistance
  :derivation "kg·m²/(A²·s³)")

(defnode *farad-unit* si-derived-unit
  :name "Farad"
  :description "SI unit of capacitance. 1 F = 1 C/V."
  :symbol "F"
  :dimension :capacitance
  :derivation "A²·s⁴/(kg·m²)")

(defnode *henry-unit* si-derived-unit
  :name "Henry"
  :description "SI unit of inductance. 1 H = 1 V·s/A."
  :symbol "H"
  :dimension :inductance
  :derivation "kg·m²/(A²·s²)")

(defnode *tesla-unit* si-derived-unit
  :name "Tesla"
  :description "SI unit of magnetic flux density. 1 T = 1 V·s/m² = 1 kg/(A·s²)."
  :symbol "T"
  :dimension :magnetic-flux-density
  :derivation "kg/(A·s²)")

(defnode *weber-unit* si-derived-unit
  :name "Weber"
  :description "SI unit of magnetic flux. 1 Wb = 1 V·s."
  :symbol "Wb"
  :dimension :magnetic-flux
  :derivation "kg·m²/(A·s²)")

(defnode *hertz-unit* si-derived-unit
  :name "Hertz"
  :description "SI unit of frequency. 1 Hz = 1 s⁻¹."
  :symbol "Hz"
  :dimension :frequency
  :derivation "s⁻¹")

(defnode *siemens-unit* si-derived-unit
  :name "Siemens"
  :description "SI unit of electrical conductance. 1 S = 1/Ω."
  :symbol "S"
  :dimension :conductance
  :derivation "A²·s³/(kg·m²)")

(defnode *becquerel-unit* si-derived-unit
  :name "Becquerel"
  :description "SI unit of radioactivity (decays per second). 1 Bq = 1 s⁻¹."
  :symbol "Bq"
  :dimension :radioactivity
  :derivation "s⁻¹")

(defnode *gray-unit* si-derived-unit
  :name "Gray"
  :description "SI unit of absorbed radiation dose. 1 Gy = 1 J/kg."
  :symbol "Gy"
  :dimension :absorbed-dose
  :derivation "m²/s²")

(defnode *sievert-unit* si-derived-unit
  :name "Sievert"
  :description "SI unit of equivalent radiation dose. 1 Sv = 1 J/kg (weighted)."
  :symbol "Sv"
  :dimension :dose-equivalent
  :derivation "m²/s²")

(defnode *lumen-unit* si-derived-unit
  :name "Lumen"
  :description "SI unit of luminous flux. 1 lm = 1 cd·sr."
  :symbol "lm"
  :dimension :luminous-flux
  :derivation "cd·sr")

(defnode *lux-unit* si-derived-unit
  :name "Lux"
  :description "SI unit of illuminance. 1 lx = 1 lm/m²."
  :symbol "lx"
  :dimension :illuminance
  :derivation "cd·sr/m²")
