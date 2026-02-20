;;;; game-theory-econ.lisp — Strategic interaction, mechanism design,
;;;;                        auction theory, bargaining
;;;;
;;;; Economic applications of game theory: how rational agents interact
;;;; strategically in markets, institutions, and negotiations.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Strategic interaction
;;; ===========================================================================

(defnode *dominant-strategy* game-theory-econ-concept
  :name "Dominant strategy"
  :description "A strategy that is optimal regardless of what other players do.
Strictly dominant: always better. Weakly dominant: never worse, sometimes better.
Dominant strategy equilibrium: all players play dominant strategies. Rare in
practice but powerful when it exists. Prisoner's dilemma: defection is dominant.")

(defnode *nash-equilibrium-econ* game-theory-econ-concept
  :name "Nash equilibrium (economics)"
  :description "Strategy profile where no player can profitably deviate unilaterally.
Central solution concept in economics. Every finite game has at least one (Nash
1950). May be inefficient (Prisoner's dilemma). Multiple equilibria common in
coordination games. Refinements: subgame perfect, trembling hand.")

(defnode *mixed-strategy* game-theory-econ-concept
  :name "Mixed strategy"
  :description "Randomization over pure strategies according to a probability distribution.
Nash's theorem: every finite game has a mixed-strategy equilibrium. Interpretation:
actual randomization vs. population frequencies vs. beliefs. Matching pennies
has only mixed-strategy equilibrium.")

(defnode *subgame-perfect-equilibrium* game-theory-econ-concept
  :name "Subgame perfect equilibrium"
  :description "Nash equilibrium where players' strategies constitute a Nash equilibrium
in every subgame. Eliminates non-credible threats. Found by backward induction
in finite games. Selten (1965). Refines Nash equilibrium in sequential games.
Foundation for analyzing commitment and credibility.")

(defnode *bayesian-game* game-theory-econ-concept
  :name "Bayesian game"
  :description "Game with incomplete information: players uncertain about others' types
(payoffs, strategies, beliefs). Harsanyi (1967): model as game where Nature
chooses types. Bayesian Nash equilibrium: each type maximizes expected payoff
given beliefs about others' types. Nobel Prize 1994.")

(defnode *evolutionary-game-econ* game-theory-econ-concept
  :name "Evolutionary game theory (economics)"
  :description "Application of evolutionary dynamics to economic behavior. Strategies
spread through imitation and selection rather than rational calculation.
Evolutionarily stable strategy (ESS): resistant to invasion by mutant strategies.
Explains conventions, norms, and institutional persistence.")

(defnode *repeated-game* game-theory-econ-concept
  :name "Repeated game"
  :description "Game played multiple times by the same players. Finitely repeated:
backward induction often unravels cooperation. Infinitely repeated: folk theorem
shows many equilibria sustainable through trigger strategies. Cooperation possible
when players value future sufficiently (discount factor close to 1).")

;;; ===========================================================================
;;; Mechanism design
;;; ===========================================================================

(defnode *mechanism-design* mechanism-design-concept
  :name "Mechanism design"
  :description "Reverse game theory: designing rules of a game to achieve desired
outcomes given strategic behavior. Hurwicz (1960s), Maskin, Myerson. Revelation
principle: restrict attention to direct mechanisms. Applications: auctions,
voting, regulation, matching markets. Nobel Prize 2007.")

(defnode *incentive-compatibility* mechanism-design-concept
  :name "Incentive compatibility"
  :description "A mechanism is incentive compatible if truthful reporting is optimal for
all agents. Dominant strategy IC (DSIC): truth-telling regardless of others.
Bayesian IC (BIC): truth-telling in expectation. Groves mechanisms achieve DSIC
for quasi-linear preferences. Key constraint in mechanism design.")

(defnode *revelation-principle* mechanism-design-concept
  :name "Revelation principle"
  :description "For any mechanism and equilibrium, there exists a direct mechanism where
agents report types truthfully achieving the same outcome. Simplifies mechanism
design: only need to consider truthful direct mechanisms. Gibbard (1973),
Myerson (1979). Does not mean direct mechanisms are practical.")

(defnode *Vickrey-Clarke-Groves* mechanism-design-concept
  :name "Vickrey-Clarke-Groves mechanism"
  :description "Mechanism achieving efficient allocation with dominant strategy truth-
telling. Each agent pays externality imposed on others. Vickrey auction (1961)
is special case. Clarke (1971) pivot mechanism. Groves (1973) general result.
Budget balance not guaranteed. Foundation of computational mechanism design.")

(defnode *optimal-mechanism* mechanism-design-concept
  :name "Optimal mechanism"
  :description "Mechanism maximizing designer's objective subject to incentive
compatibility and participation constraints. Myerson's optimal auction (1981):
revenue-maximizing with reserve price. Revenue equivalence breaks with
asymmetric bidders or risk aversion. Virtual valuation concept.")

;;; ===========================================================================
;;; Auction theory
;;; ===========================================================================

(defnode *english-auction* auction-concept
  :name "English auction"
  :description "Ascending-price open auction. Bidders successively raise bids until only
one remains. Strategically equivalent to second-price sealed bid for private
values. Most common auction format: art, antiques, real estate. Reveals
information during bidding. Dominant strategy: bid up to value.")

(defnode *dutch-auction* auction-concept
  :name "Dutch auction"
  :description "Descending-price auction. Price starts high and decreases until a bidder
claims the item. Strategically equivalent to first-price sealed bid.
Named after Dutch flower auctions. Fast but reveals no information during
bidding. Used in US Treasury auctions (modified Dutch).")

(defnode *sealed-bid-auction* auction-concept
  :name "First-price sealed-bid auction"
  :description "Bidders submit sealed bids simultaneously; highest bidder wins and pays
their bid. Optimal bid below true value (bid shading). No dominant strategy;
bid depends on beliefs about others. Revenue equivalent to English and Dutch
auctions under private values (revenue equivalence theorem).")

(defnode *Vickrey-auction* auction-concept
  :name "Vickrey auction (second-price sealed bid)"
  :description "Sealed-bid auction where highest bidder wins but pays second-highest bid.
Dominant strategy: bid true value. Vickrey (1961). Truthful, efficient, simple.
Used by eBay (proxy bidding), Google (ad auctions, modified). Foundation for
VCG mechanism. Nobel Prize 1996.")

(defnode *winners-curse* auction-concept
  :name "Winner's curse"
  :description "In common-value auctions, the winner tends to have the most optimistic
estimate and likely overpaid. Rational bidders shade bids to account for this.
Capen, Clapp, Campbell (1971) in oil lease auctions. More bidders increase the
curse. Experienced bidders adjust; inexperienced do not.")

(defnode *revenue-equivalence* auction-concept
  :name "Revenue equivalence theorem"
  :description "Under standard assumptions (risk-neutral bidders, independent private
values, symmetric), all standard auctions yield the same expected revenue.
Vickrey (1961), Myerson (1981), Riley-Samuelson (1981). Breaks with risk
aversion, asymmetry, common values, or budget constraints.")

;;; ===========================================================================
;;; Bargaining theory
;;; ===========================================================================

(defnode *nash-bargaining-solution* bargaining-concept
  :name "Nash bargaining solution"
  :description "Axiomatic solution to the bargaining problem: maximize product of
players' gains over disagreement point. Nash (1950). Axioms: Pareto efficiency,
symmetry, independence of irrelevant alternatives, invariance to affine
transformations. Unique solution satisfying all axioms.")

(defnode *Rubinstein-bargaining* bargaining-concept
  :name "Rubinstein bargaining model"
  :description "Strategic model of alternating-offers bargaining with discounting.
Unique subgame-perfect equilibrium: immediate agreement. More patient player
gets larger share. As time between offers shrinks, converges to Nash bargaining
solution. Rubinstein (1982). Foundation of non-cooperative bargaining theory.")

(defnode *ultimatum-game* bargaining-concept
  :name "Ultimatum game"
  :description "One player proposes a split; the other accepts or rejects (both get
nothing). Subgame perfect: proposer offers minimum, responder accepts. Experiments:
proposers offer 40-50%, offers below 20% usually rejected. Challenges pure
self-interest. Guth, Schmittberger, Schwarze (1982).")

(defnode *hold-up-problem* bargaining-concept
  :name "Hold-up problem"
  :description "After one party makes a relationship-specific investment, the other can
exploit the dependency in renegotiation. Anticipation of hold-up leads to
underinvestment. Solutions: vertical integration, long-term contracts, reputation.
Williamson's transaction cost economics. Klein, Crawford, Alchian (1978).")

(defnode *Coase-theorem* bargaining-concept
  :name "Coase theorem"
  :description "If property rights are well-defined and transaction costs are zero,
bargaining leads to efficient allocation regardless of initial rights assignment.
Coase (1960). Foundation of law and economics. In practice, transaction costs
are rarely zero, so initial assignment matters. Nobel Prize 1991.")
