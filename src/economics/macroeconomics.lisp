;;;; macroeconomics.lisp — GDP, inflation, unemployment, fiscal/monetary policy,
;;;;                      growth models, business cycles, money
;;;;
;;;; The study of the economy as a whole: aggregate output, price levels,
;;;; employment, and the effects of government policy.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Aggregate measures
;;; ===========================================================================

(defnode *gross-domestic-product* aggregate-measure
  :name "Gross domestic product (GDP)"
  :description "Total market value of all final goods and services produced within a
country in a given period. Expenditure approach: C + I + G + (X - M). Income
approach: sum of factor incomes. Most widely used measure of economic output.
Nominal vs. real (adjusted for inflation) GDP.")

(defnode *inflation-concept* aggregate-measure
  :name "Inflation"
  :description "Sustained increase in the general price level. Measured by CPI or GDP
deflator. Moderate inflation (2%) considered normal in modern economies. Causes:
demand-pull, cost-push, monetary expansion. Hyperinflation: extreme, self-
reinforcing price increases. Erodes purchasing power.")

(defnode *unemployment-rate* aggregate-measure
  :name "Unemployment rate"
  :description "Percentage of the labor force that is jobless and actively seeking work.
Natural rate: consistent with stable inflation (NAIRU). Types: frictional,
structural, cyclical. Okun's law: 1% above natural rate costs ~2% GDP.
U-3 (official) vs. U-6 (broad) measures.")

(defnode *aggregate-demand* macroeconomic-concept
  :name "Aggregate demand"
  :description "Total demand for goods and services in an economy at various price levels.
AD = C + I + G + NX. Downward-sloping due to wealth effect, interest rate effect,
and exchange rate effect. Shifts from changes in consumer confidence, fiscal
policy, or monetary policy.")

(defnode *aggregate-supply* macroeconomic-concept
  :name "Aggregate supply"
  :description "Total output firms are willing to produce at various price levels.
Short-run AS upward-sloping (sticky wages/prices). Long-run AS vertical at
potential output (classical dichotomy). AS shocks: oil prices, technology
changes, natural disasters.")

(defnode *phillips-curve* macroeconomic-concept
  :name "Phillips curve"
  :description "Empirical inverse relationship between inflation and unemployment.
Original: wage inflation vs. unemployment (Phillips 1958). Samuelson-Solow:
price inflation vs. unemployment. Friedman-Phelps: expectations-augmented,
vertical long-run Phillips curve. New Keynesian: forward-looking version.")

;;; ===========================================================================
;;; Policy instruments
;;; ===========================================================================

(defnode *fiscal-policy* policy-instrument
  :name "Fiscal policy"
  :description "Government use of taxation and spending to influence the economy.
Expansionary: increase spending or cut taxes during recessions. Contractionary:
decrease spending or raise taxes to cool overheating. Automatic stabilizers
(unemployment insurance, progressive taxes) vs. discretionary policy.")

(defnode *monetary-policy* policy-instrument
  :name "Monetary policy"
  :description "Central bank actions to control money supply and interest rates.
Tools: open market operations, discount rate, reserve requirements.
Conventional: target short-term interest rate (federal funds rate).
Unconventional: quantitative easing, forward guidance, negative rates.
Taylor rule guides rate-setting.")

(defnode *quantitative-easing* policy-instrument
  :name "Quantitative easing"
  :description "Unconventional monetary policy: central bank purchases long-term
securities to lower long-term interest rates and increase money supply when
short-term rates are at zero lower bound. Used by Fed (2008-2014), ECB, BOJ.
Expands central bank balance sheet. Effectiveness debated.")

(defnode *interest-rate-policy* policy-instrument
  :name "Interest rate policy"
  :description "Setting benchmark short-term interest rates to influence borrowing,
spending, and inflation. Lower rates stimulate economy; higher rates cool it.
Zero lower bound constrains conventional policy. Real vs. nominal rates
(Fisher equation). Central bank independence critical.")

(defnode *automatic-stabilizers* policy-instrument
  :name "Automatic stabilizers"
  :description "Fiscal mechanisms that automatically counteract economic fluctuations
without discretionary action. Progressive income taxes: revenue falls in
recessions, rises in booms. Unemployment insurance: spending rises in recessions.
Welfare programs. Reduce GDP volatility by ~8-15%.")

(defnode *government-spending* policy-instrument
  :name "Government spending"
  :description "Government expenditure on goods, services, and transfers. Government
purchases (G) directly enter GDP. Transfer payments (Social Security, welfare)
redistribute income. Fiscal multiplier: dollar of G may generate more than a
dollar of GDP. Crowding-out effect limits multiplier.")

;;; ===========================================================================
;;; Growth models
;;; ===========================================================================

(defnode *solow-growth-model* growth-model
  :name "Solow growth model"
  :description "Neoclassical growth model (Solow 1956). Output from capital and labor:
Y = F(K, AL). Capital accumulates via saving, depreciates over time. Steady state:
output per worker constant. Long-run growth from technological progress only.
Convergence prediction: poor countries grow faster. Solow residual measures TFP.")

(defnode *endogenous-growth* growth-model
  :name "Endogenous growth theory"
  :description "Growth models where technological progress is endogenous, not exogenous.
Romer (1990): ideas are non-rival, R&D generates growth. Lucas (1988): human
capital accumulation. AK model: constant returns to broad capital. Explains
persistent growth without diminishing returns. Policy can affect long-run growth.")

(defnode *harrod-domar-model* growth-model
  :name "Harrod-Domar model"
  :description "Early growth model: growth rate = savings rate / capital-output ratio.
Knife-edge instability: warranted growth rate rarely equals natural rate.
Influenced development policy: emphasis on capital accumulation and foreign aid
to fill savings gaps. Superseded by Solow model but historically important.")

(defnode *total-factor-productivity* growth-model
  :name "Total factor productivity (TFP)"
  :description "The portion of output not explained by measured inputs (capital, labor).
Solow residual: A in Y = A*F(K,L). Captures technology, institutions,
efficiency. Accounts for most cross-country income differences. Measurement
requires growth accounting framework.")

(defnode *capital-accumulation* macroeconomic-concept
  :name "Capital accumulation"
  :description "The process of increasing the stock of physical capital through investment.
Net investment = gross investment - depreciation. Higher saving rates increase
steady-state capital per worker (Solow model). Diminishing returns to capital
alone cannot sustain growth indefinitely.")

(defnode *convergence-hypothesis* growth-model
  :name "Convergence hypothesis"
  :description "Prediction that poorer economies grow faster than richer ones, converging
to similar income levels. Unconditional convergence: rarely observed. Conditional
convergence (controlling for savings, population growth, institutions): supported
by data. Club convergence: multiple steady states.")

;;; ===========================================================================
;;; Business cycles
;;; ===========================================================================

(defnode *business-cycle* business-cycle-concept
  :name "Business cycle"
  :description "Fluctuations in aggregate economic activity: expansion, peak, contraction
(recession), trough. NBER defines US recessions. Average expansion ~5 years,
average contraction ~11 months. Burns and Mitchell (1946) pioneered measurement.
Explanations: monetary, real, financial.")

(defnode *recession-concept* business-cycle-concept
  :name "Recession"
  :description "Significant decline in economic activity spread across the economy lasting
more than a few months. Common rule of thumb: two consecutive quarters of negative
GDP growth. Features: rising unemployment, falling investment, declining consumer
spending. Self-reinforcing through multiplier effects.")

(defnode *expansion-concept* business-cycle-concept
  :name "Expansion"
  :description "Phase of the business cycle characterized by increasing economic activity.
Rising GDP, falling unemployment, increasing investment and consumption.
Eventually reaches a peak before the next contraction. Longest US expansion:
128 months (2009-2020).")

(defnode *real-business-cycle* business-cycle-concept
  :name "Real business cycle theory"
  :description "Business cycles driven by real (non-monetary) shocks, primarily technology
shocks. Kydland and Prescott (1982): fluctuations are efficient responses to
productivity changes. Markets clear continuously. Monetary policy ineffective.
Calibration methodology. Nobel Prize 2004.")

(defnode *leading-indicators* business-cycle-concept
  :name "Leading economic indicators"
  :description "Variables that tend to change before the overall economy changes direction.
Conference Board LEI includes: stock prices, building permits, initial unemployment
claims, manufacturing orders, yield curve spread. Used for forecasting turning
points. Coincident and lagging indicators complement.")

;;; ===========================================================================
;;; Money and monetary theory
;;; ===========================================================================

(defnode *money-supply* macroeconomic-concept
  :name "Money supply"
  :description "Total amount of money in circulation. M0: physical currency. M1: M0 plus
demand deposits, travelers checks. M2: M1 plus savings deposits, money market
funds, small CDs. Central banks influence through open market operations and
reserve requirements. Endogenous vs. exogenous money debate.")

(defnode *velocity-of-money* macroeconomic-concept
  :name "Velocity of money"
  :description "Rate at which money circulates: V = PY/M (nominal GDP divided by money
supply). Quantity equation: MV = PY. Monetarist assumption: V stable in short run.
Keynesian view: V varies with interest rates and expectations. Velocity has
declined significantly since 2008.")

(defnode *quantity-theory-money* macroeconomic-concept
  :name "Quantity theory of money"
  :description "Money supply changes cause proportional changes in the price level.
MV = PY with V and Y approximately constant. Hume's classical version. Fisher's
equation of exchange. Friedman's restatement: inflation is always and everywhere
a monetary phenomenon. Foundation of monetarism.")

(defnode *money-multiplier* macroeconomic-concept
  :name "Money multiplier"
  :description "The ratio of the money supply to the monetary base: m = M/B = 1/rr
(simplified). Banks create money through fractional reserve lending. Actual
multiplier depends on reserve ratio, currency drain, and excess reserves.
Post-2008 experience: multiplier collapsed as banks held excess reserves.")

(defnode *liquidity-preference* macroeconomic-concept
  :name "Liquidity preference"
  :description "Keynes's theory of money demand: people hold money for transactions,
precautionary, and speculative motives. Interest rate is the price of giving
up liquidity. At very low rates, liquidity trap: monetary policy ineffective.
Foundation of Keynesian monetary theory.")

(defnode *IS-LM-model* macroeconomic-concept
  :name "IS-LM model"
  :description "Hicks-Hansen model of simultaneous equilibrium in goods and money markets.
IS curve: goods market equilibrium (investment = saving). LM curve: money market
equilibrium (liquidity preference = money supply). Intersection determines
output and interest rate. Foundation of Keynesian macro policy analysis.")
