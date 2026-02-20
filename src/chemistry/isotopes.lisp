;;;; isotopes.lisp — Important isotopes

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; ISOTOPE class
;;; ===========================================================================

(defclass isotope (ontology-node)
  ((element-ref :initarg :element :accessor isotope-element
    :documentation "The parent chemical-element node.")
   (mass-number :initarg :mass-number :accessor mass-number
    :documentation "A = protons + neutrons.")
   (neutron-count :initarg :neutrons :accessor neutron-count)
   (atomic-mass-exact :initarg :exact-mass :accessor atomic-mass-exact :initform nil
    :documentation "Exact atomic mass in Da.")
   (half-life :initarg :half-life :accessor isotope-half-life :initform nil
    :documentation "Half-life string, e.g. \"5730 years\", or :stable.")
   (decay-mode :initarg :decay-mode :accessor isotope-decay-mode :initform nil
    :documentation "Primary decay mode keyword: :alpha, :beta-minus, :beta-plus, :ec, :fission, etc.")
   (natural-abundance :initarg :abundance :accessor natural-abundance :initform nil
    :documentation "Natural abundance as a fraction (0.0 to 1.0), or NIL if synthetic.")
   (spin-parity :initarg :spin :accessor isotope-spin :initform nil))
  (:documentation "A specific isotope of a chemical element."))

;;; ===========================================================================
;;; Hydrogen isotopes (Z=1)
;;; ===========================================================================

(defnode *protium* isotope
  :name "Protium"
  :description "Hydrogen-1, the lightest and most abundant isotope of hydrogen. Comprises
99.985% of natural hydrogen. Its nucleus is a single proton with no neutrons."
  :element *hydrogen*
  :mass-number 1
  :neutrons 0
  :exact-mass 1.00782503207d0
  :half-life :stable
  :abundance 0.99985
  :spin "1/2+")

(defnode *deuterium* isotope
  :name "Deuterium"
  :description "Hydrogen-2, stable heavy hydrogen isotope. Its nucleus (a deuteron) contains
one proton and one neutron. Used as a tracer in chemistry, as heavy water (D2O) moderator
in nuclear reactors, and as fuel for thermonuclear fusion research."
  :element *hydrogen*
  :mass-number 2
  :neutrons 1
  :exact-mass 2.01410177785d0
  :half-life :stable
  :abundance 0.00015
  :spin "1+")

(defnode *tritium* isotope
  :name "Tritium"
  :description "Hydrogen-3, a radioactive isotope of hydrogen. Decays by beta-minus emission
with a half-life of 12.32 years. Used in self-luminous devices, as a tracer in biology, and
as fuel for thermonuclear weapons and experimental fusion reactors."
  :element *hydrogen*
  :mass-number 3
  :neutrons 2
  :exact-mass 3.0160492777d0
  :half-life "12.32 years"
  :decay-mode :beta-minus
  :spin "1/2+")

;;; ===========================================================================
;;; Helium isotopes (Z=2)
;;; ===========================================================================

(defnode *helium-3* isotope
  :name "Helium-3"
  :description "A rare stable isotope of helium with two protons and one neutron. Used in
neutron detectors, cryogenics (dilution refrigerators reaching millikelvin temperatures),
and studied as a potential fuel for aneutronic nuclear fusion."
  :element *helium*
  :mass-number 3
  :neutrons 1
  :exact-mass 3.0160293191d0
  :half-life :stable
  :abundance 0.000002
  :spin "1/2+")

(defnode *helium-4* isotope
  :name "Helium-4"
  :description "The dominant isotope of helium, comprising 99.9998% of natural helium. Its
nucleus is the alpha particle, emitted in alpha radioactive decay. A doubly magic nucleus
(Z=2, N=2), it is exceptionally tightly bound. Liquid helium-4 exhibits superfluidity
below 2.17 K (the lambda point)."
  :element *helium*
  :mass-number 4
  :neutrons 2
  :exact-mass 4.00260325413d0
  :half-life :stable
  :abundance 0.999998
  :spin "0+")

;;; ===========================================================================
;;; Carbon isotopes (Z=6)
;;; ===========================================================================

(defnode *carbon-12* isotope
  :name "Carbon-12"
  :description "The most abundant carbon isotope (98.93% natural abundance). By definition
the atomic mass of carbon-12 is exactly 12 Da, establishing the unified atomic mass unit.
A doubly magic nucleus (Z=6, N=6) produced by the triple-alpha process in stellar
nucleosynthesis."
  :element *carbon*
  :mass-number 12
  :neutrons 6
  :exact-mass 12.0d0
  :half-life :stable
  :abundance 0.9893
  :spin "0+")

(defnode *carbon-13* isotope
  :name "Carbon-13"
  :description "A stable minor isotope of carbon (1.07% natural abundance). The only stable
carbon isotope with a non-zero nuclear spin, making it essential for carbon-13 NMR
spectroscopy, one of the most important techniques in organic chemistry and structural
biology."
  :element *carbon*
  :mass-number 13
  :neutrons 7
  :exact-mass 13.00335483778d0
  :half-life :stable
  :abundance 0.0107
  :spin "1/2-")

(defnode *carbon-14* isotope
  :name "Carbon-14"
  :description "A radioactive carbon isotope with a half-life of 5730 years, produced in
the upper atmosphere by cosmic ray interactions with nitrogen-14. Decays by beta-minus
emission. The basis of radiocarbon dating, revolutionizing archaeology and paleontology
by allowing age determination of organic materials up to ~50,000 years old."
  :element *carbon*
  :mass-number 14
  :neutrons 8
  :exact-mass 14.003241989d0
  :half-life "5730 years"
  :decay-mode :beta-minus
  :spin "0+")

;;; ===========================================================================
;;; Nitrogen isotopes (Z=7)
;;; ===========================================================================

(defnode *nitrogen-14* isotope
  :name "Nitrogen-14"
  :description "The dominant stable isotope of nitrogen (99.636% natural abundance). Has
a nuclear spin of 1, which causes line broadening in NMR spectroscopy. Produced
primarily by the CNO cycle in stars."
  :element *nitrogen*
  :mass-number 14
  :neutrons 7
  :exact-mass 14.00307400478d0
  :half-life :stable
  :abundance 0.99636
  :spin "1+")

(defnode *nitrogen-15* isotope
  :name "Nitrogen-15"
  :description "A stable minor isotope of nitrogen (0.364% natural abundance). Has nuclear
spin 1/2, making it valuable for NMR spectroscopy of proteins and nucleic acids. Widely
used as a tracer in agricultural and biomedical research, and in isotope-ratio mass
spectrometry for ecological studies."
  :element *nitrogen*
  :mass-number 15
  :neutrons 8
  :exact-mass 15.00010889823d0
  :half-life :stable
  :abundance 0.00364
  :spin "1/2-")

;;; ===========================================================================
;;; Oxygen isotopes (Z=8)
;;; ===========================================================================

(defnode *oxygen-16* isotope
  :name "Oxygen-16"
  :description "The most abundant oxygen isotope (99.757% natural abundance). A doubly
magic nucleus (Z=8, N=8). Produced primarily by helium fusion (alpha process) in massive
stars. The ratio of O-16 to O-18 in ice cores and marine sediments is a key proxy for
paleoclimate reconstruction."
  :element *oxygen*
  :mass-number 16
  :neutrons 8
  :exact-mass 15.99491461956d0
  :half-life :stable
  :abundance 0.99757
  :spin "0+")

(defnode *oxygen-17* isotope
  :name "Oxygen-17"
  :description "A rare stable oxygen isotope (0.038% natural abundance). The only stable
oxygen isotope with a non-zero nuclear spin (5/2+), enabling oxygen-17 NMR spectroscopy
for studying water dynamics and oxygen-containing functional groups."
  :element *oxygen*
  :mass-number 17
  :neutrons 9
  :exact-mass 16.99913170d0
  :half-life :stable
  :abundance 0.00038
  :spin "5/2+")

(defnode *oxygen-18* isotope
  :name "Oxygen-18"
  :description "A stable heavy oxygen isotope (0.205% natural abundance). Used extensively
in paleoclimatology: the O-18/O-16 ratio in ice cores, foraminifera shells, and
speleothems records past temperatures and ice volume. Also used as a tracer in
metabolic studies and in PET scan precursor synthesis."
  :element *oxygen*
  :mass-number 18
  :neutrons 10
  :exact-mass 17.9991610d0
  :half-life :stable
  :abundance 0.00205
  :spin "0+")

;;; ===========================================================================
;;; Fluorine isotopes (Z=9)
;;; ===========================================================================

(defnode *fluorine-19* isotope
  :name "Fluorine-19"
  :description "The only stable isotope of fluorine, with 100% natural abundance. Has
nuclear spin 1/2, making it highly sensitive in F-19 NMR spectroscopy, widely used in
pharmaceutical development and materials science. Also used in fluorine-18 PET tracer
production via proton bombardment."
  :element *fluorine*
  :mass-number 19
  :neutrons 10
  :exact-mass 18.99840322d0
  :half-life :stable
  :abundance 1.0
  :spin "1/2+")

;;; ===========================================================================
;;; Phosphorus isotopes (Z=15)
;;; ===========================================================================

(defnode *phosphorus-31* isotope
  :name "Phosphorus-31"
  :description "The only stable isotope of phosphorus, with 100% natural abundance. Has
nuclear spin 1/2, enabling P-31 NMR spectroscopy, which is essential for studying
phospholipid membranes, ATP metabolism, and phosphorylation in biochemistry."
  :element *phosphorus*
  :mass-number 31
  :neutrons 16
  :exact-mass 30.97376163d0
  :half-life :stable
  :abundance 1.0
  :spin "1/2+")

(defnode *phosphorus-32* isotope
  :name "Phosphorus-32"
  :description "A radioactive phosphorus isotope with a half-life of 14.3 days, decaying by
beta-minus emission. Widely used as a radiotracer in molecular biology for labeling DNA
and RNA, in autoradiography, and in medical treatment of certain blood disorders
(polycythemia vera)."
  :element *phosphorus*
  :mass-number 32
  :neutrons 17
  :exact-mass 31.97390727d0
  :half-life "14.3 days"
  :decay-mode :beta-minus
  :spin "1+")

;;; ===========================================================================
;;; Sulfur isotopes (Z=16)
;;; ===========================================================================

(defnode *sulfur-32* isotope
  :name "Sulfur-32"
  :description "The most abundant stable sulfur isotope (94.99% natural abundance). A
doubly magic nucleus (Z=16, N=16). Sulfur isotope ratios (S-34/S-32) are used in
geochemistry to trace sulfur cycling, volcanic emissions, and biogenic sulfate reduction."
  :element *sulfur*
  :mass-number 32
  :neutrons 16
  :exact-mass 31.97207100d0
  :half-life :stable
  :abundance 0.9499
  :spin "0+")

(defnode *sulfur-35* isotope
  :name "Sulfur-35"
  :description "A radioactive sulfur isotope with a half-life of 87.4 days, decaying by
beta-minus emission. Used as a radiotracer in biochemistry for labeling proteins
(methionine/cysteine), in plant biology for sulfur uptake studies, and in
autoradiography."
  :element *sulfur*
  :mass-number 35
  :neutrons 19
  :exact-mass 34.96903216d0
  :half-life "87.4 days"
  :decay-mode :beta-minus
  :spin "3/2+")

;;; ===========================================================================
;;; Chlorine isotopes (Z=17)
;;; ===========================================================================

(defnode *chlorine-35* isotope
  :name "Chlorine-35"
  :description "The more abundant stable chlorine isotope (75.76% natural abundance). The
characteristic 3:1 isotope pattern of Cl-35/Cl-37 in mass spectrometry is a key
diagnostic tool for identifying chlorine-containing compounds."
  :element *chlorine*
  :mass-number 35
  :neutrons 18
  :exact-mass 34.96885268d0
  :half-life :stable
  :abundance 0.7576
  :spin "3/2+")

(defnode *chlorine-37* isotope
  :name "Chlorine-37"
  :description "The heavier stable chlorine isotope (24.24% natural abundance). Together
with Cl-35, produces the distinctive chlorine isotope pattern in mass spectrometry. The
Cl-37/Cl-35 ratio is used in hydrogeology to trace groundwater sources and in cosmochemistry."
  :element *chlorine*
  :mass-number 37
  :neutrons 20
  :exact-mass 36.96590259d0
  :half-life :stable
  :abundance 0.2424
  :spin "3/2+")

;;; ===========================================================================
;;; Potassium isotopes (Z=19)
;;; ===========================================================================

(defnode *potassium-39* isotope
  :name "Potassium-39"
  :description "The most abundant potassium isotope (93.26% natural abundance). Used in
Bose-Einstein condensate experiments due to its tunable scattering length."
  :element *potassium*
  :mass-number 39
  :neutrons 20
  :exact-mass 38.96370668d0
  :half-life :stable
  :abundance 0.9326
  :spin "3/2+")

(defnode *potassium-40* isotope
  :name "Potassium-40"
  :description "A naturally occurring radioactive potassium isotope with a half-life of
1.248 billion years. Decays by both beta-minus emission (89.3%) to calcium-40 and
electron capture (10.7%) to argon-40. The potassium-argon (K-Ar) and argon-argon
(Ar-Ar) dating methods based on this decay are fundamental tools in geochronology
for dating rocks and minerals from thousands to billions of years old. Also a
significant source of natural background radiation in the human body."
  :element *potassium*
  :mass-number 40
  :neutrons 21
  :exact-mass 39.96399848d0
  :half-life "1.248e9 years"
  :decay-mode :beta-minus/ec
  :abundance 0.000117
  :spin "4-")

;;; ===========================================================================
;;; Iron isotopes (Z=26)
;;; ===========================================================================

(defnode *iron-56* isotope
  :name "Iron-56"
  :description "The most abundant iron isotope (91.75% natural abundance) and the nuclide
with the highest nuclear binding energy per nucleon, making it the most tightly bound
nucleus. This property makes iron-56 the endpoint of stellar nucleosynthesis by fusion:
elements lighter than iron release energy through fusion, while heavier elements require
energy input, as occurs in supernovae."
  :element *iron*
  :mass-number 56
  :neutrons 30
  :exact-mass 55.93493633d0
  :half-life :stable
  :abundance 0.9175
  :spin "0+")

;;; ===========================================================================
;;; Cobalt isotopes (Z=27)
;;; ===========================================================================

(defnode *cobalt-60* isotope
  :name "Cobalt-60"
  :description "A synthetic radioactive cobalt isotope with a half-life of 5.27 years.
Decays by beta-minus emission followed by emission of two gamma rays (1.17 and 1.33 MeV).
Widely used as a gamma-ray source in radiation therapy for cancer treatment, industrial
radiography for weld inspection, food irradiation for sterilization, and Gamma Knife
stereotactic radiosurgery."
  :element *cobalt*
  :mass-number 60
  :neutrons 33
  :exact-mass 59.93381630d0
  :half-life "5.27 years"
  :decay-mode :beta-minus
  :spin "5+")

;;; ===========================================================================
;;; Strontium isotopes (Z=38)
;;; ===========================================================================

(defnode *strontium-90* isotope
  :name "Strontium-90"
  :description "A radioactive fission product with a half-life of 28.8 years, decaying
by beta-minus emission to yttrium-90. One of the most hazardous components of nuclear
fallout because its chemical similarity to calcium causes it to accumulate in bones
and teeth. A significant concern from atmospheric nuclear testing and reactor accidents
such as Chernobyl and Fukushima."
  :element *strontium*
  :mass-number 90
  :neutrons 52
  :exact-mass 89.907738d0
  :half-life "28.8 years"
  :decay-mode :beta-minus
  :spin "0+")

;;; ===========================================================================
;;; Technetium isotopes (Z=43)
;;; ===========================================================================

(defnode *technetium-99m* isotope
  :name "Technetium-99m"
  :description "A metastable nuclear isomer of technetium-99 with a half-life of 6.01 hours.
The most widely used radioisotope in diagnostic nuclear medicine, employed in over 30
million medical imaging procedures annually worldwide. Emits a 140 keV gamma ray ideal
for single-photon emission computed tomography (SPECT). Produced from molybdenum-99
generators in hospitals."
  :element *technetium*
  :mass-number 99
  :neutrons 56
  :exact-mass 98.9062547d0
  :half-life "6.01 hours"
  :decay-mode :isomeric-transition
  :spin "1/2-")

;;; ===========================================================================
;;; Iodine isotopes (Z=53)
;;; ===========================================================================

(defnode *iodine-127* isotope
  :name "Iodine-127"
  :description "The only stable isotope of iodine, with 100% natural abundance. An essential
trace element in human nutrition, required for thyroid hormone synthesis. Potassium iodide
tablets containing stable iodine-127 are used as a thyroid-blocking agent during nuclear
emergencies to prevent uptake of radioactive iodine-131."
  :element *iodine*
  :mass-number 127
  :neutrons 74
  :exact-mass 126.904473d0
  :half-life :stable
  :abundance 1.0
  :spin "5/2+")

(defnode *iodine-131* isotope
  :name "Iodine-131"
  :description "A radioactive iodine isotope with a half-life of 8.02 days, decaying by
beta-minus emission. Used therapeutically to treat hyperthyroidism (Graves' disease) and
thyroid cancer, exploiting the thyroid gland's natural iodine uptake. Also a significant
short-lived fission product and a major concern in nuclear accidents, as it concentrates
in the thyroid and can cause thyroid cancer."
  :element *iodine*
  :mass-number 131
  :neutrons 78
  :exact-mass 130.9061246d0
  :half-life "8.02 days"
  :decay-mode :beta-minus
  :spin "7/2+")

;;; ===========================================================================
;;; Caesium isotopes (Z=55)
;;; ===========================================================================

(defnode *caesium-137* isotope
  :name "Caesium-137"
  :description "A radioactive fission product with a half-life of 30.17 years, decaying by
beta-minus emission to barium-137m, which then emits a 662 keV gamma ray. One of the
most problematic long-lived nuclear fallout contaminants due to its solubility and
chemical similarity to potassium, allowing it to enter the food chain. A major concern
from Chernobyl, Fukushima, and atmospheric weapons testing. Also used in industrial
gauges and the now-discontinued caesium-137 irradiation units."
  :element *caesium*
  :mass-number 137
  :neutrons 82
  :exact-mass 136.9070895d0
  :half-life "30.17 years"
  :decay-mode :beta-minus
  :spin "7/2+")

;;; ===========================================================================
;;; Radon isotopes (Z=86)
;;; ===========================================================================

(defnode *radon-222* isotope
  :name "Radon-222"
  :description "The most stable radon isotope with a half-life of 3.82 days, decaying by
alpha emission. A naturally occurring radioactive noble gas produced in the uranium-238
decay chain from radium-226. The leading cause of lung cancer among non-smokers and the
second leading cause overall, as it seeps from soil and rock into buildings. Radon testing
and mitigation in homes is a major public health concern worldwide."
  :element *radon*
  :mass-number 222
  :neutrons 136
  :exact-mass 222.0175777d0
  :half-life "3.82 days"
  :decay-mode :alpha
  :spin "0+")

;;; ===========================================================================
;;; Radium isotopes (Z=88)
;;; ===========================================================================

(defnode *radium-226* isotope
  :name "Radium-226"
  :description "The most stable radium isotope with a half-life of 1600 years, decaying by
alpha emission to radon-222. Historically important as the first intensely radioactive
element isolated (by Marie and Pierre Curie in 1898). Formerly used in luminous watch
dials and medical treatments, now largely replaced by safer alternatives. Part of the
uranium-238 decay chain."
  :element *radium*
  :mass-number 226
  :neutrons 138
  :exact-mass 226.0254098d0
  :half-life "1600 years"
  :decay-mode :alpha
  :spin "0+")

;;; ===========================================================================
;;; Thorium isotopes (Z=90)
;;; ===========================================================================

(defnode *thorium-232* isotope
  :name "Thorium-232"
  :description "The most stable and nearly sole naturally occurring thorium isotope
(~100% natural abundance) with a half-life of 14.05 billion years, decaying by alpha
emission. The head of its own decay chain, terminating at lead-208. Studied as an
alternative nuclear fuel in thorium-based reactor designs, as it is approximately three
times more abundant in the Earth's crust than uranium."
  :element *thorium*
  :mass-number 232
  :neutrons 142
  :exact-mass 232.0380553d0
  :half-life "1.405e10 years"
  :decay-mode :alpha
  :abundance 1.0
  :spin "0+")

;;; ===========================================================================
;;; Uranium isotopes (Z=92)
;;; ===========================================================================

(defnode *uranium-235* isotope
  :name "Uranium-235"
  :description "The only naturally occurring fissile isotope, with a natural abundance of
0.72% and a half-life of 704 million years. Decays by alpha emission. Capable of sustaining
a nuclear chain reaction when bombarded with thermal neutrons, making it the primary fuel
for nuclear weapons and enriched-uranium reactor fuel. The U-235/U-238 ratio is used in
uranium-lead radiometric dating of geological samples spanning billions of years."
  :element *uranium*
  :mass-number 235
  :neutrons 143
  :exact-mass 235.0439299d0
  :half-life "7.04e8 years"
  :decay-mode :alpha
  :abundance 0.0072
  :spin "7/2-")

(defnode *uranium-238* isotope
  :name "Uranium-238"
  :description "The most abundant uranium isotope (99.274% natural abundance) with a
half-life of 4.468 billion years, close to the age of the Earth. Decays by alpha emission,
heading a long decay chain that terminates at stable lead-206. Not fissile but is fertile:
neutron capture converts it to plutonium-239 in breeder reactors. The basis of uranium-lead
dating, one of the most precise and reliable geochronological methods."
  :element *uranium*
  :mass-number 238
  :neutrons 146
  :exact-mass 238.0507882d0
  :half-life "4.468e9 years"
  :decay-mode :alpha
  :abundance 0.99274
  :spin "0+")

;;; ===========================================================================
;;; Plutonium isotopes (Z=94)
;;; ===========================================================================

(defnode *plutonium-239* isotope
  :name "Plutonium-239"
  :description "The most important fissile isotope for nuclear weapons and a key fuel in
nuclear reactors, with a half-life of 24,100 years. Decays by alpha emission. Produced
by neutron capture in uranium-238 followed by two beta decays. The core material of the
Fat Man weapon used at Nagasaki. Used as fuel in MOX (mixed oxide) reactor fuel and in
fast breeder reactors."
  :element *plutonium*
  :mass-number 239
  :neutrons 145
  :exact-mass 239.0521634d0
  :half-life "24100 years"
  :decay-mode :alpha
  :spin "1/2+")

(defnode *plutonium-238* isotope
  :name "Plutonium-238"
  :description "A plutonium isotope with a half-life of 87.7 years, decaying by alpha
emission. Produces substantial thermal energy (~0.57 W/g) from its radioactive decay,
making it the ideal fuel for radioisotope thermoelectric generators (RTGs). Powers
deep-space missions including Voyager 1 and 2, Cassini, Curiosity and Perseverance
Mars rovers, and New Horizons."
  :element *plutonium*
  :mass-number 238
  :neutrons 144
  :exact-mass 238.0495599d0
  :half-life "87.7 years"
  :decay-mode :alpha
  :spin "0+")

;;; ===========================================================================
;;; Americium isotopes (Z=95)
;;; ===========================================================================

(defnode *americium-241* isotope
  :name "Americium-241"
  :description "An americium isotope with a half-life of 432.2 years, decaying by alpha
emission. Best known as the active component in ionization-type smoke detectors, where a
tiny amount (typically ~1 microcurie / 37 kBq) ionizes air in the sensing chamber. Also
used in industrial thickness gauges, moisture/density measurement instruments, and as a
neutron source when combined with beryllium."
  :element *americium*
  :mass-number 241
  :neutrons 146
  :exact-mass 241.0568291d0
  :half-life "432.2 years"
  :decay-mode :alpha
  :spin "5/2-")

;;; ===========================================================================
;;; Lead isotopes (Z=82)
;;; ===========================================================================

(defnode *lead-206* isotope
  :name "Lead-206"
  :description "A stable lead isotope and the final daughter product of the uranium-238
decay chain. The Pb-206/U-238 ratio is fundamental to uranium-lead radiometric dating,
one of the most accurate methods for determining the age of rocks and minerals on
geological timescales, including the 4.54 billion year age of the Earth."
  :element *lead*
  :mass-number 206
  :neutrons 124
  :exact-mass 205.9744653d0
  :half-life :stable
  :abundance 0.241
  :spin "0+")

(defnode *lead-207* isotope
  :name "Lead-207"
  :description "A stable lead isotope and the final daughter product of the uranium-235
decay chain. Used alongside lead-206 in concordia-discordia uranium-lead dating diagrams,
providing a cross-check that greatly increases the reliability of radiometric age
determinations."
  :element *lead*
  :mass-number 207
  :neutrons 125
  :exact-mass 206.9758969d0
  :half-life :stable
  :abundance 0.221
  :spin "1/2-")

(defnode *lead-208* isotope
  :name "Lead-208"
  :description "The heaviest stable nuclide, and the final daughter product of the
thorium-232 decay chain. A doubly magic nucleus (Z=82, N=126), which accounts for its
exceptional stability and relatively high natural abundance. Its stability marks the
effective end of the chart of stable nuclides."
  :element *lead*
  :mass-number 208
  :neutrons 126
  :exact-mass 207.9766521d0
  :half-life :stable
  :abundance 0.524
  :spin "0+")
