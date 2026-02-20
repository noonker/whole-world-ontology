;;;; ethics.lisp — Normative ethics, metaethics, applied ethics, moral psychology
;;;;
;;;; Covers the major normative frameworks, metaethical positions, topics in
;;;; applied ethics, fundamental moral concepts, and moral psychology.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; Normative frameworks
;;; ===========================================================================

(defnode *utilitarianism* normative-framework
  :name "Utilitarianism"
  :description "The right action is the one that maximizes overall utility (happiness,
well-being, preference satisfaction). The greatest good for the greatest
number. Bentham, Mill, Sidgwick. The most influential consequentialist theory.")

(defnode *act-utilitarianism* normative-framework
  :name "Act utilitarianism"
  :description "Each individual action should be evaluated by its consequences. The right
action in any situation is the one that produces the most utility. Simple
and direct, but can justify seemingly unjust acts in particular cases.")

(defnode *rule-utilitarianism* normative-framework
  :name "Rule utilitarianism"
  :description "We should follow rules whose general acceptance would maximize utility.
An action is right iff it conforms to a set of rules that, if universally
followed, would produce the most utility. Avoids some counterexamples to
act utilitarianism. Brandt, Hooker.")

(defnode *kantian-deontology* normative-framework
  :name "Kantian deontology"
  :description "Morality is grounded in duty (deon) and rational principles, not consequences.
The moral law is determined by the categorical imperative. Persons are ends
in themselves, never merely means. Kant's Groundwork of the Metaphysics
of Morals (1785).")

(defnode *categorical-imperative* moral-concept
  :name "Categorical imperative"
  :description "Kant's supreme principle of morality. First formulation: 'Act only according
to that maxim whereby you can at the same time will that it should become
a universal law.' Second formulation: treat humanity always as an end,
never merely as a means. Unconditional moral command.")

(defnode *virtue-ethics* normative-framework
  :name "Virtue ethics"
  :description "The central question is not 'What should I do?' but 'What kind of person
should I be?' Morality is about cultivating virtuous character traits:
courage, temperance, justice, wisdom. Aristotle's Nicomachean Ethics.
Revived by Anscombe, MacIntyre, Foot, Hursthouse.")

(defnode *care-ethics* normative-framework
  :name "Care ethics"
  :description "Morality is grounded in the caring relationships between persons. Emphasizes
responsiveness to particular others, attentiveness, and responsibility.
Challenges abstract, impartial moral theories. Gilligan, Noddings, Held.")

(defnode *contractualism* normative-framework
  :name "Contractualism"
  :description "An action is right iff it conforms to principles no one could reasonably
reject. T.M. Scanlon's What We Owe to Each Other (1998). Morality is about
what we owe to each other as rational beings seeking mutual agreement.")

(defnode *divine-command-theory* normative-framework
  :name "Divine command theory"
  :description "An action is morally right iff it is commanded by God. Morality depends on
God's will. Faces the Euthyphro dilemma: Is the good good because God
commands it, or does God command it because it is good?")

(defnode *natural-law-theory* normative-framework
  :name "Natural law theory"
  :description "Moral principles are grounded in human nature and discoverable by reason.
Certain actions are intrinsically right or wrong based on their relation
to natural human flourishing. Aquinas, Finnis. Bridge between metaphysics
and ethics.")

;;; ===========================================================================
;;; Metaethics
;;; ===========================================================================

(defnode *moral-realism* metaethical-position
  :name "Moral realism"
  :description "There are objective moral facts and truths independent of what anyone
thinks or feels. Moral statements are truth-apt and some are true.
The moral landscape has a mind-independent structure. Shafer-Landau, Enoch.")

(defnode *moral-anti-realism* metaethical-position
  :name "Moral anti-realism"
  :description "There are no objective moral facts. Moral judgments do not describe a
mind-independent moral reality. Includes error theory, expressivism,
and constructivism. Mackie, Blackburn, Gibbard.")

(defnode *moral-relativism* metaethical-position
  :name "Moral relativism"
  :description "Moral truths are relative to cultures, societies, or individuals. What is
right in one society may be wrong in another, with no objective standpoint
to adjudicate. Descriptive relativism (cultures differ) vs. normative
relativism (no culture is objectively correct).")

(defnode *error-theory* metaethical-position
  :name "Error theory"
  :description "Moral judgments aim to describe moral facts, but there are no moral facts.
All positive moral claims are false. Morality is a systematic error.
Mackie's Ethics: Inventing Right and Wrong (1977). 'There are no objective
values.'")

(defnode *expressivism* metaethical-position
  :name "Expressivism"
  :description "Moral judgments are not truth-apt descriptions but expressions of attitudes,
emotions, or commitments. 'Stealing is wrong' expresses disapproval of
stealing. Ayer's emotivism, Stevenson, Gibbard's norm-expressivism,
Blackburn's quasi-realism.")

(defnode *quasi-realism* metaethical-position
  :name "Quasi-realism"
  :description "Starting from expressivism, we can earn the right to talk as if moral
realism were true. Moral discourse can have all the trappings of realist
talk (truth, objectivity) without ontological commitment to moral facts.
Simon Blackburn's program.")

(defnode *moral-naturalism* metaethical-position
  :name "Moral naturalism"
  :description "Moral properties are identical to or constituted by natural properties.
Moral facts are a species of natural facts. 'Good' can be analyzed in
natural terms (e.g., what promotes flourishing). Faces Moore's open question
argument. Railton, Boyd.")

(defnode *non-naturalism* metaethical-position
  :name "Non-naturalism"
  :description "Moral properties are real but sui generis: not reducible to or identical
with natural properties. 'Good' is a simple, unanalyzable property (Moore).
Moral facts are irreducibly normative. Moore, Shafer-Landau, Parfit.")

(defnode *moral-constructivism* metaethical-position
  :name "Moral constructivism"
  :description "Moral truths are constructed by rational agents through procedures of
practical reasoning. Not discovered but made through idealized deliberation.
Kant, Rawls, Korsgaard. The categorical imperative or the original position
constructs moral truths.")

;;; ===========================================================================
;;; Applied ethics
;;; ===========================================================================

(defnode *bioethics* applied-ethics-topic
  :name "Bioethics"
  :description "Ethics of biological and medical practice: end-of-life decisions, genetic
engineering, cloning, organ allocation, informed consent, research on human
subjects. Beauchamp and Childress's four principles: autonomy, beneficence,
non-maleficence, justice.")

(defnode *environmental-ethics* applied-ethics-topic
  :name "Environmental ethics"
  :description "Moral relationship between humans and the natural environment. Do natural
entities have intrinsic value? Deep ecology, land ethics (Leopold),
animal liberation, sustainability, climate justice, intergenerational
obligations.")

(defnode *animal-rights-ethics* applied-ethics-topic
  :name "Animal rights and animal ethics"
  :description "Do animals have moral rights? Singer: equal consideration of interests
based on sentience. Regan: animals are 'subjects of a life' with inherent
value. Factory farming, animal experimentation, species-ism.")

(defnode *technology-ethics* applied-ethics-topic
  :name "Technology ethics"
  :description "Ethical issues arising from technology: AI ethics, algorithmic bias,
surveillance, privacy, digital rights, autonomous weapons, social media
manipulation, right to be forgotten. The pace of technology outstrips
ethical reflection.")

(defnode *business-ethics* applied-ethics-topic
  :name "Business ethics"
  :description "Ethical issues in business: corporate social responsibility, stakeholder
theory, fair wages, environmental responsibility, whistleblowing,
insider trading, advertising ethics. Friedman vs. stakeholder theorists.")

(defnode *medical-ethics* applied-ethics-topic
  :name "Medical ethics"
  :description "Ethics of medical practice: patient autonomy, informed consent, end-of-life
care, euthanasia, physician-assisted death, abortion, resource allocation,
confidentiality. Hippocratic tradition: 'First, do no harm.'")

(defnode *research-ethics* applied-ethics-topic
  :name "Research ethics"
  :description "Ethical conduct of scientific research: informed consent, data fabrication,
plagiarism, conflicts of interest, treatment of human and animal subjects.
Nuremberg Code, Declaration of Helsinki, institutional review boards.")

(defnode *just-war-theory* applied-ethics-topic
  :name "Just war theory"
  :description "Criteria for when war is morally justified (jus ad bellum) and how it should
be conducted (jus in bello). Just cause, legitimate authority, last resort,
proportionality, discrimination between combatants and non-combatants.
Augustine, Aquinas, Walzer.")

;;; ===========================================================================
;;; Moral concepts
;;; ===========================================================================

(defnode *rights-concept* moral-concept
  :name "Rights"
  :description "Moral or legal entitlements. Natural rights (Locke): life, liberty, property.
Hohfeldian analysis: claim-rights, liberty-rights, powers, immunities.
Positive vs. negative rights. Rights as side-constraints (Nozick) or
trumps (Dworkin).")

(defnode *duty-concept* moral-concept
  :name "Duty"
  :description "Moral obligation or requirement. Perfect duties (strict, exceptionless) vs.
imperfect duties (allow latitude). Kant: duty is acting from respect for
the moral law. Ross: prima facie duties (fidelity, reparation, gratitude,
justice, beneficence, self-improvement, non-maleficence).")

(defnode *virtue-concept* moral-concept
  :name "Virtue"
  :description "An excellent character trait or disposition to act well. Aristotle's virtues:
courage, temperance, justice, practical wisdom (phronesis). The mean between
extremes. Virtues are acquired through habituation and are constitutive of
human flourishing (eudaimonia).")

(defnode *moral-responsibility* moral-concept
  :name "Moral responsibility"
  :description "The conditions under which an agent can be praised or blamed for their
actions. Requires (on most accounts) control and epistemic awareness.
Frankfurt: responsibility without alternative possibilities. Strawson:
reactive attitudes ground responsibility practices.")

(defnode *moral-luck* moral-concept
  :name "Moral luck"
  :description "Cases where moral judgment is influenced by factors beyond the agent's
control. Nagel and Williams: resultant luck, circumstantial luck, constitutive
luck, causal luck. Challenges the Kantian view that morality depends only on
the good will.")

(defnode *supererogation* moral-concept
  :name "Supererogation"
  :description "Actions that go beyond the call of duty: morally praiseworthy but not
morally required. The saint, the hero. Challenges consequentialism, which
seems to demand maximizing and leave no room for the supererogatory.
Urmson's 'Saints and Heroes.'")

(defnode *trolley-problem* moral-concept
  :name "Trolley problem"
  :description "Philippa Foot's thought experiment: a trolley will kill five people unless
diverted to a side track where it will kill one. Most say divert. But pulling
a fat man off a bridge to stop the trolley is rejected by most. Explores the
doctrine of double effect and the act/omission distinction.")

(defnode *is-ought-problem* moral-concept
  :name "Is-ought problem"
  :description "Hume's observation that one cannot derive an 'ought' from an 'is.' No purely
factual premises can logically entail a normative conclusion. The fact-value
gap. Hume's guillotine. Moore's naturalistic fallacy is related.
Foundational problem for moral naturalism.")

;;; ===========================================================================
;;; Moral psychology
;;; ===========================================================================

(defnode *moral-intuition* ethical-theory
  :name "Moral intuition"
  :description "Immediate, non-inferential moral judgments. Intuitionism (Ross, Audi) holds
that some moral truths are self-evident to mature moral agents. Reflective
equilibrium (Rawls) seeks coherence between intuitions and principles.
Debunking arguments challenge the reliability of moral intuitions.")

(defnode *moral-motivation* ethical-theory
  :name "Moral motivation"
  :description "What motivates moral action? Internalism: moral judgment necessarily motivates.
Externalism: motivation requires a separate desire. Hume: reason is the slave
of the passions. Kant: the moral law itself motivates through respect.
The amoralist challenge.")

(defnode *weakness-of-will* ethical-theory
  :name "Weakness of will (akrasia)"
  :description "Acting against one's own better judgment. Socrates denied its possibility.
Aristotle acknowledged it. Davidson: how can one intentionally act against
one's best judgment? Self-deception, addiction, procrastination.
A central problem in moral psychology.")

(defnode *moral-development* ethical-theory
  :name "Moral development"
  :description "The psychological process by which individuals develop moral understanding.
Piaget: stages of moral reasoning in children. Kohlberg: six stages from
pre-conventional to post-conventional morality. Gilligan: care-based
moral development. Haidt: moral foundations theory.")
