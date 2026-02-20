;;;; spectroscopy.lisp — Spectroscopic and analytical chemistry methods

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Classes
;;; ===========================================================================

(defclass analytical-technique (ontology-node) ()
  (:documentation "An analytical chemistry technique or method."))

(defclass spectroscopic-technique (analytical-technique)
  ((radiation-type :initarg :radiation :accessor radiation-type :initform nil
    :documentation "Type of electromagnetic radiation used.")
   (wavelength-range :initarg :wavelength :accessor wavelength-range :initform nil
    :documentation "Wavelength range string.")
   (information-provided :initarg :info :accessor information-provided :initform nil
    :documentation "What structural information it provides."))
  (:documentation "A technique based on interaction of matter with electromagnetic radiation."))

(defclass separation-technique (analytical-technique) ()
  (:documentation "A technique for separating mixture components."))

(defclass chromatography-type (separation-technique) ()
  (:documentation "A chromatographic separation method."))

;;; ===========================================================================
;;; Spectroscopic techniques
;;; ===========================================================================

(defnode *uv-vis-spectroscopy* spectroscopic-technique
  :name "UV-Vis spectroscopy"
  :description "Absorption of ultraviolet-visible light (200-800 nm) causes electronic transitions.
Beer-Lambert law: A = εbc. Identifies conjugated systems, transition metals, concentration analysis."
  :radiation "ultraviolet-visible" :wavelength "200-800 nm"
  :info "Conjugation, chromophores, concentration")

(defnode *infrared-spectroscopy* spectroscopic-technique
  :name "Infrared (IR) spectroscopy"
  :description "Absorption of IR radiation (4000-400 cm⁻¹) causes molecular vibrations.
Identifies functional groups by characteristic frequencies: O-H (3200-3550), C=O (1700-1750),
N-H (3300-3500), C-H (2850-3000). Fingerprint region below 1500 cm⁻¹."
  :radiation "infrared" :wavelength "2500-25000 nm (4000-400 cm⁻¹)"
  :info "Functional groups, bond types, molecular identity")

(defnode *nmr-spectroscopy* spectroscopic-technique
  :name "Nuclear magnetic resonance (NMR) spectroscopy"
  :description "Nuclei with spin (¹H, ¹³C, ¹⁵N, ³¹P, ¹⁹F) absorb radiofrequency radiation in
a magnetic field. Chemical shift (δ, ppm) reveals electronic environment. Coupling patterns
reveal connectivity. Most powerful structure determination tool in organic chemistry."
  :radiation "radiofrequency" :wavelength "~1 m (at typical field strengths)"
  :info "Molecular structure, connectivity, stereochemistry, dynamics")

(defnode *proton-nmr* spectroscopic-technique
  :name "¹H NMR spectroscopy"
  :description "Most common NMR experiment. Chemical shifts 0-12 ppm. Integration gives relative
proton counts. Splitting patterns (n+1 rule) reveal neighboring protons.
Key shifts: TMS (0), alkyl (0.9-2), vinyl (4.5-6.5), aromatic (6.5-8.5), aldehyde (9-10)."
  :radiation "radiofrequency" :info "Proton environment, connectivity, integration")

(defnode *carbon-13-nmr* spectroscopic-technique
  :name "¹³C NMR spectroscopy"
  :description "Chemical shifts 0-220 ppm. Wider range than ¹H. Low natural abundance (1.1%)
requires more sample/time. DEPT experiment distinguishes CH3, CH2, CH, C.
Key shifts: alkyl (10-50), C-O (50-90), aromatic (110-160), C=O (170-220)."
  :radiation "radiofrequency" :info "Carbon skeleton, functional groups")

(defnode *mass-spectrometry* analytical-technique
  :name "Mass spectrometry (MS)"
  :description "Ionize molecules, separate by mass-to-charge ratio (m/z). Determines molecular
weight and formula. Fragmentation pattern is a fingerprint. High-resolution MS gives exact mass
for molecular formula determination. Common ionization: EI, ESI, MALDI.")

(defnode *x-ray-crystallography* analytical-technique
  :name "X-ray crystallography"
  :description "Diffraction of X-rays by crystal lattice. Bragg's law: nλ = 2d sin θ.
Determines 3D atomic positions with sub-angstrom resolution. Requires single crystal.
Gold standard for molecular structure. Synchrotron sources for proteins.")

(defnode *x-ray-fluorescence* spectroscopic-technique
  :name "X-ray fluorescence (XRF)"
  :description "X-ray excitation causes inner-shell electron ejection; characteristic X-rays emitted
as outer electrons fill vacancy. Element-specific. Non-destructive. Used for elemental analysis
of metals, minerals, environmental samples."
  :radiation "X-ray" :wavelength "0.01-10 nm"
  :info "Elemental composition")

(defnode *raman-spectroscopy* spectroscopic-technique
  :name "Raman spectroscopy"
  :description "Inelastic scattering of monochromatic light. Complementary to IR: Raman-active
modes involve polarizability change, IR-active modes involve dipole change. Good for symmetric
vibrations, aqueous solutions (water is weak Raman scatterer)."
  :radiation "visible/near-IR laser" :wavelength "varies"
  :info "Molecular vibrations, crystal structure, polymorphism")

(defnode *fluorescence-spectroscopy* spectroscopic-technique
  :name "Fluorescence spectroscopy"
  :description "Excitation by UV/visible light → emission at longer wavelength (Stokes shift).
Very sensitive (single-molecule detection possible). Used in biology (GFP, labeled antibodies),
analytical chemistry, materials science."
  :radiation "UV-visible" :wavelength "excitation 200-600 nm"
  :info "Fluorophore environment, concentration, binding")

(defnode *atomic-absorption* spectroscopic-technique
  :name "Atomic absorption spectroscopy (AAS)"
  :description "Atomized sample absorbs element-specific wavelengths from a hollow cathode lamp.
Quantitative elemental analysis. Flame AAS or graphite furnace (higher sensitivity).
One element at a time."
  :radiation "UV-visible" :wavelength "element-specific lines"
  :info "Elemental concentration (metals)")

(defnode *icp-oes* spectroscopic-technique
  :name "ICP-OES"
  :description "Inductively coupled plasma optical emission spectroscopy. Plasma (6000-10000 K)
excites atoms, which emit characteristic wavelengths. Multi-element analysis simultaneously.
ppb-ppm detection limits."
  :radiation "UV-visible emission" :wavelength "element-specific"
  :info "Multi-element concentration")

(defnode *icp-ms* analytical-technique
  :name "ICP-MS"
  :description "Inductively coupled plasma mass spectrometry. Plasma ionizes sample; ions separated
by m/z. Sub-ppb detection limits for most elements. Isotope ratio measurements.
Most sensitive multi-element technique.")

(defnode *epr-spectroscopy* spectroscopic-technique
  :name "Electron paramagnetic resonance (EPR/ESR)"
  :description "Microwave absorption by unpaired electrons in a magnetic field. Detects free
radicals, transition metal ions, defect centers. Analogous to NMR but for electrons."
  :radiation "microwave" :wavelength "~3 cm (X-band)"
  :info "Unpaired electrons, radical identity, metal oxidation state")

(defnode *mossbauer-spectroscopy* spectroscopic-technique
  :name "Mössbauer spectroscopy"
  :description "Recoil-free nuclear gamma-ray absorption. Most common: ⁵⁷Fe. Reveals oxidation
state, spin state, magnetic ordering, and coordination environment. Used in mineralogy and
materials science."
  :radiation "gamma-ray" :wavelength "~0.086 nm (⁵⁷Fe)"
  :info "Oxidation state, spin state, magnetic properties")

;;; ===========================================================================
;;; Separation techniques
;;; ===========================================================================

(defnode *distillation* separation-technique
  :name "Distillation"
  :description "Separation based on differences in boiling point. Heat liquid mixture; vapor
enriched in lower-BP component. Simple (large ΔBP), fractional (column with plates/packing),
vacuum (reduced pressure for heat-sensitive compounds), steam distillation.")

(defnode *filtration* separation-technique
  :name "Filtration"
  :description "Separation of solid from liquid using a porous barrier (filter paper, frit, membrane).
Gravity filtration, vacuum (Büchner funnel), hot filtration. Membrane filtration for
ultrafine particles.")

(defnode *extraction* separation-technique
  :name "Liquid-liquid extraction"
  :description "Transfer of solute between two immiscible solvents based on partition coefficient.
Separatory funnel. Multiple extractions more efficient than one large volume.
Governs: K = [solute]organic / [solute]aqueous.")

(defnode *recrystallization* separation-technique
  :name "Recrystallization"
  :description "Purification of solids by dissolving in hot solvent and cooling. Impurities
remain in solution (if less concentrated). Requires a solvent where solubility increases
significantly with temperature.")

(defnode *centrifugation* separation-technique
  :name "Centrifugation"
  :description "Separation by centrifugal force based on density/size. Ultracentrifugation
(>100,000 g) for macromolecules. Differential centrifugation separates cell organelles.
Density-gradient for fine separations.")

(defnode *electrophoresis-technique* separation-technique
  :name "Electrophoresis"
  :description "Separation of charged molecules in an electric field through a gel or capillary.
SDS-PAGE for proteins (by molecular weight), agarose gel for DNA/RNA.
Capillary electrophoresis for high-resolution analytical separations.")

;;; ===========================================================================
;;; Chromatography
;;; ===========================================================================

(defnode *gas-chromatography* chromatography-type
  :name "Gas chromatography (GC)"
  :description "Mobile phase: inert carrier gas (He, N2). Stationary phase: coated capillary column.
Separates volatile compounds. Coupled with MS (GC-MS) for identification.
Applications: petrochemicals, environmental, forensics, food/flavor.")

(defnode *hplc* chromatography-type
  :name "High-performance liquid chromatography (HPLC)"
  :description "Mobile phase: liquid solvents (gradient elution). High-pressure pumps through
packed column. Normal-phase (polar stationary) or reverse-phase (C18 nonpolar stationary).
Workhorse of pharmaceutical analysis. UV, fluorescence, MS detection.")

(defnode *thin-layer-chromatography* chromatography-type
  :name "Thin-layer chromatography (TLC)"
  :description "Planar chromatography on a silica/alumina plate. Quick, inexpensive monitoring
of reactions. Rf = distance(spot)/distance(solvent front). Visualization by UV, iodine, staining.")

(defnode *column-chromatography* chromatography-type
  :name "Column chromatography"
  :description "Gravity-driven liquid chromatography through packed column (silica/alumina).
Preparative-scale purification. Flash chromatography uses air/N2 pressure for faster flow.")

(defnode *ion-exchange-chromatography* chromatography-type
  :name "Ion exchange chromatography"
  :description "Separates ions by reversible exchange with stationary-phase counter-ions.
Cation exchange (sulfonate groups) or anion exchange (quaternary ammonium).
Used for water softening, protein purification, amino acid analysis.")

(defnode *size-exclusion-chromatography* chromatography-type
  :name "Size exclusion chromatography (SEC/GPC)"
  :description "Separates by molecular size. Porous beads: small molecules enter pores (elute later),
large molecules excluded (elute first). Determines molecular weight distribution of polymers.
Gel filtration (aqueous) or GPC (organic solvents).")

(defnode *affinity-chromatography* chromatography-type
  :name "Affinity chromatography"
  :description "Separation based on specific biological interactions. Ligand immobilized on
stationary phase; target biomolecule binds specifically. Elute by competition or pH change.
Examples: antibody-antigen, His-tag/Ni-NTA, lectin-sugar.")
