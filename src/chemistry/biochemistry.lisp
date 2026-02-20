;;;; biochemistry.lisp — Biochemical molecules: nucleotides, sugars, lipids, cofactors

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Classes
;;; ===========================================================================

(defclass biomolecule (ontology-node) ()
  (:documentation "A biologically significant molecule."))

(defclass nucleobase (biomolecule)
  ((base-type :initarg :base-type :accessor base-type :initform nil
    :documentation ":purine or :pyrimidine"))
  (:documentation "One of the nucleic acid bases."))

(defclass nucleoside (biomolecule) ()
  (:documentation "Nucleobase + sugar (no phosphate)."))

(defclass nucleotide (biomolecule) ()
  (:documentation "Nucleobase + sugar + phosphate group(s). Monomer of nucleic acids."))

(defclass sugar (biomolecule)
  ((carbon-count :initarg :carbons :accessor sugar-carbon-count :initform nil)
   (sugar-type :initarg :sugar-type :accessor sugar-class :initform nil
    :documentation ":aldose or :ketose"))
  (:documentation "A carbohydrate / saccharide."))

(defclass monosaccharide (sugar) ()
  (:documentation "A single sugar unit."))

(defclass disaccharide (sugar) ()
  (:documentation "Two monosaccharides joined by a glycosidic bond."))

(defclass polysaccharide-molecule (biomolecule) ()
  (:documentation "A polymer of monosaccharide units."))

(defclass lipid (biomolecule)
  ((lipid-class :initarg :lipid-class :accessor lipid-class :initform nil))
  (:documentation "A hydrophobic or amphipathic biological molecule."))

(defclass cofactor (biomolecule) ()
  (:documentation "A non-protein molecule required for enzyme activity."))

(defclass vitamin (biomolecule)
  ((solubility-type :initarg :solubility :accessor vitamin-solubility :initform nil
    :documentation ":water-soluble or :fat-soluble"))
  (:documentation "An essential micronutrient."))

(defclass metabolic-pathway (ontology-node) ()
  (:documentation "A series of connected biochemical reactions."))

(defclass enzyme-class (ontology-node)
  ((ec-number :initarg :ec :accessor ec-number :initform nil))
  (:documentation "A class of enzyme by EC classification."))

;;; ===========================================================================
;;; Nucleobases
;;; ===========================================================================

(defnode *adenine* nucleobase
  :name "Adenine"
  :description "Purine base. Pairs with thymine (DNA, 2 H-bonds) or uracil (RNA).
Component of ATP, NAD+, FAD, coenzyme A."
  :base-type :purine)

(defnode *guanine* nucleobase
  :name "Guanine"
  :description "Purine base. Pairs with cytosine (3 H-bonds). Component of GTP, cGMP."
  :base-type :purine)

(defnode *cytosine* nucleobase
  :name "Cytosine"
  :description "Pyrimidine base. Pairs with guanine (3 H-bonds). Subject to deamination
(→ uracil), a common source of point mutations."
  :base-type :pyrimidine)

(defnode *thymine* nucleobase
  :name "Thymine"
  :description "Pyrimidine base found only in DNA. Pairs with adenine (2 H-bonds).
5-methyluracil. UV causes thymine dimers (DNA damage)."
  :base-type :pyrimidine)

(defnode *uracil* nucleobase
  :name "Uracil"
  :description "Pyrimidine base found in RNA (replaces thymine). Pairs with adenine (2 H-bonds).
Lacks the 5-methyl group of thymine."
  :base-type :pyrimidine)

;;; ===========================================================================
;;; Key nucleotides and energy carriers
;;; ===========================================================================

(defnode *atp* nucleotide
  :name "ATP (adenosine triphosphate)"
  :description "Primary energy currency of the cell. Hydrolysis of terminal phosphoanhydride
bond releases ~30.5 kJ/mol. ATP → ADP + Pi. Drives biosynthesis, transport, motility.")

(defnode *adp* nucleotide
  :name "ADP (adenosine diphosphate)"
  :description "Product of ATP hydrolysis. Rephosphorylated to ATP by oxidative
phosphorylation, substrate-level phosphorylation, or photophosphorylation.")

(defnode *gtp* nucleotide
  :name "GTP (guanosine triphosphate)"
  :description "Energy carrier used in signal transduction (G proteins), protein synthesis
(translation), and the citric acid cycle (succinyl-CoA → succinate).")

(defnode *camp* nucleotide
  :name "cAMP (cyclic adenosine monophosphate)"
  :description "Second messenger in signal transduction. Formed from ATP by adenylyl cyclase.
Activates protein kinase A (PKA). Degraded by phosphodiesterase.")

(defnode *nad-plus* cofactor
  :name "NAD+ (nicotinamide adenine dinucleotide)"
  :description "Major electron carrier in catabolism. NAD+ + 2H → NADH + H+.
Carries electrons to the electron transport chain. Reduced form: NADH.")

(defnode *nadph* cofactor
  :name "NADPH"
  :description "Electron carrier for anabolic (biosynthetic) reactions. Produced by the
pentose phosphate pathway. Provides reducing power for fatty acid synthesis,
cholesterol synthesis, and glutathione reduction.")

(defnode *fadh2* cofactor
  :name "FAD/FADH2 (flavin adenine dinucleotide)"
  :description "Electron carrier. FAD + 2H → FADH2. Tightly bound to enzymes (e.g. succinate
dehydrogenase). Yields ~1.5 ATP via electron transport chain.")

(defnode *coenzyme-a* cofactor
  :name "Coenzyme A (CoA)"
  :description "Carries acyl groups as thioesters. Acetyl-CoA is the central metabolite
linking glycolysis, fatty acid oxidation, and amino acid catabolism to the citric acid cycle.
Contains pantothenic acid (vitamin B5).")

;;; ===========================================================================
;;; Monosaccharides
;;; ===========================================================================

(defnode *d-glucose* monosaccharide
  :name "D-Glucose"
  :description "C6H12O6. Most abundant monosaccharide. Blood sugar. Aldohexose.
Primary fuel for cellular respiration. α and β anomers; β-glucose forms cellulose."
  :carbons 6 :sugar-type :aldose)

(defnode *d-fructose* monosaccharide
  :name "D-Fructose"
  :description "C6H12O6. Ketohexose. Sweetest natural sugar. Abundant in fruits and honey.
Metabolized via fructolysis in the liver."
  :carbons 6 :sugar-type :ketose)

(defnode *d-galactose* monosaccharide
  :name "D-Galactose"
  :description "C6H12O6. Aldohexose. C-4 epimer of glucose. Component of lactose.
Galactosemia: inability to metabolize galactose."
  :carbons 6 :sugar-type :aldose)

(defnode *d-mannose* monosaccharide
  :name "D-Mannose"
  :description "C6H12O6. Aldohexose. C-2 epimer of glucose. Important in glycoprotein biosynthesis."
  :carbons 6 :sugar-type :aldose)

(defnode *d-ribose* monosaccharide
  :name "D-Ribose"
  :description "C5H10O5. Aldopentose. Sugar component of RNA, ATP, NAD+, FAD, coenzyme A."
  :carbons 5 :sugar-type :aldose)

(defnode *d-deoxyribose* monosaccharide
  :name "2-Deoxy-D-ribose"
  :description "C5H10O4. Ribose lacking the 2'-OH. Sugar component of DNA.
The missing hydroxyl makes DNA more chemically stable than RNA."
  :carbons 5 :sugar-type :aldose)

(defnode *d-xylose* monosaccharide
  :name "D-Xylose"
  :description "C5H10O5. Aldopentose. Major component of hemicellulose in plant cell walls.
'Wood sugar.' Used in xylitol production."
  :carbons 5 :sugar-type :aldose)

;;; ===========================================================================
;;; Disaccharides
;;; ===========================================================================

(defnode *sucrose-sugar* disaccharide
  :name "Sucrose"
  :description "Glucose-α(1→2)-fructose. Table sugar. Non-reducing sugar (no free anomeric carbon).
Extracted from sugarcane and sugar beets. Hydrolyzed by sucrase/invertase."
  :carbons 12)

(defnode *lactose* disaccharide
  :name "Lactose"
  :description "Galactose-β(1→4)-glucose. Milk sugar. Reducing sugar.
Hydrolyzed by lactase (β-galactosidase). Lactose intolerance: lactase deficiency."
  :carbons 12)

(defnode *maltose* disaccharide
  :name "Maltose"
  :description "Glucose-α(1→4)-glucose. Malt sugar. Produced by starch hydrolysis (amylase).
Reducing sugar. Intermediate in starch digestion and brewing."
  :carbons 12)

(defnode *cellobiose* disaccharide
  :name "Cellobiose"
  :description "Glucose-β(1→4)-glucose. Repeating unit of cellulose. Reducing sugar.
β-linkage not cleaved by human amylase (we cannot digest cellulose)."
  :carbons 12)

;;; ===========================================================================
;;; Polysaccharides
;;; ===========================================================================

(defnode *starch-molecule* polysaccharide-molecule
  :name "Starch"
  :description "Plant energy storage. Mixture of amylose (linear α-1,4-linked glucose, 20-30%)
and amylopectin (branched α-1,4 with α-1,6 branches, 70-80%). Digested by amylases.")

(defnode *glycogen-molecule* polysaccharide-molecule
  :name "Glycogen"
  :description "Animal energy storage. Highly branched α-1,4-linked glucose with frequent
α-1,6 branches (every 8-12 residues). Stored in liver and muscle.
Rapidly mobilized by glycogen phosphorylase.")

(defnode *cellulose-molecule* polysaccharide-molecule
  :name "Cellulose"
  :description "Most abundant organic polymer on Earth. Linear β-1,4-linked glucose.
Structural component of plant cell walls. Insoluble, strong (hydrogen bonds between chains).
Digestible only by cellulase (bacteria, fungi, termite gut).")

(defnode *chitin-molecule* polysaccharide-molecule
  :name "Chitin"
  :description "Second most abundant biopolymer. β-1,4-linked N-acetylglucosamine.
Structural component of arthropod exoskeletons and fungal cell walls.")

;;; ===========================================================================
;;; Lipids
;;; ===========================================================================

(defnode *fatty-acid-concept* lipid
  :name "Fatty acid"
  :description "Long-chain carboxylic acid (typically C12-C24). Saturated (no double bonds:
palmitic C16:0, stearic C18:0) or unsaturated (oleic C18:1, linoleic C18:2, linolenic C18:3).
Building blocks of complex lipids."
  :lipid-class :fatty-acid)

(defnode *triglyceride* lipid
  :name "Triglyceride (triacylglycerol)"
  :description "Three fatty acids esterified to glycerol. Main form of energy storage in animals.
Fats (solid, saturated) and oils (liquid, unsaturated). Hydrolyzed by lipases."
  :lipid-class :glycerolipid)

(defnode *phospholipid* lipid
  :name "Phospholipid"
  :description "Glycerol + 2 fatty acids + phosphate head group. Amphipathic: hydrophobic tails,
hydrophilic head. Self-assemble into bilayers → cell membranes. Examples: phosphatidylcholine,
phosphatidylethanolamine."
  :lipid-class :phospholipid)

(defnode *cholesterol-molecule* lipid
  :name "Cholesterol"
  :description "C27H46O. Steroid lipid with four fused rings. Essential membrane component
(modulates fluidity). Precursor to steroid hormones, bile acids, vitamin D.
Transported as LDL/HDL. Excess linked to atherosclerosis."
  :lipid-class :sterol)

(defnode *sphingolipid* lipid
  :name "Sphingolipid"
  :description "Based on sphingosine backbone + fatty acid + head group. Sphingomyelin: major
myelin component. Glycosphingolipids (cerebrosides, gangliosides): cell surface recognition."
  :lipid-class :sphingolipid)

(defnode *prostaglandin* lipid
  :name "Prostaglandin"
  :description "Eicosanoid derived from arachidonic acid (C20:4) via cyclooxygenase (COX).
Local signaling molecules: inflammation, pain, fever, blood clotting.
NSAIDs (aspirin, ibuprofen) inhibit COX."
  :lipid-class :eicosanoid)

;;; ===========================================================================
;;; Vitamins
;;; ===========================================================================

(defnode *vitamin-a* vitamin
  :name "Vitamin A (retinol)"
  :description "Fat-soluble. Essential for vision (retinal in rhodopsin), immune function,
cell differentiation. Provitamin: β-carotene. Deficiency: night blindness."
  :solubility :fat-soluble)

(defnode *vitamin-b1* vitamin
  :name "Vitamin B1 (thiamine)"
  :description "Water-soluble. Coenzyme (TPP) for pyruvate dehydrogenase and α-ketoglutarate
dehydrogenase. Deficiency: beriberi, Wernicke-Korsakoff syndrome."
  :solubility :water-soluble)

(defnode *vitamin-b2* vitamin
  :name "Vitamin B2 (riboflavin)"
  :description "Water-soluble. Component of FAD and FMN. Essential for electron transport chain
and many oxidoreductases. Deficiency: ariboflavinosis (cracked lips, sore throat)."
  :solubility :water-soluble)

(defnode *vitamin-b3* vitamin
  :name "Vitamin B3 (niacin)"
  :description "Water-soluble. Component of NAD+ and NADP+. Essential for hundreds of redox
reactions. Deficiency: pellagra (dermatitis, diarrhea, dementia)."
  :solubility :water-soluble)

(defnode *vitamin-b5* vitamin
  :name "Vitamin B5 (pantothenic acid)"
  :description "Water-soluble. Component of coenzyme A and acyl carrier protein (ACP).
Central to fatty acid metabolism. Deficiency rare ('pantothen' = everywhere)."
  :solubility :water-soluble)

(defnode *vitamin-b6* vitamin
  :name "Vitamin B6 (pyridoxine)"
  :description "Water-soluble. Active form: PLP. Coenzyme for >140 reactions, especially
amino acid metabolism (transamination, decarboxylation). Deficiency: peripheral neuropathy."
  :solubility :water-soluble)

(defnode *vitamin-b7* vitamin
  :name "Vitamin B7 (biotin)"
  :description "Water-soluble. Coenzyme for carboxylases (pyruvate carboxylase, acetyl-CoA
carboxylase). CO2 carrier. Deficiency rare; avidin (raw egg white) binds biotin tightly."
  :solubility :water-soluble)

(defnode *vitamin-b9* vitamin
  :name "Vitamin B9 (folate / folic acid)"
  :description "Water-soluble. Coenzyme (THF) for one-carbon transfer reactions.
Essential for DNA synthesis (thymidylate synthase). Deficiency: megaloblastic anemia,
neural tube defects in embryos. Target of methotrexate (anticancer)."
  :solubility :water-soluble)

(defnode *vitamin-b12* vitamin
  :name "Vitamin B12 (cobalamin)"
  :description "Water-soluble. Contains cobalt. Coenzyme for methionine synthase and
methylmalonyl-CoA mutase. Only vitamin not made by plants (bacteria produce it).
Deficiency: pernicious anemia, neurological damage."
  :solubility :water-soluble)

(defnode *vitamin-c* vitamin
  :name "Vitamin C (ascorbic acid)"
  :description "Water-soluble. Antioxidant. Essential cofactor for collagen synthesis
(prolyl/lysyl hydroxylase). Deficiency: scurvy. Humans lack gulonolactone oxidase."
  :solubility :water-soluble)

(defnode *vitamin-d* vitamin
  :name "Vitamin D (cholecalciferol)"
  :description "Fat-soluble. Synthesized in skin from 7-dehydrocholesterol + UV light.
Active form: 1,25-(OH)2-D3 (calcitriol). Regulates Ca2+ and phosphate homeostasis.
Deficiency: rickets (children), osteomalacia (adults)."
  :solubility :fat-soluble)

(defnode *vitamin-e* vitamin
  :name "Vitamin E (tocopherol)"
  :description "Fat-soluble. Major lipid-soluble antioxidant. Protects membrane polyunsaturated
fatty acids from peroxidation. α-tocopherol most biologically active form."
  :solubility :fat-soluble)

(defnode *vitamin-k* vitamin
  :name "Vitamin K (phylloquinone / menaquinone)"
  :description "Fat-soluble. Essential for blood clotting (γ-carboxylation of clotting factors
II, VII, IX, X). Also needed for bone protein osteocalcin. K1 from plants, K2 from gut bacteria.
Warfarin is a vitamin K antagonist."
  :solubility :fat-soluble)

;;; ===========================================================================
;;; Major metabolic pathways
;;; ===========================================================================

(defnode *glycolysis* metabolic-pathway
  :name "Glycolysis"
  :description "Glucose → 2 pyruvate. 10 enzyme-catalyzed steps in cytoplasm.
Net yield: 2 ATP + 2 NADH per glucose. Anaerobic. Ancient, universal pathway.
Key regulatory enzymes: hexokinase, PFK-1, pyruvate kinase.")

(defnode *citric-acid-cycle* metabolic-pathway
  :name "Citric acid cycle (Krebs cycle)"
  :description "Acetyl-CoA → 2 CO2. 8 steps in mitochondrial matrix.
Yields 3 NADH + 1 FADH2 + 1 GTP per acetyl-CoA. Central hub: connects carbohydrate,
fat, and protein catabolism. Amphibolic (both catabolic and anabolic).")

(defnode *oxidative-phosphorylation* metabolic-pathway
  :name "Oxidative phosphorylation"
  :description "NADH and FADH2 donate electrons to the electron transport chain (complexes I-IV).
Proton gradient drives ATP synthase (complex V). ~30-32 ATP per glucose.
Final electron acceptor: O2 → H2O. Mitchells chemiosmotic hypothesis.")

(defnode *photosynthesis-pathway* metabolic-pathway
  :name "Photosynthesis"
  :description "6CO2 + 6H2O + light → C6H12O6 + 6O2. Light reactions (thylakoid): H2O split,
NADPH + ATP produced. Calvin cycle (stroma): CO2 fixed by RuBisCO into G3P.
Basis of nearly all food chains.")

(defnode *beta-oxidation* metabolic-pathway
  :name "β-Oxidation"
  :description "Fatty acid degradation in mitochondrial matrix. Each cycle removes 2-carbon
acetyl-CoA, producing 1 FADH2 + 1 NADH. Palmitate (C16) yields 106 ATP total.
Requires carnitine shuttle for mitochondrial import.")

(defnode *gluconeogenesis* metabolic-pathway
  :name "Gluconeogenesis"
  :description "Synthesis of glucose from non-carbohydrate precursors (pyruvate, lactate,
glycerol, amino acids). Mostly reverse of glycolysis but bypasses 3 irreversible steps.
Occurs primarily in liver. Requires 6 ATP equivalents per glucose.")

(defnode *pentose-phosphate-pathway* metabolic-pathway
  :name "Pentose phosphate pathway"
  :description "Oxidative branch: glucose-6-P → ribulose-5-P + 2 NADPH + CO2.
Non-oxidative branch: interconverts 3-, 4-, 5-, 6-, 7-carbon sugars.
Produces NADPH (biosynthesis, antioxidant defense) and ribose-5-P (nucleotide synthesis).")

(defnode *urea-cycle* metabolic-pathway
  :name "Urea cycle"
  :description "Converts toxic NH3 to urea for excretion. 5 enzymes, partially mitochondrial,
partially cytoplasmic. CO2 + NH4+ + 3 ATP + aspartate → urea + fumarate.
Linked to citric acid cycle via fumarate (the 'bicycle').")

(defnode *fatty-acid-synthesis* metabolic-pathway
  :name "Fatty acid synthesis"
  :description "Cytoplasmic. Acetyl-CoA → palmitate. Fatty acid synthase (FAS) adds 2C units
from malonyl-CoA. Requires NADPH (from pentose phosphate pathway). 7 cycles for C16.
Citrate shuttle exports acetyl-CoA from mitochondria.")

;;; ===========================================================================
;;; Enzyme classification (EC top level)
;;; ===========================================================================

(defnode *oxidoreductases* enzyme-class
  :name "Oxidoreductases (EC 1)"
  :description "Catalyze oxidation-reduction reactions. Transfer electrons, hydrogen atoms,
or oxygen. Subclasses: dehydrogenases, oxidases, oxygenases, peroxidases, reductases."
  :ec "1")

(defnode *transferases* enzyme-class
  :name "Transferases (EC 2)"
  :description "Catalyze transfer of a functional group from one substrate to another.
Subclasses: kinases (phosphoryl), aminotransferases (amino), methyltransferases (methyl),
glycosyltransferases (sugar)."
  :ec "2")

(defnode *hydrolases* enzyme-class
  :name "Hydrolases (EC 3)"
  :description "Catalyze hydrolysis of bonds (using water). Subclasses: esterases, glycosidases,
peptidases/proteases, phosphatases, nucleases, lipases."
  :ec "3")

(defnode *lyases* enzyme-class
  :name "Lyases (EC 4)"
  :description "Catalyze non-hydrolytic bond cleavage (or reverse: addition). Often form double bonds.
Subclasses: decarboxylases, aldolases, dehydratases, synthases."
  :ec "4")

(defnode *isomerases* enzyme-class
  :name "Isomerases (EC 5)"
  :description "Catalyze structural rearrangements within a molecule. Subclasses: racemases,
epimerases, mutases, isomerases, tautomerases."
  :ec "5")

(defnode *ligases* enzyme-class
  :name "Ligases (EC 6)"
  :description "Catalyze bond formation coupled to ATP hydrolysis. 'Synthetases.'
Subclasses: DNA ligase, aminoacyl-tRNA synthetases, carboxylases."
  :ec "6")

(defnode *translocases* enzyme-class
  :name "Translocases (EC 7)"
  :description "Catalyze movement of ions or molecules across membranes or along polymers.
Added in 2018. Includes ion pumps, ABC transporters, and protein translocases."
  :ec "7")
