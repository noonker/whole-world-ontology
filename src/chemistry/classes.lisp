;;;; classes.lisp — CLOS class hierarchy for the chemistry domain
;;;;
;;;; The class hierarchy itself encodes the primary taxonomic (is-a)
;;;; relationships.  Additional cross-cutting relationships are captured
;;;; as edges in relationships.lisp.

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; CHEMICAL-ELEMENT — abstract concept of an element
;;; ===========================================================================

(defclass chemical-element (ontology-node)
  ((atomic-number
    :initarg :atomic-number
    :accessor atomic-number
    :documentation "Proton count (Z).")
   (element-symbol
    :initarg :symbol
    :accessor element-symbol
    :documentation "IUPAC symbol, e.g. \"H\", \"He\".")
   (atomic-mass
    :initarg :atomic-mass
    :accessor atomic-mass
    :documentation "Standard atomic weight in unified atomic mass units (Da).")
   (element-group
    :initarg :group
    :accessor element-group
    :initform nil
    :documentation "Periodic table group (1–18), or NIL for lanthanides/actinides.")
   (element-period
    :initarg :period
    :accessor element-period
    :documentation "Periodic table period (1–7).")
   (element-block
    :initarg :block
    :accessor element-block
    :documentation "Orbital block: :s, :p, :d, or :f.")
   (phase-at-stp
    :initarg :phase
    :accessor phase-at-stp
    :initform :solid
    :documentation "Phase at standard temperature and pressure: :solid, :liquid, :gas, or :unknown.")
   (electronegativity
    :initarg :electronegativity
    :accessor electronegativity
    :initform nil
    :documentation "Pauling-scale electronegativity, or NIL if unmeasured.")
   (electron-configuration
    :initarg :electron-configuration
    :accessor electron-configuration
    :initform nil
    :documentation "Electron configuration string, e.g. \"1s1\" or \"[Ar] 3d10 4s2\"."))
  (:documentation "A chemical element — a species of atom defined by its atomic number."))

(defmethod print-object ((el chemical-element) stream)
  (print-unreadable-object (el stream :type t :identity nil)
    (format stream "~A (~A, Z=~D)"
            (node-name el) (element-symbol el) (atomic-number el))))

;;; ---------------------------------------------------------------------------
;;; Element categories (subclasses encode the periodic-table taxonomy)
;;; ---------------------------------------------------------------------------

(defclass alkali-metal (chemical-element) ()
  (:documentation "Group 1 metals (excluding hydrogen): Li, Na, K, Rb, Cs, Fr."))

(defclass alkaline-earth-metal (chemical-element) ()
  (:documentation "Group 2 metals: Be, Mg, Ca, Sr, Ba, Ra."))

(defclass transition-metal (chemical-element) ()
  (:documentation "Groups 3–12 d-block metals."))

(defclass post-transition-metal (chemical-element) ()
  (:documentation "Metals in the p-block: Al, Ga, In, Sn, Tl, Pb, Bi, Nh, Fl, Mc, Lv, Ts."))

(defclass metalloid (chemical-element) ()
  (:documentation "Elements with intermediate metallic/non-metallic character: B, Si, Ge, As, Sb, Te."))

(defclass reactive-nonmetal (chemical-element) ()
  (:documentation "Non-metallic elements that readily form compounds: H, C, N, O, F, P, S, Cl, Se, Br, I."))

(defclass noble-gas (chemical-element) ()
  (:documentation "Group 18 elements with filled valence shells: He, Ne, Ar, Kr, Xe, Rn, Og."))

(defclass lanthanide (chemical-element) ()
  (:documentation "4f-block elements: La through Lu."))

(defclass actinide (chemical-element) ()
  (:documentation "5f-block elements: Ac through Lr."))

(defclass unknown-category-element (chemical-element) ()
  (:documentation "Superheavy elements whose chemical properties are not yet well-characterized."))

;;; ===========================================================================
;;; PARTICLE hierarchy
;;; ===========================================================================

(defclass particle (ontology-node)
  ((mass
    :initarg :mass
    :accessor particle-mass
    :initform nil
    :documentation "Rest mass in eV/c^2 or kg, stored as a string for precision.")
   (charge
    :initarg :charge
    :accessor particle-charge
    :initform 0
    :documentation "Electric charge in units of elementary charge e.")
   (spin
    :initarg :spin
    :accessor particle-spin
    :initform nil
    :documentation "Intrinsic spin quantum number (e.g. 1/2, 1, 0)."))
  (:documentation "Any particle, fundamental or composite."))

(defclass fundamental-particle (particle) ()
  (:documentation "A particle not known to have substructure."))

(defclass quark (fundamental-particle)
  ((color-charge
    :initarg :color-charge
    :accessor quark-color-charge
    :initform nil))
  (:documentation "A fundamental particle that participates in the strong interaction."))

(defclass lepton (fundamental-particle) ()
  (:documentation "A fundamental particle that does not participate in the strong interaction."))

(defclass gauge-boson (fundamental-particle) ()
  (:documentation "A force-carrying boson (photon, W, Z, gluon)."))

(defclass scalar-boson (fundamental-particle) ()
  (:documentation "A spin-0 boson (Higgs)."))

(defclass composite-particle (particle) ()
  (:documentation "A particle composed of fundamental particles."))

(defclass baryon (composite-particle) ()
  (:documentation "A composite particle made of three quarks (e.g. proton, neutron)."))

(defclass meson (composite-particle) ()
  (:documentation "A composite particle made of a quark–antiquark pair."))

(defclass subatomic-particle (ontology-node)
  ((mass
    :initarg :mass
    :accessor particle-mass
    :initform nil)
   (charge
    :initarg :charge
    :accessor particle-charge
    :initform 0)
   (spin
    :initarg :spin
    :accessor particle-spin
    :initform nil))
  (:documentation "Convenience class for the familiar proton/neutron/electron."))

;;; ===========================================================================
;;; CHEMICAL-BOND hierarchy
;;; ===========================================================================

(defclass chemical-bond (ontology-node)
  ((bond-order
    :initarg :bond-order
    :accessor bond-order
    :initform 1
    :documentation "Bond order: 1 (single), 2 (double), 3 (triple), 1.5 (aromatic), etc.")
   (bond-energy
    :initarg :bond-energy
    :accessor bond-energy
    :initform nil
    :documentation "Typical bond dissociation energy in kJ/mol.")
   (bond-length
    :initarg :bond-length
    :accessor bond-length
    :initform nil
    :documentation "Typical bond length in picometers."))
  (:documentation "A type of chemical bond."))

(defclass covalent-bond (chemical-bond) ()
  (:documentation "A bond formed by sharing electron pairs."))

(defclass ionic-bond (chemical-bond) ()
  (:documentation "A bond formed by electrostatic attraction between ions."))

(defclass metallic-bond (chemical-bond) ()
  (:documentation "A bond formed by delocalized electrons in a metal lattice."))

(defclass hydrogen-bond-type (chemical-bond) ()
  (:documentation "An intermolecular attraction between a hydrogen atom bonded to an
electronegative atom and a lone pair on another electronegative atom."))

(defclass van-der-waals-force (chemical-bond) ()
  (:documentation "Weak intermolecular forces including London dispersion and dipole–dipole."))

;;; ===========================================================================
;;; STATE-OF-MATTER / PHASE-TRANSITION
;;; ===========================================================================

(defclass state-of-matter (ontology-node) ()
  (:documentation "A classical or exotic state of matter."))

(defclass phase-transition (ontology-node)
  ((from-state
    :initarg :from
    :accessor transition-from
    :documentation "The state of matter before the transition.")
   (to-state
    :initarg :to
    :accessor transition-to
    :documentation "The state of matter after the transition."))
  (:documentation "A transition between two states of matter."))

;;; ===========================================================================
;;; FUNCTIONAL-GROUP
;;; ===========================================================================

(defclass functional-group (ontology-node)
  ((smarts-pattern
    :initarg :smarts
    :accessor smarts-pattern
    :initform nil
    :documentation "SMARTS pattern for substructure search, if applicable."))
  (:documentation "A characteristic group of atoms that determines chemical reactivity."))

;;; ===========================================================================
;;; CHEMICAL-REACTION hierarchy
;;; ===========================================================================

(defclass chemical-reaction (ontology-node) ()
  (:documentation "A type or instance of chemical reaction."))

(defclass synthesis-reaction (chemical-reaction) ()
  (:documentation "A + B → AB"))

(defclass decomposition-reaction (chemical-reaction) ()
  (:documentation "AB → A + B"))

(defclass single-replacement-reaction (chemical-reaction) ()
  (:documentation "A + BC → AC + B"))

(defclass double-replacement-reaction (chemical-reaction) ()
  (:documentation "AB + CD → AD + CB"))

(defclass combustion-reaction (chemical-reaction) ()
  (:documentation "Fuel + O2 → CO2 + H2O (+ energy)"))

(defclass acid-base-reaction (chemical-reaction) ()
  (:documentation "Proton-transfer reaction: acid + base → salt + water."))

(defclass redox-reaction (chemical-reaction) ()
  (:documentation "Electron-transfer reaction: oxidation + reduction."))

(defclass precipitation-reaction (chemical-reaction) ()
  (:documentation "Reaction producing an insoluble solid (precipitate) from solution."))

(defclass nuclear-reaction (chemical-reaction) ()
  (:documentation "Reaction involving changes to atomic nuclei (fission, fusion, decay)."))

;;; ===========================================================================
;;; ORBITAL hierarchy
;;; ===========================================================================

(defclass orbital (ontology-node)
  ((angular-momentum-quantum
    :initarg :l
    :accessor orbital-l
    :documentation "Azimuthal quantum number: 0=s, 1=p, 2=d, 3=f."))
  (:documentation "An atomic orbital type."))

;;; ===========================================================================
;;; PERIODIC-TABLE structural nodes
;;; ===========================================================================

(defclass periodic-group (ontology-node)
  ((group-number
    :initarg :number
    :accessor group-number))
  (:documentation "A column (group) of the periodic table."))

(defclass periodic-period (ontology-node)
  ((period-number
    :initarg :number
    :accessor period-number))
  (:documentation "A row (period) of the periodic table."))

(defclass periodic-block (ontology-node)
  ((block-label
    :initarg :label
    :accessor block-label))
  (:documentation "An orbital block (s, p, d, f) of the periodic table."))
