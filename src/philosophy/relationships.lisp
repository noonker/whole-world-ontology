;;;; relationships.lisp — Philosophy domain relationships (edges) and initialization
;;;;
;;;; All intra-domain edges and cross-domain links to chemistry, biology,
;;;; computation, physics, and mathematics.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; Define philosophy-specific relation types
;;; ===========================================================================

(defun define-philosophy-relations ()
  "Define all relation types specific to the philosophy domain."
  ;; Philosophical response/critique
  (define-relation :responds-to
    :inverse :responded-to-by
    :description "One position or theory is a direct response or critique of another")
  ;; Philosophical grounding
  (define-relation :philosophically-grounds
    :inverse :grounded-in
    :description "One concept provides philosophical foundation for another")
  ;; Thought experiments
  (define-relation :tests-via-thought-experiment
    :inverse :tested-by
    :description "A thought experiment tests or challenges a philosophical theory")
  ;; Tradition membership
  (define-relation :belongs-to-tradition
    :inverse :includes-position
    :description "A philosophical position belongs to a broader tradition")
  ;; Opposition (symmetric)
  (define-relation :opposed-to
    :symmetric t
    :description "Two philosophical positions are fundamentally opposed"))

;;; ===========================================================================
;;; Node registration functions
;;; ===========================================================================

(defun register-all-metaphysics-nodes ()
  "Register all metaphysics nodes."
  (dolist (node (list ;; Ontological positions
                      *metaphysical-realism* *nominalism*
                      *idealism-metaphysical* *materialism-physicalism*
                      *neutral-monism* *trope-theory* *abstract-object-realism*
                      ;; Substance theories
                      *substance-monism* *substance-dualism* *substance-pluralism*
                      *bundle-theory* *substratum-theory* *hylomorphism*
                      ;; Causation
                      *regularity-theory-causation* *counterfactual-causation*
                      *process-causation* *agent-causation*
                      *probabilistic-causation* *causal-determinism*
                      ;; Free will
                      *libertarianism-free-will* *hard-determinism*
                      *compatibilism* *hard-incompatibilism* *frankfurt-cases*
                      ;; Identity and persistence
                      *personal-identity* *psychological-continuity*
                      *bodily-continuity* *four-dimensionalism*
                      *endurantism* *perdurantism* *ship-of-theseus*
                      ;; Time
                      *presentism* *eternalism* *growing-block*
                      *a-theory-time* *b-theory-time* *temporal-parts*))
    (register-node *ontology* node)))

(defun register-all-epistemology-nodes ()
  "Register all epistemology nodes."
  (dolist (node (list ;; Knowledge
                      *justified-true-belief* *gettier-problem*
                      *knowledge-how* *knowledge-by-acquaintance*
                      *propositional-knowledge* *epistemic-closure*
                      ;; Truth theories
                      *correspondence-theory* *coherence-theory-truth*
                      *pragmatic-theory-truth* *deflationary-theory*
                      *truth-maker-theory* *semantic-theory-truth*
                      ;; Justification
                      *foundationalism* *coherentism-justification*
                      *infinitism* *reliabilism* *evidentialism*
                      *virtue-epistemology*
                      *epistemic-internalism* *epistemic-externalism*
                      ;; Skepticism
                      *cartesian-skepticism* *humean-skepticism*
                      *pyrrhonian-skepticism* *brain-in-a-vat*
                      *external-world-skepticism* *inductive-skepticism*
                      ;; Perception
                      *naive-realism-perception* *representationalism*
                      *phenomenalism* *disjunctivism* *sense-data-theory*
                      ;; A priori / a posteriori
                      *a-priori-knowledge* *a-posteriori-knowledge*
                      *analytic-synthetic-distinction* *quine-two-dogmas*))
    (register-node *ontology* node)))

(defun register-all-ethics-nodes ()
  "Register all ethics nodes."
  (dolist (node (list ;; Normative frameworks
                      *utilitarianism* *act-utilitarianism* *rule-utilitarianism*
                      *kantian-deontology* *categorical-imperative*
                      *virtue-ethics* *care-ethics* *contractualism*
                      *divine-command-theory* *natural-law-theory*
                      ;; Metaethics
                      *moral-realism* *moral-anti-realism* *moral-relativism*
                      *error-theory* *expressivism* *quasi-realism*
                      *moral-naturalism* *non-naturalism* *moral-constructivism*
                      ;; Applied ethics
                      *bioethics* *environmental-ethics* *animal-rights-ethics*
                      *technology-ethics* *business-ethics* *medical-ethics*
                      *research-ethics* *just-war-theory*
                      ;; Moral concepts
                      *rights-concept* *duty-concept* *virtue-concept*
                      *moral-responsibility* *moral-luck* *supererogation*
                      *trolley-problem* *is-ought-problem*
                      ;; Moral psychology
                      *moral-intuition* *moral-motivation*
                      *weakness-of-will* *moral-development*))
    (register-node *ontology* node)))

(defun register-all-mind-nodes ()
  "Register all philosophy of mind nodes."
  (dolist (node (list ;; Consciousness
                      *hard-problem-consciousness* *easy-problems-consciousness*
                      *phenomenal-consciousness* *access-consciousness*
                      *higher-order-theories* *global-workspace-theory*
                      *integrated-information-theory*
                      ;; Qualia & intentionality
                      *qualia* *inverted-qualia* *absent-qualia*
                      *intentionality* *propositional-attitudes*
                      *mental-content* *narrow-vs-wide-content*
                      ;; Mind-body positions
                      *substance-dualism-mind* *property-dualism*
                      *epiphenomenalism* *identity-theory-mind*
                      *functionalism* *multiple-realizability*
                      *anomalous-monism* *eliminative-materialism*
                      ;; Other minds & AI
                      *other-minds-problem* *philosophical-zombie*
                      *chinese-room-argument* *turing-test-philosophy*
                      *strong-ai-thesis* *weak-ai-thesis*
                      *extended-mind-thesis* *embodied-cognition*))
    (register-node *ontology* node)))

(defun register-all-aesthetics-nodes ()
  "Register all aesthetics nodes."
  (dolist (node (list ;; Art theories
                      *mimesis-theory* *expression-theory-art*
                      *formalism-art* *institutional-theory-art*
                      *aesthetic-attitude* *anti-essentialism-art*
                      *artworld-concept*
                      ;; Aesthetic categories
                      *beauty-concept* *sublime-concept* *tragic-concept*
                      *comic-concept* *grotesque-concept* *kitsch-concept*
                      ;; Aesthetic experience
                      *aesthetic-experience* *aesthetic-judgment*
                      *taste-concept* *disinterestedness*
                      *aesthetic-properties*
                      ;; Applied aesthetics
                      *philosophy-of-music* *philosophy-of-literature*
                      *philosophy-of-film* *environmental-aesthetics*
                      *everyday-aesthetics*))
    (register-node *ontology* node)))

(defun register-all-philosophy-of-science-nodes ()
  "Register all philosophy of science nodes."
  (dolist (node (list ;; Demarcation
                      *falsifiability* *verification-principle*
                      *paradigm-shift* *research-programme*
                      *demarcation-problem*
                      ;; Realism debates
                      *scientific-realism* *scientific-anti-realism*
                      *instrumentalism* *constructive-empiricism*
                      *structural-realism* *entity-realism*
                      *no-miracles-argument* *pessimistic-meta-induction*
                      ;; Explanation
                      *deductive-nomological-model* *causal-explanation*
                      *unification-model* *inference-to-best-explanation*
                      *mechanistic-explanation*
                      ;; Reduction & emergence
                      *reductionism* *emergentism* *supervenience*
                      *multiple-realizability-science* *laws-of-nature*
                      *natural-kinds* *underdetermination* *theory-ladenness*
                      ;; Values in science
                      *value-free-ideal* *feminist-epistemology*
                      *social-epistemology* *scientific-revolution-concept*))
    (register-node *ontology* node)))

(defun register-all-language-philosophy-nodes ()
  "Register all philosophy of language nodes."
  (dolist (node (list ;; Meaning
                      *sense-reference-distinction* *use-theory-meaning*
                      *truth-conditional-semantics* *possible-worlds-semantics*
                      *compositionality* *meaning-holism*
                      *indeterminacy-of-translation*
                      ;; Reference
                      *description-theory-reference* *causal-theory-reference*
                      *direct-reference-theory* *rigid-designator*
                      *proper-names-philosophy* *natural-kind-terms*
                      ;; Speech acts
                      *speech-act-theory* *locutionary-act*
                      *illocutionary-act* *perlocutionary-act*
                      *performative-utterance* *conversational-implicature*
                      ;; Other
                      *private-language-argument* *language-game*
                      *rule-following* *vagueness-concept* *sorites-paradox*))
    (register-node *ontology* node)))

(defun register-all-political-philosophy-nodes ()
  "Register all political philosophy nodes."
  (dolist (node (list ;; Justice
                      *distributive-justice* *procedural-justice*
                      *restorative-justice* *rawlsian-justice*
                      *veil-of-ignorance* *difference-principle*
                      *justice-as-fairness*
                      ;; Liberty & rights
                      *negative-liberty* *positive-liberty*
                      *natural-rights* *human-rights-philosophy*
                      *civil-liberties* *right-to-privacy*
                      ;; Social contract
                      *hobbesian-contract* *lockean-contract*
                      *rousseauian-contract* *state-of-nature*
                      *general-will*
                      ;; Political systems
                      *liberal-democracy* *republicanism*
                      *libertarianism-political* *socialism-concept*
                      *communism-concept* *anarchism-concept*
                      *communitarianism* *cosmopolitanism*
                      ;; Authority & power
                      *political-authority* *legitimacy-concept*
                      *sovereignty-concept* *civil-disobedience*
                      *political-obligation*))
    (register-node *ontology* node)))

(defun register-all-logic-reasoning-nodes ()
  "Register all logic and reasoning nodes."
  (dolist (node (list ;; Philosophical logic
                      *modal-logic-philosophy* *deontic-logic*
                      *epistemic-logic* *temporal-logic*
                      *paraconsistent-logic* *intuitionistic-logic*
                      *many-valued-logic* *fuzzy-logic*
                      ;; Argumentation
                      *deductive-argument* *inductive-argument*
                      *abductive-argument* *argument-by-analogy*
                      *dialectical-reasoning* *socratic-method*
                      ;; Fallacies
                      *ad-hominem* *straw-man-fallacy*
                      *appeal-to-authority* *false-dilemma*
                      *slippery-slope* *begging-the-question*
                      *circular-reasoning* *equivocation*
                      ;; Paradoxes
                      *liar-paradox* *russells-paradox*
                      *sorites-paradox-logic* *zenos-paradoxes*
                      *newcombs-paradox* *surprise-examination-paradox*))
    (register-node *ontology* node)))

(defun register-all-traditions-nodes ()
  "Register all traditions and movements nodes."
  (dolist (node (list ;; Ancient
                      *platonism* *aristotelianism* *stoicism*
                      *epicureanism* *skepticism-ancient* *neoplatonism*
                      *pre-socratics*
                      ;; Medieval
                      *scholasticism* *thomism* *augustinianism*
                      *averroism* *nominalism-medieval*
                      ;; Modern
                      *rationalism-tradition* *empiricism-tradition*
                      *german-idealism* *transcendental-idealism*
                      *british-empiricism*
                      ;; 19th century
                      *utilitarianism-movement* *marxism*
                      *pragmatism* *existentialism*
                      *phenomenology-tradition* *nihilism*
                      ;; 20th-21st century
                      *analytic-philosophy* *continental-philosophy*
                      *logical-positivism* *ordinary-language-philosophy*
                      *post-structuralism* *critical-theory*
                      *feminist-philosophy* *process-philosophy*))
    (register-node *ontology* node)))

;;; ===========================================================================
;;; Intra-domain relationships: Metaphysics
;;; ===========================================================================

(defun relate-metaphysics ()
  "Create edges within the metaphysics subdomain."
  ;; Ontological positions
  (relate *metaphysical-realism* :opposed-to *idealism-metaphysical*)
  (relate *nominalism* :opposed-to *abstract-object-realism*)
  (relate *materialism-physicalism* :opposed-to *idealism-metaphysical*)
  (relate *neutral-monism* :responds-to *substance-dualism*)
  (relate *trope-theory* :responds-to *nominalism*)

  ;; Substance theories
  (relate *substance-monism* :opposed-to *substance-dualism*)
  (relate *substance-monism* :opposed-to *substance-pluralism*)
  (relate *bundle-theory* :opposed-to *substratum-theory*)
  (relate *hylomorphism* :belongs-to-tradition *aristotelianism*)

  ;; Causation
  (relate *counterfactual-causation* :responds-to *regularity-theory-causation*)
  (relate *process-causation* :responds-to *regularity-theory-causation*)
  (relate *agent-causation* :philosophically-grounds *libertarianism-free-will*)
  (relate *probabilistic-causation* :responds-to *regularity-theory-causation*)

  ;; Free will
  (relate *libertarianism-free-will* :opposed-to *hard-determinism*)
  (relate *compatibilism* :responds-to *hard-determinism*)
  (relate *hard-incompatibilism* :responds-to *compatibilism*)
  (relate *frankfurt-cases* :tests-via-thought-experiment *libertarianism-free-will*)
  (relate *causal-determinism* :philosophically-grounds *hard-determinism*)

  ;; Identity
  (relate *psychological-continuity* :is-a *personal-identity*)
  (relate *bodily-continuity* :is-a *personal-identity*)
  (relate *psychological-continuity* :opposed-to *bodily-continuity*)
  (relate *perdurantism* :is-a *four-dimensionalism*)
  (relate *endurantism* :opposed-to *perdurantism*)
  (relate *ship-of-theseus* :tests-via-thought-experiment *personal-identity*)

  ;; Time
  (relate *presentism* :opposed-to *eternalism*)
  (relate *growing-block* :responds-to *presentism*)
  (relate *a-theory-time* :philosophically-grounds *presentism*)
  (relate *b-theory-time* :philosophically-grounds *eternalism*)
  (relate *temporal-parts* :philosophically-grounds *perdurantism*))

;;; ===========================================================================
;;; Intra-domain relationships: Epistemology
;;; ===========================================================================

(defun relate-epistemology ()
  "Create edges within the epistemology subdomain."
  ;; Knowledge
  (relate *gettier-problem* :responds-to *justified-true-belief*)
  (relate *reliabilism* :responds-to *gettier-problem*)
  (relate *virtue-epistemology* :responds-to *gettier-problem*)
  (relate *epistemic-closure* :governs *propositional-knowledge*)

  ;; Truth theories
  (relate *coherence-theory-truth* :opposed-to *correspondence-theory*)
  (relate *pragmatic-theory-truth* :responds-to *correspondence-theory*)
  (relate *deflationary-theory* :responds-to *correspondence-theory*)
  (relate *truth-maker-theory* :philosophically-grounds *correspondence-theory*)
  (relate *semantic-theory-truth* :philosophically-grounds *correspondence-theory*)

  ;; Justification
  (relate *foundationalism* :opposed-to *coherentism-justification*)
  (relate *infinitism* :responds-to *foundationalism*)
  (relate *infinitism* :responds-to *coherentism-justification*)
  (relate *evidentialism* :is-a *epistemic-internalism*)
  (relate *reliabilism* :is-a *epistemic-externalism*)
  (relate *epistemic-internalism* :opposed-to *epistemic-externalism*)

  ;; Skepticism
  (relate *brain-in-a-vat* :responds-to *cartesian-skepticism*
          :properties '((:note . "Modern version of the evil demon")))
  (relate *inductive-skepticism* :is-a *humean-skepticism*)
  (relate *external-world-skepticism* :is-a *cartesian-skepticism*)

  ;; Perception
  (relate *representationalism* :opposed-to *naive-realism-perception*)
  (relate *disjunctivism* :responds-to *representationalism*)
  (relate *sense-data-theory* :is-a *representationalism*)
  (relate *phenomenalism* :responds-to *sense-data-theory*)

  ;; A priori
  (relate *a-priori-knowledge* :opposed-to *a-posteriori-knowledge*)
  (relate *quine-two-dogmas* :responds-to *analytic-synthetic-distinction*))

;;; ===========================================================================
;;; Intra-domain relationships: Ethics
;;; ===========================================================================

(defun relate-ethics ()
  "Create edges within the ethics subdomain."
  ;; Normative frameworks
  (relate *act-utilitarianism* :is-a *utilitarianism*)
  (relate *rule-utilitarianism* :is-a *utilitarianism*)
  (relate *rule-utilitarianism* :responds-to *act-utilitarianism*)
  (relate *kantian-deontology* :opposed-to *utilitarianism*)
  (relate *categorical-imperative* :philosophically-grounds *kantian-deontology*)
  (relate *virtue-ethics* :responds-to *kantian-deontology*)
  (relate *virtue-ethics* :responds-to *utilitarianism*)
  (relate *care-ethics* :responds-to *kantian-deontology*)
  (relate *contractualism* :responds-to *utilitarianism*)
  (relate *natural-law-theory* :belongs-to-tradition *thomism*)

  ;; Metaethics
  (relate *moral-realism* :opposed-to *moral-anti-realism*)
  (relate *error-theory* :is-a *moral-anti-realism*)
  (relate *expressivism* :is-a *moral-anti-realism*)
  (relate *quasi-realism* :responds-to *expressivism*)
  (relate *moral-relativism* :is-a *moral-anti-realism*)
  (relate *moral-naturalism* :is-a *moral-realism*)
  (relate *non-naturalism* :is-a *moral-realism*)
  (relate *moral-constructivism* :responds-to *moral-realism*)
  (relate *is-ought-problem* :responds-to *moral-naturalism*)

  ;; Moral concepts
  (relate *duty-concept* :philosophically-grounds *kantian-deontology*)
  (relate *virtue-concept* :philosophically-grounds *virtue-ethics*)
  (relate *rights-concept* :philosophically-grounds *contractualism*)
  (relate *trolley-problem* :tests-via-thought-experiment *utilitarianism*)
  (relate *trolley-problem* :tests-via-thought-experiment *kantian-deontology*)
  (relate *moral-luck* :responds-to *moral-responsibility*)
  (relate *supererogation* :responds-to *utilitarianism*)

  ;; Moral psychology
  (relate *weakness-of-will* :responds-to *moral-motivation*)
  (relate *moral-intuition* :philosophically-grounds *non-naturalism*))

;;; ===========================================================================
;;; Intra-domain relationships: Philosophy of Mind
;;; ===========================================================================

(defun relate-mind ()
  "Create edges within the philosophy of mind subdomain."
  ;; Consciousness
  (relate *easy-problems-consciousness* :responds-to *hard-problem-consciousness*)
  (relate *phenomenal-consciousness* :governs *hard-problem-consciousness*)
  (relate *access-consciousness* :governs *easy-problems-consciousness*)
  (relate *higher-order-theories* :responds-to *hard-problem-consciousness*)
  (relate *global-workspace-theory* :responds-to *hard-problem-consciousness*)
  (relate *integrated-information-theory* :responds-to *hard-problem-consciousness*)

  ;; Qualia
  (relate *inverted-qualia* :tests-via-thought-experiment *functionalism*)
  (relate *absent-qualia* :tests-via-thought-experiment *functionalism*)
  (relate *qualia* :governs *hard-problem-consciousness*)

  ;; Intentionality
  (relate *propositional-attitudes* :is-a *intentionality*)
  (relate *mental-content* :governs *intentionality*)
  (relate *narrow-vs-wide-content* :governs *mental-content*)

  ;; Mind-body positions
  (relate *substance-dualism-mind* :opposed-to *identity-theory-mind*)
  (relate *property-dualism* :responds-to *substance-dualism-mind*)
  (relate *epiphenomenalism* :is-a *property-dualism*)
  (relate *functionalism* :responds-to *identity-theory-mind*)
  (relate *multiple-realizability* :philosophically-grounds *functionalism*)
  (relate *anomalous-monism* :responds-to *identity-theory-mind*)
  (relate *eliminative-materialism* :opposed-to *functionalism*)

  ;; AI & other minds
  (relate *philosophical-zombie* :tests-via-thought-experiment *materialism-physicalism*)
  (relate *chinese-room-argument* :responds-to *strong-ai-thesis*)
  (relate *turing-test-philosophy* :tests-via-thought-experiment *strong-ai-thesis*)
  (relate *strong-ai-thesis* :opposed-to *weak-ai-thesis*)
  (relate *extended-mind-thesis* :responds-to *functionalism*)
  (relate *embodied-cognition* :responds-to *functionalism*))

;;; ===========================================================================
;;; Intra-domain relationships: Aesthetics
;;; ===========================================================================

(defun relate-aesthetics ()
  "Create edges within the aesthetics subdomain."
  ;; Art theories
  (relate *expression-theory-art* :responds-to *mimesis-theory*)
  (relate *formalism-art* :opposed-to *mimesis-theory*)
  (relate *institutional-theory-art* :responds-to *anti-essentialism-art*)
  (relate *artworld-concept* :philosophically-grounds *institutional-theory-art*)
  (relate *anti-essentialism-art* :responds-to *mimesis-theory*)

  ;; Aesthetic categories
  (relate *sublime-concept* :responds-to *beauty-concept*)
  (relate *grotesque-concept* :opposed-to *beauty-concept*)
  (relate *kitsch-concept* :opposed-to *beauty-concept*)

  ;; Aesthetic experience
  (relate *aesthetic-judgment* :governs *aesthetic-experience*)
  (relate *taste-concept* :governs *aesthetic-judgment*)
  (relate *disinterestedness* :philosophically-grounds *aesthetic-judgment*)
  (relate *aesthetic-properties* :governs *aesthetic-judgment*))

;;; ===========================================================================
;;; Intra-domain relationships: Philosophy of Science
;;; ===========================================================================

(defun relate-philosophy-of-science ()
  "Create edges within the philosophy of science subdomain."
  ;; Demarcation
  (relate *verification-principle* :is-a *demarcation-problem*)
  (relate *falsifiability* :responds-to *verification-principle*)
  (relate *paradigm-shift* :responds-to *falsifiability*)
  (relate *research-programme* :responds-to *paradigm-shift*)

  ;; Realism
  (relate *scientific-realism* :opposed-to *scientific-anti-realism*)
  (relate *instrumentalism* :is-a *scientific-anti-realism*)
  (relate *constructive-empiricism* :is-a *scientific-anti-realism*)
  (relate *structural-realism* :responds-to *scientific-realism*)
  (relate *entity-realism* :is-a *scientific-realism*)
  (relate *no-miracles-argument* :philosophically-grounds *scientific-realism*)
  (relate *pessimistic-meta-induction* :responds-to *scientific-realism*)

  ;; Explanation
  (relate *causal-explanation* :responds-to *deductive-nomological-model*)
  (relate *unification-model* :responds-to *deductive-nomological-model*)
  (relate *mechanistic-explanation* :responds-to *deductive-nomological-model*)
  (relate *inference-to-best-explanation* :philosophically-grounds *scientific-realism*)

  ;; Reduction & emergence
  (relate *emergentism* :opposed-to *reductionism*)
  (relate *supervenience* :responds-to *reductionism*)
  (relate *multiple-realizability-science* :responds-to *reductionism*)
  (relate *natural-kinds* :philosophically-grounds *scientific-realism*)
  (relate *underdetermination* :philosophically-grounds *scientific-anti-realism*)
  (relate *theory-ladenness* :philosophically-grounds *scientific-anti-realism*))

;;; ===========================================================================
;;; Intra-domain relationships: Philosophy of Language
;;; ===========================================================================

(defun relate-language-philosophy ()
  "Create edges within the philosophy of language subdomain."
  ;; Meaning
  (relate *use-theory-meaning* :responds-to *sense-reference-distinction*)
  (relate *truth-conditional-semantics* :responds-to *sense-reference-distinction*)
  (relate *possible-worlds-semantics* :responds-to *truth-conditional-semantics*)
  (relate *meaning-holism* :responds-to *compositionality*)
  (relate *indeterminacy-of-translation* :philosophically-grounds *meaning-holism*)

  ;; Reference
  (relate *causal-theory-reference* :responds-to *description-theory-reference*)
  (relate *direct-reference-theory* :responds-to *description-theory-reference*)
  (relate *rigid-designator* :philosophically-grounds *causal-theory-reference*)
  (relate *natural-kind-terms* :is-a *rigid-designator*)
  (relate *proper-names-philosophy* :is-a *rigid-designator*)

  ;; Speech acts
  (relate *illocutionary-act* :is-a *speech-act-theory*)
  (relate *locutionary-act* :is-a *speech-act-theory*)
  (relate *perlocutionary-act* :is-a *speech-act-theory*)
  (relate *performative-utterance* :is-a *speech-act-theory*)
  (relate *conversational-implicature* :responds-to *speech-act-theory*)

  ;; Other
  (relate *private-language-argument* :responds-to *sense-data-theory*)
  (relate *language-game* :philosophically-grounds *use-theory-meaning*)
  (relate *rule-following* :governs *language-game*)
  (relate *sorites-paradox* :governs *vagueness-concept*))

;;; ===========================================================================
;;; Intra-domain relationships: Political Philosophy
;;; ===========================================================================

(defun relate-political-philosophy ()
  "Create edges within the political philosophy subdomain."
  ;; Justice
  (relate *rawlsian-justice* :is-a *distributive-justice*)
  (relate *veil-of-ignorance* :philosophically-grounds *rawlsian-justice*)
  (relate *difference-principle* :is-a *rawlsian-justice*)
  (relate *justice-as-fairness* :governs *rawlsian-justice*)
  (relate *restorative-justice* :responds-to *distributive-justice*)

  ;; Liberty
  (relate *negative-liberty* :opposed-to *positive-liberty*)
  (relate *natural-rights* :philosophically-grounds *negative-liberty*)
  (relate *human-rights-philosophy* :responds-to *natural-rights*)
  (relate *civil-liberties* :is-a *negative-liberty*)
  (relate *right-to-privacy* :is-a *civil-liberties*)

  ;; Social contract
  (relate *lockean-contract* :responds-to *hobbesian-contract*)
  (relate *rousseauian-contract* :responds-to *lockean-contract*)
  (relate *state-of-nature* :philosophically-grounds *hobbesian-contract*)
  (relate *general-will* :philosophically-grounds *rousseauian-contract*)

  ;; Political systems
  (relate *liberal-democracy* :responds-to *lockean-contract*)
  (relate *libertarianism-political* :responds-to *lockean-contract*)
  (relate *socialism-concept* :opposed-to *libertarianism-political*)
  (relate *communism-concept* :responds-to *socialism-concept*)
  (relate *anarchism-concept* :opposed-to *political-authority*)
  (relate *communitarianism* :responds-to *liberal-democracy*)
  (relate *cosmopolitanism* :responds-to *communitarianism*)

  ;; Authority
  (relate *legitimacy-concept* :governs *political-authority*)
  (relate *civil-disobedience* :responds-to *political-obligation*)
  (relate *sovereignty-concept* :governs *political-authority*))

;;; ===========================================================================
;;; Intra-domain relationships: Logic & Reasoning
;;; ===========================================================================

(defun relate-logic-reasoning ()
  "Create edges within the logic and reasoning subdomain."
  ;; Philosophical logic
  (relate *deontic-logic* :is-a *modal-logic-philosophy*)
  (relate *epistemic-logic* :is-a *modal-logic-philosophy*)
  (relate *temporal-logic* :is-a *modal-logic-philosophy*)
  (relate *paraconsistent-logic* :responds-to *liar-paradox*)
  (relate *intuitionistic-logic* :opposed-to *many-valued-logic*
          :properties '((:note . "Different approaches to rejecting bivalence")))
  (relate *fuzzy-logic* :is-a *many-valued-logic*)

  ;; Argumentation
  (relate *abductive-argument* :responds-to *deductive-argument*)
  (relate *inductive-argument* :responds-to *deductive-argument*)
  (relate *dialectical-reasoning* :philosophically-grounds *socratic-method*)

  ;; Fallacies
  (relate *circular-reasoning* :is-a *begging-the-question*)

  ;; Paradoxes
  (relate *sorites-paradox-logic* :governs *vagueness-concept*)
  (relate *liar-paradox* :governs *semantic-theory-truth*)
  (relate *russells-paradox* :governs *abstract-object-realism*))

;;; ===========================================================================
;;; Intra-domain relationships: Traditions
;;; ===========================================================================

(defun relate-traditions ()
  "Create edges linking traditions and movements."
  ;; Ancient lineage
  (relate *aristotelianism* :responds-to *platonism*)
  (relate *stoicism* :responds-to *platonism*)
  (relate *epicureanism* :opposed-to *stoicism*)
  (relate *neoplatonism* :responds-to *platonism*)
  (relate *skepticism-ancient* :responds-to *stoicism*)

  ;; Medieval
  (relate *scholasticism* :responds-to *aristotelianism*)
  (relate *thomism* :is-a *scholasticism*)
  (relate *augustinianism* :responds-to *neoplatonism*)
  (relate *averroism* :responds-to *aristotelianism*)
  (relate *nominalism-medieval* :responds-to *scholasticism*)

  ;; Modern
  (relate *rationalism-tradition* :opposed-to *empiricism-tradition*)
  (relate *british-empiricism* :is-a *empiricism-tradition*)
  (relate *transcendental-idealism* :responds-to *rationalism-tradition*)
  (relate *transcendental-idealism* :responds-to *empiricism-tradition*)
  (relate *german-idealism* :responds-to *transcendental-idealism*)

  ;; 19th century
  (relate *marxism* :responds-to *german-idealism*)
  (relate *existentialism* :responds-to *german-idealism*)
  (relate *pragmatism* :responds-to *empiricism-tradition*)
  (relate *phenomenology-tradition* :responds-to *transcendental-idealism*)
  (relate *nihilism* :responds-to *german-idealism*)

  ;; 20th-21st century
  (relate *analytic-philosophy* :opposed-to *continental-philosophy*)
  (relate *logical-positivism* :is-a *analytic-philosophy*)
  (relate *ordinary-language-philosophy* :is-a *analytic-philosophy*)
  (relate *logical-positivism* :responds-to *empiricism-tradition*)
  (relate *post-structuralism* :is-a *continental-philosophy*)
  (relate *critical-theory* :is-a *continental-philosophy*)
  (relate *critical-theory* :responds-to *marxism*)
  (relate *feminist-philosophy* :responds-to *analytic-philosophy*)
  (relate *feminist-philosophy* :responds-to *continental-philosophy*)
  (relate *process-philosophy* :responds-to *materialism-physicalism*))

;;; ===========================================================================
;;; Cross-subdomain edges (within philosophy)
;;; ===========================================================================

(defun relate-cross-philosophy ()
  "Create edges connecting philosophy subdomains to each other."
  ;; Epistemology ↔ Metaphysics
  (relate *correspondence-theory* :philosophically-grounds *metaphysical-realism*)
  (relate *idealism-metaphysical* :philosophically-grounds *phenomenalism*)
  (relate *cartesian-skepticism* :responds-to *metaphysical-realism*)
  (relate *a-priori-knowledge* :governs *abstract-object-realism*)

  ;; Ethics ↔ Metaphysics
  (relate *moral-realism* :philosophically-grounds *metaphysical-realism*
          :properties '((:note . "Moral realism typically requires metaphysical realism")))
  (relate *compatibilism* :governs *moral-responsibility*)
  (relate *hard-determinism* :responds-to *moral-responsibility*)

  ;; Ethics ↔ Political Philosophy
  (relate *utilitarianism* :philosophically-grounds *utilitarianism-movement*)
  (relate *contractualism* :philosophically-grounds *rawlsian-justice*)
  (relate *natural-rights* :philosophically-grounds *lockean-contract*)
  (relate *rights-concept* :governs *human-rights-philosophy*)

  ;; Ethics ↔ Aesthetics
  (relate *virtue-concept* :governs *taste-concept*
          :properties '((:note . "Aesthetic taste as a kind of virtue")))

  ;; Mind ↔ Epistemology
  (relate *qualia* :governs *naive-realism-perception*)
  (relate *representationalism* :philosophically-grounds *sense-data-theory*)
  (relate *intentionality* :governs *propositional-knowledge*)

  ;; Mind ↔ Metaphysics
  (relate *substance-dualism-mind* :is-a *substance-dualism*)
  (relate *identity-theory-mind* :philosophically-grounds *materialism-physicalism*)
  (relate *functionalism* :responds-to *materialism-physicalism*)
  (relate *hard-problem-consciousness* :responds-to *materialism-physicalism*)

  ;; Language ↔ Epistemology
  (relate *quine-two-dogmas* :governs *meaning-holism*)
  (relate *private-language-argument* :responds-to *cartesian-skepticism*)

  ;; Language ↔ Mind
  (relate *mental-content* :governs *sense-reference-distinction*)
  (relate *chinese-room-argument* :governs *compositionality*
          :properties '((:note . "Syntax insufficient for semantics")))

  ;; Language ↔ Metaphysics
  (relate *rigid-designator* :philosophically-grounds *natural-kinds*)
  (relate *possible-worlds-semantics* :philosophically-grounds *modal-logic-philosophy*)

  ;; Science ↔ Epistemology
  (relate *falsifiability* :responds-to *inductive-skepticism*)
  (relate *inference-to-best-explanation* :responds-to *inductive-skepticism*)
  (relate *social-epistemology* :governs *feminist-epistemology*)

  ;; Science ↔ Metaphysics
  (relate *laws-of-nature* :governs *causal-determinism*)
  (relate *emergentism* :responds-to *materialism-physicalism*)
  (relate *reductionism* :philosophically-grounds *materialism-physicalism*)

  ;; Science ↔ Mind
  (relate *multiple-realizability-science* :governs *multiple-realizability*)
  (relate *mechanistic-explanation* :governs *easy-problems-consciousness*)

  ;; Logic ↔ Epistemology
  (relate *deductive-argument* :governs *a-priori-knowledge*)
  (relate *inductive-argument* :governs *a-posteriori-knowledge*)
  (relate *abductive-argument* :governs *inference-to-best-explanation*)

  ;; Logic ↔ Language
  (relate *liar-paradox* :governs *semantic-theory-truth*)
  (relate *sorites-paradox-logic* :governs *sorites-paradox*)

  ;; Traditions ↔ subdomains
  (relate *utilitarianism* :belongs-to-tradition *utilitarianism-movement*)
  (relate *kantian-deontology* :belongs-to-tradition *transcendental-idealism*)
  (relate *virtue-ethics* :belongs-to-tradition *aristotelianism*)
  (relate *existentialism* :governs *moral-responsibility*
          :properties '((:note . "Radical freedom implies radical responsibility")))
  (relate *phenomenology-tradition* :philosophically-grounds *intentionality*)
  (relate *logical-positivism* :philosophically-grounds *verification-principle*)
  (relate *ordinary-language-philosophy* :philosophically-grounds *use-theory-meaning*)
  (relate *pragmatism* :philosophically-grounds *pragmatic-theory-truth*)
  (relate *analytic-philosophy* :philosophically-grounds *sense-reference-distinction*)
  (relate *stoicism* :philosophically-grounds *virtue-concept*)
  (relate *platonism* :philosophically-grounds *abstract-object-realism*))

;;; ===========================================================================
;;; Cross-domain edges: Philosophy → Physics
;;; ===========================================================================

(defun relate-philosophy-to-physics ()
  "Create edges linking philosophy nodes to physics nodes."
  ;; QM interpretation debates
  (relate *scientific-realism* :governs
          whole-world.physics:*copenhagen-interpretation*
          :properties '((:note . "Realism debate in QM interpretation")))
  (relate *scientific-anti-realism* :governs
          whole-world.physics:*copenhagen-interpretation*
          :properties '((:note . "Anti-realist readings of Copenhagen")))
  (relate *metaphysical-realism* :governs
          whole-world.physics:*many-worlds-interpretation*
          :properties '((:note . "Many-worlds is maximally realist")))
  (relate *causal-determinism* :governs
          whole-world.physics:*pilot-wave-theory*
          :properties '((:note . "Pilot wave restores determinism")))
  (relate *emergentism* :governs
          whole-world.physics:*decoherence-interpretation*
          :properties '((:note . "Classical world emerges from quantum")))

  ;; Determinism / indeterminism
  (relate *causal-determinism* :responds-to
          whole-world.physics:*uncertainty-principle*
          :properties '((:note . "QM challenges deterministic worldview")))
  (relate *hard-problem-consciousness* :responds-to
          whole-world.physics:*quantum-superposition*
          :properties '((:note . "Consciousness and quantum measurement problem")))
  (relate *hard-problem-consciousness* :responds-to
          whole-world.physics:*quantum-entanglement*
          :properties '((:note . "Nonlocality and consciousness debates")))

  ;; Spacetime and time
  (relate *eternalism* :philosophically-grounds
          whole-world.physics:*spacetime*
          :properties '((:note . "Block universe parallels eternalism")))
  (relate *presentism* :responds-to
          whole-world.physics:*time-dilation*
          :properties '((:note . "Relativity challenges presentism")))
  (relate *a-theory-time* :responds-to
          whole-world.physics:*light-cone*
          :properties '((:note . "Causal structure constrains temporal ontology")))
  (relate *a-theory-time* :responds-to
          whole-world.physics:*arrow-of-time*
          :properties '((:note . "Thermodynamic asymmetry and temporal flow")))
  (relate *b-theory-time* :philosophically-grounds
          whole-world.physics:*minkowski-spacetime*
          :properties '((:note . "B-theory maps naturally to Minkowski structure")))

  ;; Reductionism / emergence
  (relate *reductionism* :governs
          whole-world.physics:*standard-model*
          :properties '((:note . "Standard Model as reductive foundation")))
  (relate *emergentism* :responds-to
          whole-world.physics:*entropy-physics*
          :properties '((:note . "Thermodynamic emergence")))
  (relate *laws-of-nature* :governs
          whole-world.physics:*second-law-physics*
          :properties '((:note . "Is the second law a fundamental law?")))

  ;; Theory of everything
  (relate *scientific-realism* :governs
          whole-world.physics:*grand-unified-theory*
          :properties '((:note . "Realist motivation for unification")))
  (relate *structural-realism* :governs
          whole-world.physics:*string-theory-concept*
          :properties '((:note . "String theory as structural commitment")))
  (relate *underdetermination* :governs
          whole-world.physics:*supersymmetry*
          :properties '((:note . "Empirical underdetermination of unification theories")))

  ;; Philosophy of physics
  (relate *constructive-empiricism* :governs
          whole-world.physics:*wave-particle-duality*
          :properties '((:note . "Bohr's complementarity has anti-realist overtones")))
  (relate *reliabilism* :governs
          whole-world.physics:*born-rule*
          :properties '((:note . "Probabilistic knowledge via the Born rule")))
  (relate *supervenience* :governs
          whole-world.physics:*einstein-field-equations*
          :properties '((:note . "Spacetime geometry supervenes on matter-energy"))))

;;; ===========================================================================
;;; Cross-domain edges: Philosophy → Mathematics
;;; ===========================================================================

(defun relate-philosophy-to-mathematics ()
  "Create edges linking philosophy nodes to mathematics nodes."
  ;; Logic & foundations
  (relate *modal-logic-philosophy* :governs
          whole-world.mathematics:*modal-logic*)
  (relate *deductive-argument* :governs
          whole-world.mathematics:*propositional-logic*)
  (relate *deductive-argument* :governs
          whole-world.mathematics:*predicate-logic*)
  (relate *modal-logic-philosophy* :philosophically-grounds
          whole-world.mathematics:*completeness-theorem*
          :properties '((:note . "Philosophical implications of completeness")))
  (relate *abstract-object-realism* :governs
          whole-world.mathematics:*incompleteness-theorems*
          :properties '((:note . "Goedel was a mathematical Platonist")))
  (relate *epistemic-logic* :governs
          whole-world.mathematics:*decidability-concept*)
  (relate *paraconsistent-logic* :governs
          whole-world.mathematics:*consistency-concept*)

  ;; Set theory & ontology
  (relate *abstract-object-realism* :governs
          whole-world.mathematics:*zfc-axioms*
          :properties '((:note . "Platonist interpretation of set theory")))
  (relate *abstract-object-realism* :governs
          whole-world.mathematics:*axiom-of-choice*
          :properties '((:note . "Ontological commitment to choice functions")))
  (relate *metaphysical-realism* :governs
          whole-world.mathematics:*continuum-hypothesis*
          :properties '((:note . "Realism about CH: definite truth value?")))
  (relate *nominalism* :responds-to
          whole-world.mathematics:*set-concept*
          :properties '((:note . "Nominalists deny abstract sets exist")))
  (relate *abstract-object-realism* :governs
          whole-world.mathematics:*cardinality-concept*)

  ;; Proof & reasoning
  (relate *foundationalism* :governs
          whole-world.mathematics:*direct-proof*
          :properties '((:note . "Foundationalist structure of mathematical proof")))
  (relate *liar-paradox* :governs
          whole-world.mathematics:*diagonal-argument*
          :properties '((:note . "Self-reference connects liar to diagonalization")))
  (relate *deductive-argument* :governs
          whole-world.mathematics:*proof-by-contradiction*)

  ;; Game theory & ethics
  (relate *contractualism* :governs
          whole-world.mathematics:*nash-equilibrium*
          :properties '((:note . "Game theory formalizes social contract")))
  (relate *rawlsian-justice* :governs
          whole-world.mathematics:*prisoners-dilemma*
          :properties '((:note . "Prisoners dilemma models cooperation problems")))
  (relate *distributive-justice* :governs
          whole-world.mathematics:*zero-sum-game*)
  (relate *contractualism* :governs
          whole-world.mathematics:*cooperative-game*)

  ;; Probability & epistemology
  (relate *reliabilism* :governs
          whole-world.mathematics:*bayes-theorem*
          :properties '((:note . "Bayesian epistemology extends reliabilism")))
  (relate *inductive-argument* :governs
          whole-world.mathematics:*probability-axioms*)
  (relate *epistemic-logic* :governs
          whole-world.mathematics:*conditional-probability*)

  ;; Category theory & structuralism
  (relate *structural-realism* :governs
          whole-world.mathematics:*category-concept*
          :properties '((:note . "Category theory as structuralist foundation")))
  (relate *structural-realism* :governs
          whole-world.mathematics:*functor-concept*))

;;; ===========================================================================
;;; Cross-domain edges: Philosophy → Biology
;;; ===========================================================================

(defun relate-philosophy-to-biology ()
  "Create edges linking philosophy nodes to biology nodes."
  ;; Evolution & teleology
  (relate *natural-law-theory* :responds-to
          whole-world.biology:*natural-selection*
          :properties '((:note . "Natural selection challenges teleological natural law")))
  (relate *emergentism* :governs
          whole-world.biology:*evolution-concept*
          :properties '((:note . "Evolution as emergent complexity")))
  (relate *natural-kinds* :governs
          whole-world.biology:*adaptation-concept*
          :properties '((:note . "Are adaptations natural kinds?")))

  ;; Speciation & natural kinds
  (relate *natural-kinds* :governs
          whole-world.biology:*allopatric-speciation*
          :properties '((:note . "Species as natural kinds debate")))
  (relate *natural-kinds* :governs
          whole-world.biology:*sympatric-speciation*)

  ;; Neuroscience & consciousness
  (relate *hard-problem-consciousness* :responds-to
          whole-world.biology:*action-potential*
          :properties '((:note . "Neural firing doesn't explain subjective experience")))
  (relate *embodied-cognition* :governs
          whole-world.biology:*neuroplasticity*
          :properties '((:note . "Embodied cognition predicts neural plasticity")))
  (relate *functionalism* :governs
          whole-world.biology:*synaptic-transmission*
          :properties '((:note . "Functional role of neurotransmission")))

  ;; Neurotransmitters & mental states
  (relate *eliminative-materialism* :governs
          whole-world.biology:*dopamine-nt*
          :properties '((:note . "Neuroscience may replace folk-psychological categories")))
  (relate *identity-theory-mind* :governs
          whole-world.biology:*serotonin-nt*
          :properties '((:note . "Mental states as neurochemical states")))

  ;; Bioethics
  (relate *bioethics* :governs
          whole-world.biology:*embryonic-stem-cell*
          :properties '((:note . "Moral status of embryos")))
  (relate *research-ethics* :governs
          whole-world.biology:*genetic-code-concept*
          :properties '((:note . "Ethics of genetic manipulation")))
  (relate *bioethics* :governs
          whole-world.biology:*gene-concept*
          :properties '((:note . "Gene editing ethics")))
  (relate *reductionism* :governs
          whole-world.biology:*central-dogma*
          :properties '((:note . "Molecular reductionism in biology")))

  ;; Environmental ethics
  (relate *environmental-ethics* :governs
          whole-world.biology:*biodiversity-concept*
          :properties '((:note . "Moral value of biodiversity")))
  (relate *environmental-ethics* :governs
          whole-world.biology:*extinction-concept*
          :properties '((:note . "Moral significance of species extinction")))
  (relate *environmental-ethics* :governs
          whole-world.biology:*ecosystem-services*
          :properties '((:note . "Instrumental vs. intrinsic value of ecosystems")))
  (relate *environmental-ethics* :governs
          whole-world.biology:*sustainability-concept*)
  (relate *environmental-ethics* :governs
          whole-world.biology:*conservation-genetics*)

  ;; Developmental biology
  (relate *bioethics* :governs
          whole-world.biology:*zygote-stage*
          :properties '((:note . "When does personhood begin?")))
  (relate *bioethics* :governs
          whole-world.biology:*organogenesis-stage*
          :properties '((:note . "Moral status during development"))))

;;; ===========================================================================
;;; Cross-domain edges: Philosophy → Computation
;;; ===========================================================================

(defun relate-philosophy-to-computation ()
  "Create edges linking philosophy nodes to computation nodes."
  ;; AI & philosophy of mind
  (relate *chinese-room-argument* :responds-to
          whole-world.computation:*machine-learning-algorithm*
          :properties '((:note . "Does ML achieve understanding or merely pattern-match?")))
  (relate *strong-ai-thesis* :governs
          whole-world.computation:*machine-learning-algorithm*
          :properties '((:note . "Can ML systems be genuinely intelligent?")))

  ;; Cryptography & privacy
  (relate *right-to-privacy* :governs
          whole-world.computation:*symmetric-encryption-concept*
          :properties '((:note . "Encryption as privacy-enabling technology")))
  (relate *right-to-privacy* :governs
          whole-world.computation:*asymmetric-encryption-concept*)
  (relate *right-to-privacy* :governs
          whole-world.computation:*homomorphic-encryption*
          :properties '((:note . "Computation on encrypted data and privacy")))

  ;; Distributed consensus & social choice
  (relate *distributive-justice* :governs
          whole-world.computation:*paxos-algorithm*
          :properties '((:note . "Distributed agreement parallels social contract")))
  (relate *distributive-justice* :governs
          whole-world.computation:*raft-algorithm*)
  (relate *legitimacy-concept* :governs
          whole-world.computation:*proof-of-work-consensus*
          :properties '((:note . "Consensus as computational legitimacy")))

  ;; Ethics of technology
  (relate *technology-ethics* :governs
          whole-world.computation:*threat-modeling-concept*
          :properties '((:note . "Ethical dimensions of security engineering")))
  (relate *technology-ethics* :governs
          whole-world.computation:*vulnerability-scanner-tool*
          :properties '((:note . "Responsible disclosure and ethics of offensive security tools")))

  ;; Algorithms & epistemology
  (relate *deductive-argument* :governs
          whole-world.computation:*sorting-algorithm*
          :properties '((:note . "Correctness proofs as deductive reasoning")))
  (relate *abductive-argument* :governs
          whole-world.computation:*graph-algorithm*
          :properties '((:note . "Search algorithms as inference to best solution")))
  (relate *contractualism* :governs
          whole-world.computation:*dynamic-programming*
          :properties '((:note . "Optimal substructure parallels rational planning"))))

;;; ===========================================================================
;;; Cross-domain edges: Philosophy → Chemistry
;;; ===========================================================================

(defun relate-philosophy-to-chemistry ()
  "Create edges linking philosophy nodes to chemistry nodes."
  ;; Emergence & reduction
  (relate *emergentism* :governs
          whole-world.chemistry:*gibbs-free-energy*
          :properties '((:note . "Thermodynamic properties as emergent from micro-states")))
  (relate *reductionism* :governs
          whole-world.chemistry:*boltzmann-entropy-equation*
          :properties '((:note . "Boltzmann entropy bridges micro and macro")))
  (relate *supervenience* :governs
          whole-world.chemistry:*entropy-quantity*
          :properties '((:note . "Entropy supervenes on microscopic configuration")))

  ;; Natural kinds
  (relate *natural-kinds* :governs
          whole-world.chemistry:*law-conservation-mass*
          :properties '((:note . "Conservation laws underpin natural kind structure")))

  ;; Philosophy of chemistry
  (relate *reductionism* :responds-to
          whole-world.chemistry:*arrhenius-equation*
          :properties '((:note . "Chemistry's irreducibility to physics debated"))))

;;; ===========================================================================
;;; Master initialization functions
;;; ===========================================================================

(defun initialize-philosophy ()
  "Initialize the philosophy domain: define philosophy relations, register all
nodes, and create all edges. Must be called AFTER initialize-mathematics."
  ;; 1. Define philosophy-specific relation types
  (define-philosophy-relations)

  ;; 2. Register all philosophy nodes
  (register-all-metaphysics-nodes)
  (register-all-epistemology-nodes)
  (register-all-ethics-nodes)
  (register-all-mind-nodes)
  (register-all-aesthetics-nodes)
  (register-all-philosophy-of-science-nodes)
  (register-all-language-philosophy-nodes)
  (register-all-political-philosophy-nodes)
  (register-all-logic-reasoning-nodes)
  (register-all-traditions-nodes)

  ;; 3. Create all intra-philosophy edges
  (relate-metaphysics)
  (relate-epistemology)
  (relate-ethics)
  (relate-mind)
  (relate-aesthetics)
  (relate-philosophy-of-science)
  (relate-language-philosophy)
  (relate-political-philosophy)
  (relate-logic-reasoning)
  (relate-traditions)

  ;; 4. Cross-subdomain edges (within philosophy)
  (relate-cross-philosophy)

  ;; 5. Cross-domain edges
  (relate-philosophy-to-physics)
  (relate-philosophy-to-mathematics)
  (relate-philosophy-to-biology)
  (relate-philosophy-to-computation)
  (relate-philosophy-to-chemistry)

  ;; Report
  (format t "~&Philosophy domain initialized: ~A~%" *ontology*)
  *ontology*)

