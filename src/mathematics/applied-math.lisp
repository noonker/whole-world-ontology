;;;; applied-math.lisp — Optimization, numerical analysis, Fourier analysis,
;;;;                     game theory, operations research
;;;;
;;;; Mathematics applied to real-world problems: finding optima, computing
;;;; approximate solutions, analyzing signals, and modeling strategic interaction.

(in-package #:whole-world.mathematics)

;;; ===========================================================================
;;; Optimization
;;; ===========================================================================

(defnode *linear-programming* optimization-concept
  :name "Linear programming"
  :description "Optimize a linear objective function subject to linear inequality
constraints. Feasible region is a convex polyhedron; optimal solution at a vertex.
Simplex method (practical), interior point methods (polynomial time).
Duality: every LP has a dual LP.")

(defnode *convex-optimization* optimization-concept
  :name "Convex optimization"
  :description "Minimize a convex function over a convex set. Every local minimum
is global. Efficient algorithms exist: interior point methods, gradient descent
for smooth problems. Includes LP, QP, SDP, and SOCP as special cases.")

(defnode *nonlinear-programming* optimization-concept
  :name "Nonlinear programming"
  :description "Optimization with nonlinear objective or constraints. May have
multiple local optima. Methods: sequential quadratic programming, augmented
Lagrangian, penalty methods. KKT conditions provide necessary optimality conditions.")

(defnode *simplex-method* optimization-concept
  :name "Simplex method"
  :description "Dantzig's algorithm for linear programming: pivot between adjacent
vertices of the feasible polyhedron, improving the objective at each step.
Exponential worst case but excellent practical performance. Most widely used
LP algorithm.")

(defnode *gradient-descent* optimization-concept
  :name "Gradient descent"
  :description "Iterative optimization: x_{n+1} = x_n - alpha * grad f(x_n).
Step size alpha controls convergence. Converges to local minimum for smooth
convex functions. Variants: stochastic GD, Adam, momentum, conjugate gradient.
Foundation of machine learning training.")

(defnode *lagrange-multipliers* optimization-concept
  :name "Lagrange multipliers"
  :description "Method for constrained optimization: at an optimum of f subject
to g_i(x) = 0, grad f = sum lambda_i grad g_i for some multipliers lambda_i.
The multipliers measure sensitivity of the optimum to constraint perturbation.")

(defnode *kkt-conditions* optimization-concept
  :name "KKT conditions (Karush-Kuhn-Tucker)"
  :description "Necessary conditions for optimality in nonlinear programming with
inequality constraints. Extend Lagrange multipliers: stationarity, primal/dual
feasibility, complementary slackness. Sufficient for convex problems.")

(defnode *integer-programming* optimization-concept
  :name "Integer programming"
  :description "Linear programming where some or all variables must be integers.
NP-hard in general. Methods: branch and bound, cutting planes, branch and cut.
Models scheduling, routing, assignment, and other combinatorial optimization problems.")

(defnode *calculus-of-variations* optimization-concept
  :name "Calculus of variations"
  :description "Finding functions that optimize functionals: J[y] = integral
L(x,y,y')dx. Euler-Lagrange equation: dL/dy - d/dx(dL/dy') = 0. Applications:
brachistochrone, geodesics, Lagrangian mechanics, optimal control.")

(defnode *optimal-control* optimization-concept
  :name "Optimal control"
  :description "Finding control inputs to optimize a performance measure for
a dynamical system. Pontryagin's maximum principle provides necessary conditions.
Hamilton-Jacobi-Bellman equation for dynamic programming approach. Applications:
robotics, aerospace, economics.")

;;; ===========================================================================
;;; Numerical methods
;;; ===========================================================================

(defnode *root-finding* numerical-method
  :name "Root-finding methods"
  :description "Algorithms for solving f(x) = 0. Bisection: guaranteed but slow
(linear convergence). Newton's method: x_{n+1} = x_n - f(x_n)/f'(x_n), quadratic
convergence near simple roots. Secant method avoids derivatives. Brent's method
combines reliability and speed.")

(defnode *numerical-integration* numerical-method
  :name "Numerical integration (quadrature)"
  :description "Approximating definite integrals. Trapezoidal rule: O(h^2).
Simpson's rule: O(h^4). Gaussian quadrature: exact for polynomials of degree
<= 2n-1 using n points. Adaptive methods refine where the integrand varies rapidly.")

(defnode *interpolation-concept* numerical-method
  :name "Interpolation"
  :description "Constructing a function passing through given data points.
Lagrange and Newton polynomials for polynomial interpolation. Runge's phenomenon:
high-degree polynomials oscillate; splines avoid this. Chebyshev nodes minimize
interpolation error.")

(defnode *finite-difference-method* numerical-method
  :name "Finite difference method"
  :description "Approximating derivatives by difference quotients on a grid.
Forward: f'(x) ~ (f(x+h)-f(x))/h. Central: f'(x) ~ (f(x+h)-f(x-h))/(2h).
Applied to PDEs: replace derivatives by finite differences on a mesh.
Stability via CFL condition.")

(defnode *finite-element-method* numerical-method
  :name "Finite element method (FEM)"
  :description "Solving PDEs by dividing the domain into elements, approximating
the solution on each element by polynomials, and assembling a global system.
Weak (variational) formulation. Galerkin method. Handles complex geometries.
Used in structural analysis, fluid dynamics, electromagnetics.")

(defnode *runge-kutta-methods* numerical-method
  :name "Runge-Kutta methods"
  :description "A family of ODE solvers. The classic RK4 method uses four
evaluations per step to achieve O(h^4) local error. Adaptive step-size control
(Dormand-Prince) balances accuracy and efficiency. The workhorse of ODE numerics.")

(defnode *numerical-linear-algebra* numerical-method
  :name "Numerical linear algebra"
  :description "Algorithms for matrix computations: LU, QR, and Cholesky
factorizations for solving Ax=b. Iterative methods (CG, GMRES) for large sparse
systems. SVD for least squares and low-rank approximation. Condition number
governs sensitivity to perturbations.")

(defnode *condition-number* numerical-method
  :name "Condition number"
  :description "kappa(A) = ||A|| * ||A^(-1)||, the ratio of largest to smallest
singular values. Measures sensitivity of Ax=b to perturbations. kappa near 1:
well-conditioned. kappa >> 1: ill-conditioned; small input changes cause large
output changes. Limits numerical accuracy.")

(defnode *numerical-stability* numerical-method
  :name "Numerical stability"
  :description "An algorithm is numerically stable if it does not amplify
rounding errors beyond what the problem's conditioning warrants. Backward
stability: computed answer is the exact answer to a slightly perturbed problem.
Forward stability bounds the output error directly.")

;;; ===========================================================================
;;; Transforms
;;; ===========================================================================

(defnode *fourier-transform* transform-type
  :name "Fourier transform"
  :description "F{f}(xi) = integral f(x) e^(-2*pi*i*xi*x) dx. Decomposes a
function into frequency components. Inverse exists for L^1 and L^2 functions.
Convolution becomes multiplication. Parseval's theorem preserves energy.
Fundamental to signal processing and physics.")

(defnode *fourier-series* transform-type
  :name "Fourier series"
  :description "Representation of a periodic function as a sum of sines and
cosines: f(x) = a_0/2 + sum (a_n cos(nx) + b_n sin(nx)). Converges for L^2
functions. Pointwise convergence at points of continuity (Dirichlet conditions).
Foundation of spectral methods.")

(defnode *laplace-transform* transform-type
  :name "Laplace transform"
  :description "L{f}(s) = integral from 0 to infinity of f(t)e^(-st)dt. Converts
ODEs to algebraic equations, convolution to multiplication. The transfer function
H(s) = L{h}(s) characterizes linear time-invariant systems. Poles determine
stability.")

(defnode *z-transform* transform-type
  :name "Z-transform"
  :description "X(z) = sum x[n] z^(-n). The discrete-time analog of the Laplace
transform. Converts difference equations to algebraic equations. The transfer
function H(z) characterizes discrete LTI systems. Region of convergence determines
causality and stability.")

(defnode *dft-fft* transform-type
  :name "Discrete Fourier transform / FFT"
  :description "The DFT maps N samples to N frequency coefficients. The FFT
(Cooley-Tukey) computes it in O(N log N) instead of O(N^2). Foundation of digital
signal processing, spectral analysis, polynomial multiplication, and data compression.")

(defnode *wavelet-transform* transform-type
  :name "Wavelet transform"
  :description "A time-frequency decomposition using translated and scaled
wavelets. Unlike Fourier, provides localized frequency information. Multiresolution
analysis via scaling functions. Applications: compression (JPEG2000), denoising,
edge detection.")

;;; ===========================================================================
;;; Game theory
;;; ===========================================================================

(defnode *nash-equilibrium* game-theory-concept
  :name "Nash equilibrium"
  :description "A strategy profile where no player can improve their payoff by
unilaterally changing strategy. Nash's theorem: every finite game has at least
one (possibly mixed) Nash equilibrium. May not be Pareto optimal (prisoner's
dilemma). Computing NE is PPAD-complete.")

(defnode *zero-sum-game* game-theory-concept
  :name "Zero-sum game"
  :description "A game where one player's gain equals the other's loss. Von Neumann's
minimax theorem: in finite two-player zero-sum games, the maximin value equals
the minimax value. Optimal strategies may be mixed. Solved by linear programming.")

(defnode *prisoners-dilemma* game-theory-concept
  :name "Prisoner's dilemma"
  :description "The canonical game illustrating the conflict between individual
and collective rationality. Mutual cooperation is Pareto optimal, but the
unique Nash equilibrium is mutual defection. Iterated version allows cooperation
via strategies like tit-for-tat.")

(defnode *cooperative-game* game-theory-concept
  :name "Cooperative game"
  :description "A game where binding agreements between players are possible.
The core: set of payoff allocations no coalition can improve upon. May be empty.
Shapley value assigns a unique fair allocation. Nucleolus minimizes maximum
dissatisfaction.")

(defnode *shapley-value* game-theory-concept
  :name "Shapley value"
  :description "The unique allocation satisfying efficiency, symmetry, linearity,
and the null player property. phi_i = sum over coalitions S not containing i:
|S|!(n-|S|-1)!/n! * [v(S union {i}) - v(S)]. Measures each player's average
marginal contribution. Used in cost allocation and machine learning (SHAP).")

(defnode *mechanism-design* game-theory-concept
  :name "Mechanism design"
  :description "Designing game rules to achieve desired outcomes with self-interested
players (reverse game theory). Revelation principle: any mechanism can be replaced
by a direct truthful one. Vickrey-Clarke-Groves mechanism achieves efficiency.
Applications: auctions, voting, matching markets.")

(defnode *auction-theory* game-theory-concept
  :name "Auction theory"
  :description "Study of strategic bidding in auctions. English (ascending),
Dutch (descending), first-price sealed-bid, second-price (Vickrey). Revenue
equivalence theorem: under standard assumptions, all four formats yield the
same expected revenue.")

;;; ===========================================================================
;;; Operations research
;;; ===========================================================================

(defnode *queueing-theory* game-theory-concept
  :name "Queueing theory"
  :description "Mathematical study of waiting lines. M/M/1 queue: Poisson
arrivals, exponential service, one server. Little's law: L = lambda * W
(average number = arrival rate * average wait). Applications: telecommunications,
traffic, hospital management.")

(defnode *scheduling-concept* optimization-concept
  :name "Scheduling"
  :description "Assigning tasks to resources over time to optimize objectives
(makespan, tardiness, flow time). NP-hard in general. Heuristics: shortest
job first, earliest deadline first. Complexity depends on number of machines,
preemption, and objective function.")

(defnode *inventory-theory* optimization-concept
  :name "Inventory theory"
  :description "Mathematical models for optimal inventory management. EOQ model:
balances ordering and holding costs. Newsvendor model: single-period stochastic
demand. (s,S) policy: reorder when inventory drops to s, order up to S.
Balances stockout risk and excess inventory.")

(defnode *markov-decision-process* optimization-concept
  :name "Markov decision process (MDP)"
  :description "A sequential decision-making framework with states, actions,
transition probabilities, and rewards. Bellman equation characterizes optimal
policy. Solved by value iteration, policy iteration, or linear programming.
Foundation of reinforcement learning.")
