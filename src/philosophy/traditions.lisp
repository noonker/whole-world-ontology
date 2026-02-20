;;;; traditions.lisp — Major philosophical traditions and movements
;;;;   (ancient through contemporary)
;;;;
;;;; Covers the major schools and movements in the Western philosophical
;;;; tradition from antiquity to the present.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; Ancient philosophy
;;; ===========================================================================

(defnode *platonism* philosophical-tradition
  :name "Platonism"
  :description "Plato's philosophy: the Theory of Forms (eternal, perfect, abstract entities),
the divided line, the allegory of the cave. Knowledge is recollection.
The soul is immortal and tripartite. The philosopher-king should rule.
The most influential philosophical tradition in Western history.")

(defnode *aristotelianism* philosophical-tradition
  :name "Aristotelianism"
  :description "Aristotle's philosophy: empirical investigation, logic (syllogism),
hylomorphism, the four causes, virtue ethics, eudaimonia, the unmoved mover.
Forms are in things, not separate. The Organon, Metaphysics, Nicomachean
Ethics, Politics. Dominated medieval philosophy.")

(defnode *stoicism* philosophical-tradition
  :name "Stoicism"
  :description "Hellenistic school: virtue is the only good, external things are indifferent.
Live according to nature and reason. Apatheia: freedom from destructive
passions. The Stoic sage. Zeno, Epictetus, Seneca, Marcus Aurelius.
Cosmopolitanism and universal reason.")

(defnode *epicureanism* philosophical-tradition
  :name "Epicureanism"
  :description "Epicurus' philosophy: pleasure (ataraxia, freedom from anxiety) is the highest
good. Atomic materialism (from Democritus). The gods do not intervene.
Death is nothing to us. Simple pleasures, friendship, and philosophical
contemplation. The Garden.")

(defnode *skepticism-ancient* philosophical-tradition
  :name "Ancient skepticism"
  :description "Two main schools: Academic skepticism (Arcesilaus, Carneades) argued nothing
can be known with certainty. Pyrrhonian skepticism (Pyrrho, Sextus Empiricus)
prescribed suspension of judgment (epoché) about all non-evident matters,
leading to tranquility (ataraxia).")

(defnode *neoplatonism* philosophical-tradition
  :name "Neoplatonism"
  :description "Plotinus' elaboration of Plato: reality emanates from the One (the Good),
through Nous (Intellect) and Psyche (Soul) down to matter. Return to the
One through contemplation. The Enneads. Hugely influential on Christian,
Islamic, and Jewish theology.")

(defnode *pre-socratics* philosophical-tradition
  :name "Pre-Socratics"
  :description "The first Western philosophers (6th-5th century BCE). Thales: all is water.
Heraclitus: all is flux, logos. Parmenides: change is illusion, being is one.
Democritus: atoms and void. Pythagoras: number is the principle of all things.
The beginning of rational inquiry into nature.")

;;; ===========================================================================
;;; Medieval philosophy
;;; ===========================================================================

(defnode *scholasticism* philosophical-tradition
  :name "Scholasticism"
  :description "Medieval philosophical method combining Aristotelian logic with Christian
theology. Systematic dialectical reasoning. The great Summae. University
tradition. Emphasized rigorous argumentation and commentary on authoritative
texts. Abelard, Albert, Aquinas, Scotus, Ockham.")

(defnode *thomism* philosophical-tradition
  :name "Thomism"
  :description "Thomas Aquinas' synthesis of Aristotelian philosophy and Christian theology.
Five Ways (arguments for God's existence). Natural law ethics. The analogy of
being. Substance and accidents in the Eucharist. Official philosophy of the
Catholic Church. Revival in neo-Thomism.")

(defnode *augustinianism* philosophical-tradition
  :name "Augustinianism"
  :description "Augustine of Hippo's philosophy: divine illumination, original sin, free will
and grace, the City of God vs. the City of Man. Platonic/Neoplatonic
influences. Introspection and subjectivity. 'I doubt, therefore I am'
(anticipating Descartes). Dominant in early medieval period.")

(defnode *averroism* philosophical-tradition
  :name "Averroism"
  :description "Averroes (Ibn Rushd): the greatest medieval commentator on Aristotle.
The unity of the intellect: all humans share one active intellect. Double
truth (attributed): philosophy and religion can reach different truths.
Influenced Latin Averroism (Siger of Brabant) and Aquinas.")

(defnode *nominalism-medieval* philosophical-tradition
  :name "Medieval nominalism"
  :description "Ockham and others: only individual particulars exist; universals are merely
names or mental concepts. Ockham's razor: do not multiply entities beyond
necessity. Against Platonic realism about universals. Prepared the ground
for empiricism and modern science.")

;;; ===========================================================================
;;; Modern philosophy (17th-18th century)
;;; ===========================================================================

(defnode *rationalism-tradition* philosophical-tradition
  :name "Rationalism"
  :description "Knowledge is primarily acquired through reason, not experience. Innate ideas.
Descartes: clear and distinct ideas. Spinoza: geometric method in ethics.
Leibniz: pre-established harmony, monads. Continental rationalism vs.
British empiricism: the great modern divide.")

(defnode *empiricism-tradition* philosophical-tradition
  :name "Empiricism"
  :description "Knowledge derives from sensory experience. No innate ideas: the mind begins
as a blank slate (tabula rasa). Locke: simple ideas from experience combined
by reflection. Berkeley: to be is to be perceived. Hume: impressions and
ideas, skepticism about causation and induction.")

(defnode *german-idealism* philosophical-tradition
  :name "German idealism"
  :description "Post-Kantian philosophical movement. Fichte: the ego posits itself and the
non-ego. Schelling: philosophy of nature, identity of subject and object.
Hegel: absolute idealism, dialectic, Geist (Spirit). The most ambitious
metaphysical system since Aristotle.")

(defnode *transcendental-idealism* philosophical-tradition
  :name "Transcendental idealism"
  :description "Kant's position: we can know appearances (phenomena) but not things in
themselves (noumena). Space and time are forms of intuition, categories
are forms of understanding. The synthetic a priori. The Copernican revolution
in philosophy. Critique of Pure Reason (1781).")

(defnode *british-empiricism* philosophical-tradition
  :name "British empiricism"
  :description "The empiricist tradition in Britain: Locke, Berkeley, Hume. Knowledge comes
from experience. Locke: primary and secondary qualities. Berkeley: idealism.
Hume: radical skepticism about causation, induction, and the self.
Directly influenced logical positivism.")

;;; ===========================================================================
;;; 19th-century philosophy
;;; ===========================================================================

(defnode *utilitarianism-movement* philosophical-movement
  :name "Utilitarianism (movement)"
  :description "The utilitarian movement: Bentham's felicific calculus, Mill's higher and
lower pleasures, Sidgwick's methods of ethics. Social reform movement:
animal welfare, prison reform, women's suffrage. The greatest happiness
principle as a guide to legislation and moral life.")

(defnode *marxism* philosophical-movement
  :name "Marxism"
  :description "Marx and Engels: historical materialism, class struggle, critique of
capitalism, surplus value, alienation, ideology. The mode of production
determines social relations. Philosophy as praxis: 'The philosophers have
only interpreted the world; the point is to change it.'")

(defnode *pragmatism* philosophical-tradition
  :name "Pragmatism"
  :description "American philosophical tradition. Peirce: meaning is practical consequences.
James: truth is what works. Dewey: inquiry as problem-solving, democracy
as a way of life. Anti-foundationalist, fallibilist, pluralist. Revived
by Rorty, Putnam, Brandom.")

(defnode *existentialism* philosophical-movement
  :name "Existentialism"
  :description "Existence precedes essence. Individual freedom, choice, and responsibility.
Kierkegaard: the leap of faith, anxiety. Heidegger: being-in-the-world,
Dasein. Sartre: radical freedom, bad faith. de Beauvoir: the ethics of
ambiguity, feminist existentialism. Camus: the absurd.")

(defnode *phenomenology-tradition* philosophical-tradition
  :name "Phenomenology"
  :description "Husserl's 'to the things themselves': rigorous description of the structures
of conscious experience. Intentionality, epoché (bracketing), eidetic
reduction, the lifeworld. Heidegger, Merleau-Ponty, Sartre extended it
into existential and embodied directions.")

(defnode *nihilism* philosophical-movement
  :name "Nihilism"
  :description "The view that life, the world, or morality has no objective meaning, purpose,
or value. Nietzsche diagnosed nihilism as the consequence of the 'death of
God.' Passive nihilism (despair) vs. active nihilism (creative destruction).
The challenge of meaninglessness.")

;;; ===========================================================================
;;; 20th-21st-century philosophy
;;; ===========================================================================

(defnode *analytic-philosophy* philosophical-tradition
  :name "Analytic philosophy"
  :description "Dominant tradition in Anglophone philosophy. Emphasis on clarity, logical
analysis, and argument. Frege, Russell, Wittgenstein (early), Moore, Carnap.
The linguistic turn: philosophical problems are problems about language.
Formal logic as a philosophical tool.")

(defnode *continental-philosophy* philosophical-tradition
  :name "Continental philosophy"
  :description "Broad tradition in European (especially French and German) philosophy.
Phenomenology, existentialism, hermeneutics, critical theory, post-
structuralism, deconstruction. Less emphasis on formal logic, more on
historical context, lived experience, and social critique.")

(defnode *logical-positivism* philosophical-movement
  :name "Logical positivism"
  :description "Vienna Circle: Schlick, Carnap, Neurath. The verification principle of
meaning. Metaphysics is meaningless. Philosophy is logical analysis of
science. Unity of science. Hugely influential but internally criticized
and largely abandoned. Spawned philosophy of science.")

(defnode *ordinary-language-philosophy* philosophical-movement
  :name "Ordinary language philosophy"
  :description "Oxford school: philosophical problems arise from misuses of ordinary language.
Ryle: category mistakes. Austin: speech act theory. Wittgenstein (later):
philosophical problems dissolve when we attend to how language is actually
used. Anti-theoretic, therapeutic.")

(defnode *post-structuralism* philosophical-movement
  :name "Post-structuralism"
  :description "Goes beyond structuralism's faith in stable structures of meaning. Derrida:
deconstruction, differance, there is nothing outside the text. Foucault:
power/knowledge, genealogy, discourse. Deleuze: difference, rhizome.
Challenges binary oppositions and fixed meaning.")

(defnode *critical-theory* philosophical-movement
  :name "Critical theory"
  :description "Frankfurt School: Horkheimer, Adorno, Marcuse, Habermas. Interdisciplinary
critique of society and culture using Marxist, Freudian, and Weberian ideas.
The Dialectic of Enlightenment. Habermas: communicative rationality,
the public sphere, discourse ethics.")

(defnode *feminist-philosophy* philosophical-movement
  :name "Feminist philosophy"
  :description "Philosophical analysis of gender, sex, and power. De Beauvoir: 'One is not
born, but rather becomes, a woman.' Butler: gender performativity.
Feminist epistemology, ethics of care, feminist political philosophy.
Intersectionality (Crenshaw). Challenges male-centered philosophy.")

(defnode *process-philosophy* philosophical-tradition
  :name "Process philosophy"
  :description "Whitehead's philosophy of organism: reality is composed of processes, not
substances. Actual occasions of experience. God as dipolar. Process theology.
Bergson: creative evolution, duration. Influenced environmental philosophy,
theology, and philosophy of biology.")
