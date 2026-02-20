;;;; differential-equations.lisp — ODEs, PDEs, dynamical systems, chaos theory
;;;;
;;;; Equations involving derivatives: existence, classification, qualitative
;;;; behavior, and the emergence of chaos from deterministic rules.

(in-package #:whole-world.mathematics)

;;; ===========================================================================
;;; Ordinary differential equations
;;; ===========================================================================

(defnode *first-order-ode* ode-concept
  :name "First-order ODE"
  :description "An equation y' = f(t,y). Solution techniques: separation of
variables, integrating factors, exact equations, substitution methods.
The simplest ODEs model exponential growth/decay and Newton's law of cooling.")

(defnode *second-order-ode* ode-concept
  :name "Second-order ODE"
  :description "An equation y'' = f(t,y,y'). Arises in mechanics (F=ma),
circuit theory (RLC), and vibrations. Linear case: characteristic equation
method. Variation of parameters for non-homogeneous equations.")

(defnode *linear-ode* ode-concept
  :name "Linear ODE"
  :description "An ODE where the dependent variable and its derivatives appear
linearly: a_n y^(n) + ... + a_1 y' + a_0 y = g(t). Solutions form an affine
subspace. Superposition principle holds. Constant coefficients solved via
exponentials/characteristic equation.")

(defnode *nonlinear-ode* ode-concept
  :name "Nonlinear ODE"
  :description "An ODE where the dependent variable appears nonlinearly.
Generally no closed-form solutions. Phase plane analysis, stability theory,
and numerical methods are the primary tools. May exhibit bifurcations and chaos.")

(defnode *separable-equation* ode-concept
  :name "Separable equation"
  :description "A first-order ODE y' = f(t)g(y) where variables can be separated:
dy/g(y) = f(t)dt. Solve by integrating both sides. The simplest class of
first-order ODEs. Models proportional growth and logistic equations.")

(defnode *exact-equation* ode-concept
  :name "Exact equation"
  :description "A first-order ODE M(x,y)dx + N(x,y)dy = 0 where dM/dy = dN/dx.
Then there exists F(x,y) with dF = Mdx + Ndy, and the solution is F(x,y) = C.
Integrating factors convert non-exact equations to exact ones.")

(defnode *picard-lindelof-theorem* ode-concept
  :name "Picard-Lindelof theorem (existence and uniqueness)"
  :description "If f(t,y) is continuous and Lipschitz in y, then the IVP
y' = f(t,y), y(t0) = y0 has a unique local solution. Proved via the contraction
mapping theorem applied to the Picard iteration. Foundation of ODE theory.")

(defnode *systems-of-odes* ode-concept
  :name "Systems of ODEs"
  :description "A coupled system x' = F(t,x) where x is a vector. Reduces
higher-order ODEs to first-order systems. Matrix exponential solves linear
systems with constant coefficients. Phase space analysis reveals qualitative behavior.")

(defnode *sturm-liouville-theory* ode-concept
  :name "Sturm-Liouville theory"
  :description "The eigenvalue problem -(p*y')' + q*y = lambda*w*y with boundary
conditions. Eigenvalues are real and form an increasing sequence tending to infinity.
Eigenfunctions form a complete orthogonal system. Foundation of Fourier series
and spectral methods.")

(defnode *variation-of-parameters* ode-concept
  :name "Variation of parameters"
  :description "A method for finding particular solutions of non-homogeneous
linear ODEs using the Wronskian of homogeneous solutions. More general than
the method of undetermined coefficients: works for any forcing function.")

(defnode *laplace-transform-method* ode-concept
  :name "Laplace transform method"
  :description "Transform an ODE into an algebraic equation via L{f}(s) =
integral from 0 to infinity of f(t)e^(-st)dt. Solve algebraically, then
inverse transform. Handles initial conditions naturally. Ideal for linear
constant-coefficient ODEs with discontinuous forcing.")

;;; ===========================================================================
;;; Partial differential equations
;;; ===========================================================================

(defnode *heat-equation* pde-concept
  :name "Heat equation"
  :description "u_t = alpha * nabla^2 u. Models heat diffusion, Brownian motion,
and financial derivatives (Black-Scholes). Parabolic PDE. Solutions smooth out
initial data. Solved by separation of variables, Fourier series, Green's functions.")

(defnode *wave-equation-math* pde-concept
  :name "Wave equation (mathematics)"
  :description "u_tt = c^2 * nabla^2 u. Models vibrating strings, sound,
electromagnetic waves. Hyperbolic PDE. d'Alembert's solution in 1D:
u(x,t) = f(x-ct) + g(x+ct). Propagates at finite speed c.")

(defnode *laplace-equation* pde-concept
  :name "Laplace equation"
  :description "nabla^2 u = 0. Solutions are harmonic functions. Elliptic PDE.
Models steady-state heat, electrostatics, gravitational potential. Maximum
principle: harmonic functions attain extrema on the boundary. Uniqueness via
energy methods.")

(defnode *poisson-equation* pde-concept
  :name "Poisson equation"
  :description "nabla^2 u = f. The inhomogeneous Laplace equation. Solved via
Green's functions. Models electrostatic potential from charge distribution (f = -rho/epsilon_0),
gravitational potential, and steady-state temperature with heat sources.")

(defnode *schrodinger-equation-math* pde-concept
  :name "Schrodinger equation (mathematical)"
  :description "i*hbar * psi_t = -(hbar^2/2m) nabla^2 psi + V*psi. The fundamental
equation of quantum mechanics from the mathematical viewpoint. A linear PDE
on a Hilbert space. Spectral theory of the Hamiltonian operator determines
eigenvalues (energy levels) and eigenstates.")

(defnode *elliptic-pde* pde-concept
  :name "Elliptic PDE"
  :description "PDEs like Laplace and Poisson equations where the principal symbol
is positive/negative definite. Solutions are smooth (elliptic regularity).
Maximum principles hold. Model steady-state phenomena. Solved by variational
methods and finite elements.")

(defnode *parabolic-pde* pde-concept
  :name "Parabolic PDE"
  :description "PDEs like the heat equation with one degenerate eigenvalue.
Model diffusion and time evolution toward equilibrium. Solutions smooth out
instantly. Solved by separation of variables, finite differences, and
spectral methods.")

(defnode *hyperbolic-pde* pde-concept
  :name "Hyperbolic PDE"
  :description "PDEs like the wave equation with wave-like propagation at finite
speed. Information travels along characteristics. Discontinuities can persist.
Solved by the method of characteristics, d'Alembert's formula, and finite volume methods.")

(defnode *boundary-value-problem* pde-concept
  :name "Boundary value problem"
  :description "A differential equation with conditions specified on the boundary
of the domain. Dirichlet: specify u. Neumann: specify du/dn. Robin: specify
a*u + b*du/dn. Existence and uniqueness depend on the equation type and boundary
conditions.")

(defnode *greens-function* pde-concept
  :name "Green's function"
  :description "The solution to a linear differential equation with a delta
function source. The general solution is obtained by convolution with the Green's
function: u(x) = integral G(x,y)f(y)dy. Exists for elliptic, parabolic, and
hyperbolic PDEs under appropriate conditions.")

;;; ===========================================================================
;;; Dynamical systems
;;; ===========================================================================

(defnode *fixed-point-dynamics* dynamical-system-concept
  :name "Fixed point (dynamical systems)"
  :description "A point x* where f(x*) = x* (discrete) or x'(t) = 0 (continuous).
Classified by stability: stable (attracting), unstable (repelling), or saddle.
Linearization at the fixed point determines local behavior (Hartman-Grobman).")

(defnode *limit-cycle* dynamical-system-concept
  :name "Limit cycle"
  :description "An isolated periodic orbit that nearby trajectories approach
(stable) or recede from (unstable). Cannot exist in linear systems. Hopf
bifurcation creates limit cycles. Models oscillations in biology, chemistry, electronics.")

(defnode *attractor-concept* dynamical-system-concept
  :name "Attractor"
  :description "A set toward which trajectories converge. Point attractors
(stable equilibria), limit cycles (periodic), and strange attractors (chaotic).
The basin of attraction is the set of initial conditions leading to the attractor.")

(defnode *bifurcation-concept* dynamical-system-concept
  :name "Bifurcation"
  :description "A qualitative change in dynamics as a parameter varies.
Saddle-node: creation/annihilation of fixed points. Hopf: creation of limit
cycles. Period-doubling: route to chaos. Pitchfork: symmetry-breaking.
Bifurcation diagrams visualize parameter dependence.")

(defnode *stability-lyapunov* dynamical-system-concept
  :name "Stability (Lyapunov)"
  :description "An equilibrium is Lyapunov stable if nearby solutions remain
nearby; asymptotically stable if they also converge. Proved via Lyapunov
functions: V(x) > 0, dV/dt <= 0. The indirect method uses eigenvalues of
the linearization.")

(defnode *phase-portrait* dynamical-system-concept
  :name "Phase portrait"
  :description "A plot of trajectories in phase space (state space). Reveals
fixed points, limit cycles, separatrices, and basins of attraction. For 2D
systems, the Poincare-Bendixson theorem constrains possible behaviors:
trajectories must approach fixed points or limit cycles.")

(defnode *poincare-map* dynamical-system-concept
  :name "Poincare map (return map)"
  :description "A discrete map obtained by sampling a continuous flow at a
transversal surface. Reduces dimension by one. Fixed points of the map correspond
to periodic orbits of the flow. Tool for analyzing stability and bifurcations.")

;;; ===========================================================================
;;; Chaos theory
;;; ===========================================================================

(defnode *lorenz-attractor* chaos-theory-concept
  :name "Lorenz attractor"
  :description "The strange attractor of the Lorenz system: dx/dt = sigma(y-x),
dy/dt = x(rho-z)-y, dz/dt = xy-beta*z. Discovered by Lorenz (1963) in atmospheric
convection modeling. The iconic butterfly-shaped chaotic attractor. Sensitive
dependence on initial conditions.")

(defnode *lyapunov-exponent* chaos-theory-concept
  :name "Lyapunov exponent"
  :description "Measures the rate of exponential divergence of nearby trajectories.
Positive Lyapunov exponent implies chaos. For an n-dimensional system, there are
n Lyapunov exponents. The maximal exponent determines predictability time scale.")

(defnode *fractal-concept* chaos-theory-concept
  :name "Fractal"
  :description "A geometric object with self-similarity at all scales and
non-integer Hausdorff dimension. Examples: Cantor set (dim log2/log3),
Sierpinski triangle (dim log3/log2), Koch snowflake (dim log4/log3).
Strange attractors are typically fractals.")

(defnode *mandelbrot-set* chaos-theory-concept
  :name "Mandelbrot set"
  :description "The set of complex c for which the iteration z_{n+1} = z_n^2 + c,
z_0 = 0, remains bounded. Its boundary is a fractal of Hausdorff dimension 2.
Connected (proved by Douady and Hubbard). The most famous fractal.")

(defnode *julia-set* chaos-theory-concept
  :name "Julia set"
  :description "For a fixed c, the boundary between initial z values giving
bounded vs. unbounded orbits under z -> z^2 + c. Connected iff c is in the
Mandelbrot set. Varies dramatically with c. Named after Gaston Julia.")

(defnode *feigenbaum-constants* chaos-theory-concept
  :name "Feigenbaum constants"
  :description "Universal constants appearing in period-doubling cascades.
delta = 4.6692... (ratio of parameter intervals between doublings),
alpha = 2.5029... (scaling of the attractor). Universal across a wide class
of one-dimensional maps, discovered by Mitchell Feigenbaum (1978).")

(defnode *sensitive-dependence* chaos-theory-concept
  :name "Sensitive dependence on initial conditions"
  :description "The hallmark of chaos: small differences in initial conditions
lead to exponentially divergent trajectories. Quantified by positive Lyapunov
exponents. Limits long-term prediction in deterministic systems. Popularly
known as the 'butterfly effect.'")
