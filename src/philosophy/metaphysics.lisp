;;;; metaphysics.lisp — Ontology, substance, causation, free will, identity, time
;;;;
;;;; Covers the fundamental questions of being, existence, causation,
;;;; persistence, and the nature of time.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; Ontological positions
;;; ===========================================================================

(defnode *metaphysical-realism* ontological-position
  :name "Metaphysical realism"
  :description "The view that the world has a definite mind-independent structure.
Objects exist and have properties independent of our conceptual schemes or
perceptual apparatus. Contrasts with idealism and anti-realism.")

(defnode *nominalism* ontological-position
  :name "Nominalism"
  :description "The denial that universals or abstract objects exist. Only particular,
concrete things exist; general terms are merely names (nomina) applied to
collections of similar individuals. Opposes Platonic realism about universals.")

(defnode *idealism-metaphysical* ontological-position
  :name "Metaphysical idealism"
  :description "Reality is fundamentally mental or experiential. The physical world depends
on or is constituted by mind. Varieties include Berkeley's subjective idealism,
Hegel's absolute idealism, and Kant's transcendental idealism.")

(defnode *materialism-physicalism* ontological-position
  :name "Materialism / Physicalism"
  :description "Everything that exists is physical or supervenes on the physical.
Materialism (historical): all is matter. Physicalism (modern): all facts are
physical facts. The dominant metaphysical position in analytic philosophy.")

(defnode *neutral-monism* ontological-position
  :name "Neutral monism"
  :description "The fundamental nature of reality is neither mental nor physical but
some neutral substance from which both mental and physical properties emerge.
Advocated by William James, Ernst Mach, and Bertrand Russell (later period).")

(defnode *trope-theory* ontological-position
  :name "Trope theory"
  :description "Properties are particular rather than universal. Each instance of redness
is a distinct trope. Objects are bundles of tropes. Avoids both universals
and bare substrata. Developed by D.C. Williams and Keith Campbell.")

(defnode *abstract-object-realism* ontological-position
  :name "Abstract object realism"
  :description "Abstract objects (numbers, sets, propositions) exist independently of the
concrete world. Platonic realism about mathematical and logical entities.
Numbers exist whether or not anyone thinks about them.")

;;; ===========================================================================
;;; Substance theories
;;; ===========================================================================

(defnode *substance-monism* substance-theory
  :name "Substance monism"
  :description "There is ultimately only one kind of substance. Spinoza: God or Nature
(Deus sive Natura) is the single substance with infinite attributes.
Contrasts with dualism and pluralism.")

(defnode *substance-dualism* substance-theory
  :name "Substance dualism"
  :description "Reality consists of two fundamentally different kinds of substance:
mind (res cogitans) and matter (res extensa). Descartes' classic position.
Faces the interaction problem: how do mind and body causally interact?")

(defnode *substance-pluralism* substance-theory
  :name "Substance pluralism"
  :description "There are many fundamental kinds of substance. Leibniz's monads are
infinitely many simple substances. Empedocles posited four root elements.
Contrasts with monism and dualism.")

(defnode *bundle-theory* substance-theory
  :name "Bundle theory"
  :description "Objects are nothing more than bundles of properties or tropes. There is no
underlying substratum or bare particular. An object just is the collection of
its qualities. Associated with Hume and Russell.")

(defnode *substratum-theory* substance-theory
  :name "Substratum theory"
  :description "Objects have a bare substratum or bare particular that underlies and
supports their properties. Properties inhere in a propertyless 'something.'
Locke held a version of this view. Criticized by Berkeley and bundle theorists.")

(defnode *hylomorphism* substance-theory
  :name "Hylomorphism"
  :description "Aristotle's doctrine that every physical object is a compound of matter
(hyle) and form (morphe). Form makes matter into a particular kind of thing.
Revived in neo-Aristotelian metaphysics and philosophy of biology.")

;;; ===========================================================================
;;; Causation theories
;;; ===========================================================================

(defnode *regularity-theory-causation* causation-theory
  :name "Regularity theory of causation"
  :description "Causation is nothing more than constant conjunction. A causes B iff events
of type A are regularly followed by events of type B. Hume's view. No
necessary connection, just observed regularity. Criticized for not
distinguishing genuine causes from accidental correlations.")

(defnode *counterfactual-causation* causation-theory
  :name "Counterfactual theory of causation"
  :description "A causes B iff, had A not occurred, B would not have occurred. David Lewis's
analysis using possible-worlds semantics. Handles singular causation better
than regularity theory. Faces challenges with preemption and overdetermination.")

(defnode *process-causation* causation-theory
  :name "Process theory of causation"
  :description "Causation involves the transmission of a conserved quantity (energy, momentum)
along a causal process. Wesley Salmon and Phil Dowe's physical process theory.
Distinguishes genuine causal processes from pseudo-processes.")

(defnode *agent-causation* causation-theory
  :name "Agent causation"
  :description "Agents (persons, substances) are irreducible causes of their actions, not
reducible to event causation. Associated with libertarian free will. Chisholm
and O'Connor argue agents initiate causal chains. Criticized as mysterious.")

(defnode *probabilistic-causation* causation-theory
  :name "Probabilistic causation"
  :description "A causes B iff A raises the probability of B. P(B|A) > P(B|~A). Handles
indeterministic causation (e.g., quantum mechanics). Faces challenges with
Simpson's paradox and common causes.")

(defnode *causal-determinism* metaphysical-concept
  :name "Causal determinism"
  :description "Every event is necessitated by antecedent causes and the laws of nature.
Given the past and the laws, there is exactly one possible future.
Laplace's demon: complete knowledge of the present determines all future states.")

;;; ===========================================================================
;;; Free will and determinism
;;; ===========================================================================

(defnode *libertarianism-free-will* metaphysical-concept
  :name "Libertarianism (free will)"
  :description "Free will exists and is incompatible with determinism. Agents have the
ability to do otherwise in exactly the same circumstances. Requires some form
of indeterminism. Associated with agent causation and Robert Kane.")

(defnode *hard-determinism* metaphysical-concept
  :name "Hard determinism"
  :description "Determinism is true and incompatible with free will, therefore free will
does not exist. Moral responsibility is an illusion. Associated with
d'Holbach, Spinoza, and contemporary thinkers like Derk Pereboom.")

(defnode *compatibilism* metaphysical-concept
  :name "Compatibilism"
  :description "Free will is compatible with determinism. An action is free if it flows from
the agent's own desires and is not externally constrained. Hume, Frankfurt,
Dennett. The dominant position among professional philosophers.")

(defnode *hard-incompatibilism* metaphysical-concept
  :name "Hard incompatibilism"
  :description "Free will is incompatible with both determinism and indeterminism.
Whether the universe is deterministic or not, we lack the kind of free will
needed for moral responsibility. Derk Pereboom's position.")

(defnode *frankfurt-cases* metaphysical-concept
  :name "Frankfurt cases"
  :description "Thought experiments by Harry Frankfurt (1969) purporting to show that
moral responsibility does not require the ability to do otherwise.
A counterfactual intervener would have forced the action, but the agent
acts on their own. Challenges the principle of alternative possibilities.")

;;; ===========================================================================
;;; Identity and persistence
;;; ===========================================================================

(defnode *personal-identity* identity-theory-metaph
  :name "Personal identity"
  :description "The problem of what makes a person the same person over time. Locke:
memory and psychological continuity. Williams: bodily continuity. Parfit:
identity is not what matters; what matters is psychological continuity
and connectedness, which admits of degrees.")

(defnode *psychological-continuity* identity-theory-metaph
  :name "Psychological continuity theory"
  :description "Personal identity consists in overlapping chains of psychological connections:
memories, intentions, beliefs, desires, personality. Locke, Parfit. Faces
challenges from reduplication and fission scenarios.")

(defnode *bodily-continuity* identity-theory-metaph
  :name "Bodily continuity theory"
  :description "Personal identity is grounded in the continuity of the living biological
organism. Bernard Williams, Eric Olson (animalism). We are essentially
biological organisms, not psychological beings.")

(defnode *four-dimensionalism* identity-theory-metaph
  :name "Four-dimensionalism"
  :description "Objects are extended in time just as they are in space. An object is a
four-dimensional spacetime 'worm' with temporal parts. Persistence is
perdurance: existing at different times by having different temporal parts.")

(defnode *endurantism* identity-theory-metaph
  :name "Endurantism"
  :description "Objects are wholly present at each moment of their existence. They do not
have temporal parts. Persistence is endurance: the very same object is
present at different times. The common-sense view.")

(defnode *perdurantism* identity-theory-metaph
  :name "Perdurantism"
  :description "Objects persist by having different temporal parts at different times.
A person at age 20 and at age 40 are different temporal stages of the same
four-dimensional entity. Associated with Lewis, Quine, and Sider.")

(defnode *ship-of-theseus* metaphysical-concept
  :name "Ship of Theseus"
  :description "Classical paradox of identity: if every plank of a ship is gradually replaced,
is it still the same ship? If the original planks are reassembled into a ship,
which is the Ship of Theseus? Tests theories of identity and persistence.")

;;; ===========================================================================
;;; Philosophy of time
;;; ===========================================================================

(defnode *presentism* temporal-concept
  :name "Presentism"
  :description "Only the present exists. Past and future entities are not real. 'Now' is
ontologically privileged. Faces challenges from special relativity's denial
of absolute simultaneity. Defended by Prior, Bigelow, Zimmerman.")

(defnode *eternalism* temporal-concept
  :name "Eternalism"
  :description "Past, present, and future are equally real. The block universe: all events
exist tenselessly in a four-dimensional spacetime block. Compatible with
special relativity. The B-theory of time. Defended by Quine, Putnam, Sider.")

(defnode *growing-block* temporal-concept
  :name "Growing block theory"
  :description "The past and present are real, but the future is not. Reality 'grows' as
time passes and new events come into existence. The block universe grows
at its future edge. C.D. Broad, Michael Tooley.")

(defnode *a-theory-time* temporal-concept
  :name "A-theory of time"
  :description "Temporal properties of pastness, presentness, and futurity are real,
mind-independent features of reality. Events change from future to present
to past. Time genuinely flows. Associated with McTaggart's A-series.")

(defnode *b-theory-time* temporal-concept
  :name "B-theory of time"
  :description "The only temporal relations are 'earlier than,' 'later than,' and
'simultaneous with.' There is no objective temporal flow. Tense is a feature
of language, not reality. Associated with McTaggart's B-series and eternalism.")

(defnode *temporal-parts* temporal-concept
  :name "Temporal parts"
  :description "Objects have parts that are temporally extended, just as they have spatially
extended parts. My current time-slice is a temporal part of me. Central to
perdurantism and four-dimensionalism. Defended by Lewis and Sider.")
