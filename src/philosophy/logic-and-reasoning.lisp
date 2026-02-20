;;;; logic-and-reasoning.lisp — Philosophical logic, informal fallacies,
;;;;   argumentation theory, paradoxes
;;;;
;;;; Covers non-classical logics from a philosophical perspective,
;;;; forms of argument, common fallacies, and famous paradoxes.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; Philosophical logic — non-classical logics
;;; ===========================================================================

(defnode *modal-logic-philosophy* philosophical-logic-concept
  :name "Modal logic (philosophical)"
  :description "Logic of necessity and possibility. Box (□) = necessarily, Diamond (◇) =
possibly. Kripke semantics: truth relative to possible worlds. Used in
metaphysics (necessity, essence), epistemology (knowledge), ethics (obligation).
S4, S5 systems.")

(defnode *deontic-logic* philosophical-logic-concept
  :name "Deontic logic"
  :description "Logic of obligation, permission, and prohibition. O(p) = it ought to be
that p. Analogous to modal logic with 'ought' replacing 'necessary.'
Von Wright. Faces paradoxes: Ross's paradox, the gentle murder paradox,
Chisholm's contrary-to-duty paradoxes.")

(defnode *epistemic-logic* philosophical-logic-concept
  :name "Epistemic logic"
  :description "Logic of knowledge and belief. K(p) = the agent knows that p. Hintikka.
Axioms: agents know all logical consequences of their knowledge (logical
omniscience problem). Used in game theory, AI, multi-agent systems.
Dynamic epistemic logic models information change.")

(defnode *temporal-logic* philosophical-logic-concept
  :name "Temporal logic"
  :description "Logic of time and temporal operators. Prior's tense logic: P (it was the case),
F (it will be the case), H (it has always been), G (it will always be).
A-theory formalizations. Used in computer science for verification and in
philosophy for debates about the nature of time.")

(defnode *paraconsistent-logic* philosophical-logic-concept
  :name "Paraconsistent logic"
  :description "A logic in which contradictions do not entail everything (rejection of
explosion/ex falso quodlibet). Allows reasoning in the presence of
contradictions. Da Costa, Priest. Dialetheism: some contradictions are
true. Applications to paradoxes, naive set theory.")

(defnode *intuitionistic-logic* philosophical-logic-concept
  :name "Intuitionistic logic"
  :description "Logic rejecting the law of excluded middle: not every proposition is either
true or false. Truth is constructive proof. Brouwer, Heyting. A proposition
is true only if we have a proof of it. Double negation elimination fails.
Connected to constructive mathematics.")

(defnode *many-valued-logic* philosophical-logic-concept
  :name "Many-valued logic"
  :description "Logics with more than two truth values. Lukasiewicz's three-valued logic:
true, false, indeterminate. Useful for future contingents, vagueness,
quantum logic. Kleene's three-valued logic. Post's many-valued logics.
Challenge to classical bivalence.")

(defnode *fuzzy-logic* philosophical-logic-concept
  :name "Fuzzy logic"
  :description "Logic with continuous truth values between 0 and 1. Zadeh (1965). A person
can be 0.7 tall. Deals with vagueness and gradable predicates. AND = min,
OR = max. Applications in control systems and AI. Philosophical debate
on whether it captures genuine vagueness.")

;;; ===========================================================================
;;; Argumentation
;;; ===========================================================================

(defnode *deductive-argument* argument-form
  :name "Deductive argument"
  :description "An argument whose conclusion follows necessarily from its premises. If the
premises are true, the conclusion must be true. Valid deductive arguments
are truth-preserving. Modus ponens, modus tollens, hypothetical syllogism.
Certainty in exchange for content.")

(defnode *inductive-argument* argument-form
  :name "Inductive argument"
  :description "An argument whose conclusion is supported but not guaranteed by its premises.
From observed instances to general conclusions. Strong inductive arguments
make the conclusion probable. Hume's problem: induction cannot be rationally
justified. The backbone of empirical science.")

(defnode *abductive-argument* argument-form
  :name "Abductive argument"
  :description "Inference to the best explanation. Given evidence, we adopt the hypothesis
that best explains it. Peirce. Used in science, detective work, medical
diagnosis. The best explanation is the one with the greatest explanatory
virtues: simplicity, scope, coherence.")

(defnode *argument-by-analogy* argument-form
  :name "Argument by analogy"
  :description "If two things are similar in known respects, they are probably similar in
further respects. Used in ethics (thought experiments), law (precedent),
and science (models). Strength depends on the relevance of the similarities.
The design argument for God's existence is an analogy.")

(defnode *dialectical-reasoning* argument-form
  :name "Dialectical reasoning"
  :description "Reasoning through dialogue and opposition. Hegel: thesis, antithesis,
synthesis. Plato's dialogues as models of dialectical inquiry. Marxist
dialectics. The process of resolving contradictions to reach higher
understanding.")

(defnode *socratic-method* argument-form
  :name "Socratic method"
  :description "Method of philosophical inquiry through questioning. Socrates' elenchus:
test beliefs by drawing out their implications and contradictions.
The interlocutor discovers their own ignorance. Maieutics: the teacher
as midwife of ideas. Still used in legal and philosophical education.")

;;; ===========================================================================
;;; Fallacies
;;; ===========================================================================

(defnode *ad-hominem* fallacy-type
  :name "Ad hominem"
  :description "Attacking the person making the argument rather than the argument itself.
'You can't trust his argument for vegetarianism because he once ate meat.'
Abusive ad hominem attacks character; tu quoque points out hypocrisy;
circumstantial appeals to bias.")

(defnode *straw-man-fallacy* fallacy-type
  :name "Straw man fallacy"
  :description "Misrepresenting an opponent's argument to make it easier to attack.
Refuting a distorted version of the argument rather than the actual argument.
'Evolutionists claim everything happened by random chance' misrepresents
natural selection.")

(defnode *appeal-to-authority* fallacy-type
  :name "Appeal to authority"
  :description "Citing an authority as evidence for a claim outside their area of expertise,
or treating authority as infallible. A physicist's opinion on ethics is not
authoritative. Not always fallacious: expert testimony in the relevant domain
is legitimate evidence.")

(defnode *false-dilemma* fallacy-type
  :name "False dilemma"
  :description "Presenting only two options when more exist. 'You're either with us or
against us.' Ignores middle ground, compromise, and alternative positions.
Also called false dichotomy or black-and-white thinking.")

(defnode *slippery-slope* fallacy-type
  :name "Slippery slope"
  :description "Arguing that a relatively small first step inevitably leads to a chain of
related (negative) events. 'If we allow X, soon Y and then Z will follow.'
Fallacious when the causal chain is not established. Sometimes legitimate
when the mechanism of escalation is specified.")

(defnode *begging-the-question* fallacy-type
  :name "Begging the question"
  :description "Assuming the conclusion in the premises. The argument is circular: the
conclusion is presupposed by the premises rather than supported by them.
'God exists because the Bible says so, and the Bible is true because it
is the word of God.'")

(defnode *circular-reasoning* fallacy-type
  :name "Circular reasoning"
  :description "Using the conclusion of an argument as a premise. A is true because of B,
and B is true because of A. Closely related to begging the question.
Can be disguised in long chains of reasoning. Foundationalists see this as
the key problem with coherentism.")

(defnode *equivocation* fallacy-type
  :name "Equivocation"
  :description "Using a word with two different meanings in an argument as if it had one
meaning. 'A feather is light. What is light cannot be dark. Therefore a
feather cannot be dark.' The word 'light' shifts meaning. Exploits
lexical ambiguity.")

;;; ===========================================================================
;;; Paradoxes
;;; ===========================================================================

(defnode *liar-paradox* paradox
  :name "Liar paradox"
  :description "'This sentence is false.' If true, then it is false (as it says). If false,
then it is true (since it says it is false). Self-referential paradox.
Motivated Tarski's hierarchy of metalanguages, Kripke's theory of truth,
and paraconsistent logic.")

(defnode *russells-paradox* paradox
  :name "Russell's paradox"
  :description "Consider the set of all sets that do not contain themselves. Does it contain
itself? If yes, then no; if no, then yes. Destroyed naive set theory.
Led to ZFC axioms, type theory, and the foundations crisis. Russell's
letter to Frege (1902).")

(defnode *sorites-paradox-logic* paradox
  :name "Sorites paradox (logic)"
  :description "The paradox of the heap applied to logical reasoning: if removing one grain
from a heap still leaves a heap, then by repeated application, one grain
is a heap. Tests theories of vagueness, fuzzy logic, and the limits of
classical logic. Connected to sorites in philosophy of language.")

(defnode *zenos-paradoxes* paradox
  :name "Zeno's paradoxes"
  :description "Achilles and the tortoise: Achilles can never overtake the tortoise because
he must first reach where the tortoise was, by which time it has moved on.
The dichotomy: to reach a goal one must first reach the halfway point,
ad infinitum. Resolved by calculus (infinite series converging to finite limits).")

(defnode *newcombs-paradox* paradox
  :name "Newcomb's paradox"
  :description "A predictor has placed $1M in a box iff they predicted you would take
only that box. Should you take one box ($1M) or two boxes ($1M + $1K)?
Causal decision theory says two-box; evidential decision theory says
one-box. Tests the foundations of decision theory.")

(defnode *surprise-examination-paradox* paradox
  :name "Surprise examination paradox"
  :description "A teacher announces a surprise exam next week. The students reason: it
cannot be Friday (they would know Thursday night), nor Thursday (knowing
Friday is eliminated), and so on. They conclude no exam is possible.
Then the exam on Wednesday is indeed a surprise. Tests epistemic logic.")
