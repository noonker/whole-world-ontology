;;;; neuroscience.lisp — Neuron types, neurotransmitters, brain regions, neural processes

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; 1. Neuron Types
;;; ===========================================================================

(defnode *sensory-neuron* neuron-type
  :name "Sensory Neuron"
  :description "Afferent neurons that convert external stimuli from the environment
into internal electrical impulses. They relay information from sensory receptors
in the skin, muscles, and organs to the central nervous system for processing
and interpretation.")

(defnode *motor-neuron* neuron-type
  :name "Motor Neuron"
  :description "Efferent neurons that transmit signals from the central nervous system
to effector tissues such as skeletal muscles, smooth muscles, and glands. Upper motor
neurons originate in the cortex, while lower motor neurons extend from the spinal cord
to innervate target muscles directly.")

(defnode *interneuron* neuron-type
  :name "Interneuron"
  :description "Relay neurons found exclusively within the central nervous system that
form connections between sensory and motor neurons. They constitute the vast majority
of neurons in the human brain and are essential for reflexes, neural oscillations,
and complex integrative processing.")

(defnode *pyramidal-neuron* neuron-type
  :name "Pyramidal Neuron"
  :description "Large excitatory neurons with a characteristic triangular soma found
predominantly in the cerebral cortex, hippocampus, and amygdala. They are the primary
projection neurons of the cortex, possessing a long apical dendrite and multiple basal
dendrites that integrate synaptic inputs across cortical layers.")

(defnode *purkinje-neuron* neuron-type
  :name "Purkinje Neuron"
  :description "Large inhibitory neurons located in the cerebellar cortex with an
elaborate, fan-shaped dendritic arbor that receives massive parallel fiber input.
They provide the sole output of the cerebellar cortex, projecting GABAergic signals
to the deep cerebellar nuclei to coordinate motor timing and learning.")

(defnode *bipolar-neuron* neuron-type
  :name "Bipolar Neuron"
  :description "Neurons possessing exactly two extensions from the cell body: one axon
and one dendrite on opposite poles. They are commonly found in specialized sensory
organs including the retina, where they relay signals from photoreceptors to ganglion
cells, and the olfactory epithelium.")

(defnode *unipolar-neuron* neuron-type
  :name "Unipolar Neuron"
  :description "Neurons with a single process extending from the cell body that bifurcates
into a peripheral branch receiving sensory input and a central branch projecting into
the spinal cord. Also called pseudo-unipolar neurons, they are the predominant type
in dorsal root ganglia mediating somatosensory information.")

(defnode *multipolar-neuron* neuron-type
  :name "Multipolar Neuron"
  :description "The most common neuronal morphology, featuring one axon and multiple
dendrites extending from the soma. This configuration allows extensive dendritic
integration of synaptic inputs. Most motor neurons and interneurons in the central
nervous system are multipolar neurons.")

;;; ===========================================================================
;;; 2. Neurotransmitters
;;; ===========================================================================

(defnode *glutamate-nt* neurotransmitter
  :name "Glutamate"
  :description "The principal excitatory neurotransmitter in the vertebrate nervous system,
acting on ionotropic receptors (NMDA, AMPA, kainate) and metabotropic glutamate receptors.
It is critical for synaptic plasticity, learning, and memory formation, though excessive
glutamate release can cause excitotoxic neuronal damage."
  :nt-type :amino-acid
  :action :excitatory)

(defnode *gaba-nt* neurotransmitter
  :name "Gamma-Aminobutyric Acid"
  :description "The chief inhibitory neurotransmitter in the mature mammalian central
nervous system, synthesized from glutamate by glutamic acid decarboxylase. GABA acts
on GABA-A ionotropic receptors to produce fast inhibition via chloride influx and on
GABA-B metabotropic receptors for slower, prolonged inhibitory effects."
  :nt-type :amino-acid
  :action :inhibitory)

(defnode *glycine-nt* neurotransmitter
  :name "Glycine"
  :description "An inhibitory neurotransmitter predominantly active in the spinal cord,
brainstem, and retina, where it mediates fast synaptic inhibition through glycine
receptors permeable to chloride ions. It also serves as a co-agonist at NMDA receptors,
where it is required alongside glutamate for receptor activation."
  :nt-type :amino-acid
  :action :inhibitory)

(defnode *acetylcholine-nt* neurotransmitter
  :name "Acetylcholine"
  :description "A neurotransmitter active at neuromuscular junctions, autonomic ganglia,
and widespread cholinergic projections throughout the brain. It acts on nicotinic
ionotropic receptors and muscarinic metabotropic receptors, playing essential roles
in muscle contraction, attention, arousal, and memory consolidation."
  :nt-type :acetylcholine
  :action :excitatory)

(defnode *dopamine-nt* neurotransmitter
  :name "Dopamine"
  :description "A catecholamine neurotransmitter synthesized from tyrosine via L-DOPA,
central to reward prediction, motivation, motor control, and executive function.
Major dopaminergic pathways include the mesolimbic, mesocortical, nigrostriatal,
and tuberoinfundibular systems, with dysfunction implicated in Parkinson's disease
and schizophrenia."
  :nt-type :monoamine
  :action :modulatory)

(defnode *serotonin-nt* neurotransmitter
  :name "Serotonin"
  :description "An indolamine neurotransmitter primarily produced in the raphe nuclei of
the brainstem, modulating mood, appetite, sleep, thermoregulation, and cognition. It
acts on at least fourteen receptor subtypes across seven families, making it one of the
most pharmacologically diverse neurotransmitter systems in the brain."
  :nt-type :monoamine
  :action :modulatory)

(defnode *norepinephrine-nt* neurotransmitter
  :name "Norepinephrine"
  :description "A catecholamine neurotransmitter released by the locus coeruleus with
widespread projections throughout the brain, regulating arousal, attention, vigilance,
and the stress response. It acts on alpha and beta adrenergic receptors and serves as
both a central neurotransmitter and a peripheral sympathetic nervous system mediator."
  :nt-type :monoamine
  :action :modulatory)

(defnode *histamine-nt* neurotransmitter
  :name "Histamine"
  :description "A monoamine neurotransmitter synthesized in the tuberomammillary nucleus
of the hypothalamus with diffuse projections throughout the brain. It acts on four
receptor subtypes (H1-H4) to regulate wakefulness, appetite, and neuroendocrine
function, with antihistamines producing sedation by blocking central H1 receptors."
  :nt-type :monoamine
  :action :modulatory)

(defnode *endorphin-nt* neurotransmitter
  :name "Endorphin"
  :description "Endogenous opioid neuropeptides produced primarily in the pituitary gland
and hypothalamus that bind to mu, delta, and kappa opioid receptors. Beta-endorphin
is the most potent endogenous analgesic, modulating pain perception, stress responses,
and reward circuits through inhibition of GABAergic interneurons."
  :nt-type :peptide
  :action :modulatory)

(defnode *substance-p* neurotransmitter
  :name "Substance P"
  :description "An undecapeptide member of the tachykinin family that acts as a
neurotransmitter and neuromodulator, primarily through NK1 receptors. It is a key
mediator of nociceptive signaling in primary afferent sensory neurons and plays
important roles in inflammation, emesis, and affective behavior."
  :nt-type :peptide
  :action :excitatory)

(defnode *nitric-oxide-nt* neurotransmitter
  :name "Nitric Oxide"
  :description "A gaseous signaling molecule synthesized by neuronal nitric oxide synthase
from L-arginine. Unlike classical neurotransmitters, it is not stored in vesicles but
diffuses freely across membranes to activate soluble guanylyl cyclase in adjacent cells.
It modulates synaptic plasticity, cerebral blood flow, and neurovascular coupling."
  :nt-type :gas
  :action :modulatory)

(defnode *adenosine-nt* neurotransmitter
  :name "Adenosine"
  :description "A purine nucleoside that functions as an inhibitory neuromodulator through
four receptor subtypes (A1, A2A, A2B, A3). It accumulates during wakefulness as a
byproduct of ATP metabolism, promoting sleep pressure and reducing neuronal excitability.
Caffeine exerts its stimulant effects by antagonizing adenosine A1 and A2A receptors."
  :nt-type :purine
  :action :inhibitory)

;;; ===========================================================================
;;; 3. Brain Regions — Cerebral Cortex
;;; ===========================================================================

(defnode *frontal-lobe* brain-region
  :name "Frontal Lobe"
  :description "The largest lobe of the cerebral cortex, situated anterior to the central
sulcus and superior to the lateral fissure. It encompasses motor cortex, premotor areas,
Broca's area for speech production, and the prefrontal cortex, governing executive
functions including planning, decision-making, and voluntary movement.")

(defnode *parietal-lobe* brain-region
  :name "Parietal Lobe"
  :description "A cortical region posterior to the central sulcus and superior to the
lateral fissure, containing the primary somatosensory cortex and posterior parietal
cortex. It integrates sensory information from multiple modalities to construct spatial
awareness, coordinate visuomotor actions, and process numerical cognition.")

(defnode *temporal-lobe* brain-region
  :name "Temporal Lobe"
  :description "A cortical region located inferior to the lateral fissure, housing the
primary auditory cortex, Wernicke's area for language comprehension, and the fusiform
face area. Its medial structures, including the hippocampus and amygdala, are essential
for declarative memory formation and emotional processing.")

(defnode *occipital-lobe* brain-region
  :name "Occipital Lobe"
  :description "The most posterior lobe of the cerebral cortex, primarily devoted to visual
processing. It contains the primary visual cortex (V1), which receives input from the
lateral geniculate nucleus, and multiple extrastriate areas (V2-V5) that progressively
extract features such as color, motion, depth, and object identity.")

(defnode *prefrontal-cortex* brain-region
  :name "Prefrontal Cortex"
  :description "The anterior portion of the frontal lobe encompassing dorsolateral,
ventromedial, and orbitofrontal subdivisions. It is the seat of executive functions
including working memory, cognitive flexibility, impulse control, and abstract reasoning,
with extensive reciprocal connections to virtually all cortical and subcortical regions.")

(defnode *motor-cortex* brain-region
  :name "Motor Cortex"
  :description "A cortical region in the posterior frontal lobe comprising the primary
motor cortex (M1), premotor cortex, and supplementary motor area. The primary motor
cortex contains a somatotopic map of the body and directly controls voluntary movements
through corticospinal projections to spinal motor neurons.")

;;; ===========================================================================
;;; 4. Brain Regions — Subcortical Structures
;;; ===========================================================================

(defnode *hippocampus* brain-region
  :name "Hippocampus"
  :description "A seahorse-shaped structure in the medial temporal lobe critical for the
formation of new episodic and spatial memories. Its trisynaptic circuit through the
dentate gyrus, CA3, and CA1 subfields supports long-term potentiation, and it generates
cognitive maps via place cells that encode an animal's position in space.")

(defnode *amygdala* brain-region
  :name "Amygdala"
  :description "An almond-shaped nuclear complex in the medial temporal lobe composed of
the basolateral, centromedial, and cortical nuclei. It is central to fear conditioning,
emotional memory consolidation, and the evaluation of threat and reward salience, with
extensive connections to the prefrontal cortex, hippocampus, and hypothalamus.")

(defnode *thalamus* brain-region
  :name "Thalamus"
  :description "A bilateral diencephalic structure composed of numerous nuclei that serves
as the principal relay station for sensory and motor information ascending to the cortex.
Nearly all sensory pathways except olfaction synapse in the thalamus, which also regulates
consciousness, sleep-wake transitions, and corticocortical communication.")

(defnode *hypothalamus-brain* brain-region
  :name "Hypothalamus"
  :description "A small diencephalic structure ventral to the thalamus that serves as the
master regulator of homeostasis. It controls body temperature, hunger, thirst, circadian
rhythms, and the autonomic nervous system, and interfaces with the endocrine system via
the pituitary gland through releasing and inhibiting hormones.")

(defnode *basal-ganglia* brain-region
  :name "Basal Ganglia"
  :description "A group of interconnected subcortical nuclei including the caudate nucleus,
putamen, globus pallidus, subthalamic nucleus, and substantia nigra. They modulate
movement initiation and selection through direct and indirect pathways, and also
contribute to reward-based learning, habit formation, and procedural memory.")

(defnode *cerebellum* brain-region
  :name "Cerebellum"
  :description "A hindbrain structure containing more than half of all neurons in the brain,
organized into a three-layered cortex with deep cerebellar nuclei. It refines motor
coordination, timing, and balance through error-correction learning, and increasingly
recognized roles in cognitive functions including language and working memory.")

(defnode *brainstem* brain-region
  :name "Brainstem"
  :description "The stalk-like structure connecting the cerebrum to the spinal cord,
comprising the midbrain, pons, and medulla oblongata. It contains cranial nerve nuclei,
ascending and descending fiber tracts, and vital centers controlling respiration,
cardiovascular function, consciousness, and the sleep-wake cycle.")

(defnode *medulla-oblongata* brain-region
  :name "Medulla Oblongata"
  :description "The most caudal portion of the brainstem continuous with the spinal cord,
housing autonomic centers that regulate breathing rhythm, heart rate, blood pressure,
and reflexes such as swallowing, coughing, and vomiting. The pyramidal decussation
within it produces contralateral motor control.")

;;; ===========================================================================
;;; 5. Brain Regions — Other
;;; ===========================================================================

(defnode *corpus-callosum* brain-region
  :name "Corpus Callosum"
  :description "The largest white matter commissure in the brain, containing approximately
200 million axons that connect homologous regions of the left and right cerebral
hemispheres. It enables interhemispheric communication and coordination, and its
surgical transection in split-brain patients revealed lateralization of cognitive functions.")

(defnode *limbic-system* brain-region
  :name "Limbic System"
  :description "A functional network of interconnected cortical and subcortical structures
including the hippocampus, amygdala, cingulate gyrus, and septal nuclei. It mediates
emotion, motivation, olfaction, and memory, forming a critical interface between
cognitive processing and autonomic-endocrine responses to the environment.")

(defnode *reticular-formation* brain-region
  :name "Reticular Formation"
  :description "A diffuse network of neurons extending through the core of the brainstem
from the medulla to the midbrain. Its ascending reticular activating system regulates
wakefulness and arousal, while descending components modulate spinal motor neurons,
pain gating, and autonomic reflexes for cardiovascular and respiratory control.")

(defnode *substantia-nigra* brain-region
  :name "Substantia Nigra"
  :description "A midbrain nucleus divided into the pars compacta, which produces dopamine
for the nigrostriatal pathway to the dorsal striatum, and the pars reticulata, which
provides GABAergic output to the thalamus. Degeneration of its dopaminergic neurons
is the primary pathological hallmark of Parkinson's disease.")

;;; ===========================================================================
;;; 6. Neural Processes
;;; ===========================================================================

(defnode *action-potential* neural-process
  :name "Action Potential"
  :description "A rapid, transient reversal of membrane potential propagating along axons,
generated by the sequential opening of voltage-gated sodium and potassium channels.
It follows an all-or-none principle with a characteristic threshold, depolarization,
repolarization, and refractory period, enabling long-distance electrical signaling.")

(defnode *synaptic-transmission* neural-process
  :name "Synaptic Transmission"
  :description "The process by which a presynaptic neuron communicates with a postsynaptic
cell across the synaptic cleft. Action potential arrival triggers calcium-dependent
vesicle fusion and neurotransmitter release, which binds to postsynaptic receptors
to generate excitatory or inhibitory postsynaptic potentials.")

(defnode *long-term-potentiation* neural-process
  :name "Long-Term Potentiation"
  :description "A persistent strengthening of synaptic efficacy following high-frequency
stimulation, first described in the hippocampus. It involves NMDA receptor activation,
calcium influx, and subsequent AMPA receptor insertion and gene expression changes,
and is widely considered a cellular substrate for learning and memory.")

(defnode *long-term-depression* neural-process
  :name "Long-Term Depression"
  :description "A sustained reduction in synaptic strength induced by low-frequency
stimulation or specific patterns of activity. It involves endocytosis of postsynaptic
AMPA receptors and dephosphorylation cascades, complementing long-term potentiation
to enable bidirectional synaptic plasticity and memory refinement.")

(defnode *neuroplasticity* neural-process
  :name "Neuroplasticity"
  :description "The capacity of the nervous system to reorganize its structure, function,
and connections in response to experience, learning, or injury. It encompasses synaptic
plasticity, axonal sprouting, neurogenesis, and large-scale cortical remapping, and
operates across timescales from milliseconds to the entire lifespan.")

(defnode *myelination* neural-process
  :name "Myelination"
  :description "The process by which oligodendrocytes in the central nervous system and
Schwann cells in the peripheral nervous system wrap axons in concentric layers of
lipid-rich myelin membrane. This insulation dramatically increases conduction velocity
through saltatory conduction and reduces the metabolic cost of neural signaling.")

(defnode *saltatory-conduction* neural-process
  :name "Saltatory Conduction"
  :description "The mode of action potential propagation in myelinated axons whereby
depolarization jumps between successive nodes of Ranvier, the unmyelinated gaps
between myelin segments. This mechanism increases conduction velocity up to 150 meters
per second while conserving energy by restricting ion exchange to the nodal regions.")

(defnode *neuromuscular-junction-process* neural-process
  :name "Neuromuscular Junction Transmission"
  :description "The specialized synapse between a motor neuron terminal and a skeletal
muscle fiber, where acetylcholine release activates nicotinic receptors on the motor
end plate. This reliable, high-safety-factor transmission converts neural commands
into muscle contraction through excitation-contraction coupling.")

(defnode *reflex-arc* neural-process
  :name "Reflex Arc"
  :description "The simplest functional neural circuit mediating rapid, involuntary
responses to stimuli. It consists of a sensory receptor, afferent neuron, integration
center in the spinal cord or brainstem, efferent motor neuron, and effector organ,
enabling protective responses such as limb withdrawal before conscious perception.")

(defnode *neural-integration* neural-process
  :name "Neural Integration"
  :description "The computational process by which a neuron sums excitatory and inhibitory
postsynaptic potentials across its dendritic tree to determine whether to fire an action
potential. Spatial summation combines simultaneous inputs from different synapses, while
temporal summation combines inputs arriving in rapid succession at the same synapse.")

;;; ===========================================================================
;;; 7. Sensory Systems
;;; ===========================================================================

(defnode *visual-system* sensory-system
  :name "Visual System"
  :description "The sensory modality processing electromagnetic radiation in the visible
spectrum, comprising photoreceptors in the retina, the optic nerve, lateral geniculate
nucleus of the thalamus, and visual cortical areas. Parallel processing streams extract
information about form, color, motion, and depth from the visual scene.")

(defnode *auditory-system* sensory-system
  :name "Auditory System"
  :description "The sensory system for detecting and processing sound, beginning with
mechanical transduction in the cochlea where hair cells convert sound vibrations into
electrical signals. Information ascends through the cochlear nuclei, superior olivary
complex, inferior colliculus, and medial geniculate nucleus to the auditory cortex.")

(defnode *somatosensory-system* sensory-system
  :name "Somatosensory System"
  :description "The distributed sensory system mediating touch, pressure, temperature,
pain, and proprioception through mechanoreceptors, thermoreceptors, and nociceptors
in the skin, muscles, and joints. Signals ascend via the dorsal column-medial lemniscal
and anterolateral pathways to the primary somatosensory cortex.")

(defnode *olfactory-system* sensory-system
  :name "Olfactory System"
  :description "The sensory system for detecting volatile chemical compounds, unique in
projecting directly to cortical areas without thalamic relay. Olfactory receptor neurons
in the nasal epithelium express one of approximately 400 receptor types and converge
onto glomeruli in the olfactory bulb for initial processing before cortical analysis.")

(defnode *gustatory-system* sensory-system
  :name "Gustatory System"
  :description "The sensory system for taste perception, detecting five primary modalities:
sweet, sour, salty, bitter, and umami through taste receptor cells in lingual papillae.
Signals travel via cranial nerves VII, IX, and X to the nucleus of the solitary tract,
thalamus, and gustatory cortex in the anterior insula.")

(defnode *vestibular-system* sensory-system
  :name "Vestibular System"
  :description "The sensory system detecting head position and movement through the
semicircular canals, which sense angular acceleration, and the otolith organs (utricle
and saccule), which detect linear acceleration and gravity. It is essential for balance,
spatial orientation, and stabilization of gaze through the vestibulo-ocular reflex.")

(defnode *proprioceptive-system* sensory-system
  :name "Proprioceptive System"
  :description "The sensory system providing awareness of body position, movement, and
force through muscle spindles detecting stretch, Golgi tendon organs sensing tension,
and joint receptors monitoring angle. Proprioceptive signals are integrated in the
cerebellum and somatosensory cortex for precise motor control and body schema.")

;;; ===========================================================================
;;; 8. Neural Concepts
;;; ===========================================================================

(defnode *synapse-concept* neural-process
  :name "Synapse"
  :description "The specialized junction between two neurons or between a neuron and an
effector cell, consisting of a presynaptic terminal, synaptic cleft, and postsynaptic
membrane. Chemical synapses use neurotransmitter vesicle release, while electrical
synapses employ gap junctions for direct ionic current flow between cells.")

(defnode *axon-concept* neural-process
  :name "Axon"
  :description "The elongated neuronal process that conducts action potentials away from
the soma toward synaptic terminals. Axons range from micrometers to over a meter in
length, may be myelinated or unmyelinated, and transport organelles and proteins via
anterograde and retrograde axonal transport along microtubule tracks.")

(defnode *dendrite-concept* neural-process
  :name "Dendrite"
  :description "Branching neuronal processes that receive and integrate synaptic inputs
from other neurons. Their surface is studded with dendritic spines, small protrusions
containing postsynaptic densities rich in receptors and signaling molecules. Dendritic
morphology profoundly influences a neuron's computational properties and receptive field.")

(defnode *myelin-sheath* neural-process
  :name "Myelin Sheath"
  :description "A multilayered lipid and protein membrane wrapping around axons, composed
of approximately 80 percent lipid and 20 percent protein. It is formed by oligodendrocytes
centrally and Schwann cells peripherally, providing electrical insulation that enables
saltatory conduction and is disrupted in demyelinating diseases such as multiple sclerosis.")

(defnode *blood-brain-barrier* neural-process
  :name "Blood-Brain Barrier"
  :description "A highly selective semipermeable border formed by endothelial cells with
tight junctions lining cerebral capillaries, supported by astrocytic end-feet and pericytes.
It restricts passage of pathogens, large molecules, and hydrophilic solutes while permitting
transport of essential nutrients, protecting the neural microenvironment.")

(defnode *glial-cells* neural-process
  :name "Glial Cells"
  :description "Non-neuronal cells of the nervous system that outnumber neurons and provide
structural support, metabolic sustenance, insulation, and immune defense. Major types
include astrocytes, oligodendrocytes, Schwann cells, microglia, and ependymal cells,
each performing distinct functions essential for neural circuit maintenance and operation.")

(defnode *astrocyte-concept* neural-process
  :name "Astrocyte"
  :description "Star-shaped glial cells that are the most abundant cell type in the central
nervous system. They maintain the blood-brain barrier with perivascular end-feet, regulate
extracellular ion and neurotransmitter homeostasis, provide metabolic support to neurons
via the astrocyte-neuron lactate shuttle, and modulate synaptic transmission.")

(defnode *oligodendrocyte-concept* neural-process
  :name "Oligodendrocyte"
  :description "Central nervous system glial cells responsible for producing the myelin
sheath around axons. A single oligodendrocyte can myelinate segments of up to fifty
axons simultaneously through extending multiple membrane processes, dramatically
enhancing the speed and efficiency of neural signal conduction.")

(defnode *schwann-cell-concept* neural-process
  :name "Schwann Cell"
  :description "Peripheral nervous system glial cells that produce myelin sheaths around
individual axon segments in a one-to-one relationship. They also form Remak bundles
around unmyelinated axons, secrete neurotrophic factors supporting axonal survival, and
play a critical role in nerve regeneration following peripheral nerve injury.")

(defnode *microglia-concept* neural-process
  :name "Microglia"
  :description "The resident immune cells of the central nervous system, derived from
yolk-sac progenitors rather than the neural lineage. In their surveillance state they
continuously extend and retract processes to monitor the parenchyma, and upon activation
they perform phagocytosis, antigen presentation, cytokine secretion, and synaptic pruning
during development.")
