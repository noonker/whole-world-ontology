;;;; behavioral-economics.lisp — Bounded rationality, heuristics, biases,
;;;;                            prospect theory, nudges
;;;;
;;;; The study of how psychological factors affect economic decisions:
;;;; departures from perfect rationality and their implications for
;;;; markets, policy, and welfare.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Bounded rationality
;;; ===========================================================================

(defnode *bounded-rationality* behavioral-econ-concept
  :name "Bounded rationality"
  :description "Herbert Simon (1955): human decision-makers have limited cognitive
resources, information, and time. They satisfice rather than optimize. Contrasts
with neoclassical homo economicus. Foundation of behavioral economics. People use
heuristics that are usually good enough but sometimes produce systematic errors.
Nobel Prize 1978.")

(defnode *satisficing* behavioral-econ-concept
  :name "Satisficing"
  :description "Choosing an option that meets a minimum threshold of acceptability rather
than optimizing. Simon (1956). Search stops when a 'good enough' option is found.
Adaptive in complex environments where optimization is impossible. Aspiration
levels adjust based on experience.")

(defnode *heuristics-econ* behavioral-econ-concept
  :name "Heuristics (economics)"
  :description "Mental shortcuts for making decisions under uncertainty. Tversky and
Kahneman (1974): availability, representativeness, anchoring. Often effective
but produce systematic biases. Gigerenzer: fast and frugal heuristics can
outperform optimization in uncertain environments. Dual process theory context.")

(defnode *cognitive-bias-concept* behavioral-econ-concept
  :name "Cognitive bias (economics)"
  :description "Systematic deviations from rational decision-making. Affect consumers,
investors, managers, and policymakers. Kahneman and Tversky: catalog of biases.
Implications: market anomalies, suboptimal saving, excessive trading, price
bubbles. Debiasing: education, decision architecture, algorithms.")

(defnode *dual-process-theory-econ* behavioral-econ-concept
  :name "Dual process theory (economics)"
  :description "Two systems of thinking: System 1 (fast, automatic, intuitive) and
System 2 (slow, deliberate, analytical). Kahneman (2011) Thinking, Fast and Slow.
Most economic decisions use System 1. Biases arise from System 1 shortcuts.
Financial decisions, consumption choices, risk assessment. Nobel Prize 2002.")

;;; ===========================================================================
;;; Cognitive biases
;;; ===========================================================================

(defnode *anchoring-bias* cognitive-bias-econ
  :name "Anchoring bias"
  :description "Initial information disproportionately influences subsequent judgments.
Tversky and Kahneman (1974). In negotiations: first offer anchors bargaining.
In finance: analysts anchored to past prices. In real estate: listing price
anchors valuations. Robust across domains and expertise levels.")

(defnode *framing-effect* cognitive-bias-econ
  :name "Framing effect"
  :description "Decisions influenced by how choices are presented, violating invariance
axiom. Tversky and Kahneman (1981): 'Asian disease problem.' Gain frame:
risk-averse. Loss frame: risk-seeking. '90% fat-free' vs. '10% fat.' Default
options as framing. Implications for policy communication and marketing.")

(defnode *loss-aversion* cognitive-bias-econ
  :name "Loss aversion"
  :description "Losses loom larger than equivalent gains: typically ~2x. Kahneman and
Tversky (1979). Explains endowment effect, status quo bias, disposition effect
in investing, insurance purchasing. Loss aversion coefficient ~2.0-2.5. Reference
dependence: outcomes evaluated relative to a reference point, not absolute level.")

(defnode *endowment-effect* cognitive-bias-econ
  :name "Endowment effect"
  :description "People value goods more highly once they own them. Willingness to accept
(WTA) exceeds willingness to pay (WTP). Thaler (1980). Coffee mug experiments:
owners demand ~2x what buyers would pay. Explained by loss aversion. Challenges
Coase theorem: initial allocation matters. Markets reduce but don't eliminate.")

(defnode *status-quo-bias* cognitive-bias-econ
  :name "Status quo bias"
  :description "Disproportionate preference for the current state of affairs. Samuelson
and Zeckhauser (1988). Mechanisms: loss aversion, regret avoidance, cognitive
effort of change. Default effects in organ donation, retirement saving, insurance.
Powerful in policy: default enrollment in 401(k) dramatically increases saving.")

(defnode *present-bias* cognitive-bias-econ
  :name "Present bias"
  :description "Overweighting immediate rewards relative to future rewards beyond what
exponential discounting predicts. Quasi-hyperbolic discounting: beta-delta model
(Laibson 1997). Explains procrastination, undersaving, overconsumption, addiction.
Time-inconsistent preferences: plans differ from actions. Commitment devices help.")

(defnode *availability-bias* cognitive-bias-econ
  :name "Availability bias"
  :description "Estimating probability by ease of recall rather than actual frequency.
Tversky and Kahneman (1973). Dramatic events overweighted: plane crashes vs. car
accidents. Media coverage distorts risk perception. Insurance demand spikes after
salient disasters. Investor overreaction to recent news.")

(defnode *confirmation-bias-econ* cognitive-bias-econ
  :name "Confirmation bias (economics)"
  :description "Tendency to seek, interpret, and remember information confirming existing
beliefs. In investing: holding losing stocks, ignoring disconfirming evidence.
In forecasting: overconfidence in predictions. In policy: partisan interpretation
of economic data. Contributes to bubbles and delayed recognition of downturns.")

;;; ===========================================================================
;;; Prospect theory
;;; ===========================================================================

(defnode *prospect-theory* decision-theory-concept
  :name "Prospect theory"
  :description "Descriptive theory of decision-making under risk. Kahneman and Tversky
(1979). Key features: reference dependence, loss aversion, diminishing
sensitivity, probability weighting. Value function: concave for gains, convex
for losses, steeper for losses. Explains violations of expected utility theory.
Nobel Prize 2002. Cumulative prospect theory (1992) handles multiple outcomes.")

(defnode *reference-dependence* decision-theory-concept
  :name "Reference dependence"
  :description "Outcomes evaluated relative to a reference point, not absolute levels.
Reference point typically status quo, expectations, or aspirations. Gains and
losses defined relative to reference. Koszegi-Rabin (2006): expectations-based
reference points. Central to prospect theory. Explains many 'anomalies' in
standard economics.")

(defnode *diminishing-sensitivity* decision-theory-concept
  :name "Diminishing sensitivity"
  :description "Marginal impact of gains or losses decreases with distance from reference
point. Difference between $100 and $200 feels larger than between $1100 and
$1200. Value function concave for gains, convex for losses. Parallel to
Weber-Fechner law in psychophysics. Risk-averse for gains, risk-seeking for
losses.")

(defnode *probability-weighting* decision-theory-concept
  :name "Probability weighting"
  :description "People overweight small probabilities and underweight large probabilities.
Weighting function: inverse-S shaped. Explains lottery ticket purchases
(overweighting small gain probability) and insurance buying (overweighting small
loss probability) simultaneously. Fourfold pattern of risk attitudes.")

;;; ===========================================================================
;;; Nudges and choice architecture
;;; ===========================================================================

(defnode *nudge-theory* nudge-concept
  :name "Nudge theory"
  :description "Designing choice environments to steer behavior while preserving freedom
of choice. Thaler and Sunstein (2008). Exploit predictable biases to improve
outcomes. Default options, simplification, social norms, salience. Government
nudge units: UK Behavioural Insights Team, US SBST. Nobel Prize 2017 (Thaler).")

(defnode *choice-architecture* nudge-concept
  :name "Choice architecture"
  :description "The design of environments in which people make choices. No neutral way
to present options: every design nudges. Elements: defaults, attribute ordering,
information salience, number of options, social comparisons. Supermarket layout,
website design, form design all are choice architecture.")

(defnode *libertarian-paternalism* nudge-concept
  :name "Libertarian paternalism"
  :description "Policy approach steering people toward better choices while preserving
freedom to choose otherwise. Thaler and Sunstein (2003). Libertarian: maintain
choice. Paternalistic: influence toward welfare-improving outcomes. Auto-enrollment
in retirement saving with opt-out. Criticized for defining 'better' paternalistically.")

(defnode *default-effect* nudge-concept
  :name "Default effect"
  :description "People tend to stick with pre-selected options. Default enrollment in
organ donation: opt-out countries have ~90% participation vs. ~15% for opt-in.
Default 401(k) enrollment: participation from ~49% to ~86%. Power of defaults
comes from status quo bias, effort costs, and implied endorsement.")

(defnode *commitment-device* nudge-concept
  :name "Commitment device"
  :description "Voluntary restriction on future choices to overcome self-control problems.
Ulysses and the Sirens. Examples: automatic payroll deductions, StickK.com
contracts, Christmas savings clubs, gym membership commitments. Addresses time-
inconsistent preferences. People willingly restrict future selves when aware of
present bias.")
