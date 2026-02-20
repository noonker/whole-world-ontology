;;;; microeconomics.lisp — Supply/demand, consumer theory, production,
;;;;                      market structures, welfare economics
;;;;
;;;; The study of individual agents' decisions regarding allocation of
;;;; scarce resources and the interactions among those agents.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Supply and demand
;;; ===========================================================================

(defnode *supply-and-demand* microeconomic-concept
  :name "Supply and demand"
  :description "The fundamental model of price determination in a market. Demand
curves slope downward (consumers buy more at lower prices); supply curves slope
upward (producers supply more at higher prices). Equilibrium where curves
intersect determines market price and quantity.")

(defnode *law-of-demand* microeconomic-concept
  :name "Law of demand"
  :description "Ceteris paribus, as the price of a good increases, the quantity
demanded decreases, and vice versa. Follows from diminishing marginal utility
and the substitution effect. One of the most robust empirical regularities in
economics.")

(defnode *law-of-supply* microeconomic-concept
  :name "Law of supply"
  :description "Ceteris paribus, as the price of a good increases, the quantity
supplied increases. Producers are willing to supply more at higher prices because
of increasing marginal costs and the profit motive.")

(defnode *price-elasticity* microeconomic-concept
  :name "Price elasticity of demand"
  :description "Measures responsiveness of quantity demanded to price changes:
E_d = (%change Q) / (%change P). Elastic if |E_d| > 1, inelastic if |E_d| < 1,
unit elastic if |E_d| = 1. Determines revenue effects of price changes.")

(defnode *income-elasticity* microeconomic-concept
  :name "Income elasticity of demand"
  :description "Measures responsiveness of demand to income changes:
E_I = (%change Q) / (%change I). Normal goods: E_I > 0. Inferior goods: E_I < 0.
Luxury goods: E_I > 1. Necessities: 0 < E_I < 1.")

(defnode *cross-elasticity* microeconomic-concept
  :name "Cross elasticity of demand"
  :description "Measures responsiveness of demand for good X to price changes of
good Y: E_XY = (%change Q_X) / (%change P_Y). Substitutes: E_XY > 0.
Complements: E_XY < 0. Independent goods: E_XY = 0.")

(defnode *market-equilibrium* microeconomic-concept
  :name "Market equilibrium"
  :description "The state where quantity supplied equals quantity demanded at the
prevailing price. No tendency for price to change. Stable equilibrium: market
forces restore equilibrium after perturbation. Foundation of price theory.")

;;; ===========================================================================
;;; Consumer theory
;;; ===========================================================================

(defnode *utility-function* consumer-theory-concept
  :name "Utility function"
  :description "Mathematical representation of consumer preferences: U(x1, x2, ...).
Ordinal utility: only ranking matters. Cardinal utility: magnitude matters.
Expected utility extends to choice under uncertainty. Foundation of demand theory.")

(defnode *marginal-utility* consumer-theory-concept
  :name "Marginal utility"
  :description "The additional utility from consuming one more unit of a good:
MU = dU/dx. Law of diminishing marginal utility: MU decreases as consumption
increases. Consumer optimum where MU/P is equal across goods.")

(defnode *indifference-curve* consumer-theory-concept
  :name "Indifference curve"
  :description "Locus of consumption bundles yielding equal utility. Properties:
downward-sloping, convex to origin, do not intersect. Marginal rate of
substitution (MRS) is the slope. Consumer optimum where indifference curve
is tangent to budget constraint.")

(defnode *budget-constraint* consumer-theory-concept
  :name "Budget constraint"
  :description "The set of affordable consumption bundles given income and prices:
P1*x1 + P2*x2 <= I. Slope = -P1/P2 (relative price). Changes in income shift
the constraint; changes in prices rotate it. Defines the feasible set.")

(defnode *consumer-surplus* consumer-theory-concept
  :name "Consumer surplus"
  :description "The difference between what consumers are willing to pay and what
they actually pay. Graphically, the area between the demand curve and the market
price. Measures consumer welfare gains from market participation. Marshallian
consumer surplus uses the ordinary demand curve.")

(defnode *revealed-preference* consumer-theory-concept
  :name "Revealed preference"
  :description "Theory inferring preferences from observed choices rather than
assuming a utility function. Weak Axiom (WARP): if X chosen when Y available,
Y never chosen when X available. Strong Axiom (SARP) rules out cycles.
Samuelson's foundational contribution to demand theory.")

;;; ===========================================================================
;;; Production theory
;;; ===========================================================================

(defnode *production-function* production-concept
  :name "Production function"
  :description "Mathematical relationship between inputs and output: Q = f(L, K, ...).
Cobb-Douglas: Q = A*L^alpha*K^beta. Leontief: fixed proportions. CES: constant
elasticity of substitution. Determines technical efficiency of production.")

(defnode *marginal-product* production-concept
  :name "Marginal product"
  :description "Additional output from one more unit of an input, holding others fixed:
MP_L = dQ/dL. Determines input demand and wage rates in competitive markets.
Related to marginal cost through the reciprocal relationship: MC = w/MP_L.")

(defnode *returns-to-scale* production-concept
  :name "Returns to scale"
  :description "How output changes when all inputs are scaled proportionally.
Increasing returns: output more than doubles when inputs double. Constant: output
exactly doubles. Decreasing: output less than doubles. Determines long-run
industry structure.")

(defnode *economies-of-scale* production-concept
  :name "Economies of scale"
  :description "Decrease in average cost as output increases. Sources: specialization,
bulk purchasing, spreading fixed costs, network effects. Internal (within firm)
vs. external (industry-wide). Basis for natural monopoly and industrial policy.")

(defnode *cost-curves* production-concept
  :name "Cost curves"
  :description "Graphical representation of cost functions. Short-run: fixed and variable
costs, U-shaped average cost, upward-sloping marginal cost. Long-run: all costs
variable, envelope of short-run curves. MC intersects ATC at its minimum.")

(defnode *diminishing-returns* production-concept
  :name "Diminishing marginal returns"
  :description "As one input increases (others fixed), marginal product eventually
declines. Not the same as decreasing returns to scale (which involves scaling all
inputs). Causes upward-sloping short-run supply curves. One of the oldest laws
in economics.")

;;; ===========================================================================
;;; Market structures
;;; ===========================================================================

(defnode *perfect-competition* market-structure
  :name "Perfect competition"
  :description "Market with many firms, homogeneous products, free entry/exit, and
perfect information. Firms are price takers: P = MC. Long-run equilibrium:
zero economic profit, P = min ATC. Allocatively and productively efficient.
Benchmark for evaluating other market structures.")

(defnode *monopoly* market-structure
  :name "Monopoly"
  :description "Single seller with no close substitutes. Sets price above marginal cost:
MR = MC but P > MC. Deadweight loss from reduced output. Sources of monopoly power:
barriers to entry, economies of scale, patents, network effects. Subject to
antitrust regulation.")

(defnode *monopolistic-competition* market-structure
  :name "Monopolistic competition"
  :description "Many firms selling differentiated products with free entry/exit.
Short-run monopoly power from product differentiation; long-run zero profit from
entry. Excess capacity relative to perfect competition. Chamberlain's model.
Examples: restaurants, retail.")

(defnode *oligopoly* market-structure
  :name "Oligopoly"
  :description "Few large firms dominate the market. Strategic interaction: each firm's
decisions affect others. Models: Cournot (quantity), Bertrand (price), Stackelberg
(leader-follower). Tendency toward collusion (cartels) or competition. Game theory
essential for analysis.")

(defnode *monopsony* market-structure
  :name "Monopsony"
  :description "Single buyer in a market. The buyer's equivalent of monopoly. Pays below
marginal revenue product: wage below MRP_L. Results in deadweight loss from
underemployment. Robinson's contribution. Important in labor markets with few
employers.")

(defnode *natural-monopoly* market-structure
  :name "Natural monopoly"
  :description "Industry where a single firm can serve the entire market at lower cost than
multiple firms. Arises from high fixed costs and economies of scale: average cost
continuously declining over relevant output range. Utilities and railroads as
classic examples. Typically subject to price regulation.")

;;; ===========================================================================
;;; Welfare economics
;;; ===========================================================================

(defnode *pareto-efficiency* welfare-concept
  :name "Pareto efficiency"
  :description "An allocation where no one can be made better off without making someone
else worse off. Three conditions: exchange efficiency, production efficiency,
output-mix efficiency. Competitive equilibrium is Pareto efficient (First Welfare
Theorem). Does not address distributional fairness.")

(defnode *deadweight-loss* welfare-concept
  :name "Deadweight loss"
  :description "Loss of total surplus from an inefficient allocation. Arises from
monopoly pricing, taxation, price controls, externalities. Measured as the area
of the triangle between supply and demand curves over the range of lost
transactions. Harberger triangle approximation.")

(defnode *market-failure* welfare-concept
  :name "Market failure"
  :description "Situation where free markets fail to allocate resources efficiently.
Sources: externalities, public goods, asymmetric information, market power,
incomplete markets, bounded rationality. Provides economic rationale for
government intervention. Not all market failures warrant intervention.")

(defnode *asymmetric-information* welfare-concept
  :name "Asymmetric information"
  :description "One party in a transaction has more or better information than the other.
Leads to adverse selection (pre-contractual) and moral hazard (post-contractual).
Akerlof's market for lemons, Spence's signaling, Stiglitz's screening.
Nobel-winning insights.")

(defnode *moral-hazard-econ* welfare-concept
  :name "Moral hazard"
  :description "Risk that a party insulated from risk behaves differently than if fully
exposed to risk. Post-contractual information asymmetry. Insurance: insured takes
more risk. Banking: too-big-to-fail increases risk-taking. Solutions: deductibles,
monitoring, incentive alignment.")

(defnode *adverse-selection* welfare-concept
  :name "Adverse selection"
  :description "Pre-contractual information asymmetry where bad types are more likely to
participate. Akerlof's lemons problem: used car buyers can't distinguish quality,
so good cars exit the market. Insurance: sicker people more likely to buy.
Solutions: signaling, screening, mandatory participation.")
