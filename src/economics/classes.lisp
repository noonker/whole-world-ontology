;;;; classes.lisp — CLOS class hierarchy for the economics domain
;;;;
;;;; The class hierarchy encodes the primary taxonomic (is-a) relationships.
;;;; Additional cross-cutting relationships are captured as edges in
;;;; relationships.lisp.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; MICROECONOMICS hierarchy
;;; ===========================================================================

(defclass microeconomic-concept (ontology-node) ()
  (:documentation "A general concept in microeconomics."))

(defclass market-structure (ontology-node) ()
  (:documentation "A type of market organization: perfect competition, monopoly, oligopoly, etc."))

(defclass consumer-theory-concept (ontology-node) ()
  (:documentation "A concept in consumer theory: utility, demand, consumer surplus."))

(defclass production-concept (ontology-node) ()
  (:documentation "A concept in production theory: production functions, costs, returns to scale."))

(defclass welfare-concept (ontology-node) ()
  (:documentation "A concept in welfare economics: efficiency, deadweight loss, market failure."))

;;; ===========================================================================
;;; MACROECONOMICS hierarchy
;;; ===========================================================================

(defclass macroeconomic-concept (ontology-node) ()
  (:documentation "A general concept in macroeconomics."))

(defclass aggregate-measure (ontology-node) ()
  (:documentation "An aggregate economic measure: GDP, inflation rate, unemployment rate."))

(defclass policy-instrument (ontology-node) ()
  (:documentation "A macroeconomic policy tool: fiscal policy, monetary policy, interest rates."))

(defclass growth-model (ontology-node) ()
  (:documentation "A model of economic growth: Solow, endogenous, Harrod-Domar."))

(defclass business-cycle-concept (ontology-node) ()
  (:documentation "A concept related to business cycles: recession, expansion, leading indicators."))

;;; ===========================================================================
;;; FINANCIAL ECONOMICS hierarchy
;;; ===========================================================================

(defclass financial-concept (ontology-node) ()
  (:documentation "A general concept in financial economics."))

(defclass asset-pricing-model (ontology-node) ()
  (:documentation "A model for pricing financial assets: CAPM, APT, Fama-French."))

(defclass financial-instrument (ontology-node) ()
  (:documentation "A financial instrument: stocks, bonds, derivatives, options."))

(defclass risk-concept (ontology-node) ()
  (:documentation "A concept related to financial risk: systematic, idiosyncratic, VaR."))

(defclass banking-concept (ontology-node) ()
  (:documentation "A concept in banking: fractional reserve, central banking, money creation."))

;;; ===========================================================================
;;; GAME THEORY (ECONOMICS) hierarchy
;;; ===========================================================================

(defclass game-theory-econ-concept (ontology-node) ()
  (:documentation "A game theory concept as applied in economics."))

(defclass mechanism-design-concept (ontology-node) ()
  (:documentation "A concept in mechanism design: incentive compatibility, revelation principle."))

(defclass auction-concept (ontology-node) ()
  (:documentation "A type or property of auction: English, Dutch, Vickrey, combinatorial."))

(defclass bargaining-concept (ontology-node) ()
  (:documentation "A concept in bargaining theory: Nash bargaining, Rubinstein model."))

;;; ===========================================================================
;;; INTERNATIONAL ECONOMICS hierarchy
;;; ===========================================================================

(defclass international-econ-concept (ontology-node) ()
  (:documentation "A general concept in international economics."))

(defclass trade-theory (ontology-node) ()
  (:documentation "A theory of international trade: comparative advantage, Heckscher-Ohlin."))

(defclass exchange-rate-concept (ontology-node) ()
  (:documentation "A concept related to exchange rates: fixed/floating, PPP, interest rate parity."))

(defclass trade-policy-concept (ontology-node) ()
  (:documentation "A trade policy instrument: tariffs, quotas, trade agreements."))

;;; ===========================================================================
;;; LABOR ECONOMICS hierarchy
;;; ===========================================================================

(defclass labor-concept (ontology-node) ()
  (:documentation "A general concept in labor economics."))

(defclass wage-theory (ontology-node) ()
  (:documentation "A theory of wage determination: marginal productivity, efficiency wages."))

(defclass human-capital-concept (ontology-node) ()
  (:documentation "A concept related to human capital: education, training, experience."))

(defclass labor-market-concept (ontology-node) ()
  (:documentation "A concept about labor markets: unemployment types, search and matching."))

;;; ===========================================================================
;;; PUBLIC ECONOMICS hierarchy
;;; ===========================================================================

(defclass public-econ-concept (ontology-node) ()
  (:documentation "A general concept in public economics."))

(defclass public-good-concept (ontology-node) ()
  (:documentation "A type of public good: pure, impure, common pool resource, club good."))

(defclass externality-concept (ontology-node) ()
  (:documentation "A concept related to externalities: positive/negative, Pigovian taxes."))

(defclass taxation-concept (ontology-node) ()
  (:documentation "A concept in taxation theory: income, consumption, optimal taxation."))

(defclass social-choice-concept (ontology-node) ()
  (:documentation "A concept in social choice theory: Arrow's theorem, voting paradoxes."))

;;; ===========================================================================
;;; DEVELOPMENT ECONOMICS hierarchy
;;; ===========================================================================

(defclass development-concept (ontology-node) ()
  (:documentation "A general concept in development economics."))

(defclass poverty-concept (ontology-node) ()
  (:documentation "A concept related to poverty: absolute, relative, poverty traps."))

(defclass inequality-concept (ontology-node) ()
  (:documentation "A concept related to inequality: Gini, Lorenz curve, income distribution."))

(defclass institutional-concept (ontology-node) ()
  (:documentation "A concept about economic institutions: property rights, rule of law, governance."))

;;; ===========================================================================
;;; BEHAVIORAL ECONOMICS hierarchy
;;; ===========================================================================

(defclass behavioral-econ-concept (ontology-node) ()
  (:documentation "A general concept in behavioral economics."))

(defclass cognitive-bias-econ (ontology-node) ()
  (:documentation "A cognitive bias relevant to economic decision-making."))

(defclass decision-theory-concept (ontology-node) ()
  (:documentation "A concept in decision theory: expected utility, prospect theory."))

(defclass nudge-concept (ontology-node) ()
  (:documentation "A concept related to nudge theory: choice architecture, defaults."))

;;; ===========================================================================
;;; ECONOMIC HISTORY & THOUGHT hierarchy
;;; ===========================================================================

(defclass economic-school (ontology-node) ()
  (:documentation "A school of economic thought: classical, Keynesian, Austrian, etc."))

(defclass economic-system (ontology-node) ()
  (:documentation "An economic system: capitalism, socialism, mixed economy."))

(defclass economic-event (ontology-node) ()
  (:documentation "A historically significant economic event or era."))

;;; ===========================================================================
;;; ECONOMETRICS hierarchy
;;; ===========================================================================

(defclass econometric-concept (ontology-node) ()
  (:documentation "A general concept in econometrics."))

(defclass causal-inference-concept (ontology-node) ()
  (:documentation "A method for causal inference: IV, RDD, diff-in-diff, natural experiments."))

(defclass time-series-econ-concept (ontology-node) ()
  (:documentation "A time series econometrics concept: ARIMA, VAR, cointegration."))
