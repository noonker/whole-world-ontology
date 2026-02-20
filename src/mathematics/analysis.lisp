;;;; analysis.lisp — Calculus, real analysis, complex analysis, measure theory,
;;;;                 functional analysis
;;;;
;;;; The continuum branch of mathematics: limits, derivatives, integrals,
;;;; convergence, and the function spaces they inhabit.

(in-package #:whole-world.mathematics)

;;; ===========================================================================
;;; Calculus
;;; ===========================================================================

(defnode *limit-concept* calculus-concept
  :name "Limit"
  :description "The value a function or sequence approaches as the input
approaches a point. Epsilon-delta definition for functions; epsilon-N for
sequences. Foundation of analysis, continuity, and differentiation.")

(defnode *derivative-concept* calculus-concept
  :name "Derivative"
  :description "The instantaneous rate of change of a function: f'(x) =
lim (f(x+h)-f(x))/h. Measures slope of tangent line. Rules: product, quotient,
chain. Higher derivatives measure curvature and rate of change of rate of change.")

(defnode *integral-concept* calculus-concept
  :name "Integral (Riemann)"
  :description "The signed area under a curve. The Riemann integral partitions
the domain into subintervals and sums rectangle areas. Exists for continuous
functions and functions with finitely many discontinuities on [a,b].")

(defnode *fundamental-theorem-calculus* calculus-concept
  :name "Fundamental theorem of calculus"
  :description "Part I: If F(x) = integral from a to x of f(t)dt, then F'(x) = f(x).
Part II: integral from a to b of f(x)dx = F(b) - F(a) where F' = f. Connects
differentiation and integration as inverse operations.")

(defnode *taylor-series* calculus-concept
  :name "Taylor series"
  :description "The representation of a smooth function as an infinite sum
of terms computed from its derivatives at a point: f(x) = sum f^(n)(a)(x-a)^n/n!.
Converges to f in the radius of convergence for analytic functions.")

(defnode *power-series* calculus-concept
  :name "Power series"
  :description "An infinite series of the form sum a_n (x-c)^n. Has a radius
of convergence R: converges absolutely for |x-c| < R, diverges for |x-c| > R.
Defines analytic functions within the disk of convergence.")

(defnode *improper-integral* calculus-concept
  :name "Improper integral"
  :description "An integral with infinite limits or an unbounded integrand,
defined as a limit of proper integrals. Convergence criteria: comparison test,
limit comparison, and absolute convergence.")

(defnode *multiple-integral* calculus-concept
  :name "Multiple integral"
  :description "Integration over regions in R^n. Double and triple integrals
compute area, volume, mass, and center of mass. Fubini's theorem allows
iterated integration. Change of variables via the Jacobian determinant.")

(defnode *line-integral* calculus-concept
  :name "Line integral"
  :description "Integration of a function along a curve. For vector fields,
gives work done by a force. Path-independent iff the field is conservative
(gradient of a potential). Foundation of Green's and Stokes' theorems.")

(defnode *surface-integral* calculus-concept
  :name "Surface integral"
  :description "Integration of a function or vector field over a surface in R^3.
Scalar surface integrals give surface area; vector surface integrals give flux.
Connected to volume integrals via the divergence theorem.")

;;; ===========================================================================
;;; Real analysis
;;; ===========================================================================

(defnode *convergence-concept* real-analysis-concept
  :name "Convergence"
  :description "A sequence converges to a limit L if for every epsilon > 0,
all but finitely many terms lie within epsilon of L. Cauchy criterion: a sequence
converges iff it is Cauchy. Extends to series, functions, and general topological spaces.")

(defnode *uniform-convergence* real-analysis-concept
  :name "Uniform convergence"
  :description "A sequence of functions f_n converges uniformly to f if the
convergence rate is independent of the point. Preserves continuity, allows
interchange of limits with integration. Weierstrass M-test gives sufficient conditions.")

(defnode *compactness-analysis* real-analysis-concept
  :name "Compactness"
  :description "A set is compact if every open cover has a finite subcover.
In R^n, compact = closed and bounded (Heine-Borel). Compact sets attain
extreme values of continuous functions. Fundamental to existence theorems.")

(defnode *heine-borel-theorem* real-analysis-concept
  :name "Heine-Borel theorem"
  :description "A subset of R^n is compact if and only if it is closed and
bounded. Equivalently, every sequence has a convergent subsequence
(Bolzano-Weierstrass property). Fails in infinite-dimensional spaces.")

(defnode *bolzano-weierstrass-theorem* real-analysis-concept
  :name "Bolzano-Weierstrass theorem"
  :description "Every bounded sequence in R^n has a convergent subsequence.
Equivalent to the completeness of R. Fails in infinite-dimensional normed spaces
(where the unit ball is not compact).")

(defnode *intermediate-value-theorem* real-analysis-concept
  :name "Intermediate value theorem"
  :description "If f is continuous on [a,b] and f(a) < c < f(b), then
f(x) = c for some x in (a,b). Consequence of the connectedness of [a,b].
Used in root-finding algorithms (bisection method).")

(defnode *mean-value-theorem* real-analysis-concept
  :name "Mean value theorem"
  :description "If f is continuous on [a,b] and differentiable on (a,b),
then f'(c) = (f(b)-f(a))/(b-a) for some c in (a,b). Connects pointwise
derivatives to average rates of change. Foundation of many analysis proofs.")

(defnode *contraction-mapping-theorem* real-analysis-concept
  :name "Banach fixed-point theorem (contraction mapping)"
  :description "A contraction mapping on a complete metric space has a unique
fixed point, obtained as the limit of iterates from any starting point.
Convergence is geometric. Used in ODE existence proofs and numerical methods.")

(defnode *metric-space-concept* real-analysis-concept
  :name "Metric space"
  :description "A set with a distance function d(x,y) satisfying positivity,
symmetry, and the triangle inequality. Generalizes R^n. Concepts of convergence,
continuity, completeness, and compactness generalize from R to metric spaces.")

(defnode *completeness-analysis* real-analysis-concept
  :name "Completeness (metric spaces)"
  :description "A metric space where every Cauchy sequence converges. R and
R^n are complete; Q is not. Completion of a metric space always exists and is
unique. Banach and Hilbert spaces are complete normed/inner product spaces.")

;;; ===========================================================================
;;; Complex analysis
;;; ===========================================================================

(defnode *holomorphic-function* complex-analysis-concept
  :name "Holomorphic function"
  :description "A complex-differentiable function on an open set. Equivalently,
satisfies the Cauchy-Riemann equations. Holomorphic functions are infinitely
differentiable and analytic (equal to their Taylor series).")

(defnode *cauchy-riemann-equations* complex-analysis-concept
  :name "Cauchy-Riemann equations"
  :description "The system of PDEs u_x = v_y, u_y = -v_x that characterize
holomorphic functions f = u + iv. Equivalent to complex differentiability.
Connect real and imaginary parts of analytic functions.")

(defnode *cauchy-integral-theorem* complex-analysis-concept
  :name "Cauchy's integral theorem"
  :description "If f is holomorphic on a simply connected domain, then the
integral of f around any closed contour is zero. Foundation of complex analysis.
Generalized by Cauchy's integral formula.")

(defnode *residue-theorem* complex-analysis-concept
  :name "Residue theorem"
  :description "The integral of f around a closed contour equals 2*pi*i times
the sum of residues at poles inside the contour. Powerful tool for evaluating
real integrals, summing series, and counting zeros.")

(defnode *laurent-series* complex-analysis-concept
  :name "Laurent series"
  :description "A representation of a function holomorphic on an annulus as
a doubly infinite power series including negative powers. The principal part
(negative powers) classifies singularities: poles, essential singularities.")

(defnode *analytic-continuation* complex-analysis-concept
  :name "Analytic continuation"
  :description "Extending the domain of a holomorphic function uniquely along
paths using the identity theorem. The Riemann zeta function is analytically
continued from Re(s)>1 to all of C minus s=1.")

(defnode *conformal-mapping* complex-analysis-concept
  :name "Conformal mapping"
  :description "An angle-preserving holomorphic map with nonzero derivative.
Biholomorphic maps between simply connected domains exist by the Riemann mapping
theorem. Used in fluid dynamics, electrostatics, and cartography.")

(defnode *riemann-mapping-theorem* complex-analysis-concept
  :name "Riemann mapping theorem"
  :description "Any simply connected open proper subset of C is biholomorphic
to the open unit disk. The map is unique up to Mobius transformations fixing the
disk. A cornerstone of geometric function theory.")

;;; ===========================================================================
;;; Functional analysis
;;; ===========================================================================

(defnode *banach-space* functional-analysis-concept
  :name "Banach space"
  :description "A complete normed vector space. Examples: R^n, l^p spaces,
C[a,b] with sup norm, L^p spaces. The open mapping theorem, closed graph
theorem, and Hahn-Banach theorem are the three pillars of Banach space theory.")

(defnode *hilbert-space* functional-analysis-concept
  :name "Hilbert space"
  :description "A complete inner product space. Generalizes Euclidean space to
infinite dimensions. L^2 is the prototypical example. Orthonormal bases exist
(may be uncountable). Foundation of quantum mechanics.")

(defnode *bounded-linear-operator* functional-analysis-concept
  :name "Bounded linear operator"
  :description "A linear map T: X -> Y between normed spaces with finite
operator norm ||T|| = sup{||Tx||/||x||}. Bounded iff continuous. The space
B(X,Y) of bounded operators is itself a Banach space.")

(defnode *dual-space* functional-analysis-concept
  :name "Dual space"
  :description "The space X* of all continuous linear functionals on a normed
space X. The double dual X** contains X via the canonical embedding. X is
reflexive if X = X**. The Hahn-Banach theorem ensures X* is rich enough.")

(defnode *hahn-banach-theorem* functional-analysis-concept
  :name "Hahn-Banach theorem"
  :description "A bounded linear functional on a subspace can be extended to
the whole space with the same norm. Ensures the dual space separates points.
Fundamental to duality theory and optimization.")

(defnode *spectral-theorem-operators* functional-analysis-concept
  :name "Spectral theorem (operators)"
  :description "Normal operators on a Hilbert space admit a spectral decomposition.
For compact self-adjoint operators, the spectrum is a sequence of eigenvalues
converging to zero. Generalizes matrix diagonalization to infinite dimensions.")

(defnode *compact-operator* functional-analysis-concept
  :name "Compact operator"
  :description "A linear operator mapping bounded sets to relatively compact sets.
On Hilbert spaces, compact operators are limits of finite-rank operators.
The Fredholm alternative governs solvability of equations involving compact operators.")

;;; ===========================================================================
;;; Measure theory
;;; ===========================================================================

(defnode *lebesgue-measure* measure-theory-concept
  :name "Lebesgue measure"
  :description "The standard measure on R^n extending the notion of length,
area, and volume to a sigma-algebra much richer than Borel sets. Translation
invariant. The Lebesgue integral generalizes the Riemann integral.")

(defnode *sigma-algebra* measure-theory-concept
  :name "Sigma-algebra"
  :description "A collection of subsets closed under complements and countable
unions. Provides the measurable sets for a measure space. The Borel sigma-algebra
is generated by open sets; the Lebesgue sigma-algebra is its completion.")

(defnode *measurable-function* measure-theory-concept
  :name "Measurable function"
  :description "A function whose preimage of every measurable set is measurable.
Includes all continuous functions and limits of measurable functions.
The natural domain for the Lebesgue integral.")

(defnode *lebesgue-integral* measure-theory-concept
  :name "Lebesgue integral"
  :description "Integral defined by partitioning the range rather than the domain.
Handles more functions than Riemann integration. Dominated convergence and
monotone convergence theorems allow interchange of limits and integrals.")

(defnode *lp-spaces* measure-theory-concept
  :name "L^p spaces"
  :description "Spaces of measurable functions with finite p-th power integral.
L^2 is a Hilbert space; L^p for 1 <= p < infinity are Banach spaces. Holder
and Minkowski inequalities govern their structure. Dual of L^p is L^q (1/p+1/q=1).")

(defnode *radon-nikodym-theorem* measure-theory-concept
  :name "Radon-Nikodym theorem"
  :description "If mu is absolutely continuous with respect to nu, then there
exists a measurable function f (the Radon-Nikodym derivative) such that
mu(A) = integral of f over A with respect to nu. Foundation of conditional
expectation in probability.")
