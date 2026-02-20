;;;; acid-base.lisp — Acid-base chemistry concepts

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Classes
;;; ===========================================================================

(defclass acid-base-concept (ontology-node) ()
  (:documentation "A concept from acid-base chemistry."))

(defclass acid-base-theory (ontology-node) ()
  (:documentation "A theoretical framework for acid-base behavior."))

(defclass ph-indicator (ontology-node)
  ((ph-range-low :initarg :ph-low :accessor ph-range-low :initform nil)
   (ph-range-high :initarg :ph-high :accessor ph-range-high :initform nil)
   (acid-color :initarg :acid-color :accessor acid-color :initform nil)
   (base-color :initarg :base-color :accessor base-color :initform nil))
  (:documentation "A pH indicator with color-change range."))

;;; ===========================================================================
;;; Acid-base theories
;;; ===========================================================================

(defnode *arrhenius-theory* acid-base-theory
  :name "Arrhenius acid-base theory"
  :description "Acid: produces H+ in water. Base: produces OH- in water.
Limited to aqueous solutions. Acid + Base → Salt + Water.")

(defnode *bronsted-lowry-theory* acid-base-theory
  :name "Brønsted-Lowry acid-base theory"
  :description "Acid: proton (H+) donor. Base: proton acceptor. Broader than Arrhenius;
works in non-aqueous solvents. Every acid has a conjugate base and vice versa.")

(defnode *lewis-theory* acid-base-theory
  :name "Lewis acid-base theory"
  :description "Acid: electron-pair acceptor. Base: electron-pair donor. Broadest definition.
Encompasses Brønsted-Lowry as a special case. Metal ions are Lewis acids; ligands are Lewis bases.")

(defnode *hard-soft-acid-base* acid-base-theory
  :name "Hard-soft acid-base (HSAB) theory"
  :description "Pearson's principle: hard acids prefer hard bases, soft acids prefer soft bases.
Hard = small, high charge, low polarizability. Soft = large, low charge, high polarizability.
Predicts stability of metal-ligand complexes.")

;;; ===========================================================================
;;; Core acid-base concepts
;;; ===========================================================================

(defnode *ph-concept* acid-base-concept
  :name "pH"
  :description "pH = -log10[H+]. Measure of acidity on a logarithmic scale.
pH 7 = neutral (at 25°C), pH < 7 = acidic, pH > 7 = basic. Range typically 0-14.")

(defnode *poh-concept* acid-base-concept
  :name "pOH"
  :description "pOH = -log10[OH-]. pH + pOH = 14.00 at 25°C (since Kw = 10^-14).")

(defnode *pka-concept* acid-base-concept
  :name "pKa"
  :description "pKa = -log10(Ka). Measure of acid strength. Lower pKa = stronger acid.
HCl: pKa ≈ -7. Acetic acid: pKa = 4.76. Water: pKa = 15.7.")

(defnode *pkb-concept* acid-base-concept
  :name "pKb"
  :description "pKb = -log10(Kb). Measure of base strength. Lower pKb = stronger base.
pKa + pKb = pKw = 14.00 at 25°C for conjugate pairs.")

(defnode *ka-concept* acid-base-concept
  :name "Acid dissociation constant (Ka)"
  :description "Ka = [H+][A-]/[HA]. Equilibrium constant for acid dissociation in water.
Large Ka = strong acid. For polyprotic acids: Ka1 > Ka2 > Ka3.")

(defnode *kb-concept* acid-base-concept
  :name "Base dissociation constant (Kb)"
  :description "Kb = [BH+][OH-]/[B]. Equilibrium constant for base protonation in water.")

(defnode *kw-concept* acid-base-concept
  :name "Autoionization constant of water (Kw)"
  :description "Kw = [H+][OH-] = 1.0 × 10^-14 at 25°C. Temperature dependent.
Kw = Ka × Kb for any conjugate acid-base pair.")

(defnode *conjugate-acid-base-pair* acid-base-concept
  :name "Conjugate acid-base pair"
  :description "An acid and the base that forms when it donates a proton (and vice versa).
HA/A- is a conjugate pair. Strong acid → weak conjugate base.")

(defnode *amphoteric-concept* acid-base-concept
  :name "Amphoteric substance"
  :description "A substance that can act as either an acid or a base. Examples: water,
amino acids, Al(OH)3, Zn(OH)2, HSO4-.")

(defnode *buffer-solution* acid-base-concept
  :name "Buffer solution"
  :description "Solution that resists pH changes upon addition of small amounts of acid or base.
Contains a weak acid and its conjugate base (or weak base and conjugate acid).
Henderson-Hasselbalch: pH = pKa + log([A-]/[HA]).")

(defnode *henderson-hasselbalch* acid-base-concept
  :name "Henderson-Hasselbalch equation"
  :description "pH = pKa + log([A-]/[HA]). Relates pH to the ratio of conjugate base to acid
concentrations. Valid for buffer solutions. At [A-] = [HA], pH = pKa.")

(defnode *equivalence-point* acid-base-concept
  :name "Equivalence point"
  :description "Point in a titration where moles of acid = moles of base. pH at equivalence
depends on the salt formed: strong/strong → pH 7, weak acid/strong base → pH > 7.")

(defnode *titration-concept* acid-base-concept
  :name "Titration"
  :description "Quantitative analytical technique: measured volume of titrant of known concentration
is added to analyte until the equivalence point. Detected by indicator or pH meter.")

(defnode *neutralization-concept* acid-base-concept
  :name "Neutralization"
  :description "Reaction of an acid with a base to form water and a salt.
Strong acid + strong base: ΔH° ≈ -55.8 kJ/mol (enthalpy of neutralization).")

(defnode *polyprotic-acid-concept* acid-base-concept
  :name "Polyprotic acid"
  :description "Acid that can donate more than one proton. H2SO4 (diprotic), H3PO4 (triprotic).
Sequential dissociation: Ka1 >> Ka2 >> Ka3. Each proton lost is harder to remove.")

(defnode *leveling-effect* acid-base-concept
  :name "Leveling effect"
  :description "A solvent imposes an upper limit on acid/base strength. In water, all strong
acids appear equally strong because they fully dissociate. Use non-aqueous solvents to differentiate.")

;;; ===========================================================================
;;; pH indicators
;;; ===========================================================================

(defnode *methyl-orange* ph-indicator
  :name "Methyl orange"
  :description "Azo dye indicator. Transition range pH 3.1-4.4. Used for strong acid / strong base titrations."
  :ph-low 3.1 :ph-high 4.4 :acid-color "red" :base-color "yellow")

(defnode *bromothymol-blue* ph-indicator
  :name "Bromothymol blue"
  :description "Sulfonephthalein indicator. Transition range pH 6.0-7.6."
  :ph-low 6.0 :ph-high 7.6 :acid-color "yellow" :base-color "blue")

(defnode *phenolphthalein* ph-indicator
  :name "Phenolphthalein"
  :description "Classic indicator for strong base titrations. Transition range pH 8.2-10.0."
  :ph-low 8.2 :ph-high 10.0 :acid-color "colorless" :base-color "pink")

(defnode *litmus-indicator* ph-indicator
  :name "Litmus"
  :description "Natural indicator from lichens. Transition around pH 5-8. Simple acid/base test."
  :ph-low 5.0 :ph-high 8.0 :acid-color "red" :base-color "blue")

(defnode *universal-indicator* ph-indicator
  :name "Universal indicator"
  :description "Mixture of indicators giving continuous color change across pH range.
Red (pH 1) → yellow (pH 4) → green (pH 7) → blue (pH 10) → violet (pH 13)."
  :ph-low 1.0 :ph-high 13.0 :acid-color "red" :base-color "violet")

(defnode *thymol-blue* ph-indicator
  :name "Thymol blue"
  :description "Diprotic indicator with two transition ranges: pH 1.2-2.8 (red→yellow)
and pH 8.0-9.6 (yellow→blue)."
  :ph-low 1.2 :ph-high 9.6 :acid-color "red" :base-color "blue")
