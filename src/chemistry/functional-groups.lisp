;;;; functional-groups.lisp — Common organic functional groups

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Hydrocarbons / carbon backbone
;;; ===========================================================================

(defnode *alkyl-group* functional-group
  :name "Alkyl group"
  :description "Saturated hydrocarbon substituent derived from an alkane by removing one H. General: -CnH2n+1."
  :smarts "[CX4]")

(defnode *alkenyl-group* functional-group
  :name "Alkenyl group"
  :description "Hydrocarbon group containing a C=C double bond."
  :smarts "[CX3]=[CX3]")

(defnode *alkynyl-group* functional-group
  :name "Alkynyl group"
  :description "Hydrocarbon group containing a C≡C triple bond."
  :smarts "[CX2]#[CX2]")

(defnode *phenyl-group* functional-group
  :name "Phenyl group"
  :description "Aromatic ring (C6H5-) derived from benzene."
  :smarts "c1ccccc1")

(defnode *methyl-group* functional-group
  :name "Methyl group"
  :description "The simplest alkyl group: -CH3."
  :smarts "[CH3]")

;;; ===========================================================================
;;; Oxygen-containing groups
;;; ===========================================================================

(defnode *hydroxyl-group* functional-group
  :name "Hydroxyl group"
  :description "-OH group; defines alcohols (R-OH) and phenols (Ar-OH)."
  :smarts "[OX2H]")

(defnode *carbonyl-group* functional-group
  :name "Carbonyl group"
  :description "C=O double bond; core of aldehydes, ketones, carboxylic acids, esters, amides."
  :smarts "[CX3]=[OX1]")

(defnode *aldehyde-group* functional-group
  :name "Aldehyde group"
  :description "Terminal carbonyl: -CHO (R-C(=O)H)."
  :smarts "[CX3H1](=O)[#6]")

(defnode *ketone-group* functional-group
  :name "Ketone group"
  :description "Internal carbonyl: R-C(=O)-R'."
  :smarts "[#6][CX3](=O)[#6]")

(defnode *carboxyl-group* functional-group
  :name "Carboxyl group"
  :description "-COOH group; defines carboxylic acids."
  :smarts "[CX3](=O)[OX2H1]")

(defnode *ester-group* functional-group
  :name "Ester group"
  :description "R-C(=O)-O-R'; derived from acid + alcohol."
  :smarts "[#6][CX3](=O)[OX2H0][#6]")

(defnode *ether-group* functional-group
  :name "Ether group"
  :description "R-O-R'; oxygen bridging two carbons."
  :smarts "[OD2]([#6])[#6]")

(defnode *peroxide-group* functional-group
  :name "Peroxide group"
  :description "R-O-O-R'; contains an oxygen-oxygen single bond."
  :smarts "[OX2][OX2]")

(defnode *epoxide-group* functional-group
  :name "Epoxide group"
  :description "Three-membered ring containing one oxygen atom."
  :smarts "C1OC1")

(defnode *anhydride-group* functional-group
  :name "Acid anhydride group"
  :description "R-C(=O)-O-C(=O)-R'; two acyl groups bridged by oxygen."
  :smarts "[CX3](=[OX1])[OX2][CX3](=[OX1])")

;;; ===========================================================================
;;; Nitrogen-containing groups
;;; ===========================================================================

(defnode *amino-group* functional-group
  :name "Amino group"
  :description "-NH2 (primary amine); -NHR (secondary); -NR2 (tertiary)."
  :smarts "[NX3;H2,H1;!$(NC=O)]")

(defnode *amide-group* functional-group
  :name "Amide group"
  :description "R-C(=O)-NR2; carbonyl bonded to nitrogen."
  :smarts "[NX3][CX3](=[OX1])[#6]")

(defnode *imine-group* functional-group
  :name "Imine group (Schiff base)"
  :description "R2C=NR'; carbon-nitrogen double bond."
  :smarts "[CX3]=[NX2]")

(defnode *nitrile-group* functional-group
  :name "Nitrile (cyano) group"
  :description "R-C≡N; carbon-nitrogen triple bond."
  :smarts "[NX1]#[CX2]")

(defnode *nitro-group* functional-group
  :name "Nitro group"
  :description "-NO2; nitrogen bonded to two oxygens."
  :smarts "[$([NX3](=O)=O),$([NX3+](=O)[O-])][!#8]")

(defnode *azo-group* functional-group
  :name "Azo group"
  :description "R-N=N-R'; nitrogen-nitrogen double bond."
  :smarts "[#6]/N=N/[#6]")

(defnode *azide-group* functional-group
  :name "Azide group"
  :description "R-N=N+=N- or R-N3; three contiguous nitrogens."
  :smarts "[$(-[NX2-]-[NX2+]#[NX1]),$(-[NX2]=[NX2+]=[NX1-])]")

(defnode *isocyanate-group* functional-group
  :name "Isocyanate group"
  :description "R-N=C=O."
  :smarts "[NX2]=[CX2]=[OX1]")

;;; ===========================================================================
;;; Sulfur-containing groups
;;; ===========================================================================

(defnode *thiol-group* functional-group
  :name "Thiol (sulfhydryl) group"
  :description "-SH; sulfur analog of hydroxyl."
  :smarts "[#16X2H]")

(defnode *thioether-group* functional-group
  :name "Thioether (sulfide) group"
  :description "R-S-R'; sulfur analog of ether."
  :smarts "[#16X2H0]")

(defnode *disulfide-group* functional-group
  :name "Disulfide group"
  :description "R-S-S-R'; important in protein structure (cystine bridges)."
  :smarts "[#16X2][#16X2]")

(defnode *sulfonyl-group* functional-group
  :name "Sulfonyl group"
  :description "R-SO2-R'."
  :smarts "[$([#16X4](=[OX1])=[OX1]),$([#16X4+2]([OX1-])[OX1-])]")

(defnode *sulfonate-group* functional-group
  :name "Sulfonate group"
  :description "R-SO3- ; sulfonate anion."
  :smarts "[$([#16X4](=[OX1])(=[OX1])([OX2H,OX1H0-])[#6]),$([#16X4+2]([OX1-])([OX1-])([OX2H,OX1H0-])[#6])]")

;;; ===========================================================================
;;; Phosphorus-containing groups
;;; ===========================================================================

(defnode *phosphate-group* functional-group
  :name "Phosphate group"
  :description "PO4^3- ; critical in biochemistry (ATP, DNA backbone)."
  :smarts "[PX4](=[OX1])([OX2])[OX2]")

(defnode *phosphonate-group* functional-group
  :name "Phosphonate group"
  :description "R-PO(OH)2 or R-PO(OR')2."
  :smarts "[PX4](=[OX1])([#6])([OX2])[OX2]")

;;; ===========================================================================
;;; Halogen-containing groups
;;; ===========================================================================

(defnode *fluoro-group* functional-group
  :name "Fluoro group"
  :description "C-F bond; found in fluorocarbons and pharmaceuticals."
  :smarts "[F]")

(defnode *chloro-group* functional-group
  :name "Chloro group"
  :description "C-Cl bond; found in chlorinated solvents and PVC."
  :smarts "[Cl]")

(defnode *bromo-group* functional-group
  :name "Bromo group"
  :description "C-Br bond."
  :smarts "[Br]")

(defnode *iodo-group* functional-group
  :name "Iodo group"
  :description "C-I bond."
  :smarts "[I]")

(defnode *acyl-halide-group* functional-group
  :name "Acyl halide group"
  :description "R-C(=O)-X where X is a halogen."
  :smarts "[CX3](=[OX1])[F,Cl,Br,I]")
