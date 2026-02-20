;;;; financial-economics.lisp — Asset pricing, portfolio theory, derivatives,
;;;;                           risk management, banking
;;;;
;;;; The study of how financial markets price assets, how investors allocate
;;;; portfolios, and how financial institutions manage risk.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Asset pricing models
;;; ===========================================================================

(defnode *efficient-market-hypothesis* asset-pricing-model
  :name "Efficient market hypothesis"
  :description "Asset prices fully reflect all available information. Weak form: past
prices. Semi-strong: all public information. Strong: all information including
insider. Fama (1970). Implies cannot consistently beat the market. Challenged
by behavioral finance. Foundation of modern finance theory.")

(defnode *CAPM-model* asset-pricing-model
  :name "Capital Asset Pricing Model (CAPM)"
  :description "Expected return = risk-free rate + beta * market risk premium.
E(R_i) = R_f + beta_i * (E(R_m) - R_f). Sharpe (1964), Lintner (1965),
Mossin (1966). Single factor: systematic risk (beta) is only priced risk.
Empirically: too simple, but foundational. Nobel Prize 1990 (Sharpe).")

(defnode *arbitrage-pricing-theory* asset-pricing-model
  :name "Arbitrage pricing theory (APT)"
  :description "Multi-factor asset pricing model: expected return is linear function
of exposure to multiple systematic risk factors. Ross (1976). No-arbitrage
argument: mispricing creates riskless profit opportunities. More flexible than
CAPM but doesn't specify factors. Fama-French as empirical implementation.")

(defnode *fama-french-model* asset-pricing-model
  :name "Fama-French three-factor model"
  :description "Asset pricing model adding size (SMB) and value (HML) factors to market
factor. E(R) = R_f + beta_m*(R_m - R_f) + beta_s*SMB + beta_v*HML. Explains
cross-section of returns better than CAPM. Extended to five factors (2015):
adds profitability and investment. Empirically dominant model.")

(defnode *risk-premium* financial-concept
  :name "Risk premium"
  :description "Expected excess return over the risk-free rate as compensation for bearing
risk. Equity risk premium historically ~4-6% in US. Mehra-Prescott (1985) equity
premium puzzle: standard models cannot explain observed premium without extreme
risk aversion. Central concept in asset pricing.")

(defnode *alpha-finance* financial-concept
  :name "Alpha (finance)"
  :description "Excess return of an investment relative to a benchmark or risk-adjusted
expectation. Jensen's alpha: actual return minus CAPM-predicted return. Positive
alpha indicates skill or market inefficiency. Active managers seek alpha; EMH
suggests persistent alpha is rare.")

(defnode *beta-finance* financial-concept
  :name "Beta (finance)"
  :description "Measure of an asset's systematic risk: covariance of asset return with
market return divided by variance of market return. Beta = 1: moves with market.
Beta > 1: more volatile. Beta < 1: less volatile. Only compensated risk in CAPM.
Estimated by regressing returns on market.")

;;; ===========================================================================
;;; Portfolio theory
;;; ===========================================================================

(defnode *modern-portfolio-theory* financial-concept
  :name "Modern portfolio theory"
  :description "Markowitz (1952): investors should choose portfolios that maximize
expected return for a given level of risk (variance). Diversification reduces
portfolio risk below weighted average of individual risks when correlations < 1.
Mean-variance optimization. Nobel Prize 1990 (Markowitz).")

(defnode *diversification-concept* financial-concept
  :name "Diversification"
  :description "Reducing portfolio risk by holding assets with imperfectly correlated
returns. Unsystematic (idiosyncratic) risk can be eliminated; systematic risk
cannot. International diversification offers additional benefits but limited by
home bias. 'Don't put all your eggs in one basket.'")

(defnode *mean-variance-optimization* financial-concept
  :name "Mean-variance optimization"
  :description "Markowitz's framework for selecting optimal portfolios. Minimize portfolio
variance for given expected return (or maximize return for given variance).
Quadratic programming problem. Requires estimates of expected returns, variances,
and covariances. Sensitive to input estimation errors.")

(defnode *sharpe-ratio* financial-concept
  :name "Sharpe ratio"
  :description "Risk-adjusted performance measure: (R_p - R_f) / sigma_p. Excess return
per unit of total risk. Higher is better. Sharpe (1966). Assumes returns are
normally distributed. Alternative: Sortino ratio (uses downside risk only).
Most widely used performance metric.")

(defnode *efficient-frontier* financial-concept
  :name "Efficient frontier"
  :description "The set of portfolios offering maximum expected return for each level
of risk. Upper portion of the minimum-variance frontier. All rational investors
choose portfolios on the efficient frontier. Capital Market Line: efficient
frontier when risk-free asset available.")

;;; ===========================================================================
;;; Derivatives
;;; ===========================================================================

(defnode *option-pricing* financial-instrument
  :name "Option pricing"
  :description "Valuation of financial options (right but not obligation to buy/sell).
Call: right to buy. Put: right to sell. European: exercise at expiration only.
American: exercise any time. Intrinsic value + time value. Put-call parity
links puts and calls.")

(defnode *black-scholes-model* financial-concept
  :name "Black-Scholes model"
  :description "Option pricing formula assuming geometric Brownian motion, no dividends,
constant volatility and interest rates. C = S*N(d1) - K*e^(-rT)*N(d2).
Black and Scholes (1973), Merton (1973). Revolutionized derivatives markets.
Nobel Prize 1997. Greeks: delta, gamma, theta, vega, rho.")

(defnode *futures-contract* financial-instrument
  :name "Futures contract"
  :description "Standardized exchange-traded agreement to buy/sell an asset at a
specified future date and price. Marked to market daily. Margin requirements.
Used for hedging and speculation. Commodities, financials, indices. Clearinghouse
eliminates counterparty risk.")

(defnode *forward-contract* financial-instrument
  :name "Forward contract"
  :description "Over-the-counter agreement to buy/sell an asset at a specified future
date and price. Customizable terms. No daily settlement. Counterparty risk.
Forward price determined by cost of carry. Foreign exchange forwards most common.
Basis for understanding futures pricing.")

(defnode *swap-contract* financial-instrument
  :name "Swap contract"
  :description "Agreement to exchange cash flows over time. Interest rate swaps: fixed
for floating. Currency swaps: cash flows in different currencies. Credit default
swaps: protection against default. Notional value: ~$400 trillion outstanding.
OTC market, central clearing post-2008.")

(defnode *put-call-parity* financial-concept
  :name "Put-call parity"
  :description "Fundamental relationship between European put and call option prices:
C - P = S - K*e^(-rT). Any three determine the fourth. Violation creates
arbitrage opportunity. Extends to dividends: C - P = S - PV(D) - K*e^(-rT).
Key to understanding option pricing.")

;;; ===========================================================================
;;; Risk management
;;; ===========================================================================

(defnode *value-at-risk* risk-concept
  :name "Value at Risk (VaR)"
  :description "Maximum expected loss over a given time horizon at a given confidence
level. 95% daily VaR of $1M: 95% probability loss does not exceed $1M.
Methods: historical simulation, parametric, Monte Carlo. Criticized for
ignoring tail risk. Basel regulations require VaR-based capital.")

(defnode *systematic-risk* risk-concept
  :name "Systematic risk"
  :description "Market-wide risk that cannot be diversified away. Also called market
risk or non-diversifiable risk. Sources: recessions, interest rate changes,
geopolitical events. Compensated by risk premium in CAPM. Measured by beta.
The only risk that matters for pricing.")

(defnode *idiosyncratic-risk* risk-concept
  :name "Idiosyncratic risk"
  :description "Firm-specific risk that can be eliminated through diversification.
Also called unsystematic or diversifiable risk. Sources: management decisions,
product recalls, lawsuits. Not compensated by risk premium in equilibrium.
A well-diversified portfolio has near-zero idiosyncratic risk.")

(defnode *credit-risk* risk-concept
  :name "Credit risk"
  :description "Risk that a borrower will fail to meet obligations. Default risk,
credit spread risk, downgrade risk. Measured by credit ratings (Moody's, S&P),
credit default swap spreads, structural models (Merton). Basel capital
requirements based on credit risk. Core banking risk.")

(defnode *liquidity-risk* risk-concept
  :name "Liquidity risk"
  :description "Risk of being unable to buy or sell assets quickly at fair prices.
Market liquidity: bid-ask spreads, market depth. Funding liquidity: ability
to meet obligations. Liquidity spirals: falling prices and margin calls
create forced selling. Central to 2008 financial crisis.")

(defnode *hedging-concept* financial-concept
  :name "Hedging"
  :description "Reducing risk by taking offsetting positions. Perfect hedge eliminates
risk entirely. Cross-hedging: hedge with correlated but different asset.
Delta hedging: continuously adjusting option position. Hedging costs include
opportunity cost and transaction costs.")

;;; ===========================================================================
;;; Banking
;;; ===========================================================================

(defnode *fractional-reserve-banking* banking-concept
  :name "Fractional reserve banking"
  :description "Banks hold only a fraction of deposits as reserves, lending the rest.
Creates money through the deposit-lending cycle. Money multiplier = 1/reserve
ratio (simplified). Inherently fragile: bank runs if many depositors withdraw
simultaneously. Deposit insurance mitigates runs.")

(defnode *central-banking* banking-concept
  :name "Central banking"
  :description "Institution responsible for monetary policy and financial stability.
Functions: set interest rates, manage money supply, lender of last resort,
regulate banks, manage foreign reserves. Federal Reserve (1913), Bank of
England (1694), ECB (1998). Independence from political control essential.")

(defnode *money-creation* banking-concept
  :name "Money creation"
  :description "Process by which the money supply increases. Central bank: creates base
money (reserves, currency). Commercial banks: create deposit money through
lending. Endogenous money view: loans create deposits, reserves follow.
Modern Monetary Theory emphasizes government as money creator.")

(defnode *lender-of-last-resort* banking-concept
  :name "Lender of last resort"
  :description "Central bank function of providing liquidity to solvent but illiquid
banks during crises. Bagehot's dictum (1873): lend freely at penalty rates
against good collateral. Prevents bank runs and contagion. Moral hazard
concern: encourages excessive risk-taking.")

(defnode *deposit-insurance* banking-concept
  :name "Deposit insurance"
  :description "Government guarantee of bank deposits up to a limit. FDIC (1933) in US:
$250,000 per depositor. Prevents bank runs by assuring depositors. Moral hazard:
reduces depositors' incentive to monitor banks. Funded by bank premiums. Critical
financial stability institution.")
