;;;; anatomy.lisp — Tissue types, body systems, and major organs

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; 1. Epithelial Tissues
;;; ===========================================================================

(defnode *simple-squamous-epithelium* epithelial-tissue
  :name "Simple Squamous Epithelium"
  :description "A single layer of flat, scale-like cells that lines blood vessels,
air sacs of the lungs, and serous membranes. Its thin profile facilitates rapid
diffusion and filtration of substances across the tissue barrier, making it
essential for gas exchange and fluid transport.")

(defnode *simple-cuboidal-epithelium* epithelial-tissue
  :name "Simple Cuboidal Epithelium"
  :description "A single layer of cube-shaped cells found in kidney tubules,
small glands, and the surface of the ovaries. These cells are specialized for
secretion and absorption, and their uniform shape provides structural regularity
to the lining of ducts and tubular organs.")

(defnode *simple-columnar-epithelium* epithelial-tissue
  :name "Simple Columnar Epithelium"
  :description "A single layer of tall, column-shaped cells that lines much of
the gastrointestinal tract from the stomach to the rectum. Often equipped with
microvilli for absorption or goblet cells for mucus secretion, this tissue plays
a central role in nutrient uptake and mucosal protection.")

(defnode *stratified-squamous-epithelium* epithelial-tissue
  :name "Stratified Squamous Epithelium"
  :description "Multiple layers of flattened cells forming a robust barrier
against abrasion, pathogens, and chemical damage. Found in the skin epidermis,
oral cavity, esophagus, and vagina, the outer layers are continuously shed and
replaced by division of basal stem cells.")

(defnode *pseudostratified-epithelium* epithelial-tissue
  :name "Pseudostratified Columnar Epithelium"
  :description "A single layer of cells of varying heights that creates the
false appearance of stratification. Predominantly found lining the trachea
and upper respiratory passages, its ciliated surface sweeps mucus and trapped
particles upward in the mucociliary escalator mechanism.")

;;; ===========================================================================
;;; 2. Connective Tissues
;;; ===========================================================================

(defnode *loose-connective-tissue* connective-tissue
  :name "Loose Connective Tissue"
  :description "Also called areolar tissue, this is the most widespread
connective tissue in the body. It consists of a loose weave of collagen and
elastic fibers embedded in a gel-like ground substance, providing cushioning
and support beneath epithelial layers and around organs and blood vessels.")

(defnode *dense-connective-tissue* connective-tissue
  :name "Dense Connective Tissue"
  :description "Characterized by tightly packed bundles of collagen fibers
that confer exceptional tensile strength. Found in tendons, ligaments, and
the dermis of the skin, this tissue resists strong pulling forces along one
or more axes depending on whether the fibers are arranged regularly or
irregularly.")

(defnode *adipose-tissue* connective-tissue
  :name "Adipose Tissue"
  :description "A specialized connective tissue composed primarily of
adipocytes that store energy in the form of triglycerides. Beyond energy
storage, adipose tissue provides thermal insulation, mechanical cushioning
for organs, and functions as an endocrine organ secreting hormones such as
leptin and adiponectin.")

(defnode *cartilage-tissue* connective-tissue
  :name "Cartilage Tissue"
  :description "A firm yet flexible connective tissue composed of
chondrocytes embedded in a matrix of collagen and proteoglycans. Found in
the joints, ear, nose, tracheal rings, and intervertebral discs, cartilage
provides structural support, reduces friction at articulating surfaces, and
serves as a template for endochondral bone formation.")

(defnode *bone-tissue* connective-tissue
  :name "Bone Tissue"
  :description "The hardest connective tissue in the body, composed of
osteocytes within a mineralized matrix of hydroxyapatite crystals and
collagen fibers. Bone tissue provides structural support, protects vital
organs, serves as a reservoir for calcium and phosphate, and houses the
marrow responsible for hematopoiesis.")

(defnode *blood-tissue* connective-tissue
  :name "Blood Tissue"
  :description "A fluid connective tissue consisting of erythrocytes,
leukocytes, and platelets suspended in a liquid plasma matrix. Blood
transports oxygen, nutrients, hormones, and waste products throughout the
body, mediates immune defense, and maintains homeostatic regulation of
temperature, pH, and osmotic pressure.")

;;; ===========================================================================
;;; 3. Muscle Tissues
;;; ===========================================================================

(defnode *skeletal-muscle-tissue* muscle-tissue
  :name "Skeletal Muscle Tissue"
  :description "Voluntary, striated muscle tissue attached to bones via
tendons. Its long, multinucleated fibers contain organized sarcomeres that
produce powerful, rapid contractions under conscious neural control. Skeletal
muscle accounts for roughly forty percent of body mass and is responsible for
locomotion, posture, and heat generation.")

(defnode *cardiac-muscle-tissue* muscle-tissue
  :name "Cardiac Muscle Tissue"
  :description "Involuntary, striated muscle found exclusively in the walls
of the heart. Cardiac myocytes are branched and connected by intercalated
discs containing gap junctions, which enable synchronized electrical
conduction and rhythmic contraction. This tissue is capable of sustained,
fatigue-resistant activity throughout life.")

(defnode *smooth-muscle-tissue* muscle-tissue
  :name "Smooth Muscle Tissue"
  :description "Involuntary, non-striated muscle found in the walls of
hollow organs including blood vessels, the gastrointestinal tract, the
bladder, and the uterus. Its spindle-shaped cells contract slowly and
sustainably, regulating processes such as peristalsis, vasoconstriction,
and pupil diameter without conscious control.")

;;; ===========================================================================
;;; 4. Nervous Tissue
;;; ===========================================================================

(defnode *nervous-tissue-node* nervous-tissue
  :name "Nervous Tissue"
  :description "The primary tissue of the central and peripheral nervous
systems, composed of neurons that generate and transmit electrochemical
impulses. Neurons possess specialized structures including dendrites for
signal reception, axons for conduction, and synaptic terminals for
neurotransmitter release, enabling rapid communication across the body.")

(defnode *neuroglial-tissue* nervous-tissue
  :name "Neuroglial Tissue"
  :description "Supporting tissue of the nervous system consisting of
non-neuronal glial cells including astrocytes, oligodendrocytes, microglia,
and Schwann cells. Neuroglia provide structural support, myelinate axons,
regulate the extracellular environment, supply nutrients to neurons, and
participate in immune defense within the nervous system.")

;;; ===========================================================================
;;; 5. Body Systems
;;; ===========================================================================

(defnode *skeletal-system* body-system
  :name "Skeletal System"
  :description "The structural framework of the body comprising approximately
206 bones in the adult human, along with cartilage, ligaments, and joints.
The skeletal system provides mechanical support, protects internal organs,
facilitates movement through lever action, stores minerals, and houses bone
marrow for blood cell production.")

(defnode *muscular-system* body-system
  :name "Muscular System"
  :description "The organ system responsible for movement, posture maintenance,
and heat production, consisting of over 600 skeletal muscles along with
cardiac and smooth muscle. Through coordinated contraction and relaxation
under neural and hormonal control, the muscular system enables locomotion,
facial expression, breathing, and circulation.")

(defnode *nervous-system* body-system
  :name "Nervous System"
  :description "The master coordinating system of the body, divided into the
central nervous system (brain and spinal cord) and the peripheral nervous
system (cranial and spinal nerves). It detects stimuli, integrates sensory
information, and orchestrates rapid responses through electrochemical
signaling across vast neural networks.")

(defnode *endocrine-system* body-system
  :name "Endocrine System"
  :description "A network of ductless glands that synthesize and secrete
hormones directly into the bloodstream. Working in concert with the nervous
system, the endocrine system regulates metabolism, growth, development,
reproduction, and homeostasis through slow but sustained chemical signaling
that affects virtually every cell in the body.")

(defnode *cardiovascular-system* body-system
  :name "Cardiovascular System"
  :description "The closed circulatory system comprising the heart and a vast
network of blood vessels including arteries, veins, and capillaries. It
transports oxygenated blood, nutrients, hormones, and immune cells to tissues
throughout the body while simultaneously removing carbon dioxide and metabolic
waste products for elimination.")

(defnode *lymphatic-system* body-system
  :name "Lymphatic System"
  :description "A network of lymphatic vessels, nodes, and organs that drains
excess interstitial fluid, transports dietary lipids from the intestine, and
provides immune surveillance. Key lymphoid organs include the spleen, thymus,
tonsils, and bone marrow, which collectively house and mature lymphocytes for
adaptive immune defense.")

(defnode *respiratory-system* body-system
  :name "Respiratory System"
  :description "The organ system responsible for gas exchange between the body
and the external environment. Air passes through the nasal cavity, pharynx,
larynx, trachea, and bronchial tree to reach the alveoli of the lungs, where
oxygen diffuses into the blood and carbon dioxide is expelled during
ventilation driven by the diaphragm and intercostal muscles.")

(defnode *digestive-system* body-system
  :name "Digestive System"
  :description "The alimentary canal and associated accessory organs that
mechanically and chemically break down food into absorbable nutrients. The
gastrointestinal tract extends from the mouth through the esophagus, stomach,
small intestine, and large intestine, aided by secretions from the liver,
pancreas, and gallbladder for complete digestion and nutrient assimilation.")

(defnode *urinary-system* body-system
  :name "Urinary System"
  :description "The excretory system comprising the kidneys, ureters, urinary
bladder, and urethra. The kidneys filter blood plasma to produce urine,
regulating water balance, electrolyte concentrations, acid-base equilibrium,
and blood pressure while eliminating nitrogenous wastes such as urea and
creatinine from the body.")

(defnode *reproductive-system* body-system
  :name "Reproductive System"
  :description "The organ system responsible for the production of gametes and
the perpetuation of the species. It encompasses the gonads, reproductive
tracts, and accessory glands in both sexes, and is regulated by a complex
interplay of hypothalamic, pituitary, and gonadal hormones that control
gametogenesis, fertilization, and fetal development.")

(defnode *integumentary-system* body-system
  :name "Integumentary System"
  :description "The organ system comprising the skin and its appendages
including hair, nails, and cutaneous glands. As the largest organ system by
surface area, it provides a protective barrier against pathogens, ultraviolet
radiation, and mechanical injury while also regulating body temperature,
synthesizing vitamin D, and relaying sensory information.")

;;; ===========================================================================
;;; 6. Skeletal System Organs
;;; ===========================================================================

(defnode *bone-organ* organ
  :name "Bone"
  :system :skeletal
  :description "An individual skeletal element composed of compact and spongy
bone tissue, periosteum, endosteum, and bone marrow. Each bone functions as
a rigid lever for muscular attachment, protects underlying soft tissues, serves
as a mineral reservoir, and participates in hematopoiesis within its medullary
cavity.")

(defnode *joint-organ* organ
  :name "Joint"
  :system :skeletal
  :description "An articulation where two or more bones meet, classified as
fibrous, cartilaginous, or synovial depending on the degree of movement
permitted. Synovial joints, the most mobile type, feature articular cartilage,
a joint capsule, and synovial fluid that together reduce friction and absorb
shock during movement.")

(defnode *ligament* organ
  :name "Ligament"
  :system :skeletal
  :description "A band of dense regular connective tissue that connects bone
to bone across a joint, providing passive mechanical stability. Composed
primarily of parallel collagen fibers with interspersed elastic fibers,
ligaments resist excessive joint motion while permitting normal range of
movement and proprioceptive feedback.")

(defnode *tendon* organ
  :name "Tendon"
  :system :skeletal
  :description "A tough cord of dense regular connective tissue that anchors
skeletal muscle to bone, transmitting the force of muscular contraction to
produce skeletal movement. Tendons are composed of tightly bundled collagen
fibrils arranged in parallel, conferring high tensile strength along their
longitudinal axis.")

;;; ===========================================================================
;;; 7. Cardiovascular Organs
;;; ===========================================================================

(defnode *heart-organ* organ
  :name "Heart"
  :system :cardiovascular
  :description "A four-chambered muscular pump located in the mediastinum that
drives blood through the pulmonary and systemic circuits. The right side
propels deoxygenated blood to the lungs, while the left side pumps oxygenated
blood to the body, beating approximately one hundred thousand times per day
under the regulation of its intrinsic conduction system.")

(defnode *artery* organ
  :name "Artery"
  :system :cardiovascular
  :description "A thick-walled blood vessel that carries blood away from the
heart under high pressure. Arterial walls consist of three tunics: an
endothelial intima, a muscular and elastic media that dampens pulsatile flow,
and a fibrous adventitia. Arteries progressively branch into smaller arterioles
that regulate peripheral resistance and blood distribution.")

(defnode *vein* organ
  :name "Vein"
  :system :cardiovascular
  :description "A thin-walled blood vessel that returns blood to the heart
under low pressure. Veins possess the same three-layered wall structure as
arteries but with thinner muscular and elastic components, and many contain
semilunar valves that prevent backflow. The venous system holds the majority
of the body's blood volume at any given time.")

(defnode *capillary-vessel* organ
  :name "Capillary"
  :system :cardiovascular
  :description "The smallest and most numerous blood vessels, consisting of a
single layer of endothelial cells surrounded by a basement membrane. Capillary
beds form extensive networks between arterioles and venules where the actual
exchange of oxygen, carbon dioxide, nutrients, and metabolic wastes occurs
between blood and the surrounding interstitial fluid.")

(defnode *aorta* organ
  :name "Aorta"
  :system :cardiovascular
  :description "The largest artery in the human body, originating from the left
ventricle of the heart and arching superiorly before descending through the
thorax and abdomen. The aorta distributes oxygenated blood to all systemic
arteries and its elastic walls expand and recoil with each heartbeat to
maintain continuous blood flow during diastole.")

;;; ===========================================================================
;;; 8. Respiratory Organs
;;; ===========================================================================

(defnode *lung* organ
  :name "Lung"
  :system :respiratory
  :description "A pair of spongy, cone-shaped organs occupying the thoracic
cavity, responsible for gas exchange between inspired air and the blood. The
right lung has three lobes and the left has two, together containing roughly
three hundred million alveoli that provide an enormous surface area for
efficient diffusion of oxygen and carbon dioxide.")

(defnode *trachea* organ
  :name "Trachea"
  :system :respiratory
  :description "The windpipe, a rigid tube approximately eleven centimeters
long extending from the larynx to the primary bronchi. It is reinforced by
C-shaped cartilaginous rings that maintain airway patency while allowing
the posterior wall to flex during swallowing. Its ciliated mucosa traps and
propels inhaled particles toward the pharynx for elimination.")

(defnode *bronchus* organ
  :name "Bronchus"
  :system :respiratory
  :description "A major airway branching from the trachea that conducts air
into each lung. The right and left primary bronchi further divide into lobar
and segmental bronchi, progressively decreasing in diameter and cartilaginous
support while increasing in smooth muscle content, forming the bronchial tree
that distributes air throughout the pulmonary lobes.")

(defnode *alveolus* organ
  :name "Alveolus"
  :system :respiratory
  :description "A microscopic, thin-walled air sac at the terminal end of the
respiratory tree where gas exchange occurs. Each alveolus is surrounded by a
dense capillary network and lined by type I pneumocytes for diffusion and
type II pneumocytes that secrete surfactant, reducing surface tension and
preventing alveolar collapse during expiration.")

(defnode *diaphragm-organ* organ
  :name "Diaphragm"
  :system :respiratory
  :description "A dome-shaped musculotendinous partition separating the
thoracic and abdominal cavities, and the principal muscle of respiration.
Contraction of the diaphragm flattens its dome, increasing thoracic volume
and creating negative intrapulmonary pressure that draws air into the lungs
during inspiration, accounting for roughly seventy-five percent of tidal
ventilation.")

;;; ===========================================================================
;;; 9. Digestive Organs
;;; ===========================================================================

(defnode *mouth-organ* organ
  :name "Mouth"
  :system :digestive
  :description "The oral cavity, serving as the entry point of the digestive
tract where mechanical digestion begins through mastication by the teeth and
chemical digestion is initiated by salivary amylase. The tongue manipulates
the food bolus for efficient chewing and swallowing, while taste buds provide
gustatory sensory input.")

(defnode *esophagus* organ
  :name "Esophagus"
  :system :digestive
  :description "A muscular tube approximately twenty-five centimeters long
connecting the pharynx to the stomach. Through coordinated peristaltic
contractions of its smooth and skeletal muscle layers, the esophagus propels
the food bolus downward. Upper and lower esophageal sphincters regulate entry
from the pharynx and prevent gastric reflux respectively.")

(defnode *stomach-organ* organ
  :name "Stomach"
  :system :digestive
  :description "A J-shaped muscular organ in the upper left abdomen that
receives ingested food from the esophagus and subjects it to mechanical
churning and chemical digestion. Gastric glands secrete hydrochloric acid,
pepsinogen, and mucus, creating an acidic environment that denatures proteins
and activates pepsin while a thick mucus layer protects the epithelial lining.")

(defnode *small-intestine* organ
  :name "Small Intestine"
  :system :digestive
  :description "A coiled tube approximately six meters long, divided into the
duodenum, jejunum, and ileum, where the majority of chemical digestion and
nutrient absorption occurs. Its enormous absorptive surface area is amplified
by circular folds, villi, and microvilli, and it receives bile from the liver
and enzymes from the pancreas to complete macronutrient breakdown.")

(defnode *large-intestine* organ
  :name "Large Intestine"
  :system :digestive
  :description "The terminal portion of the alimentary canal comprising the
cecum, ascending, transverse, descending, and sigmoid colon, rectum, and anal
canal. The large intestine absorbs water and electrolytes from indigestible
residue, houses a vast commensal microbiome that ferments dietary fiber and
synthesizes vitamins, and compacts waste into feces for elimination.")

(defnode *liver-organ* organ
  :name "Liver"
  :system :digestive
  :description "The largest internal organ, situated in the upper right abdomen,
performing over five hundred metabolic functions. The liver produces bile for
lipid emulsification, metabolizes carbohydrates, proteins, and fats, detoxifies
xenobiotics, synthesizes plasma proteins including clotting factors, and stores
glycogen, vitamins, and iron.")

(defnode *pancreas-organ* organ
  :name "Pancreas"
  :system :digestive
  :description "A retroperitoneal gland with both exocrine and endocrine
functions. The exocrine acinar cells secrete digestive enzymes including
trypsinogen, lipase, and amylase into the duodenum via the pancreatic duct.
The endocrine islets of Langerhans produce insulin and glucagon, which regulate
blood glucose homeostasis throughout the body.")

(defnode *gallbladder* organ
  :name "Gallbladder"
  :system :digestive
  :description "A small, pear-shaped sac located beneath the liver that stores
and concentrates bile produced by hepatocytes. Upon hormonal stimulation by
cholecystokinin following a fatty meal, the gallbladder contracts and releases
bile through the cystic and common bile ducts into the duodenum, where bile
salts emulsify dietary lipids for enzymatic digestion.")

;;; ===========================================================================
;;; 10. Nervous System Organs
;;; ===========================================================================

(defnode *brain-organ* organ
  :name "Brain"
  :system :nervous
  :description "The central organ of the nervous system, enclosed within the
cranium and composed of approximately eighty-six billion neurons organized
into the cerebrum, cerebellum, and brainstem. The brain integrates sensory
information, coordinates voluntary and involuntary actions, governs cognition,
memory, emotion, and consciousness, and regulates homeostatic processes.")

(defnode *spinal-cord* organ
  :name "Spinal Cord"
  :system :nervous
  :description "A cylindrical column of nervous tissue extending from the
brainstem through the vertebral canal, serving as the primary conduit for
neural signals between the brain and the peripheral nervous system. It
contains ascending sensory tracts, descending motor tracts, and segmental
reflex arcs that enable rapid involuntary responses to stimuli.")

(defnode *peripheral-nerve* organ
  :name "Peripheral Nerve"
  :system :nervous
  :description "A bundle of myelinated and unmyelinated axons enclosed in
connective tissue sheaths that transmit sensory and motor signals between the
central nervous system and peripheral structures. Each nerve contains multiple
fascicles wrapped in perineurium, collectively enclosed by epineurium, with a
rich vascular supply to meet the metabolic demands of active neurons.")

(defnode *ganglion* organ
  :name "Ganglion"
  :system :nervous
  :description "A cluster of neuronal cell bodies located outside the central
nervous system, serving as relay stations in the peripheral nervous system.
Sensory ganglia such as dorsal root ganglia house pseudounipolar neurons that
transmit afferent signals, while autonomic ganglia contain multipolar neurons
that relay sympathetic or parasympathetic motor commands to visceral effectors.")

;;; ===========================================================================
;;; 11. Endocrine Organs
;;; ===========================================================================

(defnode *pituitary-gland* organ
  :name "Pituitary Gland"
  :system :endocrine
  :description "A pea-sized endocrine gland situated in the sella turcica of
the sphenoid bone, often called the master gland. Its anterior lobe secretes
growth hormone, prolactin, and tropic hormones that regulate other endocrine
glands, while the posterior lobe releases oxytocin and antidiuretic hormone
synthesized in the hypothalamus.")

(defnode *thyroid-gland* organ
  :name "Thyroid Gland"
  :system :endocrine
  :description "A butterfly-shaped gland located anterior to the trachea that
produces thyroxine and triiodothyronine, iodine-containing hormones that
regulate basal metabolic rate, thermogenesis, and development. The thyroid
also secretes calcitonin from parafollicular C cells, which lowers blood
calcium by inhibiting osteoclast activity and promoting renal excretion.")

(defnode *adrenal-gland* organ
  :name "Adrenal Gland"
  :system :endocrine
  :description "A pair of triangular glands perched atop each kidney, composed
of an outer cortex and an inner medulla with distinct embryological origins.
The cortex produces mineralocorticoids, glucocorticoids, and androgens, while
the medulla secretes catecholamines (epinephrine and norepinephrine) that
mediate the acute fight-or-flight stress response.")

(defnode *parathyroid-gland* organ
  :name "Parathyroid Gland"
  :system :endocrine
  :description "Four small glands embedded in the posterior surface of the
thyroid gland that secrete parathyroid hormone in response to low blood
calcium levels. Parathyroid hormone stimulates osteoclast-mediated bone
resorption, enhances renal calcium reabsorption, and promotes the synthesis
of active vitamin D to increase intestinal calcium absorption.")

(defnode *pineal-gland* organ
  :name "Pineal Gland"
  :system :endocrine
  :description "A small, pine cone-shaped endocrine gland located in the
epithalamus near the center of the brain. The pineal gland synthesizes and
secretes melatonin in a circadian rhythm governed by light input from the
retina via the suprachiasmatic nucleus, thereby regulating sleep-wake cycles,
seasonal biological rhythms, and reproductive physiology.")

(defnode *thymus-gland* organ
  :name "Thymus"
  :system :endocrine
  :description "A bilobed lymphoid organ situated in the anterior mediastinum
that is most active during childhood and gradually involutes after puberty.
The thymus provides the microenvironment for T-lymphocyte maturation and
selection, ensuring that mature T cells are immunocompetent and self-tolerant
before they enter the peripheral circulation.")

(defnode *hypothalamus-organ* organ
  :name "Hypothalamus"
  :system :endocrine
  :description "A small region at the base of the diencephalon that serves as
the principal link between the nervous and endocrine systems. The hypothalamus
regulates body temperature, hunger, thirst, circadian rhythms, and autonomic
functions, and controls pituitary hormone release through releasing and
inhibiting factors secreted into the hypophyseal portal system.")

;;; ===========================================================================
;;; 12. Urinary System Organs
;;; ===========================================================================

(defnode *kidney* organ
  :name "Kidney"
  :system :urinary
  :description "A pair of bean-shaped organs located retroperitoneally on
either side of the vertebral column, each containing approximately one million
nephrons. The kidneys filter blood to produce urine, regulate fluid and
electrolyte balance, maintain acid-base homeostasis, secrete erythropoietin
and renin, and activate vitamin D for calcium metabolism.")

(defnode *ureter* organ
  :name "Ureter"
  :system :urinary
  :description "A pair of muscular tubes approximately twenty-five to thirty
centimeters in length that transport urine from the renal pelvis of each kidney
to the urinary bladder. Peristaltic contractions of the ureteral smooth muscle
propel urine distally, while the oblique passage through the bladder wall
creates a valve mechanism that prevents vesicoureteral reflux.")

(defnode *urinary-bladder* organ
  :name "Urinary Bladder"
  :system :urinary
  :description "A hollow, distensible muscular organ situated in the pelvic
cavity that serves as a reservoir for urine. The bladder wall contains the
detrusor muscle, composed of three layers of smooth muscle, and is lined by
transitional epithelium that accommodates stretching. Micturition is controlled
by both autonomic reflexes and voluntary sphincter regulation.")

(defnode *nephron* organ
  :name "Nephron"
  :system :urinary
  :description "The functional unit of the kidney, consisting of the renal
corpuscle (glomerulus and Bowman's capsule) and a tubular system comprising
the proximal convoluted tubule, loop of Henle, distal convoluted tubule, and
collecting duct. Each nephron filters plasma, selectively reabsorbs useful
solutes, and secretes waste products to produce the final urine.")

;;; ===========================================================================
;;; 13. Reproductive Organs
;;; ===========================================================================

(defnode *ovary-organ* organ
  :name "Ovary"
  :system :reproductive
  :description "A pair of almond-shaped female gonads located in the pelvic
cavity that produce oocytes and secrete the steroid hormones estrogen and
progesterone. Each ovary contains thousands of follicles at various stages of
development, and the cyclical maturation and release of ova during ovulation
is governed by the hypothalamic-pituitary-gonadal axis.")

(defnode *testis-organ* organ
  :name "Testis"
  :system :reproductive
  :description "A pair of oval male gonads housed within the scrotum that
produce spermatozoa and secrete testosterone. The seminiferous tubules, lined
with Sertoli cells and spermatogenic cells, are the site of spermatogenesis,
while interstitial Leydig cells synthesize androgens that drive male secondary
sexual characteristics and reproductive function.")

(defnode *uterus* organ
  :name "Uterus"
  :system :reproductive
  :description "A thick-walled, pear-shaped muscular organ located in the
female pelvic cavity between the bladder and rectum. The uterus receives the
fertilized ovum, supports embryonic and fetal development throughout gestation,
and expels the fetus during parturition through powerful myometrial contractions.
Its endometrial lining undergoes cyclical changes during the menstrual cycle.")

(defnode *placenta* organ
  :name "Placenta"
  :system :reproductive
  :description "A temporary organ that develops during pregnancy, forming the
interface between maternal and fetal circulations. The placenta facilitates the
exchange of oxygen, nutrients, and waste products across the chorionic villi,
secretes hormones including human chorionic gonadotropin and progesterone, and
provides immunological protection to the developing fetus.")

(defnode *mammary-gland* organ
  :name "Mammary Gland"
  :system :reproductive
  :description "An exocrine gland present in both sexes but functionally
developed in females under hormonal influence during puberty and pregnancy.
Composed of lobes of secretory alveoli drained by a ductal system converging
at the nipple, mammary glands produce milk containing proteins, lipids,
lactose, vitamins, and immunoglobulins essential for neonatal nutrition.")

(defnode *prostate-gland* organ
  :name "Prostate Gland"
  :system :reproductive
  :description "A walnut-sized exocrine gland situated inferior to the urinary
bladder and surrounding the prostatic urethra in males. The prostate secretes
a slightly alkaline fluid rich in citrate, zinc, and proteolytic enzymes that
constitutes roughly thirty percent of seminal fluid volume, helping to
nourish spermatozoa and neutralize vaginal acidity.")

;;; ===========================================================================
;;; 14. Lymphatic/Immune Organs
;;; ===========================================================================

(defnode *spleen* organ
  :name "Spleen"
  :system :lymphatic
  :description "The largest lymphoid organ, situated in the upper left abdomen
behind the stomach. The spleen filters blood through its red pulp, removing
aged or defective erythrocytes and recycling iron, while its white pulp
serves as a site for lymphocyte proliferation, antigen presentation, and
the initiation of adaptive immune responses against blood-borne pathogens.")

(defnode *lymph-node* organ
  :name "Lymph Node"
  :system :lymphatic
  :description "Small, bean-shaped organs distributed along the lymphatic
vessels that serve as immunological surveillance stations. Lymph percolates
through the cortical and medullary sinuses where resident macrophages,
dendritic cells, B lymphocytes, and T lymphocytes screen for antigens and
mount adaptive immune responses, making lymph nodes critical sites of
immune activation and clonal expansion.")

(defnode *tonsil* organ
  :name "Tonsil"
  :system :lymphatic
  :description "Aggregations of lymphoid tissue located at the entrance of
the pharynx, including the palatine, pharyngeal, and lingual tonsils that
collectively form Waldeyer's tonsillar ring. Tonsils sample inhaled and
ingested antigens through their crypted epithelium, initiating mucosal
immune responses and producing secretory immunoglobulins that protect the
upper aerodigestive tract.")

(defnode *bone-marrow* organ
  :name "Bone Marrow"
  :system :lymphatic
  :description "The soft, spongy tissue found within the medullary cavities
of bones, existing as red (hematopoietic) and yellow (adipose) marrow. Red
bone marrow is the primary site of hematopoiesis, producing all formed
elements of the blood from pluripotent stem cells, and also serves as the
site of B lymphocyte maturation and early immune cell development.")

;;; ===========================================================================
;;; 15. Integumentary Organs
;;; ===========================================================================

(defnode *skin-organ* organ
  :name "Skin"
  :system :integumentary
  :description "The largest organ of the body by surface area, consisting of
the epidermis, dermis, and hypodermis. The skin forms a waterproof barrier
against pathogens, ultraviolet radiation, and mechanical trauma, while housing
sensory receptors for touch, temperature, and pain. It also participates in
thermoregulation through vasodilation, vasoconstriction, and perspiration.")

(defnode *hair-organ* organ
  :name "Hair"
  :system :integumentary
  :description "A filamentous appendage of the integumentary system composed
of keratinized epithelial cells produced by hair follicles embedded in the
dermis. Hair provides thermal insulation, protection from ultraviolet
radiation, and sensory detection of light touch via the hair follicle
plexus. Growth occurs in cyclical phases of anagen, catagen, and telogen
under hormonal regulation.")

(defnode *nail-organ* organ
  :name "Nail"
  :system :integumentary
  :description "A hard, translucent plate of densely packed keratinized
cells that covers the dorsal surface of each distal phalanx of the fingers
and toes. Nails protect the sensitive fingertips, enhance fine tactile
discrimination by providing a rigid counterforce, and assist in grasping
small objects. They grow continuously from the nail matrix at a rate of
approximately three to four millimeters per month.")

;;; ===========================================================================
;;; 16. Sensory Organs
;;; ===========================================================================

(defnode *eye-organ* organ
  :name "Eye"
  :system :nervous
  :description "The organ of vision, a nearly spherical structure housed in
the bony orbit that converts light into neural signals. Light passes through
the cornea, aqueous humor, lens, and vitreous humor to strike the retina,
where photoreceptor rods and cones transduce photons into electrical impulses
transmitted via the optic nerve to the visual cortex for image processing.")

(defnode *ear-organ* organ
  :name "Ear"
  :system :nervous
  :description "The organ of hearing and balance, divided into the external,
middle, and inner ear. Sound waves collected by the pinna travel through the
auditory canal to vibrate the tympanic membrane and ossicles, which transmit
mechanical energy to the fluid-filled cochlea. The vestibular apparatus of
the inner ear detects head position and acceleration for equilibrium.")

(defnode *nose-organ* organ
  :name "Nose"
  :system :respiratory
  :description "The primary organ of olfaction and the main portal for
inspired air, composed of external cartilaginous and bony structures
enclosing the nasal cavity. The olfactory epithelium in the superior nasal
conchae contains bipolar sensory neurons whose cilia detect volatile odorant
molecules, while the respiratory mucosa warms, humidifies, and filters
inhaled air before it reaches the lower airways.")

(defnode *tongue-organ* organ
  :name "Tongue"
  :system :digestive
  :description "A muscular organ in the oral cavity composed of intrinsic and
extrinsic skeletal muscles covered by a specialized mucosa bearing papillae
and taste buds. The tongue manipulates food during mastication and swallowing,
plays an essential role in articulate speech production, and mediates gustation
through chemoreceptors that detect sweet, sour, salty, bitter, and umami
stimuli.")

(defnode *retina* organ
  :name "Retina"
  :system :nervous
  :description "The light-sensitive neural layer lining the posterior interior
of the eye, containing photoreceptor cells (rods and cones), bipolar cells,
and ganglion cells organized in distinct laminae. The retina performs initial
visual processing including edge detection and contrast enhancement before
transmitting encoded signals through the optic nerve to the lateral geniculate
nucleus and visual cortex.")

(defnode *cochlea* organ
  :name "Cochlea"
  :system :nervous
  :description "A spiral-shaped, fluid-filled structure of the inner ear that
constitutes the organ of hearing. Sound vibrations transmitted through the
oval window generate traveling waves along the basilar membrane, which is
tonotopically organized so that different frequencies stimulate hair cells
at specific locations. These hair cells transduce mechanical energy into
electrical signals relayed to the auditory cortex via the cochlear nerve.")
