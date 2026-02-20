;;;; condensed-matter.lisp — Band theory, semiconductors, superconductivity,
;;;;   magnetic materials, nanomaterials

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Band structure types
;;; ===========================================================================

(defnode *conductor-band* band-structure-type
  :name "Conductor (metal)"
  :description "Material with overlapping valence and conduction bands, or partially filled
conduction band. Electrons move freely. Resistivity ~10⁻⁸ Ω·m.
Examples: Cu, Ag, Au, Al.")

(defnode *insulator-band* band-structure-type
  :name "Insulator"
  :description "Material with a large band gap (> 3 eV) between valence and conduction bands.
Very few free charge carriers at room temperature. Resistivity > 10⁸ Ω·m.
Examples: diamond (5.5 eV), glass, rubber.")

(defnode *semiconductor-band* band-structure-type
  :name "Semiconductor"
  :description "Material with a small band gap (0.1-3 eV). Conductivity between metal and
insulator, increasing with temperature. Si: 1.1 eV, Ge: 0.67 eV, GaAs: 1.4 eV.
Basis of all modern electronics.")

(defnode *semimetal-band* band-structure-type
  :name "Semimetal"
  :description "Material with a small overlap between conduction and valence bands.
Very few charge carriers. Examples: Bi, Sb, graphite. Topological semimetals are
a frontier of condensed matter physics.")

;;; ===========================================================================
;;; Semiconductor types
;;; ===========================================================================

(defnode *intrinsic-semiconductor* semiconductor-type
  :name "Intrinsic semiconductor"
  :description "Pure semiconductor with no intentional doping. Equal numbers of electrons
and holes. Carrier concentration depends exponentially on temperature and band gap.
ni = √(NcNv) exp(−Eg/2kBT).")

(defnode *n-type-semiconductor* semiconductor-type
  :name "N-type semiconductor"
  :description "Semiconductor doped with donor atoms (e.g., P, As in Si).
Majority carriers: electrons. Minority carriers: holes.
Fermi level shifts toward conduction band.")

(defnode *p-type-semiconductor* semiconductor-type
  :name "P-type semiconductor"
  :description "Semiconductor doped with acceptor atoms (e.g., B, Ga in Si).
Majority carriers: holes. Minority carriers: electrons.
Fermi level shifts toward valence band.")

;;; ===========================================================================
;;; Condensed matter concepts
;;; ===========================================================================

(defnode *band-gap* condensed-matter-concept
  :name "Band gap"
  :description "Energy difference between the top of the valence band and bottom of the
conduction band. Determines electrical and optical properties. Direct band gap (GaAs):
efficient light emission. Indirect (Si): poor light emission.")

(defnode *fermi-level* condensed-matter-concept
  :name "Fermi level"
  :description "Energy level at which the probability of electron occupation is 50%
at any temperature. In metals: inside the conduction band. In intrinsic semiconductors:
near mid-gap. Determines contact potential, junction behavior.")

(defnode *phonon* condensed-matter-concept
  :name "Phonon"
  :description "Quantized lattice vibration. Acoustic phonons: low frequency, sound.
Optical phonons: higher frequency, interact with light. Determine thermal conductivity
(Debye model) and specific heat (T³ law at low T).")

(defnode *exciton* condensed-matter-concept
  :name "Exciton"
  :description "Bound state of an electron and hole attracted by Coulomb interaction.
Wannier excitons (large, delocalized) in semiconductors. Frenkel excitons (small, localized)
in molecular crystals. Important in solar cells and LEDs.")

(defnode *cooper-pair* condensed-matter-concept
  :name "Cooper pair"
  :description "Pair of electrons with opposite spin and momentum bound by lattice-mediated
attraction. Basis of BCS theory of superconductivity. Bosonic; condenses into
superconducting state below Tc.")

(defnode *bloch-theorem* condensed-matter-concept
  :name "Bloch's theorem"
  :description "In a periodic potential, electron wavefunctions have the form of a plane wave
modulated by a periodic function: ψk(r) = eik·r uk(r). Foundation of band theory.")

(defnode *brillouin-zone* condensed-matter-concept
  :name "Brillouin zone"
  :description "Primitive cell of the reciprocal lattice. Contains all unique wavevectors k.
Band structure is plotted along high-symmetry paths in the first Brillouin zone.")

(defnode *pn-junction* condensed-matter-concept
  :name "p-n junction"
  :description "Interface between p-type and n-type semiconductor. Depletion region forms.
Built-in potential barrier. Basis of diodes, solar cells, LEDs, transistors.
Forward bias: current flows. Reverse bias: current blocked.")

(defnode *hall-effect* condensed-matter-concept
  :name "Hall effect"
  :description "Voltage developed across a conductor transverse to current and magnetic field.
VH = IB/(nqt). Determines carrier type, concentration, and mobility.
Quantum Hall effect: quantized in 2D electron gas.")

;;; ===========================================================================
;;; Magnetic material types
;;; ===========================================================================

(defnode *ferromagnetic-material* magnetic-material-type
  :name "Ferromagnetic material"
  :description "Material with spontaneous magnetization below Curie temperature Tc.
Atomic magnetic moments align parallel via exchange interaction.
Fe (Tc = 770°C), Co (1115°C), Ni (358°C). Magnetic domains. Hysteresis.")

(defnode *paramagnetic-material* magnetic-material-type
  :name "Paramagnetic material"
  :description "Material weakly attracted by magnetic fields. Unpaired electrons align
with applied field but thermal fluctuations prevent permanent magnetization.
χ > 0, small. Curie law: χ = C/T. Al, Pt, O₂.")

(defnode *diamagnetic-material* magnetic-material-type
  :name "Diamagnetic material"
  :description "Material weakly repelled by magnetic fields. All paired electrons;
induced magnetic moment opposes applied field. χ < 0, very small.
Universal but weakest form of magnetism. Cu, Bi, water.")

(defnode *antiferromagnetic-material* magnetic-material-type
  :name "Antiferromagnetic material"
  :description "Material where adjacent atomic moments align antiparallel, canceling net
magnetization. Below Néel temperature TN. Examples: MnO, Cr.
Susceptibility peaks at TN.")

(defnode *ferrimagnetic-material* magnetic-material-type
  :name "Ferrimagnetic material"
  :description "Material with antiparallel but unequal magnetic moments, giving net
magnetization. Ferrites: Fe₃O₄ (magnetite). Used in hard drives, transformers,
microwave devices.")

;;; ===========================================================================
;;; Superconductor types
;;; ===========================================================================

(defnode *type-i-superconductor* superconductor-type
  :name "Type I superconductor"
  :description "Superconductor that completely expels magnetic flux (Meissner effect)
up to a critical field Hc, then abruptly returns to normal state.
Most elemental superconductors: Pb, Hg, Sn. Low Tc.")

(defnode *type-ii-superconductor* superconductor-type
  :name "Type II superconductor"
  :description "Superconductor with two critical fields. Between Hc1 and Hc2: mixed state
with magnetic flux vortices. Much higher Hc2 than Type I; useful for magnets.
Most alloys and compounds: Nb₃Sn, NbTi, YBCO.")

(defnode *high-tc-superconductor* superconductor-type
  :name "High-temperature superconductor"
  :description "Superconductor with Tc above liquid nitrogen temperature (77 K).
Cuprate ceramics: YBCO (Tc = 93 K), BSCCO (Tc = 110 K).
Mechanism not fully understood (not standard BCS). Record Tc under pressure: ~280 K.")

(defnode *bcs-theory* condensed-matter-concept
  :name "BCS theory"
  :description "Bardeen-Cooper-Schrieffer theory (1957) of conventional superconductivity.
Electrons form Cooper pairs via phonon-mediated attraction. Pairs condense into
a coherent quantum state with zero resistance. Predicts energy gap Δ and Tc.")

(defnode *meissner-effect* condensed-matter-concept
  :name "Meissner effect"
  :description "Complete expulsion of magnetic flux from a superconductor below Tc.
B = 0 inside the bulk. Not simply perfect conductivity (which would trap flux).
Basis of magnetic levitation.")

;;; ===========================================================================
;;; Nanomaterial types
;;; ===========================================================================

(defnode *carbon-nanotube* nanomaterial-type
  :name "Carbon nanotube"
  :description "Cylindrical nanostructure of rolled graphene. Single-walled (SWCNT) or
multi-walled (MWCNT). Metallic or semiconducting depending on chirality.
Exceptional strength, thermal and electrical conductivity.")

(defnode *graphene* nanomaterial-type
  :name "Graphene"
  :description "Single layer of carbon atoms in a hexagonal lattice. 2D material.
Extraordinary properties: strongest material known, highest electron mobility,
excellent thermal conductivity. Dirac cone band structure: massless fermions.")

(defnode *quantum-dot* nanomaterial-type
  :name "Quantum dot"
  :description "Semiconductor nanocrystal (2-10 nm) with quantum confinement in all 3 dimensions.
Discrete energy levels like an artificial atom. Size-tunable emission color.
Applications: displays, solar cells, bioimaging.")

(defnode *nanowire* nanomaterial-type
  :name "Nanowire"
  :description "One-dimensional nanostructure with diameter < 100 nm. Quantum confinement
in two dimensions. Si, ZnO, Ag nanowires. Applications: sensors, transistors,
solar cells, transparent conductors.")

(defnode *topological-insulator* condensed-matter-concept
  :name "Topological insulator"
  :description "Material that is insulating in the bulk but has conducting surface states
protected by time-reversal symmetry. Surface states are spin-polarized and robust
against disorder. Bi₂Se₃, Bi₂Te₃. Applications: spintronics, quantum computing.")
