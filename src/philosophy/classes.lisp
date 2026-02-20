;;;; classes.lisp — CLOS class hierarchy for the philosophy domain
;;;;
;;;; The class hierarchy encodes the primary taxonomic (is-a) relationships.
;;;; Additional cross-cutting relationships are captured as edges in
;;;; relationships.lisp.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; METAPHYSICS hierarchy
;;; ===========================================================================

(defclass metaphysical-concept (ontology-node) ()
  (:documentation "A general concept in metaphysics."))

(defclass ontological-position (ontology-node) ()
  (:documentation "A position on what exists: realism, nominalism, idealism, etc."))

(defclass substance-theory (ontology-node) ()
  (:documentation "A theory about the fundamental nature of substance: monism, dualism, pluralism."))

(defclass causation-theory (ontology-node) ()
  (:documentation "A theory of causation: regularity, counterfactual, process, agency."))

(defclass identity-theory-metaph (ontology-node) ()
  (:documentation "A theory of identity and persistence through time."))

(defclass temporal-concept (ontology-node) ()
  (:documentation "A concept about the nature of time: presentism, eternalism, A/B-theory."))

;;; ===========================================================================
;;; EPISTEMOLOGY hierarchy
;;; ===========================================================================

(defclass epistemological-concept (ontology-node) ()
  (:documentation "A general concept in epistemology."))

(defclass knowledge-theory (ontology-node) ()
  (:documentation "A theory of knowledge: JTB, reliabilism, virtue epistemology."))

(defclass truth-theory (ontology-node) ()
  (:documentation "A theory of truth: correspondence, coherence, pragmatic, deflationary."))

(defclass justification-theory (ontology-node) ()
  (:documentation "A theory of epistemic justification: foundationalism, coherentism, infinitism."))

(defclass skeptical-position (ontology-node) ()
  (:documentation "A skeptical philosophical position: Cartesian, Humean, Pyrrhonian."))

;;; ===========================================================================
;;; ETHICS hierarchy
;;; ===========================================================================

(defclass ethical-theory (ontology-node) ()
  (:documentation "A general theory in ethics."))

(defclass normative-framework (ontology-node) ()
  (:documentation "A normative ethical framework: consequentialism, deontology, virtue ethics."))

(defclass metaethical-position (ontology-node) ()
  (:documentation "A metaethical position on the nature of moral facts and properties."))

(defclass applied-ethics-topic (ontology-node) ()
  (:documentation "A topic in applied ethics: bioethics, environmental ethics, technology ethics."))

(defclass moral-concept (ontology-node) ()
  (:documentation "A fundamental moral concept: rights, duties, virtues, consequences."))

;;; ===========================================================================
;;; PHILOSOPHY OF MIND hierarchy
;;; ===========================================================================

(defclass mind-concept (ontology-node) ()
  (:documentation "A general concept in philosophy of mind."))

(defclass consciousness-theory (ontology-node) ()
  (:documentation "A theory of consciousness: dualism, physicalism, functionalism, panpsychism."))

(defclass mental-state-type (ontology-node) ()
  (:documentation "A type of mental state: belief, desire, intention, perception, qualia."))

(defclass mind-body-position (ontology-node) ()
  (:documentation "A position on the mind-body problem: substance dualism, identity theory, etc."))

;;; ===========================================================================
;;; AESTHETICS hierarchy
;;; ===========================================================================

(defclass aesthetic-concept (ontology-node) ()
  (:documentation "A general concept in aesthetics."))

(defclass art-theory (ontology-node) ()
  (:documentation "A theory of art: expression, formalism, institutional, mimesis."))

(defclass aesthetic-category (ontology-node) ()
  (:documentation "An aesthetic category: beauty, sublime, tragic, comic, grotesque."))

;;; ===========================================================================
;;; PHILOSOPHY OF SCIENCE hierarchy
;;; ===========================================================================

(defclass philosophy-of-science-concept (ontology-node) ()
  (:documentation "A general concept in philosophy of science."))

(defclass scientific-realism-position (ontology-node) ()
  (:documentation "A position on scientific realism: realism, instrumentalism, constructive empiricism."))

(defclass explanation-model (ontology-node) ()
  (:documentation "A model of scientific explanation: D-N, causal, unification, pragmatic."))

(defclass demarcation-criterion (ontology-node) ()
  (:documentation "A criterion for demarcating science from non-science."))

;;; ===========================================================================
;;; PHILOSOPHY OF LANGUAGE hierarchy
;;; ===========================================================================

(defclass language-philosophy-concept (ontology-node) ()
  (:documentation "A general concept in philosophy of language."))

(defclass meaning-theory (ontology-node) ()
  (:documentation "A theory of meaning: referential, use theory, possible worlds semantics."))

(defclass reference-theory (ontology-node) ()
  (:documentation "A theory of reference: description theory, causal-historical, direct reference."))

;;; ===========================================================================
;;; POLITICAL PHILOSOPHY hierarchy
;;; ===========================================================================

(defclass political-concept (ontology-node) ()
  (:documentation "A general concept in political philosophy."))

(defclass justice-theory (ontology-node) ()
  (:documentation "A theory of justice: distributive, procedural, restorative."))

(defclass political-system-type (ontology-node) ()
  (:documentation "A type of political system: democracy, authoritarianism, anarchism."))

(defclass social-contract-theory (ontology-node) ()
  (:documentation "A social contract theory: Hobbesian, Lockean, Rousseauian, Rawlsian."))

;;; ===========================================================================
;;; LOGIC & REASONING hierarchy
;;; ===========================================================================

(defclass philosophical-logic-concept (ontology-node) ()
  (:documentation "A concept in philosophical logic: non-classical logics, philosophical aspects of logic."))

(defclass fallacy-type (ontology-node) ()
  (:documentation "A type of logical fallacy: formal or informal."))

(defclass paradox (ontology-node) ()
  (:documentation "A logical, semantic, or epistemic paradox."))

(defclass argument-form (ontology-node) ()
  (:documentation "A form of argument: deduction, induction, abduction, analogy."))

;;; ===========================================================================
;;; TRADITIONS hierarchy
;;; ===========================================================================

(defclass philosophical-tradition (ontology-node) ()
  (:documentation "A major historical or cultural philosophical tradition."))

(defclass philosophical-movement (ontology-node) ()
  (:documentation "A specific intellectual movement within philosophy."))
