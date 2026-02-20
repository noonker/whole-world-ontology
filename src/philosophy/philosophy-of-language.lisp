;;;; philosophy-of-language.lisp — Meaning, reference, speech acts,
;;;;   truth-conditional semantics, pragmatics
;;;;
;;;; Covers theories of meaning and reference, speech act theory, the
;;;; private language argument, and key concepts in philosophical semantics.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; Meaning
;;; ===========================================================================

(defnode *sense-reference-distinction* meaning-theory
  :name "Sense and reference (Frege)"
  :description "Frege's distinction: the reference (Bedeutung) of an expression is the object
it denotes; the sense (Sinn) is the mode of presentation. 'Morning star' and
'Evening star' have the same reference (Venus) but different senses.
Foundation of modern philosophy of language.")

(defnode *use-theory-meaning* meaning-theory
  :name "Use theory of meaning"
  :description "The meaning of a word is its use in the language. Wittgenstein's later
philosophy: meaning is determined by the role a word plays in our language
games and forms of life. Against the idea of meaning as a mental image
or Platonic entity.")

(defnode *truth-conditional-semantics* meaning-theory
  :name "Truth-conditional semantics"
  :description "The meaning of a sentence is its truth conditions: what the world must be like
for the sentence to be true. Davidson: a theory of meaning for a language
takes the form of a Tarskian truth theory. Knowing the meaning of 'Snow is
white' is knowing it is true iff snow is white.")

(defnode *possible-worlds-semantics* meaning-theory
  :name "Possible worlds semantics"
  :description "Meaning is analyzed in terms of possible worlds. The intension of a sentence
is a function from possible worlds to truth values. Modal logic: necessarily p
iff p is true in all possible worlds. Kripke, Lewis. Standard framework for
modal logic and intensional language.")

(defnode *compositionality* language-philosophy-concept
  :name "Compositionality"
  :description "The meaning of a complex expression is determined by the meanings of its parts
and the rules for combining them. Frege's principle. Explains productivity:
we can understand novel sentences. Challenges: idioms, context-sensitivity,
non-compositional meaning.")

(defnode *meaning-holism* language-philosophy-concept
  :name "Meaning holism"
  :description "The meaning of a word or sentence depends on its relations to all other words
and sentences in the language. Quine: no individual statement has its own
empirical content. Davidson: interpretation requires understanding the whole
language. Opposes atomism about meaning.")

(defnode *indeterminacy-of-translation* language-philosophy-concept
  :name "Indeterminacy of translation"
  :description "Quine's thesis: there is no fact of the matter about which of incompatible
translation manuals is correct. 'Gavagai' could mean 'rabbit,' 'undetached
rabbit part,' or 'rabbit stage.' Behavioral evidence underdetermines
meaning. Radical translation.")

;;; ===========================================================================
;;; Reference
;;; ===========================================================================

(defnode *description-theory-reference* reference-theory
  :name "Description theory of reference"
  :description "A name refers to whatever satisfies the associated description. 'Aristotle'
refers to the individual who satisfies 'the teacher of Alexander, author of
the Metaphysics, etc.' Frege, Russell. Challenged by Kripke's modal and
epistemic arguments.")

(defnode *causal-theory-reference* reference-theory
  :name "Causal theory of reference"
  :description "A name refers to an object through a causal chain linking current uses of
the name back to an initial baptism or dubbing. Kripke's causal-historical
theory. Names are rigid designators. Overcomes problems with description
theory.")

(defnode *direct-reference-theory* reference-theory
  :name "Direct reference theory"
  :description "Names and indexicals refer directly to objects without the mediation of
descriptive content. The meaning of a name is just its referent.
Kripke, Kaplan. Singular propositions contain the object itself.
Challenges Frege's sense/reference distinction.")

(defnode *rigid-designator* language-philosophy-concept
  :name "Rigid designator"
  :description "A term that refers to the same object in every possible world in which that
object exists. Kripke: proper names are rigid designators. 'Nixon' refers
to Nixon in all possible worlds. Definite descriptions are typically not
rigid. Central to the new theory of reference.")

(defnode *proper-names-philosophy* language-philosophy-concept
  :name "Proper names"
  :description "The semantic status of proper names. Mill: names denote but do not connote.
Frege: names have both sense and reference. Russell: names are disguised
descriptions. Kripke: names are rigid designators, fixed by causal chains.
One of the most debated topics in philosophy of language.")

(defnode *natural-kind-terms* language-philosophy-concept
  :name "Natural kind terms"
  :description "Terms like 'water,' 'gold,' 'tiger' that refer to natural kinds. Kripke and
Putnam: natural kind terms are rigid designators. 'Water is H2O' is a
necessary a posteriori truth. Twin Earth: meaning isn't in the head.
The essence of water is its microstructure.")

;;; ===========================================================================
;;; Speech acts
;;; ===========================================================================

(defnode *speech-act-theory* language-philosophy-concept
  :name "Speech act theory"
  :description "Austin and Searle: saying something is doing something. Language is not just
for describing the world but for performing actions. Promising, commanding,
asking, asserting are things we do with words. How to Do Things with Words
(Austin, 1962).")

(defnode *locutionary-act* language-philosophy-concept
  :name "Locutionary act"
  :description "The act of uttering a sentence with a particular meaning. The basic act of
saying something: producing sounds and referring to things. 'He said to me,
\"Shoot her.\"' The locutionary act is the meaningful utterance itself.")

(defnode *illocutionary-act* language-philosophy-concept
  :name "Illocutionary act"
  :description "The act performed in saying something: asserting, promising, commanding,
questioning, warning. The force of the utterance. 'He urged me to shoot her.'
Searle's taxonomy: assertives, directives, commissives, expressives,
declarations.")

(defnode *perlocutionary-act* language-philosophy-concept
  :name "Perlocutionary act"
  :description "The act performed by saying something: the effects on the hearer.
Persuading, frightening, amusing, convincing. 'He got me to shoot her.'
Unlike illocutionary acts, perlocutionary effects are not conventionally
tied to the utterance.")

(defnode *performative-utterance* language-philosophy-concept
  :name "Performative utterance"
  :description "An utterance that performs an action rather than describing something.
'I promise to come' makes a promise. 'I name this ship the Queen Elizabeth'
names the ship. Austin's key insight: not all language is descriptive.
Constative vs. performative distinction.")

(defnode *conversational-implicature* language-philosophy-concept
  :name "Conversational implicature"
  :description "Grice: what is communicated goes beyond what is literally said. Cooperative
principle and maxims (quantity, quality, relation, manner). Flouting a maxim
generates an implicature. 'He's a fine friend' (said ironically) implicates
the opposite. Pragmatics vs. semantics.")

;;; ===========================================================================
;;; Other key concepts
;;; ===========================================================================

(defnode *private-language-argument* language-philosophy-concept
  :name "Private language argument"
  :description "Wittgenstein's argument: a language understandable only by a single speaker
is impossible. Language requires public criteria for correctness. One cannot
follow a rule privately. Against the Cartesian idea of a private inner
language. Philosophical Investigations §§243-315.")

(defnode *language-game* language-philosophy-concept
  :name "Language game"
  :description "Wittgenstein's concept: language is embedded in activities ('forms of life').
Different language games (describing, ordering, guessing, telling jokes)
have different rules. The meaning of a word is its role in the language game.
There is no essence of language, only family resemblances.")

(defnode *rule-following* language-philosophy-concept
  :name "Rule following"
  :description "Wittgenstein's paradox: no course of action is determined by a rule, because
every course of action can be made to accord with the rule under some
interpretation. Kripke's skeptical solution: rule-following is a community
practice, not a private mental act.")

(defnode *vagueness-concept* language-philosophy-concept
  :name "Vagueness"
  :description "Many predicates have borderline cases: 'tall,' 'bald,' 'heap.' No sharp
boundary between application and non-application. Sorites paradox arises
from vagueness. Epistemicism (Williamson): there is a sharp boundary but
we can't know it. Supervaluationism, many-valued logic.")

(defnode *sorites-paradox* language-philosophy-concept
  :name "Sorites paradox"
  :description "The paradox of the heap: one grain of sand is not a heap; adding one grain
to a non-heap does not make a heap; therefore, no amount of sand is a heap.
Arises from vagueness. Proposed solutions: epistemicism, supervaluationism,
fuzzy logic, contextualism.")
