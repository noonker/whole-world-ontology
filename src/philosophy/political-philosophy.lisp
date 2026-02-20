;;;; political-philosophy.lisp — Justice, rights, liberty, authority,
;;;;   social contract, democracy, property
;;;;
;;;; Covers theories of justice, liberty and rights, social contract
;;;; theories, political systems, and political authority.

(in-package #:whole-world.philosophy)

;;; ===========================================================================
;;; Justice
;;; ===========================================================================

(defnode *distributive-justice* justice-theory
  :name "Distributive justice"
  :description "How should goods, resources, and opportunities be distributed in society?
Rawls: justice as fairness. Nozick: entitlement theory. Utilitarians:
maximize total welfare. Luck egalitarians: neutralize effects of brute luck.
The central question of political philosophy.")

(defnode *procedural-justice* justice-theory
  :name "Procedural justice"
  :description "Justice is a matter of fair procedures rather than fair outcomes. Pure
procedural justice: any outcome of a fair procedure is just. Rawls's
veil of ignorance is a procedure whose outcome defines justice. Fair trials,
due process, democratic procedures.")

(defnode *restorative-justice* justice-theory
  :name "Restorative justice"
  :description "Justice focuses on repairing harm rather than punishing offenders. Brings
together victims, offenders, and community. Emphasizes reconciliation,
restitution, and rehabilitation. Alternative to retributive justice.
Used in criminal justice, transitional justice, and schools.")

(defnode *rawlsian-justice* justice-theory
  :name "Rawlsian justice"
  :description "John Rawls's theory of justice as fairness. The original position: rational
agents behind a veil of ignorance would choose (1) equal basic liberties
and (2) the difference principle. A Theory of Justice (1971). The most
influential work in 20th-century political philosophy.")

(defnode *veil-of-ignorance* political-concept
  :name "Veil of ignorance"
  :description "Rawls's thought experiment: principles of justice should be chosen from
behind a veil of ignorance where you don't know your place in society,
class, talents, or conception of the good. Ensures impartiality. You would
choose principles that protect the worst-off.")

(defnode *difference-principle* political-concept
  :name "Difference principle"
  :description "Rawls's second principle: social and economic inequalities are just only
if they benefit the least advantaged members of society. Inequalities are
permissible only when they improve everyone's position, especially the
worst-off. Part of justice as fairness.")

(defnode *justice-as-fairness* political-concept
  :name "Justice as fairness"
  :description "Rawls's comprehensive theory: justice is what free and equal persons would
agree to under fair conditions of choice (the original position). Two
principles: equal basic liberties and the difference principle with fair
equality of opportunity.")

;;; ===========================================================================
;;; Liberty and rights
;;; ===========================================================================

(defnode *negative-liberty* political-concept
  :name "Negative liberty"
  :description "Freedom from external interference or coercion. Berlin's 'freedom from':
the area within which a person can act unobstructed by others. Classical
liberalism emphasizes negative liberty. The absence of external constraints.")

(defnode *positive-liberty* political-concept
  :name "Positive liberty"
  :description "Freedom to realize one's potential and govern oneself. Berlin's 'freedom to':
the capacity for self-mastery and autonomous action. Requires resources and
opportunities. Can justify state intervention to enable freedom.
Green, Sen, Nussbaum.")

(defnode *natural-rights* political-concept
  :name "Natural rights"
  :description "Rights that persons have by nature, prior to and independent of any social
convention or government. Locke: life, liberty, and property. Jefferson:
life, liberty, and the pursuit of happiness. Foundation of liberalism.
Bentham dismissed them as 'nonsense upon stilts.'")

(defnode *human-rights-philosophy* political-concept
  :name "Human rights"
  :description "Universal moral rights belonging to all persons regardless of nationality,
ethnicity, or other status. The 1948 Universal Declaration of Human Rights.
Philosophical foundations debated: natural law, dignity, capabilities,
political conception (Rawls, Beitz).")

(defnode *civil-liberties* political-concept
  :name "Civil liberties"
  :description "Individual freedoms protected from government interference: freedom of
speech, religion, assembly, press, privacy. Negative rights limiting state
power. Constitutional protections. Mill: the harm principle as the limit
of legitimate state coercion.")

(defnode *right-to-privacy* political-concept
  :name "Right to privacy"
  :description "The right to be free from unwarranted intrusion into one's personal life,
information, and decision-making. Warren and Brandeis (1890). Informational
privacy, bodily autonomy, and decisional privacy. Challenged by surveillance
technology and data collection.")

;;; ===========================================================================
;;; Social contract
;;; ===========================================================================

(defnode *hobbesian-contract* social-contract-theory
  :name "Hobbesian social contract"
  :description "Hobbes: in the state of nature, life is 'solitary, poor, nasty, brutish,
and short.' Rational self-interest drives people to surrender freedom to
a sovereign (Leviathan) who maintains order. Authoritarian implications.
The social contract as escape from the war of all against all.")

(defnode *lockean-contract* social-contract-theory
  :name "Lockean social contract"
  :description "Locke: the state of nature has natural law and natural rights (life, liberty,
property). Government is created by consent to protect these rights.
If government violates natural rights, the people may revolt. Foundation
of liberal constitutionalism and the American Revolution.")

(defnode *rousseauian-contract* social-contract-theory
  :name "Rousseauian social contract"
  :description "Rousseau: humans are naturally good but corrupted by society. The social
contract creates the general will: the common good that transcends individual
interests. Legitimate political authority requires participation in forming
the general will. The Social Contract (1762).")

(defnode *state-of-nature* political-concept
  :name "State of nature"
  :description "Hypothetical condition of humanity without government or political authority.
Hobbes: war of all against all. Locke: a state of freedom and equality
governed by natural law. Rousseau: peaceful, solitary, and free. A thought
experiment, not a historical claim.")

(defnode *general-will* political-concept
  :name "General will"
  :description "Rousseau's concept: the will of the political community as a whole, aiming
at the common good. Not the will of all (sum of private interests) but the
general interest. Those who disobey the general will must be 'forced to be
free.' Controversial and influential.")

;;; ===========================================================================
;;; Political systems
;;; ===========================================================================

(defnode *liberal-democracy* political-system-type
  :name "Liberal democracy"
  :description "Political system combining democratic self-governance with liberal protections
of individual rights and liberties. Rule of law, separation of powers,
free elections, minority rights. Dominant political ideal of the modern era.
Challenged by populism and authoritarianism.")

(defnode *republicanism* political-system-type
  :name "Republicanism"
  :description "Political tradition emphasizing self-governance, civic virtue, and freedom
as non-domination. Citizens actively participate in governing. Pettit:
freedom is absence of arbitrary power (domination), not just absence of
interference. Roman and Florentine traditions.")

(defnode *libertarianism-political* political-system-type
  :name "Libertarianism (political)"
  :description "Minimal state that protects individual rights (life, liberty, property)
and enforces contracts. Nozick's entitlement theory: any distribution is
just if it arose from just acquisitions and voluntary transfers. Against
redistribution. Hayek, Friedman, Nozick.")

(defnode *socialism-concept* political-system-type
  :name "Socialism"
  :description "Social or collective ownership of the means of production. Various forms:
democratic socialism, market socialism, state socialism. Emphasizes equality,
worker control, and meeting human needs over profit. Marx, G.A. Cohen,
Roemer, Wright.")

(defnode *communism-concept* political-system-type
  :name "Communism"
  :description "Marx's vision: a classless, stateless society where the means of production
are communally owned. 'From each according to ability, to each according
to need.' Historical materialism: capitalism will give way to socialism
and then communism through class struggle.")

(defnode *anarchism-concept* political-system-type
  :name "Anarchism"
  :description "Opposition to all forms of unjustified hierarchy and coercive authority,
especially the state. Voluntary association and mutual aid. Bakunin,
Kropotkin, Goldman. Varieties: anarcho-communism, anarcho-syndicalism,
anarcho-capitalism.")

(defnode *communitarianism* political-system-type
  :name "Communitarianism"
  :description "Emphasizes the importance of community, tradition, and shared values against
liberal individualism. The self is embedded in social roles and practices.
Sandel, MacIntyre, Taylor, Walzer. Community shapes identity and moral
understanding.")

(defnode *cosmopolitanism* political-system-type
  :name "Cosmopolitanism"
  :description "All human beings are members of a single moral community. Obligations of
justice extend globally, not just to co-nationals. Nussbaum, Pogge, Appiah.
Global justice, world citizenship, universal human rights. Against nationalism
and parochialism.")

;;; ===========================================================================
;;; Authority and power
;;; ===========================================================================

(defnode *political-authority* political-concept
  :name "Political authority"
  :description "The right of the state to create and enforce laws, and the correlative duty
of citizens to obey. What grounds political authority? Consent, fair play,
natural duty, associative obligation. Philosophical anarchists deny any
state has legitimate authority.")

(defnode *legitimacy-concept* political-concept
  :name "Political legitimacy"
  :description "What makes a government or political system legitimate? Consent of the
governed, democratic procedures, protection of rights, effectiveness.
Weber: rational-legal, traditional, and charismatic legitimacy. Rawls:
liberal legitimacy requires public reason.")

(defnode *sovereignty-concept* political-concept
  :name "Sovereignty"
  :description "The supreme authority within a territory. Bodin, Hobbes: sovereignty is
absolute and indivisible. Westphalian sovereignty: non-interference.
Popular sovereignty: the people are sovereign. Challenged by globalization,
international law, and humanitarian intervention.")

(defnode *civil-disobedience* political-concept
  :name "Civil disobedience"
  :description "Deliberate, public, nonviolent violation of law aimed at changing unjust
laws or policies. Thoreau, Gandhi, King. Rawls: justified when legal
channels have been exhausted and the injustice is clear. Accepts legal
consequences. Distinguished from revolution and ordinary lawbreaking.")

(defnode *political-obligation* political-concept
  :name "Political obligation"
  :description "Do citizens have a moral duty to obey the law? Consent theory: obligation
arises from consent. Fair play: obligation arises from accepting benefits.
Gratitude theory. Natural duty of justice. Philosophical anarchists
(Wolff, Simmons) deny general political obligation.")
