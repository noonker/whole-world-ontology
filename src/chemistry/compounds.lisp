;;;; compounds.lisp — Common chemical compounds and molecules

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Compound class hierarchy
;;; ===========================================================================

(defclass compound (ontology-node)
  ((molecular-formula :initarg :formula :accessor molecular-formula :initform nil)
   (molar-mass :initarg :molar-mass :accessor molar-mass :initform nil
    :documentation "Molar mass in g/mol.")
   (common-names :initarg :common-names :accessor common-names :initform nil
    :documentation "List of common/trivial names.")
   (iupac-name :initarg :iupac-name :accessor iupac-name :initform nil))
  (:documentation "A specific chemical compound."))

(defclass inorganic-compound (compound) ())
(defclass organic-compound (compound) ())
(defclass ionic-compound (inorganic-compound) ())
(defclass covalent-compound (compound) ())
(defclass acid (compound)
  ((acid-strength :initarg :strength :accessor acid-strength :initform nil
    :documentation ":strong or :weak"))
  (:documentation "An acid (proton donor)."))
(defclass strong-acid (acid) () (:default-initargs :strength :strong))
(defclass weak-acid (acid) () (:default-initargs :strength :weak))
(defclass base-compound (compound)
  ((base-strength :initarg :strength :accessor base-strength :initform nil))
  (:documentation "A base (proton acceptor)."))
(defclass strong-base (base-compound) () (:default-initargs :strength :strong))
(defclass weak-base (base-compound) () (:default-initargs :strength :weak))
(defclass salt (ionic-compound) ())
(defclass oxide (inorganic-compound) ())
(defclass hydroxide (inorganic-compound) ())
(defclass hydride (inorganic-compound) ())
(defclass halide (inorganic-compound) ())
(defclass sulfide-compound (inorganic-compound) ())
(defclass carbonate (inorganic-compound) ())
(defclass nitrate-compound (inorganic-compound) ())
(defclass sulfate-compound (inorganic-compound) ())
(defclass phosphate-compound (inorganic-compound) ())

;;; ===========================================================================
;;; Water and related compounds
;;; ===========================================================================

(defnode *water* covalent-compound
  :name "Water"
  :description "The universal solvent and most abundant compound on Earth's surface. Essential for all known life."
  :formula "H2O"
  :molar-mass 18.015
  :iupac-name "Oxidane"
  :common-names '("water" "dihydrogen monoxide"))

(defnode *heavy-water* covalent-compound
  :name "Heavy Water"
  :description "Water in which both hydrogen atoms are the heavier deuterium isotope. Used as a neutron moderator in nuclear reactors."
  :formula "D2O"
  :molar-mass 20.028
  :iupac-name "Deuterium oxide"
  :common-names '("heavy water" "deuterium oxide"))

(defnode *hydrogen-peroxide-compound* covalent-compound
  :name "Hydrogen Peroxide"
  :description "A strong oxidizer used as a disinfectant, bleaching agent, and rocket propellant. Decomposes to water and oxygen."
  :formula "H2O2"
  :molar-mass 34.015
  :iupac-name "Hydrogen peroxide"
  :common-names '("hydrogen peroxide"))

;;; ===========================================================================
;;; Strong acids (the six classic strong acids)
;;; ===========================================================================

(defnode *hydrochloric-acid* strong-acid
  :name "Hydrochloric Acid"
  :description "A strong mineral acid and major component of gastric acid. Widely used in industry for metal pickling and pH control."
  :formula "HCl"
  :molar-mass 36.461
  :iupac-name "Chlorane"
  :common-names '("hydrochloric acid" "muriatic acid"))

(defnode *sulfuric-acid* strong-acid
  :name "Sulfuric Acid"
  :description "The world's most produced industrial chemical. Used in fertilizer manufacturing, petroleum refining, and lead-acid batteries."
  :formula "H2SO4"
  :molar-mass 98.079
  :iupac-name "Sulfuric acid"
  :common-names '("sulfuric acid" "oil of vitriol"))

(defnode *nitric-acid* strong-acid
  :name "Nitric Acid"
  :description "A strong oxidizing acid used in fertilizer production, explosives manufacturing, and metal etching."
  :formula "HNO3"
  :molar-mass 63.012
  :iupac-name "Nitric acid"
  :common-names '("nitric acid" "aqua fortis"))

(defnode *hydrobromic-acid* strong-acid
  :name "Hydrobromic Acid"
  :description "A strong acid formed by dissolving hydrogen bromide in water. Used in the synthesis of organobromine compounds."
  :formula "HBr"
  :molar-mass 80.912
  :iupac-name "Bromane"
  :common-names '("hydrobromic acid"))

(defnode *hydroiodic-acid* strong-acid
  :name "Hydroiodic Acid"
  :description "One of the strongest of all common acids. Used as a reducing agent and in the preparation of iodides."
  :formula "HI"
  :molar-mass 127.904
  :iupac-name "Iodane"
  :common-names '("hydroiodic acid" "hydriodic acid"))

(defnode *perchloric-acid* strong-acid
  :name "Perchloric Acid"
  :description "A powerful oxidizing acid and one of the strongest known acids. Used in analytical chemistry and rocket propellant production."
  :formula "HClO4"
  :molar-mass 100.460
  :iupac-name "Perchloric acid"
  :common-names '("perchloric acid"))

;;; ===========================================================================
;;; Weak acids
;;; ===========================================================================

(defnode *acetic-acid* weak-acid
  :name "Acetic Acid"
  :description "The main component of vinegar. A key industrial chemical used in the production of plastics, paints, and food additives."
  :formula "CH3COOH"
  :molar-mass 60.052
  :iupac-name "Acetic acid"
  :common-names '("acetic acid" "ethanoic acid" "vinegar acid"))

(defnode *carbonic-acid* weak-acid
  :name "Carbonic Acid"
  :description "Formed when carbon dioxide dissolves in water. Gives carbonated beverages their fizz and plays a role in ocean chemistry."
  :formula "H2CO3"
  :molar-mass 62.025
  :iupac-name "Carbonic acid"
  :common-names '("carbonic acid"))

(defnode *phosphoric-acid* weak-acid
  :name "Phosphoric Acid"
  :description "A triprotic acid used in fertilizers, food flavoring (cola), rust removal, and dentistry."
  :formula "H3PO4"
  :molar-mass 97.994
  :iupac-name "Phosphoric acid"
  :common-names '("phosphoric acid" "orthophosphoric acid"))

(defnode *hydrofluoric-acid* weak-acid
  :name "Hydrofluoric Acid"
  :description "A highly corrosive weak acid that dissolves glass and many metals. Used in semiconductor etching and petroleum refining."
  :formula "HF"
  :molar-mass 20.006
  :iupac-name "Fluorane"
  :common-names '("hydrofluoric acid"))

(defnode *citric-acid* weak-acid
  :name "Citric Acid"
  :description "A tricarboxylic acid found in citrus fruits. Central to the Krebs cycle in cellular metabolism and widely used as a food preservative."
  :formula "C6H8O7"
  :molar-mass 192.124
  :iupac-name "2-Hydroxypropane-1,2,3-tricarboxylic acid"
  :common-names '("citric acid"))

(defnode *formic-acid* weak-acid
  :name "Formic Acid"
  :description "The simplest carboxylic acid, naturally occurring in ant venom. Used in textile dyeing, leather tanning, and as a preservative."
  :formula "HCOOH"
  :molar-mass 46.025
  :iupac-name "Methanoic acid"
  :common-names '("formic acid" "methanoic acid"))

(defnode *oxalic-acid* weak-acid
  :name "Oxalic Acid"
  :description "The simplest dicarboxylic acid, found in many plants including rhubarb and spinach. Used as a rust remover and bleaching agent."
  :formula "C2H2O4"
  :molar-mass 90.034
  :iupac-name "Ethanedioic acid"
  :common-names '("oxalic acid"))

(defnode *boric-acid* weak-acid
  :name "Boric Acid"
  :description "A weak monobasic Lewis acid of boron used as an antiseptic, insecticide, flame retardant, and in the manufacture of fiberglass."
  :formula "H3BO3"
  :molar-mass 61.833
  :iupac-name "Trihydrooxidoboron"
  :common-names '("boric acid" "orthoboric acid" "boracic acid"))

(defnode *hydrocyanic-acid* weak-acid
  :name "Hydrocyanic Acid"
  :description "An extremely toxic weak acid. Used industrially in the production of nylon, plastics, and fumigants."
  :formula "HCN"
  :molar-mass 27.026
  :iupac-name "Formonitrile"
  :common-names '("hydrocyanic acid" "prussic acid" "hydrogen cyanide"))

(defnode *sulfurous-acid* weak-acid
  :name "Sulfurous Acid"
  :description "Formed when sulfur dioxide dissolves in water. Used as a reducing agent, bleach, and preservative in winemaking."
  :formula "H2SO3"
  :molar-mass 82.079
  :iupac-name "Sulfurous acid"
  :common-names '("sulfurous acid"))

(defnode *nitrous-acid* weak-acid
  :name "Nitrous Acid"
  :description "An unstable weak acid that exists mainly in solution. Important in diazotization reactions for making azo dyes."
  :formula "HNO2"
  :molar-mass 47.013
  :iupac-name "Nitrous acid"
  :common-names '("nitrous acid"))

;;; ===========================================================================
;;; Strong bases
;;; ===========================================================================

(defnode *sodium-hydroxide* strong-base
  :name "Sodium Hydroxide"
  :description "A highly caustic strong base used in soap and paper manufacturing, water treatment, and food processing."
  :formula "NaOH"
  :molar-mass 39.997
  :iupac-name "Sodium hydroxide"
  :common-names '("sodium hydroxide" "caustic soda" "lye"))

(defnode *potassium-hydroxide* strong-base
  :name "Potassium Hydroxide"
  :description "A strong base used in biodiesel production, soap making (soft soaps), and as an electrolyte in alkaline batteries."
  :formula "KOH"
  :molar-mass 56.106
  :iupac-name "Potassium hydroxide"
  :common-names '("potassium hydroxide" "caustic potash"))

(defnode *calcium-hydroxide* strong-base
  :name "Calcium Hydroxide"
  :description "A moderately strong base produced by hydrating quicklime. Used in water treatment, mortars, and food processing."
  :formula "Ca(OH)2"
  :molar-mass 74.093
  :iupac-name "Calcium dihydroxide"
  :common-names '("calcium hydroxide" "slaked lime" "hydrated lime"))

(defnode *barium-hydroxide* strong-base
  :name "Barium Hydroxide"
  :description "A strong base used in analytical chemistry, oil and grease refining, and as a reagent in organic synthesis."
  :formula "Ba(OH)2"
  :molar-mass 171.342
  :iupac-name "Barium dihydroxide"
  :common-names '("barium hydroxide" "baryta"))

(defnode *lithium-hydroxide* strong-base
  :name "Lithium Hydroxide"
  :description "A strong base used in CO2 scrubbers for spacecraft and submarines, and in lithium-based greases."
  :formula "LiOH"
  :molar-mass 23.948
  :iupac-name "Lithium hydroxide"
  :common-names '("lithium hydroxide"))

;;; ===========================================================================
;;; Weak bases
;;; ===========================================================================

(defnode *ammonia* weak-base
  :name "Ammonia"
  :description "A pungent gas that is the primary nitrogen source for fertilizer production. Also used in refrigeration and household cleaning."
  :formula "NH3"
  :molar-mass 17.031
  :iupac-name "Azane"
  :common-names '("ammonia"))

(defnode *sodium-bicarbonate* weak-base
  :name "Sodium Bicarbonate"
  :description "A mild base used as a leavening agent in baking, an antacid, and a cleaning agent."
  :formula "NaHCO3"
  :molar-mass 84.007
  :iupac-name "Sodium hydrogen carbonate"
  :common-names '("sodium bicarbonate" "baking soda" "bicarbonate of soda"))

(defnode *magnesium-hydroxide* weak-base
  :name "Magnesium Hydroxide"
  :description "A weak base commonly used as an antacid (milk of magnesia) and as a laxative."
  :formula "Mg(OH)2"
  :molar-mass 58.320
  :iupac-name "Magnesium dihydroxide"
  :common-names '("magnesium hydroxide" "milk of magnesia"))

;;; ===========================================================================
;;; Common salts
;;; ===========================================================================

(defnode *sodium-chloride* salt
  :name "Sodium Chloride"
  :description "The most common salt, essential for human life. Used in food seasoning, preservation, de-icing roads, and chemical manufacturing."
  :formula "NaCl"
  :molar-mass 58.443
  :iupac-name "Sodium chloride"
  :common-names '("sodium chloride" "table salt" "halite" "rock salt"))

(defnode *potassium-chloride* salt
  :name "Potassium Chloride"
  :description "A metal halide salt used as a fertilizer, salt substitute, and in medicine to treat potassium deficiency."
  :formula "KCl"
  :molar-mass 74.551
  :iupac-name "Potassium chloride"
  :common-names '("potassium chloride" "muriate of potash" "sylvite"))

(defnode *calcium-chloride-compound* salt
  :name "Calcium Chloride"
  :description "A hygroscopic salt used for de-icing roads, dust suppression, and as a desiccant."
  :formula "CaCl2"
  :molar-mass 110.984
  :iupac-name "Calcium chloride"
  :common-names '("calcium chloride"))

(defnode *sodium-sulfate* salt
  :name "Sodium Sulfate"
  :description "A widely used industrial chemical in detergent and paper pulp manufacturing."
  :formula "Na2SO4"
  :molar-mass 142.042
  :iupac-name "Sodium sulfate"
  :common-names '("sodium sulfate" "Glauber's salt" "thenardite"))

(defnode *potassium-nitrate* salt
  :name "Potassium Nitrate"
  :description "An ionic salt used in fertilizers, food preservation, gunpowder (black powder), and fireworks."
  :formula "KNO3"
  :molar-mass 101.103
  :iupac-name "Potassium nitrate"
  :common-names '("potassium nitrate" "saltpeter" "niter"))

(defnode *silver-nitrate* salt
  :name "Silver Nitrate"
  :description "A versatile silver salt used in photography, mirror silvering, wound cauterization, and as a laboratory reagent."
  :formula "AgNO3"
  :molar-mass 169.872
  :iupac-name "Silver nitrate"
  :common-names '("silver nitrate" "lunar caustic"))

(defnode *copper-sulfate* salt
  :name "Copper Sulfate"
  :description "A blue crystalline salt used as an agricultural fungicide, herbicide, and in electroplating."
  :formula "CuSO4"
  :molar-mass 159.609
  :iupac-name "Copper(II) sulfate"
  :common-names '("copper sulfate" "bluestone" "blue vitriol"))

(defnode *iron-sulfate* salt
  :name "Iron(II) Sulfate"
  :description "A green salt used in water purification, as a dietary iron supplement, and in ink manufacturing."
  :formula "FeSO4"
  :molar-mass 151.908
  :iupac-name "Iron(II) sulfate"
  :common-names '("ferrous sulfate" "green vitriol" "copperas"))

(defnode *sodium-carbonate* salt
  :name "Sodium Carbonate"
  :description "An important industrial chemical used in glass making, detergents, and water softening."
  :formula "Na2CO3"
  :molar-mass 105.989
  :iupac-name "Sodium carbonate"
  :common-names '("sodium carbonate" "soda ash" "washing soda" "sal soda"))

(defnode *calcium-carbonate-compound* salt
  :name "Calcium Carbonate"
  :description "The most abundant mineral compound on Earth, forming limestone, chalk, and marble. Used in construction, as an antacid, and in paper manufacturing."
  :formula "CaCO3"
  :molar-mass 100.086
  :iupac-name "Calcium carbonate"
  :common-names '("calcium carbonate" "limestone" "chalk" "marble" "calcite"))

(defnode *ammonium-chloride* salt
  :name "Ammonium Chloride"
  :description "A salt used in soldering fluxes, dry cell batteries, cough medicine, and as a fertilizer."
  :formula "NH4Cl"
  :molar-mass 53.491
  :iupac-name "Ammonium chloride"
  :common-names '("ammonium chloride" "sal ammoniac"))

(defnode *ammonium-nitrate* salt
  :name "Ammonium Nitrate"
  :description "A major nitrogen fertilizer and oxidizing agent. Also used as a component of mining explosives (ANFO)."
  :formula "NH4NO3"
  :molar-mass 80.043
  :iupac-name "Ammonium nitrate"
  :common-names '("ammonium nitrate"))

(defnode *sodium-nitrate* salt
  :name "Sodium Nitrate"
  :description "A naturally occurring salt used in fertilizers, food preservation, and the production of nitric acid."
  :formula "NaNO3"
  :molar-mass 84.995
  :iupac-name "Sodium nitrate"
  :common-names '("sodium nitrate" "Chile saltpeter"))

(defnode *potassium-permanganate* salt
  :name "Potassium Permanganate"
  :description "A strong oxidizing agent with a distinctive purple color. Used in water treatment, disinfection, and organic synthesis."
  :formula "KMnO4"
  :molar-mass 158.034
  :iupac-name "Potassium permanganate"
  :common-names '("potassium permanganate" "Condy's crystals"))

(defnode *barium-sulfate* salt
  :name "Barium Sulfate"
  :description "A highly insoluble white salt used as a radiopaque contrast medium for medical imaging and as a white pigment."
  :formula "BaSO4"
  :molar-mass 233.390
  :iupac-name "Barium sulfate"
  :common-names '("barium sulfate" "barite" "blanc fixe"))

;;; ===========================================================================
;;; Common oxides
;;; ===========================================================================

(defnode *carbon-dioxide* oxide
  :name "Carbon Dioxide"
  :description "A greenhouse gas produced by combustion and respiration. Used in carbonated beverages, fire extinguishers, and as a supercritical solvent."
  :formula "CO2"
  :molar-mass 44.009
  :iupac-name "Carbon dioxide"
  :common-names '("carbon dioxide" "carbonic acid gas" "dry ice (solid)"))

(defnode *carbon-monoxide* oxide
  :name "Carbon Monoxide"
  :description "A colorless, odorless, toxic gas produced by incomplete combustion. Used in metallurgy and as a chemical feedstock."
  :formula "CO"
  :molar-mass 28.010
  :iupac-name "Carbon monoxide"
  :common-names '("carbon monoxide"))

(defnode *sulfur-dioxide-compound* oxide
  :name "Sulfur Dioxide"
  :description "A toxic gas released by volcanic eruptions and fossil fuel combustion. Used as a preservative, disinfectant, and in sulfuric acid production."
  :formula "SO2"
  :molar-mass 64.066
  :iupac-name "Sulfur dioxide"
  :common-names '("sulfur dioxide" "sulphur dioxide"))

(defnode *sulfur-trioxide* oxide
  :name "Sulfur Trioxide"
  :description "A highly reactive oxide that reacts violently with water to form sulfuric acid. Key intermediate in the contact process."
  :formula "SO3"
  :molar-mass 80.066
  :iupac-name "Sulfur trioxide"
  :common-names '("sulfur trioxide"))

(defnode *nitrogen-dioxide-compound* oxide
  :name "Nitrogen Dioxide"
  :description "A reddish-brown toxic gas and major air pollutant. Contributes to smog formation and acid rain."
  :formula "NO2"
  :molar-mass 46.006
  :iupac-name "Nitrogen dioxide"
  :common-names '("nitrogen dioxide"))

(defnode *nitric-oxide-compound* oxide
  :name "Nitric Oxide"
  :description "A signaling molecule in the cardiovascular and nervous systems. Also an air pollutant from combustion engines."
  :formula "NO"
  :molar-mass 30.006
  :iupac-name "Nitric oxide"
  :common-names '("nitric oxide" "nitrogen monoxide"))

(defnode *nitrous-oxide* oxide
  :name "Nitrous Oxide"
  :description "An anesthetic and analgesic gas used in dentistry and surgery. Also a greenhouse gas and an oxidizer in rocket motors."
  :formula "N2O"
  :molar-mass 44.013
  :iupac-name "Dinitrogen monoxide"
  :common-names '("nitrous oxide" "laughing gas" "dinitrogen oxide"))

(defnode *dinitrogen-tetroxide* oxide
  :name "Dinitrogen Tetroxide"
  :description "A powerful oxidizer used as a storable rocket propellant in spacecraft. Exists in equilibrium with nitrogen dioxide."
  :formula "N2O4"
  :molar-mass 92.011
  :iupac-name "Dinitrogen tetroxide"
  :common-names '("dinitrogen tetroxide" "NTO"))

(defnode *silicon-dioxide* oxide
  :name "Silicon Dioxide"
  :description "The most abundant mineral in Earth's crust, forming sand, quartz, and glass. Used in electronics, optics, and construction."
  :formula "SiO2"
  :molar-mass 60.083
  :iupac-name "Silicon dioxide"
  :common-names '("silicon dioxide" "silica" "quartz" "sand"))

(defnode *aluminium-oxide* oxide
  :name "Aluminium Oxide"
  :description "An extremely hard ceramic material used as an abrasive and in aluminium smelting. Natural crystals include ruby and sapphire."
  :formula "Al2O3"
  :molar-mass 101.961
  :iupac-name "Aluminium oxide"
  :common-names '("aluminium oxide" "alumina" "corundum"))

(defnode *iron-oxide-iii* oxide
  :name "Iron(III) Oxide"
  :description "The main component of rust and the mineral hematite. Used as a pigment (red ochre) and in iron smelting."
  :formula "Fe2O3"
  :molar-mass 159.688
  :iupac-name "Iron(III) oxide"
  :common-names '("ferric oxide" "hematite" "rust" "red iron oxide"))

(defnode *iron-oxide-ii* oxide
  :name "Iron(II) Oxide"
  :description "A non-stoichiometric compound found as the mineral wuestite. Used as a pigment and in iron smelting."
  :formula "FeO"
  :molar-mass 71.844
  :iupac-name "Iron(II) oxide"
  :common-names '("ferrous oxide" "wuestite"))

(defnode *calcium-oxide-compound* oxide
  :name "Calcium Oxide"
  :description "Produced by thermal decomposition of limestone. Used in cement, steelmaking, water treatment, and as a desiccant."
  :formula "CaO"
  :molar-mass 56.077
  :iupac-name "Calcium oxide"
  :common-names '("calcium oxide" "quicklime" "burnt lime"))

(defnode *magnesium-oxide* oxide
  :name "Magnesium Oxide"
  :description "A refractory material used in furnace linings, as a dietary supplement, and as an antacid."
  :formula "MgO"
  :molar-mass 40.304
  :iupac-name "Magnesium oxide"
  :common-names '("magnesium oxide" "magnesia" "periclase"))

(defnode *titanium-dioxide-compound* oxide
  :name "Titanium Dioxide"
  :description "The most widely used white pigment in paints, coatings, plastics, paper, and sunscreen."
  :formula "TiO2"
  :molar-mass 79.866
  :iupac-name "Titanium dioxide"
  :common-names '("titanium dioxide" "titania" "rutile" "anatase"))

(defnode *zinc-oxide* oxide
  :name "Zinc Oxide"
  :description "A white powder used in sunscreen, rubber vulcanization, ceramics, and as a semiconductor material."
  :formula "ZnO"
  :molar-mass 81.379
  :iupac-name "Zinc oxide"
  :common-names '("zinc oxide" "zinc white" "philosopher's wool"))

(defnode *manganese-dioxide* oxide
  :name "Manganese Dioxide"
  :description "The main ore of manganese (pyrolusite). Used in dry cell batteries, as an oxidizer, and in glass decolorization."
  :formula "MnO2"
  :molar-mass 86.937
  :iupac-name "Manganese(IV) oxide"
  :common-names '("manganese dioxide" "pyrolusite"))

(defnode *phosphorus-pentoxide* oxide
  :name "Phosphorus Pentoxide"
  :description "An extremely powerful desiccant and dehydrating agent. Used in organic synthesis and in the manufacture of phosphoric acid."
  :formula "P4O10"
  :molar-mass 283.889
  :iupac-name "Phosphorus pentoxide"
  :common-names '("phosphorus pentoxide" "diphosphorus pentoxide"))

(defnode *chromium-trioxide* oxide
  :name "Chromium Trioxide"
  :description "A powerful oxidizing agent and the acidic anhydride of chromic acid. Used in chrome plating and wood preservation."
  :formula "CrO3"
  :molar-mass 99.994
  :iupac-name "Chromium(VI) oxide"
  :common-names '("chromium trioxide" "chromic acid anhydride"))

;;; ===========================================================================
;;; Hydrides
;;; ===========================================================================

(defnode *methane-compound* hydride
  :name "Methane"
  :description "The simplest alkane and the primary component of natural gas. A potent greenhouse gas produced by wetlands, agriculture, and fossil fuels."
  :formula "CH4"
  :molar-mass 16.043
  :iupac-name "Methane"
  :common-names '("methane" "marsh gas" "natural gas"))

;; Note: *ammonia* is already defined above as a weak base

(defnode *hydrogen-sulfide* hydride
  :name "Hydrogen Sulfide"
  :description "A toxic, flammable gas with a characteristic rotten-egg odor. Found in volcanic emissions, natural gas, and produced by bacteria."
  :formula "H2S"
  :molar-mass 34.081
  :iupac-name "Hydrogen sulfide"
  :common-names '("hydrogen sulfide" "sulfane" "sewer gas"))

(defnode *phosphine* hydride
  :name "Phosphine"
  :description "A highly toxic and flammable gas used in the semiconductor industry for doping. Also a fumigant for stored grain."
  :formula "PH3"
  :molar-mass 33.998
  :iupac-name "Phosphane"
  :common-names '("phosphine" "phosphane"))

(defnode *silane* hydride
  :name "Silane"
  :description "A pyrophoric gas used in the semiconductor industry for depositing silicon thin films via chemical vapor deposition."
  :formula "SiH4"
  :molar-mass 32.117
  :iupac-name "Silane"
  :common-names '("silane" "monosilane" "silicon tetrahydride"))

(defnode *diborane* hydride
  :name "Diborane"
  :description "A highly reactive boron hydride with unusual three-center two-electron bonds. Used in organic synthesis and as a rocket fuel."
  :formula "B2H6"
  :molar-mass 27.670
  :iupac-name "Diborane(6)"
  :common-names '("diborane" "boroethane"))

;;; ===========================================================================
;;; Important organic compounds
;;; ===========================================================================

(defnode *methanol* organic-compound
  :name "Methanol"
  :description "The simplest alcohol, used as a solvent, fuel, antifreeze, and feedstock for formaldehyde and acetic acid production."
  :formula "CH3OH"
  :molar-mass 32.042
  :iupac-name "Methanol"
  :common-names '("methanol" "methyl alcohol" "wood alcohol"))

(defnode *ethanol* organic-compound
  :name "Ethanol"
  :description "The alcohol in beverages, also used as a biofuel, solvent, and antiseptic. Produced by fermentation of sugars."
  :formula "C2H5OH"
  :molar-mass 46.069
  :iupac-name "Ethanol"
  :common-names '("ethanol" "ethyl alcohol" "alcohol" "grain alcohol" "drinking alcohol"))

(defnode *acetone-compound* organic-compound
  :name "Acetone"
  :description "The simplest ketone, widely used as an industrial solvent and nail polish remover. Also a natural metabolite produced during ketosis."
  :formula "CH3COCH3"
  :molar-mass 58.080
  :iupac-name "Propan-2-one"
  :common-names '("acetone" "propanone" "dimethyl ketone"))

(defnode *benzene* organic-compound
  :name "Benzene"
  :description "The archetypal aromatic hydrocarbon and a fundamental building block in organic chemistry. A known human carcinogen."
  :formula "C6H6"
  :molar-mass 78.114
  :iupac-name "Benzene"
  :common-names '("benzene" "benzol"))

(defnode *toluene* organic-compound
  :name "Toluene"
  :description "A methylbenzene used as an industrial solvent, in paint thinners, and as a precursor to TNT and other chemicals."
  :formula "C7H8"
  :molar-mass 92.141
  :iupac-name "Methylbenzene"
  :common-names '("toluene" "methylbenzene" "toluol"))

(defnode *ethylene* organic-compound
  :name "Ethylene"
  :description "The most produced organic compound in the world. Used to make polyethylene, ethanol, ethylene oxide, and as a plant hormone."
  :formula "C2H4"
  :molar-mass 28.054
  :iupac-name "Ethene"
  :common-names '("ethylene" "ethene"))

(defnode *acetylene* organic-compound
  :name "Acetylene"
  :description "The simplest alkyne, used in oxyacetylene welding and cutting torches, and as a chemical feedstock."
  :formula "C2H2"
  :molar-mass 26.038
  :iupac-name "Ethyne"
  :common-names '("acetylene" "ethyne"))

(defnode *formaldehyde* organic-compound
  :name "Formaldehyde"
  :description "The simplest aldehyde, used in resins, plywood adhesives, disinfectants, and as a biological specimen preservative (formalin)."
  :formula "CH2O"
  :molar-mass 30.026
  :iupac-name "Methanal"
  :common-names '("formaldehyde" "methanal" "formalin (solution)"))

(defnode *acetaldehyde* organic-compound
  :name "Acetaldehyde"
  :description "A key intermediate in ethanol metabolism and industrial production of acetic acid and other chemicals."
  :formula "CH3CHO"
  :molar-mass 44.053
  :iupac-name "Ethanal"
  :common-names '("acetaldehyde" "ethanal"))

(defnode *glucose* organic-compound
  :name "Glucose"
  :description "The primary energy source for cells in living organisms. Central to glycolysis, photosynthesis, and cellular respiration."
  :formula "C6H12O6"
  :molar-mass 180.156
  :iupac-name "(2R,3S,4R,5R)-2,3,4,5,6-Pentahydroxyhexanal"
  :common-names '("glucose" "dextrose" "blood sugar" "grape sugar"))

(defnode *sucrose* organic-compound
  :name "Sucrose"
  :description "Common table sugar, a disaccharide of glucose and fructose. Extracted from sugar cane and sugar beets."
  :formula "C12H22O11"
  :molar-mass 342.297
  :iupac-name "(2R,3R,4S,5S,6R)-2-[(2S,3S,4S,5R)-3,4-Dihydroxy-2,5-bis(hydroxymethyl)oxolan-2-yl]oxy-6-(hydroxymethyl)oxane-3,4,5-triol"
  :common-names '("sucrose" "table sugar" "saccharose"))

(defnode *urea* organic-compound
  :name "Urea"
  :description "The primary nitrogen waste product in mammals. The most widely used nitrogen fertilizer and a starting material for urea-formaldehyde resins."
  :formula "CO(NH2)2"
  :molar-mass 60.056
  :iupac-name "Carbonyl diamide"
  :common-names '("urea" "carbamide"))

(defnode *glycerol* organic-compound
  :name "Glycerol"
  :description "A sweet, viscous trihydric alcohol used in food, pharmaceuticals, cosmetics, and as a precursor to nitroglycerin."
  :formula "C3H8O3"
  :molar-mass 92.094
  :iupac-name "Propane-1,2,3-triol"
  :common-names '("glycerol" "glycerin" "glycerine"))

(defnode *phenol-compound* organic-compound
  :name "Phenol"
  :description "The simplest aromatic alcohol, used in the production of plastics (Bakelite, polycarbonate), disinfectants, and pharmaceuticals."
  :formula "C6H5OH"
  :molar-mass 94.113
  :iupac-name "Phenol"
  :common-names '("phenol" "carbolic acid" "hydroxybenzene"))

(defnode *aniline* organic-compound
  :name "Aniline"
  :description "The simplest primary aromatic amine. A key precursor to polyurethane, rubber additives, dyes, and pharmaceuticals."
  :formula "C6H5NH2"
  :molar-mass 93.129
  :iupac-name "Aniline"
  :common-names '("aniline" "aminobenzene" "phenylamine"))

(defnode *chloroform-compound* organic-compound
  :name "Chloroform"
  :description "A dense, sweet-smelling liquid formerly used as an anesthetic. Now used as a solvent and in the production of PTFE (Teflon)."
  :formula "CHCl3"
  :molar-mass 119.378
  :iupac-name "Trichloromethane"
  :common-names '("chloroform" "trichloromethane"))

(defnode *carbon-tetrachloride* organic-compound
  :name "Carbon Tetrachloride"
  :description "A dense, nonflammable liquid once widely used as a dry cleaning solvent and fire suppressant. Now restricted due to ozone depletion."
  :formula "CCl4"
  :molar-mass 153.823
  :iupac-name "Tetrachloromethane"
  :common-names '("carbon tetrachloride" "tetrachloromethane" "carbon tet"))

(defnode *dimethyl-sulfoxide* organic-compound
  :name "Dimethyl Sulfoxide"
  :description "A polar aprotic solvent that readily penetrates skin. Used in organic chemistry, cryopreservation, and as a topical analgesic."
  :formula "C2H6OS"
  :molar-mass 78.133
  :iupac-name "Dimethyl sulfoxide"
  :common-names '("dimethyl sulfoxide" "DMSO"))

(defnode *acetic-anhydride* organic-compound
  :name "Acetic Anhydride"
  :description "A versatile acetylating agent used in the production of cellulose acetate, aspirin, and heroin. A controlled precursor chemical."
  :formula "(CH3CO)2O"
  :molar-mass 102.089
  :iupac-name "Acetic anhydride"
  :common-names '("acetic anhydride" "ethanoic anhydride"))

(defnode *ethyl-acetate* organic-compound
  :name "Ethyl Acetate"
  :description "A widely used organic solvent with a sweet, fruity odor. Found in nail polish remover, adhesives, and as a food flavoring."
  :formula "C4H8O2"
  :molar-mass 88.106
  :iupac-name "Ethyl acetate"
  :common-names '("ethyl acetate" "ethyl ethanoate"))

(defnode *aspirin* organic-compound
  :name "Aspirin"
  :description "One of the most widely used medications for pain relief, fever reduction, and anti-inflammation. Also used to prevent blood clots."
  :formula "C9H8O4"
  :molar-mass 180.159
  :iupac-name "2-Acetoxybenzoic acid"
  :common-names '("aspirin" "acetylsalicylic acid" "ASA"))

(defnode *caffeine-compound* organic-compound
  :name "Caffeine"
  :description "The world's most widely consumed psychoactive stimulant, found naturally in coffee, tea, and cacao."
  :formula "C8H10N4O2"
  :molar-mass 194.190
  :iupac-name "1,3,7-Trimethylxanthine"
  :common-names '("caffeine" "theine" "guaranine"))

(defnode *naphthalene* organic-compound
  :name "Naphthalene"
  :description "A polycyclic aromatic hydrocarbon formerly used in mothballs. A precursor to phthalic anhydride and other industrial chemicals."
  :formula "C10H8"
  :molar-mass 128.174
  :iupac-name "Naphthalene"
  :common-names '("naphthalene" "mothball compound"))

(defnode *styrene* organic-compound
  :name "Styrene"
  :description "An important monomer used in the production of polystyrene, ABS plastic, synthetic rubber, and fiberglass resins."
  :formula "C8H8"
  :molar-mass 104.152
  :iupac-name "Ethenylbenzene"
  :common-names '("styrene" "vinylbenzene" "ethenylbenzene"))

;;; ===========================================================================
;;; Common polymers (as concept nodes)
;;; ===========================================================================

(defnode *polyethylene* organic-compound
  :name "Polyethylene"
  :description "The most commonly produced plastic in the world. Used in packaging films, bottles, pipes, and containers."
  :formula "(C2H4)n"
  :molar-mass nil
  :iupac-name "Polyethene"
  :common-names '("polyethylene" "PE" "polythene"))

(defnode *polypropylene* organic-compound
  :name "Polypropylene"
  :description "A versatile thermoplastic polymer used in packaging, textiles, automotive parts, and reusable containers."
  :formula "(C3H6)n"
  :molar-mass nil
  :iupac-name "Polypropene"
  :common-names '("polypropylene" "PP"))

(defnode *polyvinyl-chloride* organic-compound
  :name "Polyvinyl Chloride"
  :description "The third-most produced synthetic plastic. Used in pipes, window frames, flooring, cable insulation, and vinyl records."
  :formula "(C2H3Cl)n"
  :molar-mass nil
  :iupac-name "Poly(1-chloroethylene)"
  :common-names '("polyvinyl chloride" "PVC" "vinyl"))

(defnode *polystyrene* organic-compound
  :name "Polystyrene"
  :description "A versatile plastic used in foam insulation (Styrofoam), disposable cups, packaging peanuts, and plastic cutlery."
  :formula "(C8H8)n"
  :molar-mass nil
  :iupac-name "Poly(1-phenylethylene)"
  :common-names '("polystyrene" "PS" "Styrofoam"))

(defnode *nylon* organic-compound
  :name "Nylon"
  :description "The first commercially successful synthetic thermoplastic polymer. Used in textiles, rope, gears, stockings, and toothbrush bristles."
  :formula nil
  :molar-mass nil
  :iupac-name nil
  :common-names '("nylon" "polyamide"))

(defnode *teflon* organic-compound
  :name "PTFE"
  :description "A fluoropolymer known for its extremely low friction and chemical inertness. Used in non-stick cookware, gaskets, and electrical insulation."
  :formula "(C2F4)n"
  :molar-mass nil
  :iupac-name "Polytetrafluoroethylene"
  :common-names '("PTFE" "Teflon" "polytetrafluoroethylene"))

(defnode *kevlar-compound* organic-compound
  :name "Kevlar"
  :description "A para-aramid fiber with exceptional tensile strength. Used in body armor, bicycle tires, racing sails, and aerospace components."
  :formula nil
  :molar-mass nil
  :iupac-name "Poly-paraphenylene terephthalamide"
  :common-names '("Kevlar" "poly-paraphenylene terephthalamide" "aramid fiber"))

;;; ===========================================================================
;;; Important inorganic molecules
;;; ===========================================================================

(defnode *ozone* inorganic-compound
  :name "Ozone"
  :description "A triatomic allotrope of oxygen that forms the protective ozone layer in the stratosphere. Also used as a disinfectant and water purifier."
  :formula "O3"
  :molar-mass 47.998
  :iupac-name "Trioxygen"
  :common-names '("ozone" "trioxygen"))

(defnode *nitrogen-gas* inorganic-compound
  :name "Dinitrogen"
  :description "The most abundant gas in Earth's atmosphere at 78%. Used as an inert blanketing gas, cryogenic coolant, and feedstock for ammonia synthesis."
  :formula "N2"
  :molar-mass 28.014
  :iupac-name "Dinitrogen"
  :common-names '("nitrogen gas" "dinitrogen" "molecular nitrogen"))

(defnode *oxygen-gas* inorganic-compound
  :name "Dioxygen"
  :description "The second most abundant atmospheric gas at 21%, essential for aerobic respiration. Used in steelmaking, welding, and medical applications."
  :formula "O2"
  :molar-mass 31.998
  :iupac-name "Dioxygen"
  :common-names '("oxygen gas" "dioxygen" "molecular oxygen"))

(defnode *chlorine-gas* inorganic-compound
  :name "Dichlorine"
  :description "A yellow-green toxic gas used in water purification, disinfection, and the production of PVC, pesticides, and solvents."
  :formula "Cl2"
  :molar-mass 70.906
  :iupac-name "Dichlorine"
  :common-names '("chlorine gas" "dichlorine" "molecular chlorine"))
