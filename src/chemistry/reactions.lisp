;;;; reactions.lisp — Reaction type nodes

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Top-level reaction category nodes
;;; ===========================================================================

(defnode *synthesis-reaction-node* synthesis-reaction
  :name "Synthesis reaction"
  :description "Two or more reactants combine to form a single product. A + B → AB.
Example: 2 H2 + O2 → 2 H2O.")

(defnode *decomposition-reaction-node* decomposition-reaction
  :name "Decomposition reaction"
  :description "A single compound breaks down into two or more simpler substances. AB → A + B.
Example: 2 H2O2 → 2 H2O + O2.")

(defnode *single-replacement-node* single-replacement-reaction
  :name "Single replacement reaction"
  :description "An element replaces another in a compound. A + BC → AC + B.
Governed by the activity series.
Example: Zn + CuSO4 → ZnSO4 + Cu.")

(defnode *double-replacement-node* double-replacement-reaction
  :name "Double replacement reaction"
  :description "Cations and anions of two compounds exchange partners. AB + CD → AD + CB.
Also called metathesis.
Example: AgNO3 + NaCl → AgCl↓ + NaNO3.")

(defnode *combustion-reaction-node* combustion-reaction
  :name "Combustion reaction"
  :description "Rapid oxidation of a fuel by O2, producing oxides and energy (heat/light).
Complete combustion of hydrocarbons yields CO2 + H2O.
Example: CH4 + 2 O2 → CO2 + 2 H2O.")

(defnode *acid-base-reaction-node* acid-base-reaction
  :name "Acid-base reaction"
  :description "Proton transfer (Brønsted-Lowry) or electron-pair acceptance (Lewis).
Neutralization: acid + base → salt + water.
Example: HCl + NaOH → NaCl + H2O.")

(defnode *redox-reaction-node* redox-reaction
  :name "Redox reaction"
  :description "Oxidation-reduction: transfer of electrons between species.
Oxidation = loss of electrons; Reduction = gain of electrons.
Example: 2 Fe + 3 Cl2 → 2 FeCl3.")

(defnode *precipitation-reaction-node* precipitation-reaction
  :name "Precipitation reaction"
  :description "Mixing two solutions produces an insoluble solid (precipitate).
Governed by solubility rules.
Example: Pb(NO3)2 + 2 KI → PbI2↓ + 2 KNO3.")

(defnode *nuclear-fission-node* nuclear-reaction
  :name "Nuclear fission"
  :description "A heavy nucleus splits into lighter nuclei, releasing energy.
Example: U-235 + n → Ba-141 + Kr-92 + 3n.")

(defnode *nuclear-fusion-node* nuclear-reaction
  :name "Nuclear fusion"
  :description "Light nuclei combine into a heavier nucleus, releasing energy.
Example: 2H + 3H → 4He + n.")

(defnode *radioactive-decay-node* nuclear-reaction
  :name "Radioactive decay"
  :description "Unstable nucleus spontaneously emits radiation (alpha, beta, gamma).
Includes alpha decay, beta-minus, beta-plus, electron capture, gamma emission.")

;;; ===========================================================================
;;; More specific reaction types
;;; ===========================================================================

(defnode *addition-reaction-node* chemical-reaction
  :name "Addition reaction"
  :description "Two or more molecules combine, and no atoms are lost.
Typical of alkenes/alkynes: C=C + X-Y → X-C-C-Y.")

(defnode *elimination-reaction-node* chemical-reaction
  :name "Elimination reaction"
  :description "Atoms removed from a molecule to form a double/triple bond or ring.
Example: dehydration of alcohols to alkenes.")

(defnode *substitution-reaction-node* chemical-reaction
  :name "Substitution reaction"
  :description "One functional group replaces another in a molecule.
Includes SN1, SN2 (nucleophilic) and electrophilic aromatic substitution.")

(defnode *polymerization-reaction-node* chemical-reaction
  :name "Polymerization reaction"
  :description "Monomers join to form a polymer chain.
Addition polymerization (free radical, cationic, anionic) or condensation polymerization.")

(defnode *hydrolysis-reaction-node* chemical-reaction
  :name "Hydrolysis reaction"
  :description "A bond is cleaved by the addition of water.
Example: ester + H2O → acid + alcohol.")

(defnode *condensation-reaction-node* chemical-reaction
  :name "Condensation reaction"
  :description "Two molecules combine with the loss of a small molecule (usually H2O).
Reverse of hydrolysis.")

(defnode *isomerization-reaction-node* chemical-reaction
  :name "Isomerization reaction"
  :description "A molecule is transformed into an isomer with the same formula but different structure.")

(defnode *disproportionation-reaction-node* chemical-reaction
  :name "Disproportionation reaction"
  :description "A single substance is simultaneously oxidized and reduced.
Example: 2 H2O2 → 2 H2O + O2.")

(defnode *complexation-reaction-node* chemical-reaction
  :name "Complexation (coordination) reaction"
  :description "A central metal ion bonds with ligands to form a coordination complex.
Example: Cu2+ + 4 NH3 → [Cu(NH3)4]2+.")

(defnode *electrochemical-reaction-node* redox-reaction
  :name "Electrochemical reaction"
  :description "Redox reaction driven by or producing electrical energy.
Includes galvanic cells (spontaneous) and electrolytic cells (non-spontaneous).")
