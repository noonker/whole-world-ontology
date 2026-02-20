;;;; bonds.lisp — Chemical bond types and their properties

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Covalent bonds by order
;;; ===========================================================================

(defnode *single-covalent-bond* covalent-bond
  :name "Single covalent bond"
  :description "Sharing of one electron pair between two atoms."
  :bond-order 1)

(defnode *double-covalent-bond* covalent-bond
  :name "Double covalent bond"
  :description "Sharing of two electron pairs between two atoms."
  :bond-order 2)

(defnode *triple-covalent-bond* covalent-bond
  :name "Triple covalent bond"
  :description "Sharing of three electron pairs between two atoms."
  :bond-order 3)

(defnode *aromatic-bond* covalent-bond
  :name "Aromatic bond"
  :description "Delocalized bond with intermediate order (~1.5) in aromatic rings."
  :bond-order 3/2)

(defnode *coordinate-covalent-bond* covalent-bond
  :name "Coordinate (dative) covalent bond"
  :description "Covalent bond where both electrons come from one atom."
  :bond-order 1)

(defnode *polar-covalent-bond* covalent-bond
  :name "Polar covalent bond"
  :description "Covalent bond with unequal electron sharing due to electronegativity difference."
  :bond-order 1)

(defnode *nonpolar-covalent-bond* covalent-bond
  :name "Nonpolar covalent bond"
  :description "Covalent bond with equal or nearly equal electron sharing."
  :bond-order 1)

;;; ===========================================================================
;;; Ionic bond
;;; ===========================================================================

(defnode *ionic-bond-node* ionic-bond
  :name "Ionic bond"
  :description "Electrostatic attraction between oppositely charged ions formed by
electron transfer, typically between metals and nonmetals.")

;;; ===========================================================================
;;; Metallic bond
;;; ===========================================================================

(defnode *metallic-bond-node* metallic-bond
  :name "Metallic bond"
  :description "Bond formed by delocalized 'sea of electrons' shared among
a lattice of metal cations.")

;;; ===========================================================================
;;; Intermolecular forces
;;; ===========================================================================

(defnode *hydrogen-bond* hydrogen-bond-type
  :name "Hydrogen bond"
  :description "Strong intermolecular attraction: H bonded to F/O/N attracted to
lone pair on another F/O/N atom. ~5–30 kJ/mol.")

(defnode *london-dispersion-force* van-der-waals-force
  :name "London dispersion force"
  :description "Weakest intermolecular force; arises from transient induced dipoles.
Present in all molecules. ~0.05–40 kJ/mol.")

(defnode *dipole-dipole-force* van-der-waals-force
  :name "Dipole-dipole force"
  :description "Attraction between the positive end of one polar molecule and the
negative end of another. ~5–25 kJ/mol.")

(defnode *ion-dipole-force* chemical-bond
  :name "Ion-dipole force"
  :description "Attraction between an ion and a polar molecule; key force in
solvation of ionic compounds in polar solvents.")
