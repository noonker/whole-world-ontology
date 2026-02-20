;;;; philosophy-of-science.lisp — Demarcation, paradigms, realism/anti-realism,
;;;;   explanation, reduction, emergence, values in science
;;;;
;;;; Covers the major debates in philosophy of science: what distinguishes
;;;; science from non-science, the structure of scientific theories, scientific
;;;; explanation, and the role of values in science.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; Demarcation
;;; ===========================================================================

(defnode *falsifiability* demarcation-criterion
  :name "Falsifiability"
  :description "Popper's criterion: a theory is scientific iff it makes predictions that could
in principle be shown false. Science proceeds by bold conjectures and
refutations. Pseudoscience (astrology, psychoanalysis) immunizes itself
against refutation. The cornerstone of Popper's philosophy of science.")

(defnode *verification-principle* demarcation-criterion
  :name "Verification principle"
  :description "A statement is meaningful iff it is empirically verifiable or analytically
true. The logical positivists' criterion. Metaphysics is meaningless.
Ayer's Language, Truth and Logic (1936). Abandoned because the principle
is neither verifiable nor analytic (self-refuting).")

(defnode *paradigm-shift* philosophy-of-science-concept
  :name "Paradigm shift"
  :description "Kuhn's concept: normal science operates within a paradigm until anomalies
accumulate and a revolutionary paradigm shift occurs. The new paradigm is
incommensurable with the old. Copernican revolution, quantum mechanics.
The Structure of Scientific Revolutions (1962).")

(defnode *research-programme* demarcation-criterion
  :name "Research programme"
  :description "Lakatos's methodology: science consists of research programmes with a hard
core (unfalsifiable) and a protective belt (auxiliary hypotheses). Progressive
programmes make novel predictions; degenerating ones only accommodate.
Mediates between Popper and Kuhn.")

(defnode *demarcation-problem* philosophy-of-science-concept
  :name "Demarcation problem"
  :description "The problem of distinguishing science from non-science and pseudoscience.
No single criterion (falsifiability, verifiability) has proven adequate.
Laudan declared the problem dead; others disagree. Multiple criteria may
be needed.")

;;; ===========================================================================
;;; Realism debates
;;; ===========================================================================

(defnode *scientific-realism* scientific-realism-position
  :name "Scientific realism"
  :description "Mature scientific theories are approximately true descriptions of the world,
including unobservable entities. Electrons really exist. The no-miracles
argument: the success of science would be miraculous if theories weren't
approximately true. Boyd, Psillos.")

(defnode *scientific-anti-realism* scientific-realism-position
  :name "Scientific anti-realism"
  :description "We cannot know whether scientific theories truly describe unobservable
reality. Science is empirically adequate without necessarily being true
about unobservables. Includes instrumentalism, constructive empiricism,
and structural realism.")

(defnode *instrumentalism* scientific-realism-position
  :name "Instrumentalism"
  :description "Scientific theories are instruments for predicting observations, not
descriptions of reality. Theoretical terms ('electron') are useful fictions.
Only observational statements are true or false. Duhem, later Carnap.
Pragmatic attitude toward theories.")

(defnode *constructive-empiricism* scientific-realism-position
  :name "Constructive empiricism"
  :description "Van Fraassen: science aims to produce empirically adequate theories (true
about observables), not true theories about unobservables. We should believe
theories are empirically adequate, not that they are true. The observable/
unobservable distinction is crucial.")

(defnode *structural-realism* scientific-realism-position
  :name "Structural realism"
  :description "What is preserved across theory change is mathematical structure, not the
nature of entities. Worrall: the equations survive revolution. Epistemic
structural realism: we can only know structure. Ontic structural realism:
structure is all there is.")

(defnode *entity-realism* scientific-realism-position
  :name "Entity realism"
  :description "We should be realists about entities we can manipulate, even if we are
anti-realists about theories. Hacking: 'if you can spray them, they are
real.' Experimental practice gives stronger grounds for belief than
theoretical success.")

(defnode *no-miracles-argument* philosophy-of-science-concept
  :name "No-miracles argument"
  :description "The best explanation for the success of science is that scientific theories
are approximately true. It would be a miracle if theories that were wholly
false made such accurate predictions. Putnam, Boyd. The strongest argument
for scientific realism.")

(defnode *pessimistic-meta-induction* philosophy-of-science-concept
  :name "Pessimistic meta-induction"
  :description "Most successful past scientific theories (phlogiston, caloric, ether) were
false. By induction, our current theories are probably false too. Laudan's
confutation of convergent realism. The strongest argument against scientific
realism.")

;;; ===========================================================================
;;; Explanation
;;; ===========================================================================

(defnode *deductive-nomological-model* explanation-model
  :name "Deductive-nomological (D-N) model"
  :description "Hempel's covering law model: to explain an event is to show it follows
deductively from general laws and initial conditions. Scientific explanation
is a deductive argument. Faces counterexamples: flagpole/shadow, barometer/
storm.")

(defnode *causal-explanation* explanation-model
  :name "Causal explanation"
  :description "To explain an event is to cite its causes. Salmon: causal-mechanical
explanation traces the causal processes and interactions leading to the event.
Woodward: counterfactual-interventionist causation. Avoids many problems
of the D-N model.")

(defnode *unification-model* explanation-model
  :name "Unification model of explanation"
  :description "Explanation consists in unifying diverse phenomena under a common theoretical
framework. Friedman, Kitcher: the best explanation uses the fewest argument
patterns to derive the most conclusions. Newton unified terrestrial and
celestial mechanics.")

(defnode *inference-to-best-explanation* philosophy-of-science-concept
  :name "Inference to the best explanation"
  :description "Abductive reasoning: given the evidence, we should believe the hypothesis
that best explains it. Lipton: the best explanation is the loveliest
(most understanding) not just the likeliest. Harman. Used to argue for
scientific realism.")

(defnode *mechanistic-explanation* explanation-model
  :name "Mechanistic explanation"
  :description "To explain a phenomenon is to describe the mechanism that produces it.
A mechanism is an organized set of entities and activities that produce
regular changes. Machamer, Darden, Craver. Prominent in biology and
neuroscience.")

;;; ===========================================================================
;;; Reduction and emergence
;;; ===========================================================================

(defnode *reductionism* philosophy-of-science-concept
  :name "Reductionism"
  :description "Higher-level theories can in principle be reduced to lower-level theories.
Nagel: inter-theoretic reduction via bridge laws. Chemistry reduces to
physics, biology to chemistry. Strong reductionism is widely contested.
Contrasts with emergentism.")

(defnode *emergentism* philosophy-of-science-concept
  :name "Emergentism"
  :description "Higher-level properties and laws emerge from lower-level processes but are
not reducible to or predictable from them. Consciousness, life, social facts.
Strong emergence: ontologically novel. Weak emergence: surprising but
in principle deducible from lower-level facts.")

(defnode *supervenience* philosophy-of-science-concept
  :name "Supervenience"
  :description "A set of properties A supervenes on a set B iff no two things can differ
in A-properties without differing in B-properties. 'No A-difference without
a B-difference.' Kim. Mental supervenes on physical. Weaker than identity
or reduction.")

(defnode *multiple-realizability-science* philosophy-of-science-concept
  :name "Multiple realizability (science)"
  :description "The same higher-level property or kind can be realized by different lower-level
mechanisms. Temperature in gas vs. solid, gene in DNA vs. RNA world.
Argument against strong reductionism. Putnam, Fodor.")

(defnode *laws-of-nature* philosophy-of-science-concept
  :name "Laws of nature"
  :description "What distinguishes genuine laws from accidental regularities? Regularity
theory: laws are cosmic regularities. Necessitarian theory: laws express
natural necessities. Best-system theory (Lewis): laws are axioms of the
best systematization of all facts.")

(defnode *natural-kinds* philosophy-of-science-concept
  :name "Natural kinds"
  :description "Categories that 'carve nature at its joints': electrons, gold, water, species.
Natural kinds support inductive generalizations and figure in laws of nature.
Kripke and Putnam: natural kind terms are rigid designators. Debates on
whether species or races are natural kinds.")

(defnode *underdetermination* philosophy-of-science-concept
  :name "Underdetermination"
  :description "Theory is underdetermined by evidence: for any body of evidence, multiple
incompatible theories are consistent with it. Duhem-Quine thesis: no
hypothesis can be tested in isolation; auxiliary hypotheses are always
involved. Challenges simple falsification.")

(defnode *theory-ladenness* philosophy-of-science-concept
  :name "Theory-ladenness of observation"
  :description "All observation is theory-laden: what we see is influenced by our theoretical
commitments. There is no neutral observation language. Hanson: 'seeing as.'
Kuhn: scientists in different paradigms see different things.
Challenges the empiricist foundation of science.")

;;; ===========================================================================
;;; Values in science
;;; ===========================================================================

(defnode *value-free-ideal* philosophy-of-science-concept
  :name "Value-free ideal"
  :description "The ideal that science should be free of social, political, and moral values.
Only epistemic (cognitive) values are legitimate: simplicity, explanatory
power, predictive accuracy. Weber's value-freedom. Challenged by Longino,
Douglas, and feminist epistemologists.")

(defnode *feminist-epistemology* philosophy-of-science-concept
  :name "Feminist epistemology"
  :description "Gender has epistemically relevant effects on knowledge production. Standpoint
theory: marginalized perspectives can provide epistemic advantages. Harding,
Haraway, Longino. Challenges the view from nowhere. Science is socially
situated.")

(defnode *social-epistemology* philosophy-of-science-concept
  :name "Social epistemology"
  :description "The study of social dimensions of knowledge and inquiry. How do social
structures, institutions, and practices affect knowledge production?
Testimony, trust, peer disagreement, group epistemology. Goldman,
Longino, Kitcher.")

(defnode *scientific-revolution-concept* philosophy-of-science-concept
  :name "Scientific revolution"
  :description "Kuhn's concept of a fundamental shift in the governing paradigm of science.
Anomalies accumulate, crisis ensues, a new paradigm emerges that is
incommensurable with the old. Examples: Copernican, Newtonian, Einsteinian,
quantum revolutions.")
