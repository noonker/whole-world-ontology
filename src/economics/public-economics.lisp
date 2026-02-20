;;;; public-economics.lisp — Public goods, externalities, taxation,
;;;;                        regulation, social choice
;;;;
;;;; The study of government policy through the lens of economic
;;;; efficiency and equity: when markets fail and how policy can help.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Public goods
;;; ===========================================================================

(defnode *pure-public-good* public-good-concept
  :name "Pure public good"
  :description "A good that is non-rivalrous (one person's use doesn't diminish another's)
and non-excludable (cannot prevent free riders). National defense, lighthouses,
basic research. Samuelson condition: sum of marginal benefits = marginal cost.
Private provision leads to undersupply. Government provision or subsidies needed.")

(defnode *impure-public-good* public-good-concept
  :name "Impure public good"
  :description "A good with partial rivalry or partial excludability. Congestible goods:
non-rival up to capacity (roads, parks). Club goods: excludable but non-rival
(cable TV, swimming pools). Tiebout model: local public goods and foot voting.
Most real public goods are impure.")

(defnode *common-pool-resource* public-good-concept
  :name "Common pool resource"
  :description "A resource that is rivalrous but non-excludable. Fisheries, groundwater,
pastureland, atmosphere. Prone to overuse and depletion: tragedy of the commons.
Ostrom: communities can self-govern common pool resources through institutions.
Nobel Prize 2009 (Ostrom). Not inevitably tragic.")

(defnode *free-rider-problem* public-good-concept
  :name "Free rider problem"
  :description "Individuals benefit from a public good without contributing to its cost.
Rational self-interest leads to underprovision. Larger groups suffer more
(Olson 1965). Solutions: government provision, Coasian bargaining, social norms,
conditional cooperation, mechanism design.")

(defnode *tragedy-of-commons* public-good-concept
  :name "Tragedy of the commons"
  :description "Shared resources depleted by individuals acting in self-interest. Hardin
(1968). Each user captures full benefit of additional use but shares the cost.
Solutions: privatization, regulation, community management (Ostrom). Not
inevitable: many historical commons were sustainably managed.")

(defnode *club-good* public-good-concept
  :name "Club good"
  :description "A good that is excludable but non-rivalrous (up to congestion point).
Buchanan (1965): theory of clubs. Optimal club size balances sharing benefits
against congestion costs. Examples: golf clubs, streaming services, toll roads.
Can be efficiently provided by private sector with exclusion technology.")

;;; ===========================================================================
;;; Externalities
;;; ===========================================================================

(defnode *positive-externality* externality-concept
  :name "Positive externality"
  :description "Benefit to third parties not reflected in market price. Education:
benefits to society beyond individual. Vaccination: herd immunity. R&D: knowledge
spillovers. Market produces too little. Subsidies or public provision to achieve
social optimum. Social marginal benefit > private marginal benefit.")

(defnode *negative-externality* externality-concept
  :name "Negative externality"
  :description "Cost imposed on third parties not reflected in market price. Pollution,
congestion, noise, secondhand smoke. Market produces too much. Social marginal
cost > private marginal cost. Solutions: Pigovian tax, cap-and-trade, regulation,
liability rules, Coasian bargaining (if transaction costs low).")

(defnode *Pigovian-tax* externality-concept
  :name "Pigovian tax"
  :description "Tax equal to the marginal external cost at the social optimum. Pigou
(1920). Internalizes the externality: polluter faces full social cost. Carbon
tax as prominent example. Advantages: price certainty, revenue generation,
economic efficiency. Challenges: measuring external costs, political feasibility.")

(defnode *Coase-theorem-externalities* externality-concept
  :name "Coase theorem (externalities)"
  :description "If property rights are well-defined and transaction costs are zero,
private bargaining resolves externalities efficiently regardless of initial
rights assignment. Coase (1960). In practice: transaction costs, information
asymmetries, and many affected parties limit Coasian solutions. Complements
Pigovian approach.")

(defnode *cap-and-trade* externality-concept
  :name "Cap and trade"
  :description "Regulatory system setting a total emission cap and allowing trading of
emission permits. Creates property rights in pollution. Market determines price.
US SO2 program (1990) successful. EU Emissions Trading System for CO2.
Advantages: quantity certainty, cost-effectiveness. Challenges: cap setting,
permit allocation, price volatility.")

(defnode *social-cost* externality-concept
  :name "Social cost"
  :description "Total cost of an activity including both private costs borne by the
producer and external costs imposed on third parties. Social cost = private cost +
external cost. Efficient outcome where social marginal cost = social marginal
benefit. Social cost of carbon: ~$50-200 per ton CO2 (estimates vary widely).")

;;; ===========================================================================
;;; Taxation
;;; ===========================================================================

(defnode *optimal-taxation* taxation-concept
  :name "Optimal taxation"
  :description "Tax system design minimizing efficiency loss while raising required revenue
and achieving distributional goals. Ramsey rule: tax goods with inelastic demand
more heavily. Mirrlees (1971): optimal nonlinear income tax with asymmetric
information. Diamond-Saez: high optimal top marginal rates. Nobel Prize 1996.")

(defnode *Ramsey-rule* taxation-concept
  :name "Ramsey rule"
  :description "Efficient commodity taxation: tax rates should be inversely proportional
to demand elasticities (Ramsey 1927). Intuition: taxing inelastic goods minimizes
distortion of choices. Equity concern: necessities often inelastic, so Ramsey rule
may be regressive. Modified Ramsey rule incorporates distributional weights.")

(defnode *Laffer-curve* taxation-concept
  :name "Laffer curve"
  :description "Tax revenue as a function of the tax rate is hump-shaped: zero revenue
at 0% and 100% tax rates. Revenue-maximizing rate somewhere between. Laffer
(1974): tax cuts can increase revenue if rates are above the peak. Empirically:
revenue-maximizing top income tax rate estimated ~70% (Saez). Often invoked but
rarely justified for actual policy.")

(defnode *tax-incidence* taxation-concept
  :name "Tax incidence"
  :description "Who bears the burden of a tax, which may differ from who legally pays it.
Burden falls more on the more inelastic side of the market. Payroll tax:
employers pay half legally but workers bear most economically. Sales tax: depends
on demand and supply elasticities. General equilibrium effects matter.")

(defnode *progressive-taxation* taxation-concept
  :name "Progressive taxation"
  :description "Tax system where the average tax rate rises with income. Marginal rates
increase through tax brackets. Justifications: diminishing marginal utility of
income, ability-to-pay principle, redistribution. US federal income tax: 10% to
37%. Saez and Zucman: effective rates less progressive than statutory.")

(defnode *deadweight-loss-taxation* taxation-concept
  :name "Deadweight loss of taxation"
  :description "Efficiency loss from taxes distorting economic decisions. Harberger triangle:
DWL = 0.5 * t^2 * Q * (Ed*Es)/(Ed+Es). Grows with square of tax rate.
Lump-sum taxes have zero DWL but are impractical (require information about
ability). Excess burden concept. Income tax distorts labor-leisure choice.")

;;; ===========================================================================
;;; Social choice
;;; ===========================================================================

(defnode *Arrows-impossibility-theorem* social-choice-concept
  :name "Arrow's impossibility theorem"
  :description "No voting system with three or more alternatives satisfies all of:
unrestricted domain, Pareto efficiency, independence of irrelevant alternatives,
and non-dictatorship. Arrow (1951). Foundational result in social choice theory.
Any aggregation of preferences must sacrifice at least one desirable property.
Nobel Prize 1972.")

(defnode *median-voter-theorem* social-choice-concept
  :name "Median voter theorem"
  :description "Under single-peaked preferences and one-dimensional issue space, the
preferred outcome of the median voter wins in majority rule. Downs (1957):
political parties converge to median position. Conditions often violated:
multidimensional issues, non-single-peaked preferences, strategic behavior.")

(defnode *Condorcet-paradox-econ* social-choice-concept
  :name "Condorcet paradox"
  :description "Majority preferences can be intransitive: A beats B, B beats C, but C
beats A. Condorcet (1785). Demonstrates that rational individual preferences
do not aggregate to rational social preferences. Probability increases with
number of alternatives. Motivates Arrow's theorem.")

(defnode *public-choice-theory* social-choice-concept
  :name "Public choice theory"
  :description "Application of economic methods to political behavior. Politicians as
self-interested actors, not benevolent social planners. Buchanan and Tullock (1962).
Government failure: rent-seeking, logrolling, bureaucratic empire-building.
Constitutional economics. Nobel Prize 1986 (Buchanan).")

(defnode *rent-seeking* public-econ-concept
  :name "Rent-seeking"
  :description "Expending resources to capture economic rents through political process
rather than productive activity. Tullock (1967), Krueger (1974). Lobbying for
trade protection, favorable regulation, subsidies. Social cost exceeds the rent
itself due to wasted resources. Reduces economic efficiency.")

(defnode *regulatory-capture* public-econ-concept
  :name "Regulatory capture"
  :description "Regulatory agencies come to serve the interests of the industries they
regulate rather than the public interest. Stigler (1971). Industry has concentrated
interests and resources to influence regulators. Public has diffuse interests.
Revolving door between regulators and industry. Nobel Prize 1982 (Stigler).")
