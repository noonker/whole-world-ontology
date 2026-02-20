;;;; crystal-structures.lisp — Crystal systems, lattices, and solid-state concepts

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Classes
;;; ===========================================================================

(defclass crystal-system (ontology-node)
  ((axes-description :initarg :axes :accessor axes-description :initform nil)
   (angles-description :initarg :angles :accessor angles-description :initform nil))
  (:documentation "One of the seven crystal systems."))

(defclass crystal-structure-type (ontology-node)
  ((coordination-number :initarg :cn :accessor coordination-number :initform nil)
   (packing-efficiency :initarg :packing :accessor packing-efficiency :initform nil
    :documentation "Space filled as a percentage."))
  (:documentation "A common crystal structure type."))

(defclass solid-state-concept (ontology-node) ()
  (:documentation "A concept from solid-state chemistry / materials science."))

;;; ===========================================================================
;;; The seven crystal systems
;;; ===========================================================================

(defnode *cubic-system* crystal-system
  :name "Cubic (isometric) crystal system"
  :description "Highest symmetry. a = b = c, α = β = γ = 90°. Examples: NaCl, diamond, metals (Cu, Fe)."
  :axes "a = b = c" :angles "α = β = γ = 90°")

(defnode *tetragonal-system* crystal-system
  :name "Tetragonal crystal system"
  :description "a = b ≠ c, α = β = γ = 90°. Like cubic but stretched along one axis.
Examples: TiO2 (rutile), SnO2, zircon."
  :axes "a = b ≠ c" :angles "α = β = γ = 90°")

(defnode *orthorhombic-system* crystal-system
  :name "Orthorhombic crystal system"
  :description "a ≠ b ≠ c, α = β = γ = 90°. Three unequal axes at right angles.
Examples: sulfur, olivine, aragonite (CaCO3)."
  :axes "a ≠ b ≠ c" :angles "α = β = γ = 90°")

(defnode *hexagonal-system* crystal-system
  :name "Hexagonal crystal system"
  :description "a = b ≠ c, α = β = 90°, γ = 120°. Six-fold symmetry.
Examples: graphite, ZnO (wurtzite), ice, beryl."
  :axes "a = b ≠ c" :angles "α = β = 90°, γ = 120°")

(defnode *trigonal-system* crystal-system
  :name "Trigonal (rhombohedral) crystal system"
  :description "a = b = c, α = β = γ ≠ 90°. Three-fold rotational symmetry.
Examples: quartz, calcite, corundum (Al2O3)."
  :axes "a = b = c" :angles "α = β = γ ≠ 90°")

(defnode *monoclinic-system* crystal-system
  :name "Monoclinic crystal system"
  :description "a ≠ b ≠ c, α = γ = 90°, β ≠ 90°. One oblique angle.
Examples: gypsum, monoclinic sulfur, orthoclase feldspar."
  :axes "a ≠ b ≠ c" :angles "α = γ = 90°, β ≠ 90°")

(defnode *triclinic-system* crystal-system
  :name "Triclinic crystal system"
  :description "Lowest symmetry. a ≠ b ≠ c, α ≠ β ≠ γ ≠ 90°.
Examples: plagioclase feldspar, kyanite, K2Cr2O7."
  :axes "a ≠ b ≠ c" :angles "α ≠ β ≠ γ ≠ 90°")

;;; ===========================================================================
;;; Common crystal structure types
;;; ===========================================================================

(defnode *fcc-structure* crystal-structure-type
  :name "Face-centered cubic (FCC)"
  :description "Atoms at corners and face centers of cube. 4 atoms per unit cell.
CN = 12. 74% packing (closest-packed). ABCABC stacking.
Examples: Cu, Al, Au, Ag, Pb, Ni, Pt, γ-Fe."
  :cn 12 :packing 74.0)

(defnode *bcc-structure* crystal-structure-type
  :name "Body-centered cubic (BCC)"
  :description "Atoms at corners and body center of cube. 2 atoms per unit cell.
CN = 8. 68% packing. Examples: α-Fe, Cr, W, Mo, V, Na, K, Ba."
  :cn 8 :packing 68.0)

(defnode *hcp-structure* crystal-structure-type
  :name "Hexagonal close-packed (HCP)"
  :description "ABAB stacking of hexagonal layers. 6 atoms per unit cell.
CN = 12. 74% packing (same as FCC). Examples: Mg, Ti, Zn, Co, Zr, Cd."
  :cn 12 :packing 74.0)

(defnode *simple-cubic-structure* crystal-structure-type
  :name "Simple cubic (SC)"
  :description "Atoms only at cube corners. 1 atom per unit cell.
CN = 6. 52% packing. Very rare. Example: α-Po."
  :cn 6 :packing 52.0)

(defnode *diamond-cubic-structure* crystal-structure-type
  :name "Diamond cubic"
  :description "Two interpenetrating FCC lattices. 8 atoms per unit cell. CN = 4.
34% packing. Tetrahedral geometry. Examples: diamond, Si, Ge, α-Sn."
  :cn 4 :packing 34.0)

(defnode *rock-salt-structure* crystal-structure-type
  :name "Rock salt (NaCl) structure"
  :description "Two interpenetrating FCC lattices of cation and anion. CN = 6 for both.
Examples: NaCl, KBr, MgO, CaO, FeO. Requires radius ratio 0.414-0.732."
  :cn 6 :packing nil)

(defnode *cesium-chloride-structure* crystal-structure-type
  :name "Cesium chloride (CsCl) structure"
  :description "Cation at body center, anions at cube corners (or vice versa). CN = 8 for both.
Not BCC (two different atoms). Examples: CsCl, CsBr, CsI."
  :cn 8 :packing nil)

(defnode *zinc-blende-structure* crystal-structure-type
  :name "Zinc blende (sphalerite) structure"
  :description "Like diamond but with two different atoms. FCC of anions with cations in half
the tetrahedral holes. CN = 4. Examples: ZnS, GaAs, InP, CdTe, diamond."
  :cn 4 :packing nil)

(defnode *wurtzite-structure* crystal-structure-type
  :name "Wurtzite structure"
  :description "HCP equivalent of zinc blende. CN = 4 for both ions.
Examples: ZnO, ZnS (wurtzite), AlN, GaN, SiC. Common in semiconductors."
  :cn 4 :packing nil)

(defnode *fluorite-structure* crystal-structure-type
  :name "Fluorite (CaF2) structure"
  :description "FCC of cations with anions filling ALL tetrahedral holes. CN: cation = 8, anion = 4.
Examples: CaF2, BaF2, UO2, ZrO2, CeO2. Anti-fluorite: Li2O, Na2O."
  :cn 8 :packing nil)

(defnode *rutile-structure* crystal-structure-type
  :name "Rutile (TiO2) structure"
  :description "Tetragonal. CN: Ti = 6 (octahedral), O = 3 (trigonal planar).
Examples: TiO2, SnO2, MnO2, RuO2. Important photocatalyst."
  :cn 6 :packing nil)

(defnode *perovskite-structure* crystal-structure-type
  :name "Perovskite (ABX3) structure"
  :description "A cation at corners, B cation at body center, X anions at face centers.
CN: A = 12, B = 6. Examples: CaTiO3, BaTiO3 (piezoelectric), many superconductors."
  :cn 12 :packing nil)

(defnode *spinel-structure* crystal-structure-type
  :name "Spinel (AB2O4) structure"
  :description "FCC of O2-; A2+ in 1/8 tetrahedral holes, B3+ in 1/2 octahedral holes.
Normal spinel: MgAl2O4. Inverse spinel: Fe3O4 (magnetite)."
  :cn nil :packing nil)

;;; ===========================================================================
;;; Solid-state concepts
;;; ===========================================================================

(defnode *unit-cell* solid-state-concept
  :name "Unit cell"
  :description "The smallest repeating unit of a crystal lattice. Defined by three edge
lengths (a, b, c) and three angles (α, β, γ). Tiling unit cells fills all space.")

(defnode *bravais-lattice* solid-state-concept
  :name "Bravais lattice"
  :description "One of 14 distinct three-dimensional lattice types. Combinations of the 7 crystal
systems with 4 centering types (P, I, F, C). Describes translational symmetry.")

(defnode *miller-indices* solid-state-concept
  :name "Miller indices"
  :description "Notation (hkl) for crystal planes and [hkl] for directions. Reciprocals of
fractional intercepts on crystallographic axes. Used in X-ray diffraction (Bragg's law).")

(defnode *braggs-law* solid-state-concept
  :name "Bragg's law"
  :description "nλ = 2d sin θ. Condition for constructive interference of X-rays diffracted
by crystal planes separated by distance d. Basis of X-ray crystallography.")

(defnode *band-theory* solid-state-concept
  :name "Band theory"
  :description "Electronic structure of solids: atomic orbitals merge into energy bands.
Valence band (filled), conduction band (empty), band gap between them.
Metals: no gap. Semiconductors: small gap. Insulators: large gap.")

(defnode *semiconductor-concept* solid-state-concept
  :name "Semiconductor"
  :description "Material with band gap ~0.1-4 eV. Conductivity between metal and insulator.
Intrinsic (pure): Si, Ge. Extrinsic: doped. n-type (P, As donors), p-type (B, Ga acceptors).")

(defnode *superconductor-concept* solid-state-concept
  :name "Superconductor"
  :description "Material with zero electrical resistance below critical temperature Tc.
Meissner effect: expels magnetic fields. Types: conventional (BCS theory, low Tc)
and high-Tc (cuprates, iron pnictides).")

(defnode *defect-concept* solid-state-concept
  :name "Crystal defects"
  :description "Imperfections in crystal structure. Point defects: vacancy (Schottky),
interstitial (Frenkel). Line defects: dislocations (edge, screw). Planar: grain boundaries,
stacking faults. Defects control mechanical, electrical, and optical properties.")

(defnode *alloy-concept* solid-state-concept
  :name "Alloy"
  :description "Mixture of metals (or metal + nonmetal). Substitutional alloy: similar-size atoms
replace each other (brass = Cu+Zn). Interstitial alloy: small atoms fit in gaps (steel = Fe+C).
Properties tuned by composition.")
