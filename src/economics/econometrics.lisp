;;;; econometrics.lisp — Statistical methods, causal inference,
;;;;                    time series, panel data
;;;;
;;;; The application of statistical methods to economic data: estimation,
;;;; hypothesis testing, causal inference, and forecasting.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Estimation methods
;;; ===========================================================================

(defnode *ordinary-least-squares* econometric-concept
  :name "Ordinary least squares (OLS)"
  :description "Most common estimation method: minimize sum of squared residuals.
BLUE under Gauss-Markov assumptions (linear, no perfect collinearity, zero
conditional mean errors, homoskedasticity, no autocorrelation). Consistent
and unbiased. Foundation of regression analysis. Robust standard errors for
heteroskedasticity (White) or clustering.")

(defnode *maximum-likelihood-econ* econometric-concept
  :name "Maximum likelihood estimation (econometrics)"
  :description "Choose parameter values maximizing the likelihood of observing the data.
Consistent, asymptotically efficient, and asymptotically normal under regularity
conditions. Foundation for logit, probit, tobit, and many nonlinear models.
Fisher (1922). Likelihood ratio, Wald, and LM tests for inference.")

(defnode *generalized-method-of-moments* econometric-concept
  :name "Generalized method of moments (GMM)"
  :description "Estimation using moment conditions: choose parameters so sample moments
match theoretical moments. Hansen (1982). Generalization of OLS, IV, and MLE.
Overidentification test (J-test). Widely used in finance (asset pricing) and
macro (Euler equation estimation). Nobel Prize 2013 (Hansen).")

(defnode *instrumental-variables* econometric-concept
  :name "Instrumental variables (IV)"
  :description "Method for consistent estimation when regressors are endogenous (correlated
with error term). Instrument Z must be: (1) relevant (correlated with endogenous
X) and (2) valid (uncorrelated with error). Two-stage least squares (2SLS).
Addresses omitted variable bias, simultaneity, measurement error. Weak instruments
problem: bias toward OLS.")

(defnode *two-stage-least-squares* econometric-concept
  :name "Two-stage least squares (2SLS)"
  :description "Implementation of instrumental variables in two steps: (1) regress
endogenous variable on instruments, (2) use predicted values in structural
equation. Equivalent to IV with single instrument. Multiple instruments allow
overidentification testing. Theil (1953), Basmann (1957). Standard approach for
simultaneous equations.")

;;; ===========================================================================
;;; Causal inference
;;; ===========================================================================

(defnode *randomized-control-trial* causal-inference-concept
  :name "Randomized controlled trial (economics)"
  :description "Gold standard for causal inference: randomly assign treatment and compare
outcomes. Duflo, Banerjee, Kremer: RCTs in development economics. Field experiments,
lab experiments, online experiments. Addresses selection bias by construction.
Limitations: external validity, ethical constraints, Hawthorne effect, cost.
Nobel Prize 2019.")

(defnode *difference-in-differences* causal-inference-concept
  :name "Difference-in-differences"
  :description "Causal inference from comparing changes over time between treatment and
control groups. Parallel trends assumption: groups would have followed same
trajectory absent treatment. Card and Krueger (1994) minimum wage study.
Event studies as graphical check. Staggered treatment: recent methodological
advances.")

(defnode *regression-discontinuity* causal-inference-concept
  :name "Regression discontinuity design"
  :description "Causal inference exploiting discontinuity in treatment assignment at a
threshold. Sharp RD: treatment determined entirely by cutoff. Fuzzy RD:
probability of treatment jumps at cutoff (use IV). Local average treatment
effect near the cutoff. Thistlethwaite and Campbell (1960). Angrist and Lavy
(1999) class size study.")

(defnode *synthetic-control* causal-inference-concept
  :name "Synthetic control method"
  :description "Construct counterfactual from weighted combination of untreated units
that best matches pre-treatment outcomes. Abadie and Gardeazabal (2003): Basque
Country terrorism. Abadie, Diamond, Hainmueller (2010). Placebo tests for
inference. Useful when single treated unit and few comparison units. Widely
adopted in policy evaluation.")

(defnode *natural-experiment* causal-inference-concept
  :name "Natural experiment"
  :description "Naturally occurring event that creates quasi-random variation in treatment.
Not designed by researcher but exploited for causal inference. Vietnam draft
lottery: effect of military service on earnings. Card (1990) Mariel boatlift:
immigration and wages. Angrist and Krueger (1991): quarter of birth and
schooling. Nobel Prize 2021.")

(defnode *selection-bias* causal-inference-concept
  :name "Selection bias"
  :description "Systematic difference between treatment and control groups due to non-random
selection. Heckman (1979): selection model with correction (Heckit). Observational
data prone to selection bias. Randomization eliminates it. Matching methods (PSM)
attempt to reduce it. Fundamental problem of causal inference: cannot observe
counterfactual. Nobel Prize 2000 (Heckman).")

;;; ===========================================================================
;;; Time series
;;; ===========================================================================

(defnode *ARIMA-model* time-series-econ-concept
  :name "ARIMA model"
  :description "Autoregressive Integrated Moving Average model for time series forecasting.
AR(p): current value depends on past values. MA(q): current value depends on
past errors. I(d): differencing for stationarity. Box-Jenkins methodology:
identify, estimate, diagnose. ARIMA(p,d,q). SARIMA for seasonal data.")

(defnode *vector-autoregression* time-series-econ-concept
  :name "Vector autoregression (VAR)"
  :description "Multivariate time series model: each variable depends on own and other
variables' lags. Sims (1980): alternative to structural models. Impulse response
functions show dynamic effects. Variance decomposition. Granger causality testing.
Structural VAR: identify shocks using restrictions. Nobel Prize 2011 (Sims).")

(defnode *cointegration-concept* time-series-econ-concept
  :name "Cointegration"
  :description "Two non-stationary time series that share a common stochastic trend: their
linear combination is stationary. Engle and Granger (1987). Error correction model:
short-run dynamics with long-run equilibrium. Johansen test for multiple
cointegrating relationships. Important for exchange rates, prices, interest rates.
Nobel Prize 2003.")

(defnode *stationarity-concept* time-series-econ-concept
  :name "Stationarity"
  :description "Statistical properties (mean, variance, autocorrelation) don't change over
time. Required for valid OLS inference on time series. Weak stationarity: first
two moments constant. Most economic time series non-stationary: GDP, prices,
exchange rates. Differencing or detrending to achieve stationarity.")

(defnode *Granger-causality* time-series-econ-concept
  :name "Granger causality"
  :description "X Granger-causes Y if past values of X help predict Y beyond Y's own past
values. Granger (1969). Not true causation but predictive precedence. F-test on
lagged X in regression of Y. Bidirectional Granger causality common. Does money
Granger-cause output? Nobel Prize 2003 (Granger).")

(defnode *unit-root-test* time-series-econ-concept
  :name "Unit root test"
  :description "Test whether a time series has a unit root (is non-stationary). Dickey-
Fuller (1979), Augmented Dickey-Fuller (ADF). Phillips-Perron test: robust to
serial correlation. KPSS: null of stationarity. Low power problem: hard to
distinguish unit root from near-unit root. Critical for correct specification.")

;;; ===========================================================================
;;; Panel data
;;; ===========================================================================

(defnode *fixed-effects-model* econometric-concept
  :name "Fixed effects model"
  :description "Panel data model controlling for time-invariant unobserved heterogeneity.
Entity dummies or within transformation. Eliminates omitted variable bias from
time-invariant factors. Cannot estimate effect of time-invariant variables.
Assumption: unobserved effects correlated with regressors. Mundlak (1978).")

(defnode *random-effects-model* econometric-concept
  :name "Random effects model"
  :description "Panel data model treating unobserved heterogeneity as random. More
efficient than fixed effects if assumption holds: unobserved effects uncorrelated
with regressors. GLS estimation. Can estimate time-invariant variable effects.
Hausman test chooses between fixed and random effects.")

(defnode *Hausman-test* econometric-concept
  :name "Hausman test"
  :description "Test for endogeneity by comparing efficient (random effects) and consistent
(fixed effects) estimators. If estimates differ significantly, reject random
effects in favor of fixed effects. Hausman (1978). General principle: compare
efficient estimator under null with consistent estimator under alternative.")

(defnode *panel-data-concept* econometric-concept
  :name "Panel data"
  :description "Data with both cross-sectional and time dimensions: N entities observed
over T periods. Advantages over cross-section: control for unobserved
heterogeneity, study dynamics, more variation. Balanced (all entities, all
periods) vs. unbalanced. Short panels (large N, small T) vs. long panels.
Clustering standard errors at entity level.")
