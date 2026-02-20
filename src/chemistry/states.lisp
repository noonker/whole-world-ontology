;;;; states.lisp — States of matter and phase transitions

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Classical states of matter
;;; ===========================================================================

(defnode *solid* state-of-matter
  :name "Solid"
  :description "State with definite shape and volume; particles in fixed lattice positions.")

(defnode *liquid* state-of-matter
  :name "Liquid"
  :description "State with definite volume but no fixed shape; particles flow past each other.")

(defnode *gas* state-of-matter
  :name "Gas"
  :description "State with neither definite shape nor volume; particles move freely.")

(defnode *plasma* state-of-matter
  :name "Plasma"
  :description "Ionized gas; electrons stripped from atoms, forming a soup of ions and free electrons.")

;;; ===========================================================================
;;; Exotic / non-classical states
;;; ===========================================================================

(defnode *bose-einstein-condensate* state-of-matter
  :name "Bose-Einstein condensate"
  :description "State near absolute zero where bosonic atoms collapse into the lowest quantum state.")

(defnode *fermionic-condensate* state-of-matter
  :name "Fermionic condensate"
  :description "State near absolute zero where fermions form Cooper-like pairs and condense.")

(defnode *superfluid* state-of-matter
  :name "Superfluid"
  :description "State exhibiting zero viscosity and quantized vortices (e.g. He-4 below lambda point).")

(defnode *supercritical-fluid* state-of-matter
  :name "Supercritical fluid"
  :description "State above both critical temperature and pressure; properties between liquid and gas.")

(defnode *glass-state* state-of-matter
  :name "Amorphous solid (glass)"
  :description "Non-crystalline solid lacking long-range order; kinetically trapped liquid.")

(defnode *liquid-crystal* state-of-matter
  :name "Liquid crystal"
  :description "State with properties between liquid and crystalline solid; orientational order.")

;;; ===========================================================================
;;; Phase transitions between classical states
;;; ===========================================================================

(defnode *melting* phase-transition
  :name "Melting"
  :description "Solid → Liquid. Occurs at the melting point."
  :from *solid* :to *liquid*)

(defnode *freezing* phase-transition
  :name "Freezing"
  :description "Liquid → Solid. Reverse of melting."
  :from *liquid* :to *solid*)

(defnode *vaporization* phase-transition
  :name "Vaporization"
  :description "Liquid → Gas. Includes boiling and evaporation."
  :from *liquid* :to *gas*)

(defnode *condensation* phase-transition
  :name "Condensation"
  :description "Gas → Liquid. Reverse of vaporization."
  :from *gas* :to *liquid*)

(defnode *sublimation* phase-transition
  :name "Sublimation"
  :description "Solid → Gas directly, bypassing the liquid phase."
  :from *solid* :to *gas*)

(defnode *deposition* phase-transition
  :name "Deposition"
  :description "Gas → Solid directly, bypassing the liquid phase."
  :from *gas* :to *solid*)

(defnode *ionization-transition* phase-transition
  :name "Ionization"
  :description "Gas → Plasma. Stripping electrons from atoms at high energy."
  :from *gas* :to *plasma*)

(defnode *recombination-transition* phase-transition
  :name "Recombination"
  :description "Plasma → Gas. Ions capture electrons."
  :from *plasma* :to *gas*)
