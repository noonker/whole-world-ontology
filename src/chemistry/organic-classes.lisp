;;;; organic-classes.lisp — Taxonomy of organic compound classes

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; ORGANIC-COMPOUND-CLASS — base class for compound families
;;; ===========================================================================

(defclass organic-compound-class (ontology-node)
  ((general-formula :initarg :general-formula :accessor general-formula :initform nil)
   (functional-group-ref :initarg :functional-group :accessor functional-group-ref :initform nil
    :documentation "The defining functional group node, if any.")
   (suffix :initarg :suffix :accessor naming-suffix :initform nil
    :documentation "IUPAC naming suffix, e.g. \"-ol\", \"-al\", \"-one\"."))
  (:documentation "A class/family of organic compounds defined by structure or functional group."))

;;; ===========================================================================
;;; Hydrocarbons
;;; ===========================================================================

(defnode *alkanes-class* organic-compound-class
  :name "Alkanes"
  :description "Saturated hydrocarbons containing only C-C single bonds. The simplest
organic compounds and the basis of much of petroleum chemistry. Methane (CH4),
ethane (C2H6), propane (C3H8), and octane (C8H18) are key examples. Relatively
unreactive except under combustion or free-radical halogenation conditions."
  :general-formula "CnH2n+2"
  :suffix "-ane")

(defnode *cycloalkanes-class* organic-compound-class
  :name "Cycloalkanes"
  :description "Saturated hydrocarbons arranged in a ring structure. Cyclopentane and
cyclohexane are the most common and thermodynamically stable ring sizes. Ring strain
plays a key role in reactivity for smaller rings (cyclopropane, cyclobutane). Used
widely as solvents and in petroleum refining."
  :general-formula "CnH2n")

(defnode *alkenes-class* organic-compound-class
  :name "Alkenes"
  :description "Unsaturated hydrocarbons with one carbon-carbon double bond. The double
bond is the site of addition reactions (hydrogenation, halogenation, hydration).
Ethylene (ethene) is the most produced organic compound industrially. Propylene and
butylene are important polymer feedstocks. Exhibit cis-trans geometric isomerism."
  :general-formula "CnH2n"
  :suffix "-ene")

(defnode *dienes-class* organic-compound-class
  :name "Dienes"
  :description "Hydrocarbons containing two carbon-carbon double bonds. Classified as
cumulated (allenes), conjugated (1,3-butadiene), or isolated depending on the
relative positions of the double bonds. Conjugated dienes are critical in
Diels-Alder reactions and as monomers for synthetic rubber (butadiene, isoprene)."
  :general-formula "CnH2n-2")

(defnode *alkynes-class* organic-compound-class
  :name "Alkynes"
  :description "Unsaturated hydrocarbons with one carbon-carbon triple bond. Acetylene
(ethyne) is the simplest and most important alkyne, used in oxyacetylene welding
and as a chemical feedstock. Terminal alkynes are weakly acidic. Undergo addition
reactions similar to alkenes but can add two equivalents."
  :general-formula "CnH2n-2"
  :suffix "-yne")

(defnode *aromatics-class* organic-compound-class
  :name "Aromatic hydrocarbons"
  :description "Hydrocarbons containing one or more aromatic rings characterized by cyclic
conjugation and exceptional stability (aromaticity). Benzene (C6H6) is the parent
compound. Toluene, xylenes, and styrene are major industrial chemicals. Undergo
electrophilic aromatic substitution rather than addition. Also called arenes.")

(defnode *polycyclic-aromatics-class* organic-compound-class
  :name "Polycyclic aromatic hydrocarbons"
  :description "Aromatic compounds with two or more fused aromatic rings (PAHs).
Naphthalene (two fused rings), anthracene (three linear), and pyrene (four fused)
are representative examples. Formed during incomplete combustion of organic matter.
Many are environmental pollutants and carcinogens. Important in materials science
(graphene precursors) and astrochemistry.")

;;; ===========================================================================
;;; Oxygen-containing compounds
;;; ===========================================================================

(defnode *alcohols-class* organic-compound-class
  :name "Alcohols"
  :description "Organic compounds containing one or more hydroxyl (-OH) groups bonded to
a saturated carbon. Classified as primary, secondary, or tertiary based on the
carbon bearing the -OH. Methanol, ethanol, and isopropanol are the most common.
Central to biochemistry (sugars), solvents, and fuel. Undergo oxidation, esterification,
and dehydration reactions."
  :general-formula "R-OH"
  :functional-group *hydroxyl-group*
  :suffix "-ol")

(defnode *diols-class* organic-compound-class
  :name "Diols"
  :description "Organic compounds containing exactly two hydroxyl groups. Ethylene glycol
(1,2-ethanediol) is used as antifreeze and a polyester precursor. Pinacol
(2,3-dimethyl-2,3-butanediol) undergoes the pinacol rearrangement. Vicinal diols
(1,2-diols) are cleaved by periodate. Also called glycols."
  :general-formula "HO-R-OH")

(defnode *polyols-class* organic-compound-class
  :name "Polyols"
  :description "Organic compounds bearing multiple hydroxyl groups. Glycerol (three -OH)
is the backbone of fats and a humectant. Sorbitol, mannitol, and xylitol are sugar
alcohols used as sweeteners. Pentaerythritol is used in explosives and coatings.
Important as cross-linkers in polyurethane chemistry.")

(defnode *phenols-class* organic-compound-class
  :name "Phenols"
  :description "Compounds with a hydroxyl group bonded directly to an aromatic ring. More
acidic than aliphatic alcohols due to resonance stabilization of the phenoxide ion.
Phenol itself is used in Bakelite synthesis. Cresols, catechol, hydroquinone, and
bisphenol A are important derivatives. Common in natural products (tyrosine, tannins,
lignin)."
  :general-formula "Ar-OH"
  :functional-group *hydroxyl-group*)

(defnode *ethers-class* organic-compound-class
  :name "Ethers"
  :description "Compounds with an oxygen atom bonded to two organic groups (R-O-R').
Relatively unreactive, making them excellent solvents. Diethyl ether was the first
widely used general anesthetic. Tetrahydrofuran (THF) and diethyl ether are common
laboratory solvents. Crown ethers selectively bind metal cations. Can form explosive
peroxides on standing."
  :general-formula "R-O-R'"
  :functional-group *ether-group*)

(defnode *epoxides-class* organic-compound-class
  :name "Epoxides"
  :description "Three-membered cyclic ethers (oxiranes) with significant ring strain,
making them highly reactive electrophiles. Ethylene oxide is a major industrial
chemical (surfactant and polyethylene glycol production). Undergo ring-opening
reactions with nucleophiles under both acidic and basic conditions. Important
intermediates in organic synthesis."
  :functional-group *epoxide-group*)

(defnode *aldehydes-class* organic-compound-class
  :name "Aldehydes"
  :description "Compounds with a carbonyl group at the terminus of a carbon chain (R-CHO).
Formaldehyde (HCHO) and acetaldehyde (CH3CHO) are the simplest and most industrially
significant. Undergo nucleophilic addition, oxidation to carboxylic acids, aldol
condensation, and Wittig reactions. Responsible for many natural flavors and
fragrances (vanillin, cinnamaldehyde)."
  :general-formula "R-CHO"
  :functional-group *aldehyde-group*
  :suffix "-al")

(defnode *ketones-class* organic-compound-class
  :name "Ketones"
  :description "Compounds with a carbonyl group bonded to two carbon groups (R-CO-R').
Acetone (propanone) is the simplest and most common ketone, widely used as a
solvent. Undergo nucleophilic addition, aldol reactions, and reductive amination.
More resistant to oxidation than aldehydes. Important in biochemistry (ketone
bodies in metabolism)."
  :general-formula "R-CO-R'"
  :functional-group *ketone-group*
  :suffix "-one")

(defnode *carboxylic-acids-class* organic-compound-class
  :name "Carboxylic acids"
  :description "Compounds containing a carboxyl group (-COOH). Weak acids that partially
dissociate in water. Formic acid (HCOOH), acetic acid (CH3COOH), and citric acid
are common examples. Fatty acids (long-chain carboxylic acids) are components of
fats and cell membranes. Undergo esterification, amide formation, decarboxylation,
and reduction."
  :general-formula "R-COOH"
  :functional-group *carboxyl-group*
  :suffix "-oic acid")

(defnode *esters-class* organic-compound-class
  :name "Esters"
  :description "Compounds derived from a carboxylic acid and an alcohol by loss of water
(R-COO-R'). Responsible for many fruity aromas and flavors (ethyl acetate, methyl
butyrate). Fats and oils are triacylglycerol esters. Polyesters (PET) are major
industrial polymers. Undergo hydrolysis (saponification), transesterification,
and reduction."
  :general-formula "R-COO-R'"
  :functional-group *ester-group*
  :suffix "-oate")

(defnode *acid-anhydrides-class* organic-compound-class
  :name "Acid anhydrides"
  :description "Compounds formed by the condensation of two carboxylic acid molecules with
loss of water, yielding an (RCO)2O linkage. Acetic anhydride is the most important
industrial anhydride, used to produce aspirin and cellulose acetate. More reactive
than esters toward nucleophilic acyl substitution. Maleic anhydride is a key
dienophile in Diels-Alder reactions."
  :general-formula "(RCO)2O"
  :functional-group *anhydride-group*)

(defnode *lactones-class* organic-compound-class
  :name "Lactones"
  :description "Cyclic esters formed by intramolecular esterification of a hydroxy acid.
Five-membered (gamma-) and six-membered (delta-) lactones form readily and are
thermodynamically stable. Found widely in natural products: vitamin C (ascorbic
acid), macrolide antibiotics (erythromycin), and many flavor compounds.
Caprolactone is the monomer for polycaprolactone.")

(defnode *lactams-class* organic-compound-class
  :name "Lactams"
  :description "Cyclic amides formed by intramolecular amidation of an amino acid. The
beta-lactam ring is the pharmacophore of penicillin and cephalosporin antibiotics.
Caprolactam is the monomer for nylon 6. Ring strain in small lactams (beta-lactams)
makes them reactive toward nucleophilic ring opening.")

(defnode *acetals-class* organic-compound-class
  :name "Acetals"
  :description "Geminal diether compounds of the form R2C(OR')2, formed by reaction of an
aldehyde or ketone with two equivalents of alcohol under acid catalysis. Stable under
basic and neutral conditions but hydrolyze under acid. Used extensively as carbonyl
protecting groups in organic synthesis. Cyclic acetals (1,3-dioxolanes) are
especially stable."
  :general-formula "R2C(OR')2")

(defnode *hemiacetals-class* organic-compound-class
  :name "Hemiacetals"
  :description "Compounds with the general structure R-CH(OH)(OR'), formed by addition of
one equivalent of alcohol to an aldehyde. Usually unstable in open-chain form but
critical in carbohydrate chemistry: the cyclic forms of glucose and other sugars are
intramolecular hemiacetals. Equilibrate with the open-chain carbonyl form in
solution."
  :general-formula "R-CH(OH)(OR')")

;;; ===========================================================================
;;; Nitrogen-containing compounds
;;; ===========================================================================

(defnode *amines-class* organic-compound-class
  :name "Amines"
  :description "Organic derivatives of ammonia with one or more alkyl or aryl groups
replacing hydrogen atoms. Classified as primary (RNH2), secondary (R2NH), or
tertiary (R3N). Basic and nucleophilic. Methylamine, trimethylamine, and aniline
are common examples. Found in amino acids, neurotransmitters (dopamine, serotonin),
and alkaloids. Participate in amide bond formation, reductive amination, and
alkylation."
  :general-formula "R-NH2 / R2NH / R3N"
  :functional-group *amino-group*)

(defnode *primary-amines-class* organic-compound-class
  :name "Primary amines"
  :description "Amines with one organic group bonded to nitrogen (R-NH2). The most basic
class of amines. React with nitrous acid to form diazonium salts (important for
azo dye synthesis). Examples include methylamine, ethylamine, and aniline. Form
stable amide bonds with carboxylic acid derivatives."
  :general-formula "R-NH2"
  :functional-group *amino-group*)

(defnode *secondary-amines-class* organic-compound-class
  :name "Secondary amines"
  :description "Amines with two organic groups bonded to nitrogen (R2NH). Slightly more
basic than primary amines due to increased alkyl induction. React with nitrous acid
to form nitrosamines (potential carcinogens). Diethylamine, piperidine, and
morpholine are representative examples."
  :general-formula "R2NH"
  :functional-group *amino-group*)

(defnode *tertiary-amines-class* organic-compound-class
  :name "Tertiary amines"
  :description "Amines with three organic groups bonded to nitrogen (R3N). Cannot form
amides or act as hydrogen-bond donors via N-H. Triethylamine and DABCO are
commonly used as bases and catalysts in organic synthesis. N,N-dimethylformamide
(DMF) contains a tertiary amide nitrogen."
  :general-formula "R3N"
  :functional-group *amino-group*)

(defnode *quaternary-ammonium-class* organic-compound-class
  :name "Quaternary ammonium compounds"
  :description "Cationic nitrogen species with four organic groups (R4N+). Permanently
charged, making them effective surfactants and phase-transfer catalysts.
Tetrabutylammonium bromide is a common phase-transfer catalyst. Benzalkonium
chloride is widely used as a disinfectant. Choline and acetylcholine are
biologically essential quaternary ammonium compounds."
  :general-formula "R4N+")

(defnode *amides-class* organic-compound-class
  :name "Amides"
  :description "Compounds with a carbonyl group bonded to nitrogen (R-CONH2, R-CONHR',
or R-CONR'2). The amide bond (peptide bond) links amino acids in proteins. Less
basic than amines due to resonance delocalization of the nitrogen lone pair into
the carbonyl. Acetamide, urea, and DMF are common examples. Resistant to
hydrolysis compared to esters."
  :general-formula "R-CONH2"
  :functional-group *amide-group*
  :suffix "-amide")

(defnode *imines-class* organic-compound-class
  :name "Imines"
  :description "Compounds containing a carbon-nitrogen double bond (R2C=NR'). Also known
as Schiff bases when derived from primary amines and aldehydes or ketones. Key
intermediates in enzymatic transamination (pyridoxal phosphate chemistry).
Reducible to amines by sodium borohydride or catalytic hydrogenation. Used in
dynamic covalent chemistry."
  :general-formula "R2C=NR'"
  :functional-group *imine-group*)

(defnode *nitriles-class* organic-compound-class
  :name "Nitriles"
  :description "Compounds containing a carbon-nitrogen triple bond (R-C≡N). Acetonitrile
is a widely used polar aprotic solvent. Acrylonitrile is the monomer for
polyacrylonitrile (acrylic) fibers. Hydrolyzable to carboxylic acids or amides.
Reducible to amines. Hydrogen cyanide (HCN) is the simplest nitrile and an
important industrial chemical."
  :general-formula "R-CN"
  :functional-group *nitrile-group*
  :suffix "-nitrile")

(defnode *nitro-compounds-class* organic-compound-class
  :name "Nitro compounds"
  :description "Compounds containing the nitro group (-NO2) bonded to carbon. Strong
electron-withdrawing group that activates aromatic rings toward nucleophilic
substitution and deactivates toward electrophilic substitution. Nitrobenzene,
trinitrotoluene (TNT), and nitromethane are key examples. Reducible to amines
(important in aniline dye synthesis)."
  :general-formula "R-NO2"
  :functional-group *nitro-group*)

(defnode *azo-compounds-class* organic-compound-class
  :name "Azo compounds"
  :description "Compounds containing the azo linkage (-N=N-) connecting two organic groups.
The extended conjugation through the azo bridge and attached aromatic rings produces
intense colors, making azo compounds the largest class of synthetic dyes. Formed by
diazotization of primary aromatic amines followed by azo coupling. AIBN
(azobisisobutyronitrile) is an important radical initiator."
  :general-formula "R-N=N-R'"
  :functional-group *azo-group*)

(defnode *hydrazines-class* organic-compound-class
  :name "Hydrazines"
  :description "Organic derivatives of hydrazine (H2N-NH2) with the general structure
R-NH-NH-R'. Used as reducing agents, rocket propellants (unsymmetrical
dimethylhydrazine), and in the Wolff-Kishner reduction of carbonyls to
methylene groups. Phenylhydrazine is a classical reagent for identifying sugars
(osazone formation). Hydrazides (R-CO-NH-NH2) are related derivatives."
  :general-formula "R-NH-NH-R'")

(defnode *imides-class* organic-compound-class
  :name "Imides"
  :description "Compounds containing the (RCO)2NH motif: a nitrogen atom flanked by two
acyl groups. More acidic than amides due to stabilization of the conjugate base by
two carbonyl groups. Succinimide and phthalimide are important examples. The
Gabriel synthesis uses phthalimide to prepare primary amines.
N-bromosuccinimide (NBS) is a selective brominating agent."
  :general-formula "(RCO)2NH")

(defnode *isocyanates-class* organic-compound-class
  :name "Isocyanates"
  :description "Compounds containing the -N=C=O functional group. Highly reactive toward
nucleophiles (alcohols, amines, water). The reaction of diisocyanates with diols
produces polyurethanes, a major class of industrial polymers. Methyl isocyanate
was responsible for the Bhopal disaster. Toluene diisocyanate (TDI) and methylene
diphenyl diisocyanate (MDI) are key industrial isocyanates."
  :general-formula "R-N=C=O"
  :functional-group *isocyanate-group*)

(defnode *cyanates-class* organic-compound-class
  :name "Cyanates"
  :description "Compounds containing the R-O-C≡N linkage, the isomeric counterpart of
isocyanates. Less commonly encountered than isocyanates but important in cyanate
ester resins used in high-performance composites and aerospace applications. Undergo
trimerization to form cyanurate rings upon heating."
  :general-formula "R-O-C≡N")

(defnode *oximes-class* organic-compound-class
  :name "Oximes"
  :description "Compounds with the general structure R2C=NOH, formed by reaction of
an aldehyde or ketone with hydroxylamine. Used as analytical derivatives for
identifying carbonyls. Undergo the Beckmann rearrangement to form lactams or
amides under acid catalysis. Pralidoxime (2-PAM) is a pharmaceutical oxime used
to treat organophosphate poisoning. Can exist as syn/anti isomers."
  :general-formula "R2C=NOH")

;;; ===========================================================================
;;; Sulfur-containing compounds
;;; ===========================================================================

(defnode *thiols-class* organic-compound-class
  :name "Thiols"
  :description "Sulfur analogs of alcohols containing the -SH (sulfhydryl/mercapto)
group. More acidic and more nucleophilic than alcohols. Cysteine contains a thiol
side chain critical for disulfide bridges in proteins. Methanethiol and ethanethiol
have extremely strong, unpleasant odors; added to natural gas as odorants. Form
thiolates (R-S-) that are powerful nucleophiles."
  :general-formula "R-SH"
  :functional-group *thiol-group*
  :suffix "-thiol")

(defnode *thioethers-class* organic-compound-class
  :name "Thioethers"
  :description "Sulfur analogs of ethers (R-S-R'), also called sulfides. Dimethyl sulfide
(DMS) is produced by marine phytoplankton and influences cloud formation. Methionine
is an essential amino acid containing a thioether. Less basic but more nucleophilic
than ethers. Oxidized to sulfoxides and sulfones by peroxides and peracids."
  :general-formula "R-S-R'"
  :functional-group *thioether-group*)

(defnode *disulfides-class* organic-compound-class
  :name "Disulfides"
  :description "Compounds containing an S-S bond (R-S-S-R'). Formed by oxidation of
thiols and reduced back by reducing agents (a reversible redox couple). The
cystine disulfide bridge is crucial for stabilizing protein tertiary structure.
Lipoic acid contains a cyclic disulfide. Vulcanization of rubber creates
polysulfide cross-links."
  :general-formula "R-S-S-R'"
  :functional-group *disulfide-group*)

(defnode *sulfoxides-class* organic-compound-class
  :name "Sulfoxides"
  :description "Compounds with the general structure R-SO-R', where sulfur is bonded to
one oxygen. Dimethyl sulfoxide (DMSO) is a versatile aprotic solvent that penetrates
biological membranes. Chiral at sulfur when the two R groups differ. The Swern
oxidation uses activated DMSO to oxidize alcohols to carbonyls. Intermediate
oxidation state between thioethers and sulfones."
  :general-formula "R-SO-R'")

(defnode *sulfones-class* organic-compound-class
  :name "Sulfones"
  :description "Compounds with the general structure R-SO2-R', where sulfur is bonded to
two oxygens. Highly stable and resistant to further oxidation. Sulfolane is an
industrial solvent for extractive distillation. Dapsone is an antimicrobial sulfone
drug. The Julia olefination uses sulfones to form alkenes. Polysulfone is an
engineering thermoplastic."
  :general-formula "R-SO2-R'"
  :functional-group *sulfonyl-group*)

(defnode *sulfonamides-class* organic-compound-class
  :name "Sulfonamides"
  :description "Compounds containing the R-SO2-NH2 group. The sulfonamide antibiotics
(sulfa drugs) were the first broadly effective antibacterial agents, revolutionizing
medicine in the 1930s. They inhibit bacterial folate synthesis by mimicking
para-aminobenzoic acid (PABA). Many diuretics, anticonvulsants, and HIV protease
inhibitors contain sulfonamide groups."
  :general-formula "R-SO2-NH2")

(defnode *thioesters-class* organic-compound-class
  :name "Thioesters"
  :description "Compounds with the structure R-CO-S-R', where sulfur replaces the ester
oxygen. More reactive than oxygen esters toward nucleophilic acyl substitution.
Acetyl-CoA, the central metabolic thioester, links glycolysis to the citric acid
cycle and fatty acid synthesis. Thioester bonds in ubiquitin activation are critical
for protein degradation signaling."
  :general-formula "R-CO-S-R'")

(defnode *thioamides-class* organic-compound-class
  :name "Thioamides"
  :description "Compounds with the structure R-CS-NH2, the sulfur analogs of amides. The
C=S bond is weaker and more polarizable than C=O. Thioacetamide is used as an
analytical reagent for metal sulfide precipitation. Thioamides are found in some
pharmaceutical agents (e.g., methimazole for hyperthyroidism). Participate in
Hantzsch thiazole synthesis."
  :general-formula "R-CS-NH2")

;;; ===========================================================================
;;; Phosphorus-containing compounds
;;; ===========================================================================

(defnode *phosphines-class* organic-compound-class
  :name "Phosphines"
  :description "Organic derivatives of phosphine (PH3) with the general structure R3P.
Strong nucleophiles and Lewis bases. Triphenylphosphine (PPh3) is essential as a
ligand in transition-metal catalysis (Wilkinson's catalyst, Suzuki coupling) and as
a reagent in the Wittig reaction, Mitsunobu reaction, and Staudinger reduction.
Trialkylphosphines are air-sensitive and pyrophoric."
  :general-formula "R3P")

(defnode *phosphates-class* organic-compound-class
  :name "Phosphate esters"
  :description "Esters of phosphoric acid, central to biochemistry and molecular biology.
ATP (adenosine triphosphate) stores and transfers metabolic energy via phosphoanhydride
bonds. DNA and RNA backbones are phosphodiester linkages. Organophosphate pesticides
(malathion, parathion) and nerve agents (sarin) are toxic phosphate esters. Mono-,
di-, and triesters are known."
  :functional-group *phosphate-group*)

(defnode *phosphonates-class* organic-compound-class
  :name "Phosphonates"
  :description "Compounds with a direct C-P bond and the general structure R-PO(OR')2.
More hydrolytically stable than phosphate esters due to the C-P bond. Glyphosate
is the most widely used herbicide and contains a phosphonate group.
Bisphosphonates (alendronate, zoledronate) are drugs for osteoporosis. The
Horner-Wadsworth-Emmons reaction uses phosphonate carbanions for alkene synthesis."
  :general-formula "R-PO(OR')2"
  :functional-group *phosphonate-group*)

;;; ===========================================================================
;;; Halogen-containing compounds
;;; ===========================================================================

(defnode *alkyl-halides-class* organic-compound-class
  :name "Alkyl halides"
  :description "Compounds with a halogen atom bonded to an sp3 carbon (R-X, where X = F,
Cl, Br, I). The C-X bond is polar and susceptible to nucleophilic substitution (SN1,
SN2) and elimination (E1, E2). Classified as primary, secondary, or tertiary.
Chloroform, carbon tetrachloride, and chlorofluorocarbons (CFCs) are historically
important. Widely used as solvents and synthetic intermediates."
  :general-formula "R-X")

(defnode *aryl-halides-class* organic-compound-class
  :name "Aryl halides"
  :description "Compounds with a halogen bonded directly to an aromatic ring (Ar-X). Much
less reactive toward nucleophilic substitution than alkyl halides due to the
strength of the C(sp2)-X bond and resonance donation. Undergo palladium-catalyzed
cross-coupling reactions (Suzuki, Heck, Sonogashira) that are indispensable in
modern synthesis. Chlorobenzene and bromobenzene are common examples."
  :general-formula "Ar-X")

(defnode *acyl-halides-class* organic-compound-class
  :name "Acyl halides"
  :description "Compounds with a halogen bonded to a carbonyl carbon (R-CO-X). The most
reactive carboxylic acid derivatives toward nucleophilic acyl substitution. Acetyl
chloride and benzoyl chloride are common laboratory reagents for acylation of
alcohols and amines. Hydrolyze rapidly in water. Used in Friedel-Crafts acylation
with Lewis acid catalysts (AlCl3)."
  :general-formula "R-CO-X"
  :functional-group *acyl-halide-group*)

;;; ===========================================================================
;;; Organometallic compounds
;;; ===========================================================================

(defnode *organolithium-class* organic-compound-class
  :name "Organolithium compounds"
  :description "Compounds containing a carbon-lithium bond (R-Li). Among the most powerful
nucleophiles and bases in organic chemistry. n-Butyllithium (n-BuLi) is the most
widely used organolithium reagent, employed for metalation, deprotonation, and
initiation of anionic polymerization. tert-Butyllithium and methyllithium are also
important. Extremely air- and moisture-sensitive; typically handled under inert
atmosphere."
  :general-formula "R-Li")

(defnode *grignard-reagents-class* organic-compound-class
  :name "Grignard reagents"
  :description "Organomagnesium halides (RMgX) prepared by reaction of an organic halide
with magnesium metal in anhydrous ether. Discovered by Victor Grignard (1900 Nobel
Prize). React with carbonyl compounds to form alcohols, with CO2 to form carboxylic
acids, and with epoxides to extend carbon chains. One of the most versatile
carbon-carbon bond forming reactions. Sensitive to protic solvents and air."
  :general-formula "RMgX")

(defnode *organozinc-class* organic-compound-class
  :name "Organozinc compounds"
  :description "Compounds containing a carbon-zinc bond (R2Zn or RZnX). More tolerant of
functional groups than Grignard or organolithium reagents, making them valuable for
chemoselective reactions. Diethylzinc was the first organometallic compound prepared
(Frankland, 1849). The Negishi coupling (Nobel Prize 2010) uses organozinc reagents
for palladium-catalyzed cross-coupling. The Reformatsky reaction uses zinc enolates
of alpha-haloesters."
  :general-formula "R2Zn / RZnX")

;;; ===========================================================================
;;; Heterocyclic compounds
;;; ===========================================================================

(defnode *furans-class* organic-compound-class
  :name "Furans"
  :description "Five-membered aromatic heterocycles containing one oxygen atom. Furan
itself is a colorless, volatile liquid. The oxygen lone pairs contribute to
aromaticity, making furans electron-rich and reactive in electrophilic substitution.
Furfural (from pentose sugars) is a renewable chemical feedstock.
Tetrahydrofuran (THF), the saturated analog, is a major solvent.")

(defnode *pyrroles-class* organic-compound-class
  :name "Pyrroles"
  :description "Five-membered aromatic heterocycles containing one nitrogen atom. The
nitrogen lone pair is part of the aromatic pi system, making pyrroles weakly acidic
rather than basic. Four pyrrole rings linked by methine bridges form the porphyrin
macrocycle found in heme (hemoglobin) and chlorophyll. Polypyrrole is a conducting
polymer.")

(defnode *thiophenes-class* organic-compound-class
  :name "Thiophenes"
  :description "Five-membered aromatic heterocycles containing one sulfur atom. Aromatic
and chemically similar to benzene in many respects. Present in petroleum and coal
tar. Polythiophene is an important conducting polymer used in organic electronics
and solar cells. Thiophene derivatives appear in several pharmaceuticals (e.g.,
tienilic acid) and agrochemicals.")

(defnode *pyridines-class* organic-compound-class
  :name "Pyridines"
  :description "Six-membered aromatic heterocycles with one nitrogen atom replacing a
carbon in the benzene ring. The nitrogen lone pair is not part of the aromatic
system, making pyridine a good nucleophile and base (pKa ~5.2). Less reactive than
benzene toward electrophilic substitution. Pyridine is a widely used solvent and
base. Nicotinamide (vitamin B3) and many drugs contain the pyridine ring.")

(defnode *pyrimidines-class* organic-compound-class
  :name "Pyrimidines"
  :description "Six-membered aromatic heterocycles with two nitrogen atoms at the 1,3
positions. Even less electron-rich than pyridine, making electrophilic substitution
difficult. Cytosine, thymine, and uracil are pyrimidine nucleobases essential to
DNA and RNA. Barbiturates, some antiviral drugs (AZT), and the antimalarial
pyrimethamine are pyrimidine derivatives.")

(defnode *purines-class* organic-compound-class
  :name "Purines"
  :description "Bicyclic aromatic heterocycles consisting of a fused pyrimidine and
imidazole ring system. Adenine and guanine are purine nucleobases forming the
base pairs in DNA and RNA. Caffeine, theobromine, and theophylline are methylated
purines (xanthine derivatives) found in tea, coffee, and chocolate. Uric acid is
the end product of purine metabolism in humans.")

(defnode *indoles-class* organic-compound-class
  :name "Indoles"
  :description "Bicyclic aromatic heterocycles consisting of a fused benzene and pyrrole
ring. The amino acid tryptophan contains an indole side chain. Serotonin,
melatonin, and psilocybin are indole alkaloids with profound neurological activity.
Indigo dye is a bis-indole. Indole-3-acetic acid (auxin) is a plant growth hormone.
The indole nucleus is one of the most common ring systems in pharmaceuticals.")

(defnode *imidazoles-class* organic-compound-class
  :name "Imidazoles"
  :description "Five-membered aromatic heterocycles containing two nitrogen atoms at the
1,3 positions. One nitrogen contributes its lone pair to the aromatic sextet
(pyrrole-like) while the other retains a basic lone pair (pyridine-like).
Histidine contains an imidazole side chain critical for enzyme catalysis and
buffering. Imidazole antifungals (ketoconazole, clotrimazole) are important
medications. pKa approximately 7.0, ideal for physiological buffering.")

(defnode *oxazoles-class* organic-compound-class
  :name "Oxazoles"
  :description "Five-membered aromatic heterocycles containing both nitrogen and oxygen.
The oxygen acts as the pyrrole-like heteroatom (lone pair in the pi system) while
nitrogen is pyridine-like. Found in some natural products and pharmaceuticals.
Oxazolones are intermediates in amino acid synthesis (Erlenmeyer-Plochl reaction).
Benzoxazole derivatives have applications in fluorescence and materials science.")

(defnode *thiazoles-class* organic-compound-class
  :name "Thiazoles"
  :description "Five-membered aromatic heterocycles containing both nitrogen and sulfur.
Thiamine (vitamin B1) contains a thiazolium ring essential for its catalytic
function in decarboxylation reactions. Penicillin-derived thiazolidines and the
firefly luciferin contain thiazole or dihydrothiazole rings. Pharmaceutical
applications include riluzole (ALS treatment) and sulfathiazole (antibiotic).")

(defnode *piperidines-class* organic-compound-class
  :name "Piperidines"
  :description "Saturated six-membered heterocycles containing one nitrogen atom
(azacyclohexane). The most common heterocyclic ring in FDA-approved drugs.
Found in piperine (black pepper alkaloid), lobeline (anti-smoking agent), and
many opioid analgesics (meperidine, fentanyl). Adopts a chair conformation
analogous to cyclohexane. The nitrogen is basic (pKa ~11).")

(defnode *piperazines-class* organic-compound-class
  :name "Piperazines"
  :description "Saturated six-membered heterocycles containing two nitrogen atoms at the
1,4 positions. A very common structural motif in pharmaceuticals due to its
ability to improve solubility and bioavailability. Found in antipsychotics
(aripiprazole), antiemetics (cyclizine), and antifungals (itraconazole). Both
nitrogens are basic and can be independently functionalized.")

(defnode *morpholines-class* organic-compound-class
  :name "Morpholines"
  :description "Saturated six-membered heterocycles containing both nitrogen and oxygen at
the 1,4 positions. Morpholine itself is used as a chemical building block, solvent,
and fruit wax coating. N-methylmorpholine N-oxide (NMO) is an oxidant used in the
Upjohn dihydroxylation. 4-morpholinopyridine is a nucleophilic catalyst. Found in
several antibiotics (linezolid) and other pharmaceuticals.")

;;; ===========================================================================
;;; Macromolecular classes
;;; ===========================================================================

(defnode *polymers-class* organic-compound-class
  :name "Polymers"
  :description "Macromolecules composed of many repeating monomer subunits linked by
covalent bonds. Natural polymers include proteins, nucleic acids, polysaccharides,
and natural rubber. Synthetic polymers (plastics, fibers, elastomers) are among the
most important materials of modern civilization. Characterized by molecular weight
distribution, degree of polymerization, and chain architecture (linear, branched,
cross-linked).")

(defnode *addition-polymers-class* organic-compound-class
  :name "Addition polymers"
  :description "Polymers formed by chain-growth polymerization of unsaturated monomers
without loss of small molecules. The monomer's double bond opens to form the polymer
backbone. Includes polyethylene (from ethylene), polypropylene, polystyrene,
polyvinyl chloride (PVC), polytetrafluoroethylene (PTFE/Teflon), and polyacrylonitrile.
Initiated by free radicals, cations, anions, or coordination catalysts.")

(defnode *condensation-polymers-class* organic-compound-class
  :name "Condensation polymers"
  :description "Polymers formed by step-growth polymerization in which monomers combine
with loss of a small molecule (usually water). Require bifunctional monomers.
Includes polyesters (PET from terephthalic acid + ethylene glycol), polyamides
(nylon 6,6 from adipic acid + hexamethylenediamine), polycarbonates, and
polyurethanes. Both the polymer backbone and the by-product are formed.")

(defnode *copolymers-class* organic-compound-class
  :name "Copolymers"
  :description "Polymers derived from two or more different monomer species. Classified by
monomer sequence as alternating (ABABAB), random (AABBAAB), block (AAABBB), or graft
(backbone of A with branches of B). ABS (acrylonitrile-butadiene-styrene) and SBR
(styrene-butadiene rubber) are important industrial copolymers. Copolymerization
allows tuning of mechanical, thermal, and chemical properties.")

(defnode *proteins-class* organic-compound-class
  :name "Proteins"
  :description "Biological macromolecules (polypeptides) composed of amino acid residues
linked by peptide (amide) bonds. Perform virtually all cellular functions: catalysis
(enzymes), structural support (collagen, keratin), transport (hemoglobin), signaling
(insulin), and immunity (antibodies). Structure is hierarchical: primary (sequence),
secondary (alpha-helix, beta-sheet), tertiary (3D fold), and quaternary (subunit
assembly). Encoded by genes and synthesized by ribosomes.")

(defnode *nucleic-acids-class* organic-compound-class
  :name "Nucleic acids"
  :description "Biological macromolecules that store and transmit genetic information.
DNA (deoxyribonucleic acid) uses the sugar deoxyribose and bases A, T, G, C in a
double-helix structure. RNA (ribonucleic acid) uses ribose and bases A, U, G, C;
exists as mRNA, tRNA, rRNA, and regulatory RNA. The phosphodiester backbone links
nucleotide monomers. Watson-Crick base pairing (A-T/U, G-C) enables replication,
transcription, and translation.")

(defnode *polysaccharides-class* organic-compound-class
  :name "Polysaccharides"
  :description "Polymeric carbohydrates composed of monosaccharide units linked by
glycosidic bonds. Cellulose (beta-1,4-glucose) is the most abundant organic compound
on Earth, providing structural support in plants. Starch (amylose + amylopectin)
and glycogen store metabolic energy. Chitin (N-acetylglucosamine polymer) forms
arthropod exoskeletons. Hyaluronic acid and heparin are important glycosaminoglycans
in animal connective tissue.")
