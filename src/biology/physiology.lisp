;;;; physiology.lisp — Homeostasis, hormones, physiological processes, blood

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; Homeostatic Mechanisms
;;; ===========================================================================

(defnode *thermoregulation* homeostatic-mechanism
  :name "Thermoregulation"
  :description "The physiological process by which organisms maintain a stable
internal body temperature despite external environmental fluctuations. In humans,
the hypothalamus serves as the central thermostat, coordinating vasodilation,
vasoconstriction, sweating, and shivering to keep core temperature near 37 degrees C.")

(defnode *osmoregulation* homeostatic-mechanism
  :name "Osmoregulation"
  :description "The active regulation of osmotic pressure in body fluids to maintain
homeostasis of water content and electrolyte concentrations. The kidneys, under the
influence of antidiuretic hormone and aldosterone, adjust urine concentration and
sodium reabsorption to preserve fluid balance across cellular compartments.")

(defnode *blood-glucose-regulation* homeostatic-mechanism
  :name "Blood Glucose Regulation"
  :description "The homeostatic mechanism that maintains blood glucose levels within
a narrow range of approximately 70 to 110 mg/dL in the fasting state. Insulin and
glucagon, secreted by pancreatic islet cells, act antagonistically on the liver,
muscle, and adipose tissue to promote glucose uptake or hepatic glucose release.")

(defnode *blood-pressure-regulation* homeostatic-mechanism
  :name "Blood Pressure Regulation"
  :description "The integrated physiological control of arterial blood pressure through
the baroreceptor reflex, the renin-angiotensin-aldosterone system, and renal fluid
balance mechanisms. Short-term regulation involves sympathetic nervous system adjustments
to heart rate and vascular resistance, while long-term control centers on kidney-mediated
changes in blood volume.")

(defnode *ph-homeostasis* homeostatic-mechanism
  :name "pH Homeostasis"
  :description "The maintenance of blood pH within the narrow physiological range of
7.35 to 7.45 through the coordinated action of chemical buffer systems, respiratory
compensation via carbon dioxide exhalation, and renal regulation of bicarbonate
reabsorption and hydrogen ion secretion in the proximal and distal tubules.")

(defnode *calcium-homeostasis* homeostatic-mechanism
  :name "Calcium Homeostasis"
  :description "The precise regulation of plasma calcium concentration near 2.4 mM
through the interplay of parathyroid hormone, calcitonin, and active vitamin D.
These hormones modulate calcium absorption in the intestine, reabsorption in the
kidney, and deposition or resorption in bone to maintain levels critical for muscle
contraction, neural signaling, and blood clotting.")

;;; ===========================================================================
;;; Peptide Hormones
;;; ===========================================================================

(defnode *insulin* peptide-hormone
  :name "Insulin"
  :description "A 51-amino-acid peptide hormone composed of two disulfide-linked chains,
secreted by pancreatic beta cells in response to elevated blood glucose. Insulin promotes
cellular glucose uptake via GLUT4 transporter translocation, stimulates glycogenesis and
lipogenesis, and inhibits gluconeogenesis and lipolysis."
  :hormone-type :peptide
  :source "Pancreatic beta cells"
  :target "Liver, muscle, adipose")

(defnode *glucagon* peptide-hormone
  :name "Glucagon"
  :description "A 29-amino-acid peptide hormone released by pancreatic alpha cells when
blood glucose levels fall. Glucagon acts primarily on hepatocytes to stimulate glycogenolysis
and gluconeogenesis, thereby raising blood glucose concentration. It also promotes fatty acid
oxidation and ketogenesis during prolonged fasting."
  :hormone-type :peptide
  :source "Pancreatic alpha cells"
  :target "Liver")

(defnode *growth-hormone* peptide-hormone
  :name "Growth Hormone"
  :description "A 191-amino-acid polypeptide secreted in pulsatile fashion by somatotroph
cells of the anterior pituitary. Growth hormone stimulates hepatic production of
insulin-like growth factor 1, which mediates longitudinal bone growth, protein synthesis
in skeletal muscle, and lipolysis in adipose tissue."
  :hormone-type :peptide
  :source "Anterior pituitary"
  :target "Liver, bone, muscle")

(defnode *adh-vasopressin* peptide-hormone
  :name "Antidiuretic Hormone (Vasopressin)"
  :description "A nine-amino-acid peptide synthesized in hypothalamic neurons and released
from the posterior pituitary in response to increased plasma osmolality or decreased blood
volume. ADH inserts aquaporin-2 channels into the apical membrane of collecting duct cells,
increasing water reabsorption and producing concentrated urine."
  :hormone-type :peptide
  :source "Posterior pituitary"
  :target "Kidney collecting ducts")

(defnode *oxytocin* peptide-hormone
  :name "Oxytocin"
  :description "A nine-amino-acid neuropeptide produced by the paraventricular and supraoptic
nuclei of the hypothalamus and secreted from the posterior pituitary. Oxytocin stimulates
uterine smooth muscle contraction during labor through a positive feedback loop and triggers
the milk ejection reflex in lactating mammary glands."
  :hormone-type :peptide
  :source "Posterior pituitary"
  :target "Uterus, mammary glands")

(defnode *parathyroid-hormone* peptide-hormone
  :name "Parathyroid Hormone"
  :description "An 84-amino-acid polypeptide secreted by the chief cells of the parathyroid
glands in response to low ionized calcium levels. PTH elevates serum calcium by stimulating
osteoclast-mediated bone resorption, enhancing renal calcium reabsorption in the distal
tubule, and promoting renal synthesis of active vitamin D."
  :hormone-type :peptide
  :source "Parathyroid glands"
  :target "Bone, kidney, intestine")

(defnode *calcitonin* peptide-hormone
  :name "Calcitonin"
  :description "A 32-amino-acid peptide hormone produced by the parafollicular C cells of
the thyroid gland in response to elevated serum calcium. Calcitonin lowers blood calcium
by inhibiting osteoclast activity, reducing bone resorption, and promoting renal excretion
of calcium and phosphate."
  :hormone-type :peptide
  :source "Thyroid C cells"
  :target "Bone, kidney")

(defnode *erythropoietin* peptide-hormone
  :name "Erythropoietin"
  :description "A glycoprotein cytokine hormone produced primarily by peritubular interstitial
cells of the renal cortex in response to tissue hypoxia. Erythropoietin binds to receptors on
erythroid progenitor cells in the bone marrow, promoting their survival, proliferation, and
differentiation into mature red blood cells."
  :hormone-type :peptide
  :source "Kidney"
  :target "Bone marrow")

;;; ===========================================================================
;;; Steroid Hormones
;;; ===========================================================================

(defnode *cortisol* steroid-hormone
  :name "Cortisol"
  :description "The principal glucocorticoid synthesized from cholesterol in the zona
fasciculata of the adrenal cortex, regulated by the hypothalamic-pituitary-adrenal axis.
Cortisol mobilizes glucose through gluconeogenesis, exerts anti-inflammatory and
immunosuppressive effects, and modulates protein and fat metabolism during physiological
stress responses."
  :hormone-type :steroid
  :source "Adrenal cortex"
  :target "Widespread")

(defnode *aldosterone* steroid-hormone
  :name "Aldosterone"
  :description "The primary mineralocorticoid produced in the zona glomerulosa of the adrenal
cortex, regulated by the renin-angiotensin system and serum potassium levels. Aldosterone
acts on principal cells of the renal collecting duct to increase sodium reabsorption and
potassium secretion through epithelial sodium channels and the Na-K-ATPase pump."
  :hormone-type :steroid
  :source "Adrenal cortex"
  :target "Kidney")

(defnode *testosterone* steroid-hormone
  :name "Testosterone"
  :description "The principal androgen produced by Leydig cells of the testes under the
influence of luteinizing hormone. Testosterone drives the development of male secondary
sexual characteristics, supports spermatogenesis, promotes skeletal muscle hypertrophy and
bone density, and is converted peripherally to dihydrotestosterone and estradiol."
  :hormone-type :steroid
  :source "Testes"
  :target "Reproductive tissues, muscle")

(defnode *estrogen* steroid-hormone
  :name "Estrogen"
  :description "A group of steroid hormones, primarily estradiol, produced by the ovarian
granulosa cells during the follicular phase of the menstrual cycle. Estrogen promotes
endometrial proliferation, development of female secondary sexual characteristics,
maintenance of bone mineral density, and favorable modulation of the lipid profile."
  :hormone-type :steroid
  :source "Ovaries"
  :target "Reproductive tissues, bone")

(defnode *progesterone* steroid-hormone
  :name "Progesterone"
  :description "A steroid hormone secreted by the corpus luteum following ovulation and by
the placenta during pregnancy. Progesterone transforms the endometrium into a secretory
state receptive to embryo implantation, maintains pregnancy by suppressing uterine
contractility, and contributes to mammary gland development for lactation."
  :hormone-type :steroid
  :source "Ovaries, placenta"
  :target "Uterus")

(defnode *vitamin-d-hormone* steroid-hormone
  :name "Vitamin D (Calcitriol)"
  :description "The hormonally active form of vitamin D, 1,25-dihydroxycholecalciferol,
produced through sequential hydroxylation in the skin, liver, and kidney. Calcitriol
binds nuclear vitamin D receptors to upregulate intestinal calcium and phosphate
absorption, and works synergistically with parathyroid hormone to maintain skeletal
mineralization."
  :hormone-type :steroid
  :source "Skin, kidney"
  :target "Intestine, bone")

;;; ===========================================================================
;;; Amine Hormones
;;; ===========================================================================

(defnode *epinephrine* amine-hormone
  :name "Epinephrine (Adrenaline)"
  :description "A catecholamine hormone synthesized from tyrosine in chromaffin cells of the
adrenal medulla and released during the sympathetic fight-or-flight response. Epinephrine
increases heart rate and cardiac output, dilates bronchioles, redirects blood flow to
skeletal muscles, and stimulates hepatic glycogenolysis to elevate blood glucose."
  :hormone-type :amine
  :source "Adrenal medulla"
  :target "Heart, lungs, blood vessels")

(defnode *norepinephrine* amine-hormone
  :name "Norepinephrine (Noradrenaline)"
  :description "A catecholamine that functions both as a neurotransmitter in sympathetic
postganglionic neurons and as a hormone secreted by the adrenal medulla. Norepinephrine
primarily acts on alpha-adrenergic receptors to produce peripheral vasoconstriction,
raising systemic vascular resistance and mean arterial blood pressure."
  :hormone-type :amine
  :source "Adrenal medulla"
  :target "Blood vessels, heart")

(defnode *thyroxine* amine-hormone
  :name "Thyroxine (T4)"
  :description "The primary thyroid hormone produced by follicular cells of the thyroid gland
through iodination and coupling of tyrosine residues on thyroglobulin. Thyroxine circulates
bound to thyroid-binding globulin and is converted peripherally to the more active
triiodothyronine, which regulates basal metabolic rate, thermogenesis, and growth."
  :hormone-type :amine
  :source "Thyroid gland"
  :target "Most cells")

(defnode *melatonin* amine-hormone
  :name "Melatonin"
  :description "An indoleamine hormone synthesized from serotonin in the pinealocytes of the
pineal gland, with secretion peaking during darkness in response to signals from the
suprachiasmatic nucleus. Melatonin regulates circadian rhythms and sleep-wake cycles,
possesses antioxidant properties, and modulates seasonal reproductive physiology."
  :hormone-type :amine
  :source "Pineal gland"
  :target "Brain, immune system")

;;; ===========================================================================
;;; Physiological Processes
;;; ===========================================================================

(defnode *breathing-process* physiological-process
  :name "Breathing (Pulmonary Ventilation)"
  :description "The mechanical process of moving air into and out of the lungs through
cyclical inspiration and expiration. Contraction of the diaphragm and external intercostal
muscles creates negative intrapleural pressure during inhalation, while elastic recoil of
the lungs and chest wall drives passive exhalation during quiet breathing.")

(defnode *digestion-process* physiological-process
  :name "Digestion"
  :description "The sequential breakdown of ingested food into absorbable nutrients through
mechanical and chemical processes. Mechanical digestion involves mastication and gastric
churning, while chemical digestion employs enzymes such as amylase, pepsin, trypsin, and
lipase to hydrolyze carbohydrates, proteins, and lipids into their constituent monomers.")

(defnode *absorption-process* physiological-process
  :name "Absorption"
  :description "The transfer of digested nutrients, electrolytes, and water from the
gastrointestinal lumen into the blood and lymphatic circulation. The small intestinal mucosa,
with its villi and microvilli providing an enormous surface area, utilizes active transport,
facilitated diffusion, and endocytosis to absorb monosaccharides, amino acids, and fatty acids.")

(defnode *circulation-process* physiological-process
  :name "Circulation"
  :description "The continuous movement of blood through the cardiovascular system driven by
rhythmic cardiac contractions. The pulmonary circuit carries deoxygenated blood from the
right ventricle to the lungs for gas exchange, while the systemic circuit distributes
oxygenated blood from the left ventricle to peripheral tissues and organs.")

(defnode *filtration-process* physiological-process
  :name "Filtration"
  :description "The pressure-driven passage of fluid and dissolved solutes across a
semipermeable biological membrane. In the renal glomerulus, hydrostatic pressure forces
plasma through fenestrated capillary endothelium and the basement membrane, producing
approximately 180 liters of filtrate per day, which is subsequently modified by
tubular reabsorption and secretion.")

(defnode *peristalsis* physiological-process
  :name "Peristalsis"
  :description "A coordinated wave of smooth muscle contraction and relaxation that propels
contents through tubular organs of the gastrointestinal, urinary, and reproductive tracts.
The enteric nervous system orchestrates sequential circular muscle contraction behind the
bolus and longitudinal muscle contraction ahead of it, advancing material in the aboral
direction.")

(defnode *muscle-contraction* physiological-process
  :name "Muscle Contraction"
  :description "The generation of force by muscle fibers through the sliding filament
mechanism, in which myosin cross-bridges cyclically bind, pivot, and release actin
filaments powered by ATP hydrolysis. Excitation-contraction coupling links sarcolemmal
depolarization to sarcoplasmic reticulum calcium release, initiating cross-bridge cycling
in skeletal and cardiac muscle.")

(defnode *nerve-impulse* physiological-process
  :name "Nerve Impulse Conduction"
  :description "The propagation of action potentials along neuronal axons through sequential
depolarization and repolarization of the membrane. Voltage-gated sodium channels open to
produce rapid depolarization, followed by potassium channel opening for repolarization.
Myelinated fibers conduct impulses via saltatory conduction between nodes of Ranvier,
greatly increasing conduction velocity.")

(defnode *gas-exchange* physiological-process
  :name "Gas Exchange"
  :description "The passive diffusion of oxygen and carbon dioxide across the
respiratory membrane in the pulmonary alveoli and at the systemic capillary-tissue
interface. Oxygen diffuses down its partial pressure gradient from alveolar air into
pulmonary capillary blood, while carbon dioxide moves in the opposite direction, driven
by the partial pressure difference maintained by ventilation and perfusion.")

(defnode *urine-formation* physiological-process
  :name "Urine Formation"
  :description "The three-step renal process of glomerular filtration, tubular reabsorption,
and tubular secretion that produces urine from blood plasma. The nephron selectively
reclaims essential solutes and water while secreting metabolic wastes and excess ions,
ultimately concentrating approximately 180 liters of daily filtrate into 1 to 2 liters
of urine.")

(defnode *blood-clotting* physiological-process
  :name "Blood Clotting (Coagulation)"
  :description "The hemostatic cascade that converts liquid blood into a stable fibrin clot
at sites of vascular injury. Tissue factor exposure triggers the extrinsic pathway, while
contact activation initiates the intrinsic pathway; both converge on factor X activation,
leading to thrombin generation, fibrin polymerization, and cross-linking by factor XIII.")

(defnode *inflammatory-response* physiological-process
  :name "Inflammatory Response"
  :description "The innate immune defense characterized by the cardinal signs of redness,
heat, swelling, and pain at sites of tissue injury or infection. Mast cell degranulation
releases histamine causing vasodilation and increased vascular permeability, while
chemokines recruit neutrophils and macrophages to phagocytose pathogens and clear
damaged tissue.")

;;; ===========================================================================
;;; Blood Components
;;; ===========================================================================

(defnode *red-blood-cells* blood-component
  :name "Red Blood Cells (Erythrocytes)"
  :description "Biconcave, anucleate cells that constitute the most abundant formed element
in blood, numbering approximately 4.5 to 5.5 million per microliter. Erythrocytes contain
hemoglobin for oxygen transport and have a lifespan of about 120 days before being recycled
by splenic macrophages and hepatic Kupffer cells.")

(defnode *white-blood-cells* blood-component
  :name "White Blood Cells (Leukocytes)"
  :description "Nucleated blood cells of the immune system, present at 4,500 to 11,000 per
microliter, classified as granulocytes or agranulocytes. Leukocytes defend against pathogens
through phagocytosis, antibody production, cytotoxic killing, and inflammatory mediator
release, and can migrate from the bloodstream into tissues via diapedesis.")

(defnode *platelets* blood-component
  :name "Platelets (Thrombocytes)"
  :description "Small, anucleate cell fragments derived from megakaryocyte cytoplasm in the
bone marrow, numbering 150,000 to 400,000 per microliter. Platelets adhere to exposed
subendothelial collagen at injury sites, aggregate to form a temporary platelet plug, and
provide a phospholipid surface essential for coagulation factor assembly.")

(defnode *plasma-component* blood-component
  :name "Blood Plasma"
  :description "The straw-colored, aqueous matrix of blood comprising approximately 55 percent
of total blood volume. Plasma consists of about 92 percent water and contains dissolved
proteins, electrolytes, nutrients, hormones, and metabolic waste products, serving as the
transport medium for all circulating blood components.")

(defnode *hemoglobin-component* blood-component
  :name "Hemoglobin"
  :description "A tetrameric metalloprotein consisting of two alpha and two beta globin
subunits, each containing an iron-bearing heme group capable of reversibly binding one
oxygen molecule. Hemoglobin exhibits cooperative binding described by the oxygen-hemoglobin
dissociation curve, with shifts modulated by pH, temperature, carbon dioxide, and
2,3-bisphosphoglycerate concentration.")

(defnode *fibrinogen* blood-component
  :name "Fibrinogen"
  :description "A large soluble glycoprotein synthesized by hepatocytes and present in
plasma at concentrations of 200 to 400 mg/dL. During coagulation, thrombin cleaves
fibrinopeptides A and B from fibrinogen to produce fibrin monomers that spontaneously
polymerize into an insoluble mesh, which factor XIII then cross-links to stabilize the
clot.")

(defnode *albumin-protein* blood-component
  :name "Albumin"
  :description "The most abundant plasma protein, constituting approximately 60 percent of
total plasma protein, synthesized by the liver at a rate of 10 to 15 grams per day.
Albumin maintains oncotic pressure essential for fluid balance across capillary walls and
serves as a carrier protein for fatty acids, bilirubin, calcium, hormones, and various
pharmaceutical compounds.")

(defnode *neutrophil-blood* blood-component
  :name "Neutrophils"
  :description "The most abundant granulocyte in peripheral blood, comprising 50 to 70
percent of circulating leukocytes, and the first responder to sites of acute bacterial
infection. Neutrophils kill microorganisms through phagocytosis, degranulation of
antimicrobial enzymes, reactive oxygen species production, and the formation of
neutrophil extracellular traps.")

(defnode *lymphocyte-blood* blood-component
  :name "Lymphocytes"
  :description "Agranulocytic leukocytes comprising 20 to 40 percent of circulating white
blood cells, subdivided into T cells, B cells, and natural killer cells. Lymphocytes
mediate adaptive immunity through antigen-specific recognition, clonal expansion,
antibody secretion by plasma cells, and cytotoxic destruction of virally infected or
neoplastic cells.")

(defnode *monocyte-blood* blood-component
  :name "Monocytes"
  :description "The largest circulating leukocytes, comprising 2 to 8 percent of peripheral
white blood cells, that differentiate into macrophages and dendritic cells upon migrating
into tissues. Monocyte-derived macrophages perform phagocytosis of pathogens and cellular
debris, present antigens to T lymphocytes, and secrete cytokines that orchestrate the
inflammatory and immune responses.")

;;; ===========================================================================
;;; Receptor Types
;;; ===========================================================================

(defnode *g-protein-coupled-receptor* receptor-type
  :name "G Protein-Coupled Receptor"
  :description "The largest family of membrane receptors, characterized by seven
transmembrane alpha-helical domains coupled to intracellular heterotrimeric G proteins.
Upon ligand binding, conformational changes activate the G protein, which modulates
effector enzymes such as adenylyl cyclase or phospholipase C to generate second messengers
including cyclic AMP, inositol trisphosphate, and diacylglycerol.")

(defnode *tyrosine-kinase-receptor* receptor-type
  :name "Receptor Tyrosine Kinase"
  :description "A class of single-pass transmembrane receptors that possess intrinsic
tyrosine kinase activity in their cytoplasmic domains. Ligand binding induces receptor
dimerization and autophosphorylation, creating docking sites for signaling molecules that
activate downstream pathways including RAS-MAPK, PI3K-AKT, and JAK-STAT cascades
regulating cell growth and differentiation.")

(defnode *ion-channel-receptor* receptor-type
  :name "Ligand-Gated Ion Channel Receptor"
  :description "Transmembrane receptor proteins that form ion-permeable pores, opening in
direct response to neurotransmitter or ligand binding. Examples include nicotinic
acetylcholine receptors, GABA-A receptors, and glutamate NMDA receptors, which mediate
rapid synaptic transmission by allowing selective passage of sodium, potassium, calcium,
or chloride ions across the cell membrane.")

(defnode *nuclear-receptor* receptor-type
  :name "Nuclear Receptor"
  :description "A family of intracellular transcription factors activated by lipophilic
ligands including steroid hormones, thyroid hormones, retinoids, and vitamin D. Upon
ligand binding, nuclear receptors undergo conformational change, dimerize, and bind to
specific hormone response elements in DNA promoter regions to directly regulate target
gene transcription.")

(defnode *toll-like-receptor* receptor-type
  :name "Toll-Like Receptor"
  :description "A family of pattern recognition receptors of the innate immune system that
detect conserved pathogen-associated molecular patterns such as bacterial lipopolysaccharide,
flagellin, and viral nucleic acids. Toll-like receptor activation triggers intracellular
signaling through MyD88 and TRIF adaptor proteins, leading to NF-kB-mediated transcription
of pro-inflammatory cytokines and type I interferons.")

;;; ===========================================================================
;;; Physiological Concepts
;;; ===========================================================================

(defnode *negative-feedback* physiological-concept
  :name "Negative Feedback"
  :description "The predominant homeostatic control mechanism in which a change in a
physiological variable triggers a response that opposes and reduces the initial stimulus.
Examples include the regulation of blood glucose by insulin, the hypothalamic-pituitary-
adrenal axis for cortisol, and the baroreceptor reflex for blood pressure, all serving
to maintain variables within their set-point ranges.")

(defnode *positive-feedback* physiological-concept
  :name "Positive Feedback"
  :description "A control mechanism in which a change in a physiological variable amplifies
the initial stimulus, driving the system further from its starting state until an external
event terminates the loop. Physiological examples include oxytocin-mediated uterine
contractions during labor, the platelet aggregation cascade during hemostasis, and the
luteinizing hormone surge triggering ovulation.")

(defnode *action-potential-concept* physiological-concept
  :name "Action Potential"
  :description "A rapid, transient reversal of membrane potential in excitable cells, rising
from a resting potential of approximately negative 70 millivolts to a peak near positive
30 millivolts. The action potential follows an all-or-none principle, initiated when
threshold depolarization opens voltage-gated sodium channels, with subsequent potassium
channel opening restoring the resting state.")

(defnode *resting-potential* physiological-concept
  :name "Resting Membrane Potential"
  :description "The steady-state electrical potential difference across the plasma membrane
of a non-stimulated cell, typically ranging from negative 60 to negative 90 millivolts.
This potential is established primarily by the differential permeability to potassium ions,
the sodium-potassium ATPase pump, and the Donnan effect of impermeant intracellular anions.")

(defnode *refractory-period* physiological-concept
  :name "Refractory Period"
  :description "The interval following an action potential during which a cell exhibits
reduced or absent excitability. The absolute refractory period, caused by sodium channel
inactivation, prevents a second action potential regardless of stimulus strength, while
the relative refractory period requires a suprathreshold stimulus due to elevated potassium
conductance and residual hyperpolarization.")

(defnode *cardiac-cycle* physiological-concept
  :name "Cardiac Cycle"
  :description "The complete sequence of mechanical and electrical events occurring from the
beginning of one heartbeat to the beginning of the next, lasting approximately 0.8 seconds
at a resting heart rate. The cycle comprises atrial systole, ventricular systole with
isovolumetric contraction and ejection phases, and diastole with isovolumetric relaxation
and passive ventricular filling.")

(defnode *respiratory-volumes* physiological-concept
  :name "Respiratory Volumes and Capacities"
  :description "The quantitative measures of air moved during breathing, including tidal
volume (approximately 500 mL), inspiratory and expiratory reserve volumes, and residual
volume. Lung capacities represent combinations of these volumes: vital capacity is the
maximum air expired after maximum inspiration, while total lung capacity includes the
residual volume that remains after forced expiration.")

(defnode *glomerular-filtration* physiological-concept
  :name "Glomerular Filtration"
  :description "The first step of urine formation, in which plasma is filtered across the
glomerular capillary wall at a rate of approximately 125 mL per minute. Net filtration
pressure is determined by the balance of glomerular hydrostatic pressure favoring filtration
against the opposing forces of Bowman capsule hydrostatic pressure and glomerular oncotic
pressure from plasma proteins.")

;;; ===========================================================================
;;; Additional Concepts
;;; ===========================================================================

(defnode *basal-metabolic-rate* physiological-concept
  :name "Basal Metabolic Rate"
  :description "The minimum rate of energy expenditure required to sustain vital physiological
functions in an awake, resting, fasting, and thermoneutral state. BMR accounts for
approximately 60 to 75 percent of total daily energy expenditure and is influenced by lean
body mass, thyroid hormone levels, age, sex, and genetic factors.")

(defnode *fever-response* physiological-process
  :name "Fever Response"
  :description "A regulated elevation of the body temperature set point by the hypothalamus,
typically triggered by pyrogens such as interleukin-1 and prostaglandin E2 released during
infection or inflammation. Fever enhances immune function by increasing leukocyte
mobilization, phagocyte activity, and interferon production while creating an environment
less favorable for microbial replication.")

(defnode *wound-healing* physiological-process
  :name "Wound Healing"
  :description "A dynamic, overlapping sequence of tissue repair comprising hemostasis,
inflammation, proliferation, and remodeling phases. Platelet aggregation and fibrin
deposition achieve initial hemostasis, followed by neutrophil and macrophage infiltration,
fibroblast-mediated collagen deposition and angiogenesis, and finally matrix remodeling
that can continue for months to restore tissue integrity.")

(defnode *acid-base-balance* homeostatic-mechanism
  :name "Acid-Base Balance"
  :description "The physiological maintenance of hydrogen ion concentration within the narrow
range compatible with life, involving three integrated defense systems. Chemical buffers
including the bicarbonate-carbonic acid system provide immediate but limited correction,
respiratory compensation adjusts carbon dioxide elimination within minutes, and renal
mechanisms achieve definitive correction over hours to days through bicarbonate regeneration
and ammonium ion excretion.")
