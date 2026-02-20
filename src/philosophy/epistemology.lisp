;;;; epistemology.lisp — Knowledge, truth, justification, skepticism, perception
;;;;
;;;; Covers theories of knowledge and justified belief, theories of truth,
;;;; skeptical challenges, and the epistemology of perception.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; Knowledge theories
;;; ===========================================================================

(defnode *justified-true-belief* knowledge-theory
  :name "Justified true belief (JTB)"
  :description "The classical analysis of knowledge: S knows that p iff (1) p is true,
(2) S believes that p, and (3) S is justified in believing p. Dates to
Plato's Theaetetus. Challenged by Gettier cases.")

(defnode *gettier-problem* epistemological-concept
  :name "Gettier problem"
  :description "Edmund Gettier (1963) showed that justified true belief is not sufficient
for knowledge. Cases where one has a justified true belief that is only
accidentally true. Spawned decades of attempts to find a fourth condition
or alternative analysis of knowledge.")

(defnode *knowledge-how* epistemological-concept
  :name "Knowledge-how"
  :description "Practical knowledge of how to do something (ride a bike, speak a language),
as opposed to propositional knowledge-that. Ryle argued knowledge-how is not
reducible to knowledge-that. Intellectualists (Stanley & Williamson) disagree.")

(defnode *knowledge-by-acquaintance* epistemological-concept
  :name "Knowledge by acquaintance"
  :description "Direct, non-inferential awareness of something. Russell distinguished
knowledge by acquaintance (of sense data, universals) from knowledge by
description. I am acquainted with my own experiences directly.")

(defnode *propositional-knowledge* epistemological-concept
  :name "Propositional knowledge"
  :description "Knowledge that something is the case: knowledge-that. The central concern
of epistemology. Expressed by sentences of the form 'S knows that p.'
Analyzed in terms of truth, belief, and some epistemic status.")

(defnode *epistemic-closure* epistemological-concept
  :name "Epistemic closure"
  :description "If S knows p and knows that p entails q, then S knows (or is in a position
to know) q. Closure under known entailment. Challenged by sensitivity
theorists (Nozick) and some contextualists. Central to skeptical arguments.")

;;; ===========================================================================
;;; Truth theories
;;; ===========================================================================

(defnode *correspondence-theory* truth-theory
  :name "Correspondence theory of truth"
  :description "A proposition is true iff it corresponds to a fact or state of affairs in the
world. The most intuitive theory of truth. Aristotle: 'To say of what is
that it is, and of what is not that it is not, is true.' Faces the problem
of specifying the correspondence relation.")

(defnode *coherence-theory-truth* truth-theory
  :name "Coherence theory of truth"
  :description "A belief is true iff it coheres with a system of beliefs. Truth is a matter
of fitting into a coherent web of beliefs. Associated with Bradley, Blanshard,
and some anti-realists. Criticized: a coherent set of beliefs could be
entirely fictional.")

(defnode *pragmatic-theory-truth* truth-theory
  :name "Pragmatic theory of truth"
  :description "Truth is what works in practice, what is useful or what would be agreed upon
in the long run of inquiry. James: 'The true is the name of whatever proves
itself to be good in the way of belief.' Peirce: truth is the ideal limit
of inquiry.")

(defnode *deflationary-theory* truth-theory
  :name "Deflationary theory of truth"
  :description "The truth predicate is not a substantial property but a device of
disquotation or generalization. 'Snow is white' is true iff snow is white.
Ramsey, Quine, Horwich. Truth is not a deep metaphysical notion but a
logical device.")

(defnode *truth-maker-theory* truth-theory
  :name "Truthmaker theory"
  :description "For every truth, there is something in the world that makes it true.
Truthmakers are entities (facts, states of affairs, tropes) whose existence
necessitates the truth. Armstrong's truthmaker principle. Connects truth
to ontology.")

(defnode *semantic-theory-truth* truth-theory
  :name "Semantic theory of truth"
  :description "Tarski's formal definition: a sentence is true in a language L iff it
satisfies Tarski's Convention T. 'Snow is white' is true in English iff
snow is white. Provides a rigorous, formally adequate truth definition
for formalized languages.")

;;; ===========================================================================
;;; Justification theories
;;; ===========================================================================

(defnode *foundationalism* justification-theory
  :name "Foundationalism"
  :description "Justified beliefs form a structure with basic (foundational) beliefs that
do not depend on other beliefs for their justification, and non-basic beliefs
justified by inference from basic ones. Descartes, classical empiricists.
The regress of justification terminates in self-evident or incorrigible beliefs.")

(defnode *coherentism-justification* justification-theory
  :name "Coherentism (justification)"
  :description "Justification is a matter of mutual support among beliefs in a coherent
system. No foundational beliefs; justification is holistic. The web of belief.
BonJour, Lehrer. Faces the isolation objection: a coherent system could be
detached from reality.")

(defnode *infinitism* justification-theory
  :name "Infinitism"
  :description "The chain of reasons never terminates and never circles back. Justification
requires an infinite, non-repeating chain of reasons. Peter Klein. Addresses
the regress problem by denying both foundationalism and coherentism.")

(defnode *reliabilism* knowledge-theory
  :name "Reliabilism"
  :description "A belief is justified iff it is produced by a reliable cognitive process,
one that tends to produce true beliefs. Goldman's process reliabilism.
Externalist: the agent need not have access to the reliability of the process.
Faces the generality problem.")

(defnode *evidentialism* justification-theory
  :name "Evidentialism"
  :description "A belief is justified iff it fits the evidence available to the subject.
Feldman and Conee. Internalist: justification depends on the subject's
internal evidence. Closely related to foundationalism.")

(defnode *virtue-epistemology* knowledge-theory
  :name "Virtue epistemology"
  :description "Knowledge or justified belief results from the exercise of intellectual virtues:
intellectual courage, open-mindedness, thoroughness. Sosa, Zagzebski, Greco.
Knowledge is true belief arising from intellectual virtue.")

(defnode *epistemic-internalism* epistemological-concept
  :name "Epistemic internalism"
  :description "Justification depends only on factors internal to the subject's perspective:
evidence, reasons, mental states the subject can access through reflection.
Associated with foundationalism and evidentialism.")

(defnode *epistemic-externalism* epistemological-concept
  :name "Epistemic externalism"
  :description "Justification can depend on factors external to the subject's perspective:
reliability of cognitive processes, proper functioning, truth-tracking.
Associated with reliabilism and proper functionalism.")

;;; ===========================================================================
;;; Skepticism
;;; ===========================================================================

(defnode *cartesian-skepticism* skeptical-position
  :name "Cartesian skepticism"
  :description "Descartes' method of doubt: an evil demon could be deceiving us about
everything. We cannot rule out radical deception, so we cannot know anything
about the external world. The cogito ('I think therefore I am') is the
one indubitable truth.")

(defnode *humean-skepticism* skeptical-position
  :name "Humean skepticism"
  :description "Hume's skepticism about induction, causation, and the external world.
We cannot rationally justify induction: the future need not resemble the past.
Causation is just constant conjunction. Custom and habit, not reason,
ground our beliefs.")

(defnode *pyrrhonian-skepticism* skeptical-position
  :name "Pyrrhonian skepticism"
  :description "Ancient skeptical tradition: for every argument there is an equally strong
counter-argument, so we should suspend judgment (epoché) about all non-evident
matters. The result is tranquility (ataraxia). Sextus Empiricus.")

(defnode *brain-in-a-vat* skeptical-position
  :name "Brain in a vat"
  :description "Modern version of Descartes' demon: you might be a brain in a vat receiving
simulated sensory inputs. You cannot tell the difference between being
embodied and being a brain in a vat. Putnam's semantic externalist response
argues the hypothesis is self-refuting.")

(defnode *external-world-skepticism* skeptical-position
  :name "External world skepticism"
  :description "The view that we cannot have knowledge of the external world. Our evidence
(sense experiences) is compatible with both the existence and non-existence
of an external world. We are trapped behind the veil of perception.")

(defnode *inductive-skepticism* skeptical-position
  :name "Inductive skepticism"
  :description "Hume's problem of induction: we cannot rationally justify the inference from
observed regularities to unobserved cases. The uniformity of nature is not
provable a priori or empirically without circularity. Goodman's new riddle
of induction (grue) deepens the problem.")

;;; ===========================================================================
;;; Perception
;;; ===========================================================================

(defnode *naive-realism-perception* epistemological-concept
  :name "Naive (direct) realism"
  :description "In veridical perception we are directly aware of mind-independent objects
and their properties. Perception is relational: the perceiver stands in a
direct relation to the external object. No intermediary representations.")

(defnode *representationalism* epistemological-concept
  :name "Representationalism"
  :description "Perception involves mental representations of external objects. We perceive
the world indirectly, through our representations. The content of perception
represents how the world is. Dominant in philosophy of mind and cognitive science.")

(defnode *phenomenalism* epistemological-concept
  :name "Phenomenalism"
  :description "Physical objects are logical constructions out of actual and possible sense
experiences. To say the table exists is to say that certain sense experiences
would occur under certain conditions. Mill, Ayer. Largely abandoned
due to translation difficulties.")

(defnode *disjunctivism* epistemological-concept
  :name "Disjunctivism"
  :description "Veridical perceptions and hallucinations are fundamentally different kinds
of mental states, not variations of a common type. In veridical perception
we are directly aware of objects; hallucination is a different kind of
state altogether. McDowell, Martin.")

(defnode *sense-data-theory* epistemological-concept
  :name "Sense-data theory"
  :description "In perception we are immediately aware of sense data: private, mental objects
that possess the sensory qualities they appear to have. External objects are
inferred from sense data. Russell, Price, Ayer. Criticized by Austin and
contemporary direct realists.")

;;; ===========================================================================
;;; A priori / A posteriori and analytic / synthetic
;;; ===========================================================================

(defnode *a-priori-knowledge* epistemological-concept
  :name "A priori knowledge"
  :description "Knowledge that can be acquired independently of experience. Known through
reason alone. Examples: mathematical truths, logical truths, definitions.
Kant distinguished a priori from a posteriori and asked how synthetic a priori
knowledge is possible.")

(defnode *a-posteriori-knowledge* epistemological-concept
  :name "A posteriori knowledge"
  :description "Knowledge that depends on experience for its justification. Empirical
knowledge. Examples: 'Water boils at 100°C,' 'The cat is on the mat.'
Most of our knowledge of the world is a posteriori.")

(defnode *analytic-synthetic-distinction* epistemological-concept
  :name "Analytic-synthetic distinction"
  :description "Analytic truths are true by virtue of meaning ('All bachelors are unmarried');
synthetic truths are true by virtue of how the world is ('The cat is on the mat').
Kant's distinction. Quine's 'Two Dogmas of Empiricism' (1951) challenged the
distinction, arguing no sharp line exists.")

(defnode *quine-two-dogmas* epistemological-concept
  :name "Two Dogmas of Empiricism"
  :description "Quine's influential 1951 paper attacking (1) the analytic-synthetic distinction
and (2) reductionism (each statement has its own empirical content). Instead,
our beliefs face the tribunal of experience as a corporate body.
Confirmational holism. Transformed 20th-century epistemology.")
