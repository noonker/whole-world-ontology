;;;; amino-acids.lisp — The 20 standard amino acids

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; AMINO-ACID class
;;; ===========================================================================

(defclass amino-acid (organic-compound)
  ((three-letter-code :initarg :code3 :accessor three-letter-code)
   (one-letter-code :initarg :code1 :accessor one-letter-code)
   (side-chain-type :initarg :side-chain :accessor side-chain-type
    :documentation "Keyword: :nonpolar, :polar-uncharged, :positive, :negative, :special")
   (essential-p :initarg :essential :accessor essential-p :initform nil
    :documentation "T if essential (cannot be synthesized by humans).")
   (pI :initarg :pI :accessor isoelectric-point :initform nil
    :documentation "Isoelectric point.")
   (pKa-alpha :initarg :pKa1 :accessor pKa-alpha :initform nil)
   (pKa-amino :initarg :pKa2 :accessor pKa-amino :initform nil)
   (pKa-side :initarg :pKa-side :accessor pKa-side-chain :initform nil
    :documentation "Side chain pKa, if ionizable."))
  (:documentation "One of the 20 standard proteinogenic amino acids."))

(defmethod print-object ((aa amino-acid) stream)
  (print-unreadable-object (aa stream :type t :identity nil)
    (format stream "~A (~A, ~A)"
            (node-name aa) (three-letter-code aa) (one-letter-code aa))))

;;; ===========================================================================
;;; Nonpolar side chains
;;; ===========================================================================

(defnode *glycine* amino-acid
  :name "Glycine"
  :description "Simplest amino acid; the only achiral one. Found abundantly in collagen, where every third residue is glycine."
  :iupac-name "2-aminoacetic acid"
  :common-names '("Gly" "glycocoll")
  :formula "C2H5NO2"
  :molar-mass 75.03
  :code3 "Gly"
  :code1 "G"
  :side-chain :special
  :essential nil
  :pI 5.97
  :pKa1 2.34
  :pKa2 9.60)

(defnode *alanine* amino-acid
  :name "Alanine"
  :description "Small nonpolar amino acid with a methyl side chain. One of the most abundant amino acids in proteins."
  :iupac-name "2-aminopropanoic acid"
  :common-names '("Ala")
  :formula "C3H7NO2"
  :molar-mass 89.09
  :code3 "Ala"
  :code1 "A"
  :side-chain :nonpolar
  :essential nil
  :pI 6.00
  :pKa1 2.34
  :pKa2 9.69)

(defnode *valine* amino-acid
  :name "Valine"
  :description "Branched-chain essential amino acid with an isopropyl side chain. Important for muscle metabolism and tissue repair."
  :iupac-name "2-amino-3-methylbutanoic acid"
  :common-names '("Val")
  :formula "C5H11NO2"
  :molar-mass 117.15
  :code3 "Val"
  :code1 "V"
  :side-chain :nonpolar
  :essential t
  :pI 5.96
  :pKa1 2.32
  :pKa2 9.62)

(defnode *leucine* amino-acid
  :name "Leucine"
  :description "Branched-chain essential amino acid with an isobutyl side chain. Most abundant amino acid in proteins and key regulator of mTOR signaling."
  :iupac-name "2-amino-4-methylpentanoic acid"
  :common-names '("Leu")
  :formula "C6H13NO2"
  :molar-mass 131.17
  :code3 "Leu"
  :code1 "L"
  :side-chain :nonpolar
  :essential t
  :pI 5.98
  :pKa1 2.36
  :pKa2 9.60)

(defnode *isoleucine* amino-acid
  :name "Isoleucine"
  :description "Branched-chain essential amino acid and isomer of leucine. Has two chiral centers and is important in hemoglobin structure."
  :iupac-name "2-amino-3-methylpentanoic acid"
  :common-names '("Ile")
  :formula "C6H13NO2"
  :molar-mass 131.17
  :code3 "Ile"
  :code1 "I"
  :side-chain :nonpolar
  :essential t
  :pI 6.02
  :pKa1 2.36
  :pKa2 9.68)

(defnode *proline* amino-acid
  :name "Proline"
  :description "Unique cyclic amino acid whose side chain bonds back to the backbone nitrogen, forming a pyrrolidine ring. Induces turns and kinks in protein structure."
  :iupac-name "pyrrolidine-2-carboxylic acid"
  :common-names '("Pro")
  :formula "C5H9NO2"
  :molar-mass 115.13
  :code3 "Pro"
  :code1 "P"
  :side-chain :special
  :essential nil
  :pI 6.30
  :pKa1 1.99
  :pKa2 10.96)

(defnode *phenylalanine* amino-acid
  :name "Phenylalanine"
  :description "Essential aromatic amino acid with a benzyl side chain. Precursor to tyrosine; individuals with phenylketonuria cannot metabolize it."
  :iupac-name "2-amino-3-phenylpropanoic acid"
  :common-names '("Phe")
  :formula "C9H11NO2"
  :molar-mass 165.19
  :code3 "Phe"
  :code1 "F"
  :side-chain :nonpolar
  :essential t
  :pI 5.48
  :pKa1 1.83
  :pKa2 9.13)

(defnode *tryptophan* amino-acid
  :name "Tryptophan"
  :description "Largest essential amino acid, containing an indole ring system. Precursor to serotonin and melatonin; absorbs UV light at 280 nm."
  :iupac-name "2-amino-3-(1H-indol-3-yl)propanoic acid"
  :common-names '("Trp")
  :formula "C11H12N2O2"
  :molar-mass 204.23
  :code3 "Trp"
  :code1 "W"
  :side-chain :nonpolar
  :essential t
  :pI 5.89
  :pKa1 2.38
  :pKa2 9.39)

(defnode *methionine* amino-acid
  :name "Methionine"
  :description "Essential sulfur-containing amino acid with a thioether side chain. Serves as the universal initiator of protein synthesis (start codon AUG)."
  :iupac-name "2-amino-4-(methylthio)butanoic acid"
  :common-names '("Met")
  :formula "C5H11NO2S"
  :molar-mass 149.21
  :code3 "Met"
  :code1 "M"
  :side-chain :nonpolar
  :essential t
  :pI 5.74
  :pKa1 2.28
  :pKa2 9.21)

;;; ===========================================================================
;;; Polar uncharged side chains
;;; ===========================================================================

(defnode *serine* amino-acid
  :name "Serine"
  :description "Small polar amino acid with a hydroxymethyl side chain. Frequently phosphorylated in signal transduction; found at enzyme active sites."
  :iupac-name "2-amino-3-hydroxypropanoic acid"
  :common-names '("Ser")
  :formula "C3H7NO3"
  :molar-mass 105.09
  :code3 "Ser"
  :code1 "S"
  :side-chain :polar-uncharged
  :essential nil
  :pI 5.68
  :pKa1 2.21
  :pKa2 9.15)

(defnode *threonine* amino-acid
  :name "Threonine"
  :description "Essential polar amino acid with a secondary hydroxyl group. Has two chiral centers; important in glycoprotein biosynthesis."
  :iupac-name "2-amino-3-hydroxybutanoic acid"
  :common-names '("Thr")
  :formula "C4H9NO3"
  :molar-mass 119.12
  :code3 "Thr"
  :code1 "T"
  :side-chain :polar-uncharged
  :essential t
  :pI 5.60
  :pKa1 2.09
  :pKa2 9.10)

(defnode *asparagine* amino-acid
  :name "Asparagine"
  :description "Amide derivative of aspartic acid. Commonly found at N-linked glycosylation sites on proteins; first amino acid to be isolated (from asparagus, 1806)."
  :iupac-name "2-amino-3-carbamoylpropanoic acid"
  :common-names '("Asn")
  :formula "C4H8N2O3"
  :molar-mass 132.12
  :code3 "Asn"
  :code1 "N"
  :side-chain :polar-uncharged
  :essential nil
  :pI 5.41
  :pKa1 2.02
  :pKa2 8.80)

(defnode *glutamine* amino-acid
  :name "Glutamine"
  :description "Amide derivative of glutamic acid and the most abundant free amino acid in blood. Major nitrogen carrier and fuel source for rapidly dividing cells."
  :iupac-name "2-amino-4-carbamoylbutanoic acid"
  :common-names '("Gln")
  :formula "C5H10N2O3"
  :molar-mass 146.15
  :code3 "Gln"
  :code1 "Q"
  :side-chain :polar-uncharged
  :essential nil
  :pI 5.65
  :pKa1 2.17
  :pKa2 9.13)

(defnode *tyrosine* amino-acid
  :name "Tyrosine"
  :description "Aromatic amino acid with a phenol side chain. Precursor to dopamine, epinephrine, and thyroid hormones; phosphorylated in receptor signaling."
  :iupac-name "2-amino-3-(4-hydroxyphenyl)propanoic acid"
  :common-names '("Tyr")
  :formula "C9H11NO3"
  :molar-mass 181.19
  :code3 "Tyr"
  :code1 "Y"
  :side-chain :polar-uncharged
  :essential nil
  :pI 5.66
  :pKa1 2.20
  :pKa2 9.11
  :pKa-side 10.07)

(defnode *cysteine* amino-acid
  :name "Cysteine"
  :description "Sulfur-containing amino acid with a thiol side chain. Forms disulfide bonds (cystine) that stabilize protein tertiary structure."
  :iupac-name "2-amino-3-sulfanylpropanoic acid"
  :common-names '("Cys" "half-cystine")
  :formula "C3H7NO2S"
  :molar-mass 121.16
  :code3 "Cys"
  :code1 "C"
  :side-chain :special
  :essential nil
  :pI 5.07
  :pKa1 1.96
  :pKa2 10.28
  :pKa-side 8.18)

;;; ===========================================================================
;;; Positively charged (basic) side chains
;;; ===========================================================================

(defnode *lysine* amino-acid
  :name "Lysine"
  :description "Essential basic amino acid with a long flexible side chain terminating in an amino group. Target for post-translational modifications including acetylation and methylation."
  :iupac-name "2,6-diaminohexanoic acid"
  :common-names '("Lys")
  :formula "C6H14N2O2"
  :molar-mass 146.19
  :code3 "Lys"
  :code1 "K"
  :side-chain :positive
  :essential t
  :pI 9.74
  :pKa1 2.18
  :pKa2 8.95
  :pKa-side 10.53)

(defnode *arginine* amino-acid
  :name "Arginine"
  :description "Basic amino acid with a guanidinium side chain that is positively charged at all physiological pH values. Precursor to nitric oxide; abundant in histones."
  :iupac-name "2-amino-5-guanidinopentanoic acid"
  :common-names '("Arg")
  :formula "C6H14N4O2"
  :molar-mass 174.20
  :code3 "Arg"
  :code1 "R"
  :side-chain :positive
  :essential nil
  :pI 10.76
  :pKa1 2.17
  :pKa2 9.04
  :pKa-side 12.48)

(defnode *histidine* amino-acid
  :name "Histidine"
  :description "Essential amino acid with an imidazole side chain whose pKa is near physiological pH, enabling it to act as a proton shuttle in enzyme catalysis."
  :iupac-name "2-amino-3-(1H-imidazol-4-yl)propanoic acid"
  :common-names '("His")
  :formula "C6H9N3O2"
  :molar-mass 155.16
  :code3 "His"
  :code1 "H"
  :side-chain :positive
  :essential t
  :pI 7.59
  :pKa1 1.82
  :pKa2 9.17
  :pKa-side 6.00)

;;; ===========================================================================
;;; Negatively charged (acidic) side chains
;;; ===========================================================================

(defnode *aspartic-acid* amino-acid
  :name "Aspartic acid"
  :description "Acidic amino acid with a carboxylate side chain. Key participant in the urea cycle and gluconeogenesis; neurotransmitter in the CNS."
  :iupac-name "2-aminobutanedioic acid"
  :common-names '("Asp" "aspartate")
  :formula "C4H7NO4"
  :molar-mass 133.10
  :code3 "Asp"
  :code1 "D"
  :side-chain :negative
  :essential nil
  :pI 2.77
  :pKa1 1.88
  :pKa2 9.60
  :pKa-side 3.65)

(defnode *glutamic-acid* amino-acid
  :name "Glutamic acid"
  :description "Acidic amino acid with a carboxylate side chain one methylene longer than aspartate. Principal excitatory neurotransmitter in the brain; source of umami taste."
  :iupac-name "2-aminopentanedioic acid"
  :common-names '("Glu" "glutamate")
  :formula "C5H9NO4"
  :molar-mass 147.13
  :code3 "Glu"
  :code1 "E"
  :side-chain :negative
  :essential nil
  :pI 3.22
  :pKa1 2.19
  :pKa2 9.67
  :pKa-side 4.25)

;;; ===========================================================================
;;; Lookup utilities
;;; ===========================================================================

(defun find-amino-acid-by-code3 (code3 &key (ontology *ontology*))
  "Find an amino acid node by its three-letter code (e.g. \"Gly\")."
  (find-if (lambda (node)
             (and (typep node 'amino-acid)
                  (string-equal (three-letter-code node) code3)))
           (all-nodes :ontology ontology)))

(defun find-amino-acid-by-code1 (code1 &key (ontology *ontology*))
  "Find an amino acid node by its one-letter code (e.g. \"G\")."
  (find-if (lambda (node)
             (and (typep node 'amino-acid)
                  (string-equal (one-letter-code node) code1)))
           (all-nodes :ontology ontology)))

(defun essential-amino-acids (&key (ontology *ontology*))
  "Return a list of all essential amino acid nodes."
  (remove-if-not (lambda (node)
                   (and (typep node 'amino-acid)
                        (essential-p node)))
                 (all-nodes :ontology ontology)))

(defun amino-acids-by-side-chain (type &key (ontology *ontology*))
  "Return all amino acid nodes with the given side-chain TYPE keyword.
TYPE should be one of :nonpolar, :polar-uncharged, :positive, :negative, :special."
  (remove-if-not (lambda (node)
                   (and (typep node 'amino-acid)
                        (eq (side-chain-type node) type)))
                 (all-nodes :ontology ontology)))
