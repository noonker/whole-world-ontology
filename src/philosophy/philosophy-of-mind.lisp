;;;; philosophy-of-mind.lisp — Consciousness, qualia, intentionality,
;;;;   mind-body problem, functionalism, AI philosophy
;;;;
;;;; Covers the hard problem of consciousness, theories of mental states,
;;;; mind-body positions, and philosophical issues around AI.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; Consciousness
;;; ===========================================================================

(defnode *hard-problem-consciousness* mind-concept
  :name "Hard problem of consciousness"
  :description "David Chalmers' (1995) problem: why and how do physical processes give rise to
subjective experience? Even a complete physical account of the brain would
leave unexplained why there is 'something it is like' to be conscious.
The explanatory gap between physics and phenomenal experience.")

(defnode *easy-problems-consciousness* mind-concept
  :name "Easy problems of consciousness"
  :description "Problems of consciousness that are amenable to standard cognitive science:
explaining discrimination, integration of information, reportability,
attention, behavioral control. 'Easy' not because they are simple but
because they require only functional explanation.")

(defnode *phenomenal-consciousness* consciousness-theory
  :name "Phenomenal consciousness"
  :description "The subjective, experiential aspect of consciousness: what it is like to
see red, feel pain, taste chocolate. Qualia. The target of the hard problem.
Contrasted with access consciousness (functional availability of information).")

(defnode *access-consciousness* consciousness-theory
  :name "Access consciousness"
  :description "A mental state is access-conscious if its content is available for reasoning,
verbal report, and behavioral control. Block's distinction from phenomenal
consciousness. A state can be access-conscious without being phenomenally
conscious and vice versa.")

(defnode *higher-order-theories* consciousness-theory
  :name "Higher-order theories of consciousness"
  :description "A mental state is conscious iff the subject has a higher-order representation
of it. Higher-order thought (HOT) theory: Rosenthal. Higher-order perception
(HOP) theory: Lycan. Explains the difference between conscious and
unconscious mental states.")

(defnode *global-workspace-theory* consciousness-theory
  :name "Global workspace theory"
  :description "Consciousness arises when information is broadcast to a global workspace
accessible by many cognitive modules. Baars. Unconscious processes compete
for access; the winner is broadcast globally and becomes conscious.
A cognitive architecture theory.")

(defnode *integrated-information-theory* consciousness-theory
  :name "Integrated information theory (IIT)"
  :description "Consciousness is identical to integrated information (Φ). A system is conscious
to the degree that it integrates information above and beyond its parts.
Tononi. Assigns a precise quantity to consciousness. Implies panpsychism
for systems with non-zero Φ.")

;;; ===========================================================================
;;; Qualia and intentionality
;;; ===========================================================================

(defnode *qualia* mental-state-type
  :name "Qualia"
  :description "The subjective, qualitative properties of conscious experience: the redness
of red, the painfulness of pain. Private, intrinsic, ineffable, directly
apprehensible. Central to the hard problem. Dennett denies their existence;
Chalmers defends it.")

(defnode *inverted-qualia* mind-concept
  :name "Inverted qualia"
  :description "Thought experiment: two people could be functionally identical but have
systematically different qualia (my red looks like your green). If possible,
functionalism fails to capture phenomenal consciousness. Shoemaker,
Block's inverted earth.")

(defnode *absent-qualia* mind-concept
  :name "Absent qualia"
  :description "Thought experiment: could a system be functionally identical to a conscious
being but lack all conscious experience? If so, functionalism fails.
Block's Chinese nation argument: the population of China functionally
organized like a brain would not be conscious.")

(defnode *intentionality* mental-state-type
  :name "Intentionality"
  :description "The 'aboutness' or directedness of mental states. Beliefs are about things,
desires are for things, perceptions are of things. Brentano's thesis:
intentionality is the mark of the mental. How can physical states be about
things? The problem of mental content.")

(defnode *propositional-attitudes* mental-state-type
  :name "Propositional attitudes"
  :description "Mental states that involve a relation to a proposition: believing that p,
desiring that p, fearing that p. Attitudes individuated by their propositional
content and type (belief, desire, etc.). Central to folk psychology.")

(defnode *mental-content* mind-concept
  :name "Mental content"
  :description "What a mental state represents or is about. Narrow content: determined by
intrinsic properties of the thinker. Wide content: determined partly by
environmental and social factors. Putnam's Twin Earth, Burge's arthritis
thought experiments.")

(defnode *narrow-vs-wide-content* mind-concept
  :name "Narrow vs. wide content"
  :description "Narrow content is shared by molecule-for-molecule duplicates (internal).
Wide content depends on the external environment. Putnam: 'meanings ain't
in the head' (Twin Earth). Burge: social environment determines content.
Most contemporary philosophers favor wide content.")

;;; ===========================================================================
;;; Mind-body positions
;;; ===========================================================================

(defnode *substance-dualism-mind* mind-body-position
  :name "Substance dualism (mind)"
  :description "Mind and body are two distinct substances. Descartes: res cogitans (thinking
substance) and res extensa (extended substance). The mind is non-physical.
Faces the interaction problem: how does a non-physical mind cause physical
events?")

(defnode *property-dualism* mind-body-position
  :name "Property dualism"
  :description "There is one kind of substance (physical) but two kinds of properties:
physical and mental. Mental properties (qualia) are not reducible to
physical properties, even though they are properties of physical systems.
Chalmers. Avoids interaction problem of substance dualism.")

(defnode *epiphenomenalism* mind-body-position
  :name "Epiphenomenalism"
  :description "Mental states are caused by physical states but have no causal power
themselves. Consciousness is a by-product of brain activity that does
nothing. Huxley's 'steam whistle.' Problem: if qualia do nothing, why
did they evolve?")

(defnode *identity-theory-mind* mind-body-position
  :name "Identity theory (mind-brain)"
  :description "Mental states are identical to brain states. Pain IS C-fiber firing.
Type identity (Smart, Place): mental types = brain types. Challenged by
multiple realizability: pain in humans, octopi, and aliens presumably
involves different brain states.")

(defnode *functionalism* mind-body-position
  :name "Functionalism"
  :description "Mental states are defined by their functional roles: their causal relations
to inputs, outputs, and other mental states. Pain is whatever plays the
pain role. Putnam, Fodor, Lewis. The dominant theory in philosophy of mind.
Allows multiple realizability.")

(defnode *multiple-realizability* mind-concept
  :name "Multiple realizability"
  :description "The same mental state (e.g., pain) can be realized by different physical
states in different organisms or systems. Putnam's key argument against
type identity theory and for functionalism. Silicon and carbon could both
realize the same mental states.")

(defnode *anomalous-monism* mind-body-position
  :name "Anomalous monism"
  :description "Davidson's view: every mental event is identical to a physical event
(token identity), but there are no strict psychophysical laws (anomalism
of the mental). Mental properties are not reducible to physical properties.
Mental events are causes qua physical events.")

(defnode *eliminative-materialism* mind-body-position
  :name "Eliminative materialism"
  :description "Folk psychology (beliefs, desires, intentions) is a radically false theory
that will be eliminated by mature neuroscience. There are no beliefs or
desires, just as there are no phlogiston or caloric. Churchland and Churchland.")

;;; ===========================================================================
;;; Other minds and AI
;;; ===========================================================================

(defnode *other-minds-problem* mind-concept
  :name "Other minds problem"
  :description "How can I know that other people have minds and conscious experiences?
I only have direct access to my own mind. Argument from analogy: others
behave like me and I have a mind, so they probably do too. Wittgenstein:
the problem dissolves with the private language argument.")

(defnode *philosophical-zombie* mind-concept
  :name "Philosophical zombie"
  :description "A being physically and functionally identical to a conscious being but
with no conscious experience. Chalmers: if zombies are conceivable, they
are metaphysically possible, and physicalism is false. Dennett: zombies
are not even conceivable.")

(defnode *chinese-room-argument* mind-concept
  :name "Chinese room argument"
  :description "Searle's (1980) thought experiment: a person in a room follows rules to
manipulate Chinese symbols without understanding Chinese. Similarly, a
computer running a program does not understand; syntax is not sufficient
for semantics. Against strong AI.")

(defnode *turing-test-philosophy* mind-concept
  :name "Turing test (philosophical)"
  :description "Turing's (1950) proposal: if a machine can fool a human interrogator into
thinking it is human through conversation, it should be considered intelligent.
Behavioral criterion for intelligence. Criticized by Searle (Chinese room),
Block (lookup table), and others.")

(defnode *strong-ai-thesis* mind-concept
  :name "Strong AI thesis"
  :description "A suitably programmed computer literally has a mind: it understands, has
beliefs, and is conscious. The program is not merely simulating thought
but actually thinking. Searle's Chinese room is directed against this.
Contrasts with weak AI.")

(defnode *weak-ai-thesis* mind-concept
  :name "Weak AI thesis"
  :description "Computers can simulate intelligent behavior and are useful tools for studying
the mind, but they do not literally think, understand, or have consciousness.
The computer models thought without being thought. Uncontroversial.")

(defnode *extended-mind-thesis* mind-concept
  :name "Extended mind thesis"
  :description "The mind extends beyond the brain and skull into the environment. A notebook
used regularly for memory is part of one's cognitive system. Clark and
Chalmers (1998). Active externalism. Challenges brain-bound views of mind.")

(defnode *embodied-cognition* mind-concept
  :name "Embodied cognition"
  :description "Cognition depends on having a body and is shaped by the body's interactions
with the world. Against disembodied computation. The body is not merely
an input/output device but constitutively involved in cognitive processes.
Varela, Thompson, Rosch, Dreyfus.")
