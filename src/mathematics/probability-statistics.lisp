;;;; probability-statistics.lisp — Probability axioms, distributions, stochastic
;;;;                               processes, Bayesian/frequentist, hypothesis testing
;;;;
;;;; The mathematics of uncertainty: from Kolmogorov's axioms through
;;;; distributions and stochastic processes to statistical inference.

(in-package #:whole-world.mathematics)

;;; ===========================================================================
;;; Probability fundamentals
;;; ===========================================================================

(defnode *sample-space* probability-concept
  :name "Sample space"
  :description "The set Omega of all possible outcomes of a random experiment.
Events are subsets (sigma-algebra). Probability is a measure on this space.
Discrete: finite or countable. Continuous: uncountable, typically R^n.")

(defnode *event-concept* probability-concept
  :name "Event"
  :description "A measurable subset of the sample space. The probability of
event A is P(A) in [0,1]. Events form a sigma-algebra. Compound events use
union (OR), intersection (AND), complement (NOT).")

(defnode *probability-axioms* probability-concept
  :name "Probability axioms (Kolmogorov)"
  :description "Three axioms: (1) P(A) >= 0 for all events A. (2) P(Omega) = 1.
(3) Countable additivity: P(union of disjoint A_i) = sum P(A_i).
All of probability theory follows from these axioms via measure theory.")

(defnode *conditional-probability* probability-concept
  :name "Conditional probability"
  :description "P(A|B) = P(A intersect B)/P(B), the probability of A given B.
Law of total probability: P(A) = sum P(A|B_i)P(B_i). Foundation of Bayesian
reasoning and statistical inference.")

(defnode *bayes-theorem* probability-concept
  :name "Bayes' theorem"
  :description "P(A|B) = P(B|A)P(A)/P(B). Inverts conditional probabilities.
Foundation of Bayesian inference: update prior beliefs P(A) with evidence P(B|A)
to obtain posterior P(A|B). Named after Thomas Bayes (1763).")

(defnode *independence-concept* probability-concept
  :name "Independence"
  :description "Events A and B are independent if P(A intersect B) = P(A)P(B).
Mutual independence of n events requires all 2^n - n - 1 product conditions.
Independent random variables: joint distribution factors as product of marginals.")

(defnode *law-of-large-numbers* probability-concept
  :name "Law of large numbers"
  :description "The sample mean converges to the expected value as sample size
grows. Weak law: convergence in probability. Strong law: almost sure convergence.
Justifies using relative frequency as probability estimate.")

(defnode *central-limit-theorem* probability-concept
  :name "Central limit theorem"
  :description "The sum of n independent identically distributed random variables,
properly normalized, converges in distribution to a normal distribution as
n -> infinity. Explains the ubiquity of the bell curve. Rate: Berry-Esseen O(1/sqrt(n)).")

(defnode *expected-value* probability-concept
  :name "Expected value"
  :description "E[X] = sum x*P(X=x) (discrete) or integral x*f(x)dx (continuous).
Linear: E[aX+bY] = aE[X]+bE[Y] always. Multiplicative for independent variables.
The 'center of mass' of a distribution.")

(defnode *variance-concept* probability-concept
  :name "Variance"
  :description "Var(X) = E[(X-E[X])^2] = E[X^2] - (E[X])^2. Measures spread
around the mean. Standard deviation = sqrt(variance). For independent X, Y:
Var(X+Y) = Var(X) + Var(Y). Chebyshev's inequality: P(|X-mu| >= k*sigma) <= 1/k^2.")

;;; ===========================================================================
;;; Distributions
;;; ===========================================================================

(defnode *normal-distribution* probability-distribution
  :name "Normal (Gaussian) distribution"
  :description "The bell curve f(x) = exp(-(x-mu)^2/(2*sigma^2))/(sigma*sqrt(2*pi)).
Mean mu, variance sigma^2. The central limit theorem explains its ubiquity.
68-95-99.7 rule. Sum of independent normals is normal. Standard normal: mu=0, sigma=1.")

(defnode *poisson-distribution* probability-distribution
  :name "Poisson distribution"
  :description "P(X=k) = lambda^k * e^(-lambda)/k! for k = 0, 1, 2, ...
Models rare events in a fixed interval. Mean = variance = lambda. Limit of
binomial as n -> infinity, p -> 0, np -> lambda. Poisson process: events arrive
independently at constant rate.")

(defnode *binomial-distribution* probability-distribution
  :name "Binomial distribution"
  :description "P(X=k) = C(n,k) p^k (1-p)^(n-k) for k = 0, ..., n.
Models the number of successes in n independent Bernoulli trials. Mean np,
variance np(1-p). Approximated by normal (large n) or Poisson (small p).")

(defnode *exponential-distribution* probability-distribution
  :name "Exponential distribution"
  :description "f(x) = lambda * e^(-lambda*x) for x >= 0. The continuous analog
of the geometric distribution. Memoryless: P(X>s+t|X>s) = P(X>t). Mean 1/lambda.
Models time between events in a Poisson process.")

(defnode *uniform-distribution* probability-distribution
  :name "Uniform distribution"
  :description "Equal probability across an interval [a,b]: f(x) = 1/(b-a).
Discrete uniform: P(X=k) = 1/n for k = 1,...,n. Mean (a+b)/2, variance
(b-a)^2/12. The simplest continuous distribution. Foundation of random sampling.")

(defnode *chi-squared-distribution* probability-distribution
  :name "Chi-squared distribution"
  :description "The sum of k squared standard normals has a chi-squared distribution
with k degrees of freedom. Used in goodness-of-fit tests, independence tests,
and confidence intervals for variance. Mean k, variance 2k.")

(defnode *students-t-distribution* probability-distribution
  :name "Student's t-distribution"
  :description "The distribution of the ratio of a standard normal to the
square root of a chi-squared/k. Heavier tails than normal; approaches normal
as k -> infinity. Used in t-tests and confidence intervals for the mean when
variance is unknown.")

(defnode *bernoulli-distribution* probability-distribution
  :name "Bernoulli distribution"
  :description "P(X=1) = p, P(X=0) = 1-p. The simplest random variable:
a single coin flip. Mean p, variance p(1-p). The building block of the binomial
distribution.")

(defnode *geometric-distribution* probability-distribution
  :name "Geometric distribution"
  :description "P(X=k) = (1-p)^(k-1)*p for k = 1, 2, 3, ... Models the number
of trials until the first success. Mean 1/p. The discrete analog of the
exponential distribution. Memoryless.")

(defnode *beta-distribution* probability-distribution
  :name "Beta distribution"
  :description "f(x) = x^(alpha-1)(1-x)^(beta-1)/B(alpha,beta) on [0,1].
Conjugate prior for Bernoulli/binomial likelihood in Bayesian inference.
Mean alpha/(alpha+beta). Special cases: uniform (alpha=beta=1), arcsine (1/2,1/2).")

(defnode *gamma-distribution* probability-distribution
  :name "Gamma distribution"
  :description "f(x) = x^(k-1) e^(-x/theta) / (theta^k * Gamma(k)) for x > 0.
Generalizes the exponential (k=1) and chi-squared (theta=2, k=n/2) distributions.
Conjugate prior for Poisson rate parameter in Bayesian statistics.")

;;; ===========================================================================
;;; Stochastic processes
;;; ===========================================================================

(defnode *markov-chain* stochastic-process
  :name "Markov chain"
  :description "A stochastic process where the future depends only on the present,
not the past (Markov property). Characterized by transition probabilities P(i,j).
Stationary distributions, ergodicity, mixing times. Discrete and continuous time versions.")

(defnode *brownian-motion* stochastic-process
  :name "Brownian motion (Wiener process)"
  :description "A continuous-time stochastic process W(t) with independent Gaussian
increments. W(0)=0, W(t)-W(s) ~ N(0,t-s). Paths are continuous but nowhere
differentiable. Foundation of stochastic calculus and mathematical finance.")

(defnode *martingale-concept* stochastic-process
  :name "Martingale"
  :description "A stochastic process where E[X_{n+1}|X_1,...,X_n] = X_n:
the expected future value equals the current value (a fair game). Optional
stopping theorem constrains expectations at stopping times. Foundation of
mathematical finance.")

(defnode *random-walk* stochastic-process
  :name "Random walk"
  :description "A sequence of random steps: S_n = X_1 + ... + X_n. In 1D with
+/-1 steps, recurrent (returns to origin with probability 1). In 2D, recurrent;
in 3D+, transient (Polya). Brownian motion is the scaling limit.")

(defnode *poisson-process* stochastic-process
  :name "Poisson process"
  :description "A counting process N(t) with independent, stationary increments
where N(t)-N(s) ~ Poisson(lambda*(t-s)). Inter-arrival times are exponential.
Models radioactive decay, customer arrivals, and network packet arrivals.")

(defnode *ergodic-process* stochastic-process
  :name "Ergodic process"
  :description "A stochastic process where time averages equal ensemble averages.
Birkhoff's ergodic theorem provides conditions. Ergodic Markov chains have a unique
stationary distribution to which all initial distributions converge.")

(defnode *birth-death-process* stochastic-process
  :name "Birth-death process"
  :description "A continuous-time Markov chain on non-negative integers where
transitions are only to adjacent states: birth (up by 1) and death (down by 1).
Models queueing systems (M/M/1), population dynamics, and chemical kinetics.")

;;; ===========================================================================
;;; Statistical concepts and methods
;;; ===========================================================================

(defnode *point-estimation* statistical-concept
  :name "Point estimation"
  :description "Estimating an unknown parameter by a single value. Desirable
properties: unbiasedness (E[estimator] = parameter), consistency (converges as
n -> infinity), efficiency (minimum variance among unbiased estimators).
Cramer-Rao bound gives the minimum achievable variance.")

(defnode *maximum-likelihood* statistical-method
  :name "Maximum likelihood estimation (MLE)"
  :description "Choose the parameter value maximizing the likelihood of observed
data: argmax_theta L(theta|data). Asymptotically normal, efficient, and consistent
under regularity conditions. Foundation of modern frequentist statistics.
EM algorithm handles missing data.")

(defnode *confidence-interval* statistical-concept
  :name "Confidence interval"
  :description "An interval [L(data), U(data)] that contains the true parameter
with probability >= 1-alpha over repeated sampling. 95% CI means: 95% of
similarly constructed intervals would contain the true value. Not the same as
a 95% probability the parameter is in this interval.")

(defnode *hypothesis-testing* statistical-concept
  :name "Hypothesis testing"
  :description "A procedure for deciding between a null hypothesis H0 and an
alternative H1 based on data. Compute a test statistic; if it falls in the
rejection region (p-value < alpha), reject H0. Controls Type I error rate at alpha.")

(defnode *p-value-concept* statistical-concept
  :name "p-value"
  :description "The probability, under H0, of observing data at least as extreme
as the actual data. Small p-value = evidence against H0. Threshold alpha (typically
0.05) determines significance. Not the probability that H0 is true.")

(defnode *type-errors* statistical-concept
  :name "Type I and Type II errors"
  :description "Type I: rejecting H0 when it is true (false positive, probability
alpha). Type II: failing to reject H0 when it is false (false negative, probability
beta). Power = 1-beta. Increasing sample size reduces Type II error for fixed alpha.")

(defnode *anova-concept* statistical-method
  :name "Analysis of variance (ANOVA)"
  :description "Tests whether group means differ significantly by comparing
between-group variance to within-group variance via the F-statistic.
One-way ANOVA: one factor; multi-way: multiple factors with interactions.
Assumes normality, equal variances, independence.")

(defnode *regression-concept* statistical-method
  :name "Regression (linear and logistic)"
  :description "Linear regression: y = X*beta + epsilon, estimated by OLS
minimizing sum of squared residuals. Logistic regression: models P(Y=1|X) via
logit function for binary outcomes. Foundation of predictive modeling.")

(defnode *bayesian-inference* statistical-method
  :name "Bayesian inference"
  :description "Update prior distribution P(theta) with likelihood P(data|theta)
to obtain posterior P(theta|data) via Bayes' theorem. Posterior summarizes all
information about theta. Credible intervals have direct probabilistic interpretation.
MCMC enables computation for complex models.")

(defnode *principal-component-analysis* statistical-method
  :name "Principal component analysis (PCA)"
  :description "An orthogonal transformation projecting data onto directions of
maximum variance. The principal components are eigenvectors of the covariance
matrix. Dimensionality reduction preserving maximum variance. Related to SVD.")

;;; ===========================================================================
;;; Information theory
;;; ===========================================================================

(defnode *entropy-information* information-theory-concept
  :name "Shannon entropy"
  :description "H(X) = -sum p(x) log p(x), the expected information content of
a random variable. Measured in bits (log base 2) or nats (natural log). Maximum
for the uniform distribution. Minimum (0) for deterministic variables. Source
coding theorem: H(X) is the optimal compression rate.")

(defnode *mutual-information* information-theory-concept
  :name "Mutual information"
  :description "I(X;Y) = H(X) + H(Y) - H(X,Y) = H(X) - H(X|Y). Measures
the information shared between X and Y. Zero iff X and Y are independent.
Symmetric: I(X;Y) = I(Y;X). Used in feature selection and channel capacity.")

(defnode *channel-capacity* information-theory-concept
  :name "Channel capacity"
  :description "C = max_{p(x)} I(X;Y), the maximum rate of reliable communication
over a noisy channel. Shannon's channel coding theorem: reliable communication
is possible at rates below C, and impossible above. For BSC(p): C = 1 - H(p).")
