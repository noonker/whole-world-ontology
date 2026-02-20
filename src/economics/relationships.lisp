;;;; relationships.lisp — Economics domain relationships (edges) and initialization
;;;;
;;;; All intra-domain edges and cross-domain links to chemistry, biology,
;;;; computation, physics, mathematics, and philosophy.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Define economics-specific relation types
;;; ===========================================================================

(defun define-economics-relations ()
  "Define all relation types specific to the economics domain."
  ;; Formal modeling
  (define-relation :economically-models
    :inverse :modeled-by
    :description "A formal model captures or represents an economic phenomenon")
  ;; Policy targeting
  (define-relation :policy-addresses
    :inverse :addressed-by-policy
    :description "A policy instrument targets or addresses an economic problem")
  ;; Market failure
  (define-relation :market-failure-of
    :inverse :has-market-failure
    :description "A market failure condition arises in a particular market type")
  ;; School advocacy
  (define-relation :school-advocates
    :inverse :advocated-by-school
    :description "A school of thought advocates or emphasizes a particular position"))

;;; ===========================================================================
;;; Node registration functions
;;; ===========================================================================

(defun register-all-microeconomics-nodes ()
  "Register all microeconomics nodes."
  (dolist (node (list ;; Supply and demand
                      *supply-and-demand* *law-of-demand* *law-of-supply*
                      *price-elasticity* *income-elasticity* *cross-elasticity*
                      *market-equilibrium*
                      ;; Consumer theory
                      *utility-function* *marginal-utility* *indifference-curve*
                      *budget-constraint* *consumer-surplus* *revealed-preference*
                      ;; Production
                      *production-function* *marginal-product* *returns-to-scale*
                      *economies-of-scale* *cost-curves* *diminishing-returns*
                      ;; Market structures
                      *perfect-competition* *monopoly* *monopolistic-competition*
                      *oligopoly* *monopsony* *natural-monopoly*
                      ;; Welfare
                      *pareto-efficiency* *deadweight-loss* *market-failure*
                      *asymmetric-information* *moral-hazard-econ* *adverse-selection*))
    (register-node *ontology* node)))

(defun register-all-macroeconomics-nodes ()
  "Register all macroeconomics nodes."
  (dolist (node (list ;; Aggregates
                      *gross-domestic-product* *inflation-concept* *unemployment-rate*
                      *aggregate-demand* *aggregate-supply* *phillips-curve*
                      ;; Policy
                      *fiscal-policy* *monetary-policy* *quantitative-easing*
                      *interest-rate-policy* *automatic-stabilizers* *government-spending*
                      ;; Growth
                      *solow-growth-model* *endogenous-growth* *harrod-domar-model*
                      *total-factor-productivity* *capital-accumulation*
                      *convergence-hypothesis*
                      ;; Business cycles
                      *business-cycle* *recession-concept* *expansion-concept*
                      *real-business-cycle* *leading-indicators*
                      ;; Money
                      *money-supply* *velocity-of-money* *quantity-theory-money*
                      *money-multiplier* *liquidity-preference* *IS-LM-model*))
    (register-node *ontology* node)))

(defun register-all-financial-economics-nodes ()
  "Register all financial economics nodes."
  (dolist (node (list ;; Asset pricing
                      *efficient-market-hypothesis* *CAPM-model*
                      *arbitrage-pricing-theory* *fama-french-model*
                      *risk-premium* *alpha-finance* *beta-finance*
                      ;; Portfolio theory
                      *modern-portfolio-theory* *diversification-concept*
                      *mean-variance-optimization* *sharpe-ratio* *efficient-frontier*
                      ;; Derivatives
                      *option-pricing* *black-scholes-model* *futures-contract*
                      *forward-contract* *swap-contract* *put-call-parity*
                      ;; Risk
                      *value-at-risk* *systematic-risk* *idiosyncratic-risk*
                      *credit-risk* *liquidity-risk* *hedging-concept*
                      ;; Banking
                      *fractional-reserve-banking* *central-banking*
                      *money-creation* *lender-of-last-resort* *deposit-insurance*))
    (register-node *ontology* node)))

(defun register-all-game-theory-econ-nodes ()
  "Register all game theory (economics) nodes."
  (dolist (node (list ;; Strategic interaction
                      *dominant-strategy* *nash-equilibrium-econ* *mixed-strategy*
                      *subgame-perfect-equilibrium* *bayesian-game*
                      *evolutionary-game-econ* *repeated-game*
                      ;; Mechanism design
                      *mechanism-design* *incentive-compatibility*
                      *revelation-principle* *Vickrey-Clarke-Groves* *optimal-mechanism*
                      ;; Auctions
                      *english-auction* *dutch-auction* *sealed-bid-auction*
                      *Vickrey-auction* *winners-curse* *revenue-equivalence*
                      ;; Bargaining
                      *nash-bargaining-solution* *Rubinstein-bargaining*
                      *ultimatum-game* *hold-up-problem* *Coase-theorem*))
    (register-node *ontology* node)))

(defun register-all-international-econ-nodes ()
  "Register all international economics nodes."
  (dolist (node (list ;; Trade theory
                      *comparative-advantage* *absolute-advantage* *Heckscher-Ohlin*
                      *new-trade-theory* *gravity-model-trade* *Stolper-Samuelson*
                      *Rybczynski-theorem*
                      ;; Exchange rates
                      *exchange-rate-regime* *fixed-exchange-rate*
                      *floating-exchange-rate* *purchasing-power-parity*
                      *interest-rate-parity* *impossible-trinity*
                      ;; Balance of payments
                      *current-account* *capital-account* *trade-deficit*
                      *balance-of-payments-crisis*
                      ;; Policy
                      *tariff-concept* *quota-concept* *trade-agreement*
                      *WTO-concept* *customs-union* *free-trade-area*))
    (register-node *ontology* node)))

(defun register-all-labor-economics-nodes ()
  "Register all labor economics nodes."
  (dolist (node (list ;; Wages
                      *marginal-productivity-wages* *efficiency-wages*
                      *compensating-differentials* *wage-discrimination*
                      *gender-wage-gap* *minimum-wage*
                      ;; Human capital
                      *human-capital-theory* *education-returns*
                      *on-the-job-training* *signaling-model* *screening-model*
                      ;; Labor markets
                      *labor-supply* *labor-demand* *frictional-unemployment*
                      *structural-unemployment* *cyclical-unemployment*
                      *natural-rate-unemployment*
                      ;; Institutions
                      *labor-union* *collective-bargaining* *monopsony-labor*
                      *dual-labor-market* *insider-outsider-model*))
    (register-node *ontology* node)))

(defun register-all-public-economics-nodes ()
  "Register all public economics nodes."
  (dolist (node (list ;; Public goods
                      *pure-public-good* *impure-public-good* *common-pool-resource*
                      *free-rider-problem* *tragedy-of-commons* *club-good*
                      ;; Externalities
                      *positive-externality* *negative-externality* *Pigovian-tax*
                      *Coase-theorem-externalities* *cap-and-trade* *social-cost*
                      ;; Taxation
                      *optimal-taxation* *Ramsey-rule* *Laffer-curve*
                      *tax-incidence* *progressive-taxation* *deadweight-loss-taxation*
                      ;; Social choice
                      *Arrows-impossibility-theorem* *median-voter-theorem*
                      *Condorcet-paradox-econ* *public-choice-theory*
                      *rent-seeking* *regulatory-capture*))
    (register-node *ontology* node)))

(defun register-all-development-economics-nodes ()
  "Register all development economics nodes."
  (dolist (node (list ;; Poverty
                      *absolute-poverty* *relative-poverty* *poverty-trap*
                      *poverty-line* *multidimensional-poverty*
                      ;; Inequality
                      *Gini-coefficient* *Lorenz-curve* *income-distribution*
                      *wealth-inequality* *Kuznets-curve* *intergenerational-mobility*
                      ;; Growth & traps
                      *big-push-theory* *balanced-growth* *unbalanced-growth*
                      *import-substitution* *export-led-growth* *middle-income-trap*
                      ;; Institutions
                      *property-rights-econ* *rule-of-law-econ* *governance-quality*
                      *extractive-institutions* *inclusive-institutions*))
    (register-node *ontology* node)))

(defun register-all-behavioral-economics-nodes ()
  "Register all behavioral economics nodes."
  (dolist (node (list ;; Bounded rationality
                      *bounded-rationality* *satisficing* *heuristics-econ*
                      *cognitive-bias-concept* *dual-process-theory-econ*
                      ;; Biases
                      *anchoring-bias* *framing-effect* *loss-aversion*
                      *endowment-effect* *status-quo-bias* *present-bias*
                      *availability-bias* *confirmation-bias-econ*
                      ;; Prospect theory
                      *prospect-theory* *reference-dependence*
                      *diminishing-sensitivity* *probability-weighting*
                      ;; Nudges
                      *nudge-theory* *choice-architecture*
                      *libertarian-paternalism* *default-effect* *commitment-device*))
    (register-node *ontology* node)))

(defun register-all-economic-history-nodes ()
  "Register all economic history and thought nodes."
  (dolist (node (list ;; Schools
                      *classical-economics* *neoclassical-economics*
                      *Keynesian-economics* *monetarism* *Austrian-school*
                      *institutional-economics* *new-classical-economics*
                      *new-Keynesian-economics* *supply-side-economics*
                      *post-Keynesian-economics*
                      ;; Systems
                      *capitalism-system* *socialism-system* *mixed-economy*
                      *command-economy* *market-economy*
                      ;; Events
                      *mercantilism* *physiocracy* *industrial-revolution-econ*
                      *great-depression-event* *bretton-woods-system*
                      *stagflation-era* *great-recession-event* *Washington-consensus*
                      ;; Figures
                      *Smithian-economics* *Ricardian-economics* *Marxian-economics*))
    (register-node *ontology* node)))

(defun register-all-econometrics-nodes ()
  "Register all econometrics nodes."
  (dolist (node (list ;; Estimation
                      *ordinary-least-squares* *maximum-likelihood-econ*
                      *generalized-method-of-moments* *instrumental-variables*
                      *two-stage-least-squares*
                      ;; Causal inference
                      *randomized-control-trial* *difference-in-differences*
                      *regression-discontinuity* *synthetic-control*
                      *natural-experiment* *selection-bias*
                      ;; Time series
                      *ARIMA-model* *vector-autoregression* *cointegration-concept*
                      *stationarity-concept* *Granger-causality* *unit-root-test*
                      ;; Panel data
                      *fixed-effects-model* *random-effects-model*
                      *Hausman-test* *panel-data-concept*))
    (register-node *ontology* node)))

;;; ===========================================================================
;;; Intra-domain relationships: Microeconomics
;;; ===========================================================================

(defun relate-microeconomics ()
  "Create edges within the microeconomics subdomain."
  ;; Supply and demand
  (relate *law-of-demand* :is-a *supply-and-demand*)
  (relate *law-of-supply* :is-a *supply-and-demand*)
  (relate *market-equilibrium* :governs *supply-and-demand*)
  (relate *price-elasticity* :governs *law-of-demand*)
  (relate *income-elasticity* :governs *law-of-demand*)
  (relate *cross-elasticity* :governs *law-of-demand*)

  ;; Consumer theory
  (relate *marginal-utility* :governs *utility-function*)
  (relate *indifference-curve* :governs *utility-function*)
  (relate *budget-constraint* :governs *consumer-surplus*)
  (relate *revealed-preference* :governs *utility-function*)

  ;; Production
  (relate *marginal-product* :governs *production-function*)
  (relate *diminishing-returns* :governs *marginal-product*)
  (relate *returns-to-scale* :governs *production-function*)
  (relate *economies-of-scale* :governs *returns-to-scale*)
  (relate *cost-curves* :governs *production-function*)

  ;; Market structures
  (relate *monopoly* :has-market-failure *deadweight-loss*)
  (relate *natural-monopoly* :is-a *monopoly*)
  (relate *oligopoly* :governs *monopolistic-competition*)
  (relate *monopsony* :has-market-failure *deadweight-loss*)

  ;; Welfare
  (relate *asymmetric-information* :is-a *market-failure*)
  (relate *moral-hazard-econ* :is-a *asymmetric-information*)
  (relate *adverse-selection* :is-a *asymmetric-information*))

;;; ===========================================================================
;;; Intra-domain relationships: Macroeconomics
;;; ===========================================================================

(defun relate-macroeconomics ()
  "Create edges within the macroeconomics subdomain."
  ;; Aggregates
  (relate *aggregate-demand* :governs *gross-domestic-product*)
  (relate *aggregate-supply* :governs *gross-domestic-product*)
  (relate *inflation-concept* :governs *phillips-curve*)
  (relate *unemployment-rate* :governs *phillips-curve*)

  ;; Policy
  (relate *fiscal-policy* :policy-addresses *recession-concept*)
  (relate *monetary-policy* :policy-addresses *inflation-concept*)
  (relate *quantitative-easing* :is-a *monetary-policy*)
  (relate *interest-rate-policy* :is-a *monetary-policy*)
  (relate *automatic-stabilizers* :is-a *fiscal-policy*)
  (relate *government-spending* :is-a *fiscal-policy*)

  ;; Growth
  (relate *endogenous-growth* :responds-to *solow-growth-model*)
  (relate *harrod-domar-model* :governs *capital-accumulation*)
  (relate *total-factor-productivity* :governs *solow-growth-model*)
  (relate *convergence-hypothesis* :governs *solow-growth-model*)

  ;; Business cycles
  (relate *recession-concept* :is-a *business-cycle*)
  (relate *expansion-concept* :is-a *business-cycle*)
  (relate *real-business-cycle* :economically-models *business-cycle*)
  (relate *leading-indicators* :governs *business-cycle*)

  ;; Money
  (relate *money-supply* :governs *quantity-theory-money*)
  (relate *velocity-of-money* :governs *quantity-theory-money*)
  (relate *money-multiplier* :governs *money-supply*)
  (relate *liquidity-preference* :governs *IS-LM-model*)
  (relate *IS-LM-model* :economically-models *aggregate-demand*))

;;; ===========================================================================
;;; Intra-domain relationships: Financial economics
;;; ===========================================================================

(defun relate-financial-economics ()
  "Create edges within the financial economics subdomain."
  ;; Asset pricing
  (relate *CAPM-model* :is-a *efficient-market-hypothesis*)
  (relate *arbitrage-pricing-theory* :responds-to *CAPM-model*)
  (relate *fama-french-model* :responds-to *CAPM-model*)
  (relate *risk-premium* :governs *CAPM-model*)
  (relate *alpha-finance* :governs *efficient-market-hypothesis*)
  (relate *beta-finance* :governs *CAPM-model*)

  ;; Portfolio theory
  (relate *diversification-concept* :governs *modern-portfolio-theory*)
  (relate *mean-variance-optimization* :governs *modern-portfolio-theory*)
  (relate *sharpe-ratio* :governs *modern-portfolio-theory*)
  (relate *efficient-frontier* :governs *modern-portfolio-theory*)

  ;; Derivatives
  (relate *black-scholes-model* :economically-models *option-pricing*)
  (relate *put-call-parity* :governs *option-pricing*)
  (relate *futures-contract* :governs *hedging-concept*)
  (relate *forward-contract* :governs *hedging-concept*)
  (relate *swap-contract* :governs *hedging-concept*)

  ;; Risk
  (relate *systematic-risk* :governs *CAPM-model*)
  (relate *idiosyncratic-risk* :governs *diversification-concept*)
  (relate *credit-risk* :governs *fractional-reserve-banking*)
  (relate *liquidity-risk* :governs *fractional-reserve-banking*)

  ;; Banking
  (relate *central-banking* :governs *money-creation*)
  (relate *money-creation* :governs *fractional-reserve-banking*)
  (relate *lender-of-last-resort* :is-a *central-banking*)
  (relate *deposit-insurance* :policy-addresses *fractional-reserve-banking*))

;;; ===========================================================================
;;; Intra-domain relationships: Game theory (economics)
;;; ===========================================================================

(defun relate-game-theory-econ ()
  "Create edges within the game theory economics subdomain."
  ;; Strategic interaction
  (relate *nash-equilibrium-econ* :responds-to *dominant-strategy*)
  (relate *mixed-strategy* :governs *nash-equilibrium-econ*)
  (relate *subgame-perfect-equilibrium* :responds-to *nash-equilibrium-econ*)
  (relate *bayesian-game* :responds-to *nash-equilibrium-econ*)
  (relate *evolutionary-game-econ* :responds-to *nash-equilibrium-econ*)
  (relate *repeated-game* :governs *nash-equilibrium-econ*)

  ;; Mechanism design
  (relate *incentive-compatibility* :governs *mechanism-design*)
  (relate *revelation-principle* :governs *mechanism-design*)
  (relate *Vickrey-Clarke-Groves* :is-a *mechanism-design*)
  (relate *optimal-mechanism* :is-a *mechanism-design*)

  ;; Auctions
  (relate *Vickrey-auction* :is-a *mechanism-design*)
  (relate *english-auction* :governs *revenue-equivalence*)
  (relate *dutch-auction* :governs *revenue-equivalence*)
  (relate *sealed-bid-auction* :governs *revenue-equivalence*)
  (relate *winners-curse* :governs *english-auction*)

  ;; Bargaining
  (relate *Rubinstein-bargaining* :responds-to *nash-bargaining-solution*)
  (relate *ultimatum-game* :responds-to *nash-bargaining-solution*)
  (relate *hold-up-problem* :governs *Coase-theorem*))

;;; ===========================================================================
;;; Intra-domain relationships: International economics
;;; ===========================================================================

(defun relate-international-economics ()
  "Create edges within the international economics subdomain."
  ;; Trade theory
  (relate *absolute-advantage* :governs *comparative-advantage*)
  (relate *Heckscher-Ohlin* :responds-to *comparative-advantage*)
  (relate *new-trade-theory* :responds-to *Heckscher-Ohlin*)
  (relate *gravity-model-trade* :economically-models *comparative-advantage*)
  (relate *Stolper-Samuelson* :governs *Heckscher-Ohlin*)
  (relate *Rybczynski-theorem* :governs *Heckscher-Ohlin*)

  ;; Exchange rates
  (relate *fixed-exchange-rate* :is-a *exchange-rate-regime*)
  (relate *floating-exchange-rate* :is-a *exchange-rate-regime*)
  (relate *purchasing-power-parity* :governs *exchange-rate-regime*)
  (relate *interest-rate-parity* :governs *exchange-rate-regime*)
  (relate *impossible-trinity* :governs *exchange-rate-regime*)

  ;; Balance of payments
  (relate *trade-deficit* :governs *current-account*)
  (relate *balance-of-payments-crisis* :governs *exchange-rate-regime*)

  ;; Policy
  (relate *tariff-concept* :policy-addresses *trade-deficit*)
  (relate *quota-concept* :policy-addresses *trade-deficit*)
  (relate *customs-union* :is-a *trade-agreement*)
  (relate *free-trade-area* :is-a *trade-agreement*)
  (relate *WTO-concept* :governs *trade-agreement*))

;;; ===========================================================================
;;; Intra-domain relationships: Labor economics
;;; ===========================================================================

(defun relate-labor-economics ()
  "Create edges within the labor economics subdomain."
  ;; Wages
  (relate *efficiency-wages* :responds-to *marginal-productivity-wages*)
  (relate *compensating-differentials* :governs *marginal-productivity-wages*)
  (relate *wage-discrimination* :responds-to *marginal-productivity-wages*)
  (relate *gender-wage-gap* :is-a *wage-discrimination*)
  (relate *minimum-wage* :policy-addresses *monopsony-labor*)

  ;; Human capital
  (relate *education-returns* :governs *human-capital-theory*)
  (relate *on-the-job-training* :governs *human-capital-theory*)
  (relate *signaling-model* :responds-to *human-capital-theory*)
  (relate *screening-model* :responds-to *human-capital-theory*)

  ;; Labor markets
  (relate *frictional-unemployment* :is-a *natural-rate-unemployment*)
  (relate *structural-unemployment* :is-a *natural-rate-unemployment*)
  (relate *cyclical-unemployment* :governs *unemployment-rate*)

  ;; Institutions
  (relate *collective-bargaining* :governs *labor-union*)
  (relate *insider-outsider-model* :governs *labor-union*)
  (relate *dual-labor-market* :responds-to *monopsony-labor*))

;;; ===========================================================================
;;; Intra-domain relationships: Public economics
;;; ===========================================================================

(defun relate-public-economics ()
  "Create edges within the public economics subdomain."
  ;; Public goods
  (relate *impure-public-good* :is-a *pure-public-good*)
  (relate *common-pool-resource* :governs *tragedy-of-commons*)
  (relate *free-rider-problem* :governs *pure-public-good*)
  (relate *club-good* :is-a *impure-public-good*)

  ;; Externalities
  (relate *Pigovian-tax* :policy-addresses *negative-externality*)
  (relate *cap-and-trade* :policy-addresses *negative-externality*)
  (relate *Coase-theorem-externalities* :responds-to *Pigovian-tax*)
  (relate *social-cost* :governs *negative-externality*)

  ;; Taxation
  (relate *Ramsey-rule* :governs *optimal-taxation*)
  (relate *Laffer-curve* :governs *optimal-taxation*)
  (relate *tax-incidence* :governs *optimal-taxation*)
  (relate *progressive-taxation* :governs *optimal-taxation*)
  (relate *deadweight-loss-taxation* :governs *optimal-taxation*)

  ;; Social choice
  (relate *Condorcet-paradox-econ* :governs *Arrows-impossibility-theorem*)
  (relate *median-voter-theorem* :responds-to *Arrows-impossibility-theorem*)
  (relate *public-choice-theory* :governs *rent-seeking*)
  (relate *regulatory-capture* :is-a *rent-seeking*))

;;; ===========================================================================
;;; Intra-domain relationships: Development economics
;;; ===========================================================================

(defun relate-development-economics ()
  "Create edges within the development economics subdomain."
  ;; Poverty
  (relate *relative-poverty* :responds-to *absolute-poverty*)
  (relate *poverty-trap* :governs *absolute-poverty*)
  (relate *multidimensional-poverty* :responds-to *absolute-poverty*)

  ;; Inequality
  (relate *Lorenz-curve* :governs *Gini-coefficient*)
  (relate *income-distribution* :governs *Gini-coefficient*)
  (relate *wealth-inequality* :governs *income-distribution*)
  (relate *Kuznets-curve* :economically-models *income-distribution*)
  (relate *intergenerational-mobility* :governs *income-distribution*)

  ;; Growth strategies
  (relate *balanced-growth* :responds-to *big-push-theory*)
  (relate *unbalanced-growth* :responds-to *balanced-growth*)
  (relate *export-led-growth* :responds-to *import-substitution*)
  (relate *middle-income-trap* :governs *convergence-hypothesis*)

  ;; Institutions
  (relate *rule-of-law-econ* :governs *property-rights-econ*)
  (relate *governance-quality* :governs *rule-of-law-econ*)
  (relate *extractive-institutions* :opposed-to *inclusive-institutions*))

;;; ===========================================================================
;;; Intra-domain relationships: Behavioral economics
;;; ===========================================================================

(defun relate-behavioral-economics ()
  "Create edges within the behavioral economics subdomain."
  ;; Bounded rationality
  (relate *satisficing* :is-a *bounded-rationality*)
  (relate *heuristics-econ* :governs *bounded-rationality*)
  (relate *cognitive-bias-concept* :governs *heuristics-econ*)
  (relate *dual-process-theory-econ* :governs *heuristics-econ*)

  ;; Biases
  (relate *anchoring-bias* :is-a *cognitive-bias-concept*)
  (relate *framing-effect* :is-a *cognitive-bias-concept*)
  (relate *loss-aversion* :is-a *cognitive-bias-concept*)
  (relate *endowment-effect* :governs *loss-aversion*)
  (relate *status-quo-bias* :governs *loss-aversion*)
  (relate *present-bias* :is-a *cognitive-bias-concept*)
  (relate *availability-bias* :is-a *cognitive-bias-concept*)
  (relate *confirmation-bias-econ* :is-a *cognitive-bias-concept*)

  ;; Prospect theory
  (relate *reference-dependence* :governs *prospect-theory*)
  (relate *diminishing-sensitivity* :governs *prospect-theory*)
  (relate *probability-weighting* :governs *prospect-theory*)
  (relate *loss-aversion* :governs *prospect-theory*)

  ;; Nudges
  (relate *choice-architecture* :governs *nudge-theory*)
  (relate *libertarian-paternalism* :governs *nudge-theory*)
  (relate *default-effect* :is-a *nudge-theory*)
  (relate *commitment-device* :is-a *nudge-theory*))

;;; ===========================================================================
;;; Intra-domain relationships: Economic history & thought
;;; ===========================================================================

(defun relate-economic-history ()
  "Create edges within the economic history subdomain."
  ;; Schools lineage
  (relate *neoclassical-economics* :responds-to *classical-economics*)
  (relate *Keynesian-economics* :responds-to *neoclassical-economics*)
  (relate *monetarism* :responds-to *Keynesian-economics*)
  (relate *Austrian-school* :responds-to *classical-economics*)
  (relate *new-classical-economics* :responds-to *Keynesian-economics*)
  (relate *new-Keynesian-economics* :responds-to *new-classical-economics*)
  (relate *supply-side-economics* :responds-to *Keynesian-economics*)
  (relate *post-Keynesian-economics* :responds-to *Keynesian-economics*)
  (relate *institutional-economics* :responds-to *neoclassical-economics*)

  ;; Figures and schools
  (relate *Smithian-economics* :governs *classical-economics*)
  (relate *Ricardian-economics* :governs *classical-economics*)
  (relate *Marxian-economics* :responds-to *classical-economics*)

  ;; Systems
  (relate *socialism-system* :opposed-to *capitalism-system*)
  (relate *mixed-economy* :responds-to *capitalism-system*)
  (relate *command-economy* :is-a *socialism-system*)
  (relate *market-economy* :is-a *capitalism-system*)

  ;; Events
  (relate *physiocracy* :responds-to *mercantilism*)
  (relate *great-depression-event* :governs *Keynesian-economics*)
  (relate *bretton-woods-system* :governs *fixed-exchange-rate*)
  (relate *stagflation-era* :responds-to *Keynesian-economics*)
  (relate *great-recession-event* :governs *post-Keynesian-economics*)
  (relate *Washington-consensus* :governs *export-led-growth*))

;;; ===========================================================================
;;; Intra-domain relationships: Econometrics
;;; ===========================================================================

(defun relate-econometrics ()
  "Create edges within the econometrics subdomain."
  ;; Estimation
  (relate *maximum-likelihood-econ* :responds-to *ordinary-least-squares*)
  (relate *generalized-method-of-moments* :responds-to *maximum-likelihood-econ*)
  (relate *instrumental-variables* :responds-to *ordinary-least-squares*)
  (relate *two-stage-least-squares* :is-a *instrumental-variables*)

  ;; Causal inference
  (relate *difference-in-differences* :responds-to *randomized-control-trial*)
  (relate *regression-discontinuity* :responds-to *randomized-control-trial*)
  (relate *synthetic-control* :responds-to *difference-in-differences*)
  (relate *natural-experiment* :governs *instrumental-variables*)
  (relate *selection-bias* :governs *instrumental-variables*)

  ;; Time series
  (relate *vector-autoregression* :responds-to *ARIMA-model*)
  (relate *cointegration-concept* :governs *stationarity-concept*)
  (relate *Granger-causality* :governs *vector-autoregression*)
  (relate *unit-root-test* :governs *stationarity-concept*)

  ;; Panel data
  (relate *random-effects-model* :responds-to *fixed-effects-model*)
  (relate *Hausman-test* :governs *fixed-effects-model*)
  (relate *Hausman-test* :governs *random-effects-model*)
  (relate *panel-data-concept* :governs *fixed-effects-model*))

;;; ===========================================================================
;;; Cross-subdomain edges (within economics)
;;; ===========================================================================

(defun relate-cross-economics ()
  "Create edges connecting economics subdomains to each other."
  ;; Micro ↔ Macro
  (relate *aggregate-demand* :governs *supply-and-demand*
          :properties '((:note . "Macro demand is sum of micro demands")))
  (relate *market-failure* :governs *fiscal-policy*
          :properties '((:note . "Market failures justify government intervention")))
  (relate *unemployment-rate* :governs *natural-rate-unemployment*)

  ;; Micro ↔ Finance
  (relate *asymmetric-information* :governs *adverse-selection*)
  (relate *moral-hazard-econ* :governs *deposit-insurance*)
  (relate *efficient-market-hypothesis* :responds-to *asymmetric-information*)

  ;; Micro ↔ Game theory
  (relate *oligopoly* :governs *nash-equilibrium-econ*)
  (relate *mechanism-design* :governs *adverse-selection*)
  (relate *Coase-theorem* :governs *Coase-theorem-externalities*)

  ;; Macro ↔ Finance
  (relate *monetary-policy* :governs *central-banking*)
  (relate *money-supply* :governs *fractional-reserve-banking*)
  (relate *great-recession-event* :governs *value-at-risk*
          :properties '((:note . "2008 crisis exposed VaR limitations")))

  ;; Macro ↔ International
  (relate *monetary-policy* :governs *exchange-rate-regime*)
  (relate *fiscal-policy* :governs *trade-deficit*)

  ;; Labor ↔ Micro
  (relate *marginal-productivity-wages* :governs *marginal-product*)
  (relate *monopsony-labor* :is-a *monopsony*)

  ;; Labor ↔ Development
  (relate *human-capital-theory* :governs *endogenous-growth*)
  (relate *education-returns* :governs *intergenerational-mobility*)

  ;; Public ↔ Micro
  (relate *deadweight-loss* :governs *deadweight-loss-taxation*)
  (relate *pareto-efficiency* :governs *Arrows-impossibility-theorem*)

  ;; Behavioral ↔ Micro
  (relate *bounded-rationality* :responds-to *utility-function*
          :properties '((:note . "Challenges homo economicus assumption")))
  (relate *prospect-theory* :responds-to *utility-function*)
  (relate *endowment-effect* :responds-to *Coase-theorem*)

  ;; Behavioral ↔ Finance
  (relate *loss-aversion* :governs *risk-premium*
          :properties '((:note . "Loss aversion helps explain equity premium puzzle")))
  (relate *framing-effect* :governs *efficient-market-hypothesis*
          :properties '((:note . "Behavioral biases challenge EMH")))

  ;; Schools ↔ Policy
  (relate *Keynesian-economics* :school-advocates *fiscal-policy*)
  (relate *monetarism* :school-advocates *monetary-policy*)
  (relate *Austrian-school* :school-advocates *market-economy*)
  (relate *neoclassical-economics* :school-advocates *perfect-competition*)
  (relate *institutional-economics* :school-advocates *property-rights-econ*)

  ;; Econometrics ↔ Micro/Macro
  (relate *ordinary-least-squares* :governs *price-elasticity*)
  (relate *instrumental-variables* :governs *marginal-productivity-wages*)
  (relate *vector-autoregression* :economically-models *business-cycle*))

;;; ===========================================================================
;;; Cross-domain edges: Economics → Mathematics
;;; ===========================================================================

(defun relate-economics-to-mathematics ()
  "Create edges linking economics nodes to mathematics nodes."
  ;; Game theory
  (relate *nash-equilibrium-econ* :economically-models
          whole-world.mathematics:*nash-equilibrium*
          :properties '((:note . "Economic applications of Nash equilibrium")))
  (relate *mechanism-design* :governs
          whole-world.mathematics:*nash-equilibrium*
          :properties '((:note . "Mechanism design as reverse game theory")))
  (relate *oligopoly* :economically-models
          whole-world.mathematics:*prisoners-dilemma*
          :properties '((:note . "Oligopoly competition as prisoner's dilemma")))
  (relate *Coase-theorem* :governs
          whole-world.mathematics:*cooperative-game*
          :properties '((:note . "Bargaining to efficient outcomes")))
  (relate *Vickrey-auction* :governs
          whole-world.mathematics:*auction-theory*
          :properties '((:note . "Vickrey auction as mechanism design application")))
  (relate *repeated-game* :governs
          whole-world.mathematics:*zero-sum-game*
          :properties '((:note . "Repeated interaction transforms zero-sum structure")))

  ;; Optimization
  (relate *optimal-taxation* :governs
          whole-world.mathematics:*linear-programming*
          :properties '((:note . "Tax optimization as constrained optimization")))
  (relate *mean-variance-optimization* :governs
          whole-world.mathematics:*convex-optimization*
          :properties '((:note . "Portfolio optimization is convex optimization")))
  (relate *solow-growth-model* :governs
          whole-world.mathematics:*optimal-control*
          :properties '((:note . "Optimal growth as control theory problem")))

  ;; Probability & statistics
  (relate *prospect-theory* :responds-to
          whole-world.mathematics:*expected-value*
          :properties '((:note . "Prospect theory modifies expected utility")))
  (relate *modern-portfolio-theory* :governs
          whole-world.mathematics:*variance-concept*
          :properties '((:note . "Portfolio risk measured by variance")))
  (relate *CAPM-model* :governs
          whole-world.mathematics:*normal-distribution*
          :properties '((:note . "CAPM assumes normally distributed returns")))
  (relate *bayesian-game* :governs
          whole-world.mathematics:*bayes-theorem*
          :properties '((:note . "Bayesian updating in games of incomplete information")))
  (relate *adverse-selection* :governs
          whole-world.mathematics:*conditional-probability*
          :properties '((:note . "Adverse selection involves conditional probabilities")))
  (relate *ordinary-least-squares* :governs
          whole-world.mathematics:*regression-concept*
          :properties '((:note . "OLS as foundation of econometric regression")))
  (relate *randomized-control-trial* :governs
          whole-world.mathematics:*hypothesis-testing*
          :properties '((:note . "RCTs use hypothesis testing for causal inference")))
  (relate *ARIMA-model* :governs
          whole-world.mathematics:*poisson-distribution*
          :properties '((:note . "Count data models in time series")))
  (relate *generalized-method-of-moments* :governs
          whole-world.mathematics:*exponential-distribution*
          :properties '((:note . "GMM estimates distribution parameters")))

  ;; Stochastic processes
  (relate *black-scholes-model* :governs
          whole-world.mathematics:*brownian-motion*
          :properties '((:note . "Black-Scholes assumes geometric Brownian motion")))
  (relate *efficient-market-hypothesis* :governs
          whole-world.mathematics:*martingale-concept*
          :properties '((:note . "EMH implies prices follow a martingale")))
  (relate *business-cycle* :governs
          whole-world.mathematics:*markov-chain*
          :properties '((:note . "Business cycle regimes modeled as Markov chains")))

  ;; Dynamical systems
  (relate *market-equilibrium* :governs
          whole-world.mathematics:*fixed-point-dynamics*
          :properties '((:note . "Market equilibrium as fixed point")))
  (relate *balance-of-payments-crisis* :governs
          whole-world.mathematics:*bifurcation-concept*
          :properties '((:note . "Currency crises as bifurcation phenomena"))))

;;; ===========================================================================
;;; Cross-domain edges: Economics → Philosophy
;;; ===========================================================================

(defun relate-economics-to-philosophy ()
  "Create edges linking economics nodes to philosophy nodes."
  ;; Justice & distribution
  (relate *income-distribution* :governs
          whole-world.philosophy:*distributive-justice*
          :properties '((:note . "Economics formalizes distributive justice")))
  (relate *optimal-taxation* :governs
          whole-world.philosophy:*rawlsian-justice*
          :properties '((:note . "Rawls's difference principle as maximin criterion")))
  (relate *mechanism-design* :governs
          whole-world.philosophy:*veil-of-ignorance*
          :properties '((:note . "Veil of ignorance as mechanism design")))
  (relate *Gini-coefficient* :governs
          whole-world.philosophy:*difference-principle*
          :properties '((:note . "Inequality measurement operationalizes justice theory")))

  ;; Political systems
  (relate *capitalism-system* :governs
          whole-world.philosophy:*libertarianism-political*
          :properties '((:note . "Capitalism as preferred libertarian economic system")))
  (relate *socialism-system* :governs
          whole-world.philosophy:*socialism-concept*
          :properties '((:note . "Economic system implementing socialist ideology")))
  (relate *Marxian-economics* :governs
          whole-world.philosophy:*communism-concept*
          :properties '((:note . "Marx's economic analysis of capitalism's contradictions")))
  (relate *public-choice-theory* :governs
          whole-world.philosophy:*liberal-democracy*
          :properties '((:note . "Public choice analysis of democratic governance")))

  ;; Ethics
  (relate *pareto-efficiency* :governs
          whole-world.philosophy:*utilitarianism*
          :properties '((:note . "Pareto criterion as weak utilitarian requirement")))
  (relate *optimal-taxation* :governs
          whole-world.philosophy:*contractualism*
          :properties '((:note . "Optimal tax design reflects social contract")))
  (relate *nudge-theory* :governs
          whole-world.philosophy:*act-utilitarianism*
          :properties '((:note . "Nudges as utilitarian policy tool")))

  ;; Liberty
  (relate *market-economy* :governs
          whole-world.philosophy:*negative-liberty*
          :properties '((:note . "Free markets embody negative liberty")))
  (relate *progressive-taxation* :governs
          whole-world.philosophy:*positive-liberty*
          :properties '((:note . "Redistribution enables positive liberty")))

  ;; Social epistemology
  (relate *efficient-market-hypothesis* :governs
          whole-world.philosophy:*social-epistemology*
          :properties '((:note . "Markets as distributed knowledge aggregation")))

  ;; Rationality
  (relate *bounded-rationality* :responds-to
          whole-world.philosophy:*rationalism-tradition*
          :properties '((:note . "Behavioral economics challenges rationalist assumptions")))

  ;; Moral realism and markets
  (relate *market-failure* :governs
          whole-world.philosophy:*moral-realism*
          :properties '((:note . "Market failures raise questions about moral status of market outcomes")))

  ;; Contractualism
  (relate *Coase-theorem* :governs
          whole-world.philosophy:*contractualism*
          :properties '((:note . "Coasian bargaining as contractualist framework")))
  )

;;; ===========================================================================
;;; Cross-domain edges: Economics → Computation
;;; ===========================================================================

(defun relate-economics-to-computation ()
  "Create edges linking economics nodes to computation nodes."
  ;; Algorithms
  (relate *mechanism-design* :governs
          whole-world.computation:*sorting-algorithm*
          :properties '((:note . "Algorithmic mechanism design for computational settings")))
  (relate *gravity-model-trade* :governs
          whole-world.computation:*graph-algorithm*
          :properties '((:note . "Trade networks as graph problems")))
  (relate *solow-growth-model* :governs
          whole-world.computation:*dynamic-programming*
          :properties '((:note . "Dynamic optimization in growth models")))

  ;; Databases & transactions
  (relate *efficient-market-hypothesis* :governs
          whole-world.computation:*distributed-transactions*
          :properties '((:note . "Financial markets as distributed transaction systems")))
  (relate *cointegration-concept* :governs
          whole-world.computation:*eventual-consistency*
          :properties '((:note . "Long-run equilibrium parallels eventual consistency")))
  (relate *panel-data-concept* :governs
          whole-world.computation:*sql-language*
          :properties '((:note . "SQL for economic data analysis")))

  ;; Machine learning
  (relate *ordinary-least-squares* :governs
          whole-world.computation:*machine-learning-algorithm*
          :properties '((:note . "Regression as foundation of prediction and ML")))

  ;; Cryptography & fintech
  (relate *deposit-insurance* :governs
          whole-world.computation:*symmetric-encryption-concept*
          :properties '((:note . "Banking security relies on encryption")))
  (relate *central-banking* :governs
          whole-world.computation:*asymmetric-encryption-concept*
          :properties '((:note . "Digital currency and cryptographic infrastructure")))
  (relate *money-creation* :governs
          whole-world.computation:*proof-of-work-consensus*
          :properties '((:note . "Cryptocurrency as alternative money creation")))
  (relate *value-at-risk* :governs
          whole-world.computation:*sha-256-hash*
          :properties '((:note . "Cryptographic hashing in financial computation")))

  ;; Distributed systems
  (relate *CAPM-model* :governs
          whole-world.computation:*gossip-protocol*
          :properties '((:note . "Information diffusion in financial markets")))
  (relate *impossible-trinity* :governs
          whole-world.computation:*cap-theorem*
          :properties '((:note . "Trilemma in economics parallels CAP theorem")))
  (relate *WTO-concept* :governs
          whole-world.computation:*api-gateway-pattern*
          :properties '((:note . "Trade rules as interface contracts between economies"))))

;;; ===========================================================================
;;; Cross-domain edges: Economics → Physics
;;; ===========================================================================

(defun relate-economics-to-physics ()
  "Create edges linking economics nodes to physics nodes."
  ;; Thermodynamic analogies
  (relate *market-equilibrium* :governs
          whole-world.physics:*entropy-physics*
          :properties '((:note . "Market equilibrium as maximum entropy state")))
  (relate *efficient-market-hypothesis* :governs
          whole-world.physics:*second-law-physics*
          :properties '((:note . "Efficient markets and entropy: no free lunch")))
  (relate *business-cycle* :governs
          whole-world.physics:*carnot-engine*
          :properties '((:note . "Economic cycles analogous to heat engine cycles")))

  ;; Conservation & equilibrium
  (relate *pareto-efficiency* :governs
          whole-world.physics:*conservation-of-energy*
          :properties '((:note . "Conservation principles underpin equilibrium analysis")))
  (relate *IS-LM-model* :governs
          whole-world.physics:*work-energy-theorem*
          :properties '((:note . "Work-energy parallels in macroeconomic accounting")))

  ;; Statistical mechanics
  (relate *quantity-theory-money* :governs
          whole-world.physics:*first-law-physics*
          :properties '((:note . "Conservation in monetary theory parallels thermodynamics")))

  ;; Econophysics
  (relate *black-scholes-model* :governs
          whole-world.physics:*entropy-physics*
          :properties '((:note . "Option pricing uses statistical mechanics methods")))
  (relate *income-distribution* :governs
          whole-world.physics:*entropy-physics*
          :properties '((:note . "Econophysics models income as entropy maximization")))

  ;; Equilibrium concepts
  (relate *nash-equilibrium-econ* :governs
          whole-world.physics:*conservation-of-energy*
          :properties '((:note . "Equilibrium concepts shared between physics and economics")))
  (relate *real-business-cycle* :governs
          whole-world.physics:*second-law-physics*
          :properties '((:note . "Real shocks and irreversibility in economic processes"))))

;;; ===========================================================================
;;; Cross-domain edges: Economics → Biology
;;; ===========================================================================

(defun relate-economics-to-biology ()
  "Create edges linking economics nodes to biology nodes."
  ;; Ecological economics
  (relate *classical-economics* :governs
          whole-world.biology:*carrying-capacity*
          :properties '((:note . "Malthus: population growth limited by resources")))
  (relate *oligopoly* :governs
          whole-world.biology:*competition-relationship*
          :properties '((:note . "Market competition parallels ecological competition")))
  (relate *trade-agreement* :governs
          whole-world.biology:*mutualism*
          :properties '((:note . "Trade as mutually beneficial cooperation")))
  (relate *solow-growth-model* :governs
          whole-world.biology:*logistic-growth*
          :properties '((:note . "Growth models share logistic dynamics")))

  ;; Environmental economics
  (relate *negative-externality* :governs
          whole-world.biology:*sustainability-concept*
          :properties '((:note . "Negative externalities threaten ecological sustainability")))
  (relate *cap-and-trade* :policy-addresses
          whole-world.biology:*ecosystem-services*
          :properties '((:note . "Cap-and-trade to protect ecosystem services")))
  (relate *social-cost* :governs
          whole-world.biology:*biodiversity-concept*
          :properties '((:note . "Social cost of biodiversity loss")))

  ;; Evolutionary economics
  (relate *evolutionary-game-econ* :governs
          whole-world.biology:*competition-relationship*
          :properties '((:note . "Evolutionary game theory bridges biology and economics")))
  (relate *market-economy* :governs
          whole-world.biology:*carrying-capacity*
          :properties '((:note . "Resource limits constrain economic growth")))

  ;; Population economics
  (relate *poverty-trap* :governs
          whole-world.biology:*logistic-growth*
          :properties '((:note . "Poverty traps and population dynamics")))
  (relate *Kuznets-curve* :governs
          whole-world.biology:*sustainability-concept*
          :properties '((:note . "Environmental Kuznets curve: growth and environment")))
  (relate *tragedy-of-commons* :governs
          whole-world.biology:*biodiversity-concept*
          :properties '((:note . "Common pool resource depletion threatens biodiversity"))))

;;; ===========================================================================
;;; Cross-domain edges: Economics → Chemistry
;;; ===========================================================================

(defun relate-economics-to-chemistry ()
  "Create edges linking economics nodes to chemistry nodes."
  ;; Thermodynamic concepts
  (relate *pareto-efficiency* :governs
          whole-world.chemistry:*gibbs-free-energy*
          :properties '((:note . "Free energy minimization parallels efficiency")))
  (relate *market-equilibrium* :governs
          whole-world.chemistry:*entropy-quantity*
          :properties '((:note . "Market equilibrium and entropy maximization")))

  ;; Equilibrium
  (relate *market-equilibrium* :governs
          whole-world.chemistry:*equilibrium-constant*
          :properties '((:note . "Economic and chemical equilibrium share formal structure")))
  (relate *supply-and-demand* :governs
          whole-world.chemistry:*le-chatelier-principle*
          :properties '((:note . "Le Chatelier in economics: markets adjust to disturbances")))

  ;; Resource economics
  (relate *cap-and-trade* :governs
          whole-world.chemistry:*entropy-quantity*
          :properties '((:note . "Emissions trading and thermodynamic constraints"))))

;;; ===========================================================================
;;; Master initialization functions
;;; ===========================================================================

(defun initialize-economics ()
  "Initialize the economics domain: define economics relations, register all
nodes, and create all edges. Must be called AFTER initialize-philosophy."
  ;; 1. Define economics-specific relation types
  (define-economics-relations)

  ;; 2. Register all economics nodes
  (register-all-microeconomics-nodes)
  (register-all-macroeconomics-nodes)
  (register-all-financial-economics-nodes)
  (register-all-game-theory-econ-nodes)
  (register-all-international-econ-nodes)
  (register-all-labor-economics-nodes)
  (register-all-public-economics-nodes)
  (register-all-development-economics-nodes)
  (register-all-behavioral-economics-nodes)
  (register-all-economic-history-nodes)
  (register-all-econometrics-nodes)

  ;; 3. Create all intra-economics edges
  (relate-microeconomics)
  (relate-macroeconomics)
  (relate-financial-economics)
  (relate-game-theory-econ)
  (relate-international-economics)
  (relate-labor-economics)
  (relate-public-economics)
  (relate-development-economics)
  (relate-behavioral-economics)
  (relate-economic-history)
  (relate-econometrics)

  ;; 4. Cross-subdomain edges (within economics)
  (relate-cross-economics)

  ;; 5. Cross-domain edges
  (relate-economics-to-mathematics)
  (relate-economics-to-philosophy)
  (relate-economics-to-computation)
  (relate-economics-to-physics)
  (relate-economics-to-biology)
  (relate-economics-to-chemistry)

  ;; Report
  (format t "~&Economics domain initialized: ~A~%" *ontology*)
  *ontology*)

(defun initialize-all ()
  "Initialize all domains in sequence: chemistry, biology, computation, physics, mathematics, philosophy, economics."
  (initialize-chemistry)
  (initialize-biology)
  (initialize-computation)
  (initialize-physics)
  (initialize-mathematics)
  (initialize-philosophy)
  (initialize-economics)
  (format t "~&Full ontology initialized: ~A~%" *ontology*)
  *ontology*)
