;;;; relationships.lisp — Mathematics domain relationships (edges) and initialization
;;;;
;;;; All intra-domain edges and cross-domain links to physics, computation,
;;;; chemistry, and biology.

(in-package #:whole-world.mathematics)

;;; ===========================================================================
;;; Define mathematics-specific relation types
;;; ===========================================================================

(defun define-mathematics-relations ()
  "Define all relation types specific to the mathematics domain."
  ;; Generalization / specialization
  (define-relation :generalizes
    :inverse :specializes
    :description "One concept is a generalization of another")
  ;; Mathematical foundation
  (define-relation :foundation-of
    :inverse :founded-on
    :description "One theory provides the logical foundation for another")
  ;; Proof relationship
  (define-relation :proved-by
    :inverse :proves
    :description "A theorem is proved using a technique or result")
  ;; Duality
  (define-relation :dual-to
    :symmetric t
    :description "Two concepts are formally dual to each other")
  ;; Encodes / models
  (define-relation :models-mathematically
    :inverse :modeled-by
    :description "A mathematical concept provides a model for a phenomenon"))

;;; ===========================================================================
;;; Node registration functions
;;; ===========================================================================

(defun register-all-foundation-nodes ()
  "Register all foundations nodes."
  (dolist (node (list ;; Axiom systems
                      *zfc-axioms* *peano-axioms* *euclids-axioms*
                      *axiom-of-choice* *continuum-hypothesis*
                      ;; Proof techniques
                      *direct-proof* *proof-by-contradiction*
                      *mathematical-induction* *strong-induction*
                      *proof-by-construction* *proof-by-exhaustion*
                      *diagonal-argument*
                      ;; Logical concepts
                      *propositional-logic* *predicate-logic* *modal-logic*
                      *completeness-theorem* *incompleteness-theorems*
                      *decidability-concept* *consistency-concept*
                      ;; Set theory
                      *set-concept* *relation-concept* *function-concept*
                      *cardinality-concept* *countability-concept*
                      *ordinal-concept* *cardinal-concept*
                      *well-ordering-theorem* *zorns-lemma*
                      *power-set-concept* *cartesian-product-concept*
                      *equivalence-relation-concept* *partition-concept*))
    (register-node *ontology* node)))

(defun register-all-algebra-nodes ()
  "Register all algebra nodes."
  (dolist (node (list ;; Groups
                      *cyclic-group* *abelian-group* *symmetric-group*
                      *dihedral-group* *lie-group* *simple-group*
                      *free-group* *quotient-group*
                      *group-homomorphism* *group-action*
                      *sylow-theorems* *lagranges-theorem-groups*
                      ;; Rings and fields
                      *commutative-ring* *integral-domain*
                      *pid-concept* *ufd-concept* *euclidean-domain*
                      *polynomial-ring* *ideal-concept* *quotient-ring*
                      *field-extension* *finite-field*
                      *algebraic-closure* *splitting-field*
                      ;; Linear algebra
                      *vector-space* *basis-concept* *dimension-concept*
                      *linear-map* *matrix-concept* *determinant-concept*
                      *eigenvalue-concept* *eigenvector-concept*
                      *diagonalization* *svd-concept*
                      *inner-product-space* *orthogonality-concept*
                      *rank-concept* *null-space-concept*
                      *jordan-normal-form* *tensor-product-concept*
                      ;; Theorems
                      *fundamental-theorem-algebra* *cayley-hamilton-theorem*
                      *spectral-theorem-algebra*))
    (register-node *ontology* node)))

(defun register-all-analysis-nodes ()
  "Register all analysis nodes."
  (dolist (node (list ;; Calculus
                      *limit-concept* *derivative-concept* *integral-concept*
                      *fundamental-theorem-calculus* *taylor-series*
                      *power-series* *improper-integral* *multiple-integral*
                      *line-integral* *surface-integral*
                      ;; Real analysis
                      *convergence-concept* *uniform-convergence*
                      *compactness-analysis* *heine-borel-theorem*
                      *bolzano-weierstrass-theorem*
                      *intermediate-value-theorem* *mean-value-theorem*
                      *contraction-mapping-theorem* *metric-space-concept*
                      *completeness-analysis*
                      ;; Complex analysis
                      *holomorphic-function* *cauchy-riemann-equations*
                      *cauchy-integral-theorem* *residue-theorem*
                      *laurent-series* *analytic-continuation*
                      *conformal-mapping* *riemann-mapping-theorem*
                      ;; Functional analysis
                      *banach-space* *hilbert-space*
                      *bounded-linear-operator* *dual-space*
                      *hahn-banach-theorem* *spectral-theorem-operators*
                      *compact-operator*
                      ;; Measure theory
                      *lebesgue-measure* *sigma-algebra*
                      *measurable-function* *lebesgue-integral*
                      *lp-spaces* *radon-nikodym-theorem*))
    (register-node *ontology* node)))

(defun register-all-geometry-nodes ()
  "Register all geometry nodes."
  (dolist (node (list ;; Euclidean
                      *triangle-concept* *circle-concept* *polygon-concept*
                      *polyhedron-concept* *congruence-concept*
                      *similarity-concept* *pythagorean-theorem*
                      *eulers-formula-polyhedra* *area-volume-formulas*
                      ;; Non-Euclidean
                      *hyperbolic-geometry* *elliptic-geometry*
                      *spherical-geometry* *gaussian-curvature*
                      *parallel-postulate*
                      ;; Differential geometry
                      *manifold-concept* *tangent-space* *differential-form*
                      *riemannian-metric* *connection-concept*
                      *geodesic-math* *curvature-tensor*
                      *gauss-bonnet-theorem* *stokes-theorem-general*
                      ;; Algebraic geometry
                      *affine-variety* *projective-variety*
                      *scheme-concept* *sheaf-concept*
                      *elliptic-curve* *bezouts-theorem*
                      *hilberts-nullstellensatz*
                      ;; Objects
                      *point-object* *line-object* *plane-object*
                      *sphere-object* *torus-object*
                      *klein-bottle* *mobius-strip*))
    (register-node *ontology* node)))

(defun register-all-topology-nodes ()
  "Register all topology nodes."
  (dolist (node (list ;; Point-set
                      *topological-space* *open-set* *closed-set*
                      *continuity-topological* *homeomorphism-concept*
                      *compactness-topological* *connectedness-concept*
                      *hausdorff-space* *product-topology*
                      *quotient-topology* *metric-topology*
                      ;; Algebraic
                      *fundamental-group* *homotopy-concept*
                      *homology-group* *cohomology-concept*
                      *covering-space* *fiber-bundle*
                      *exact-sequence* *mayer-vietoris-sequence*
                      ;; Invariants
                      *euler-characteristic* *genus-concept*
                      *betti-numbers* *winding-number*
                      *knot-invariant* *jones-polynomial*
                      ;; Fixed-point
                      *brouwer-fixed-point-theorem*
                      *banach-fixed-point-theorem*))
    (register-node *ontology* node)))

(defun register-all-number-theory-nodes ()
  "Register all number theory nodes."
  (dolist (node (list ;; Fundamentals
                      *prime-number* *composite-number*
                      *fundamental-theorem-arithmetic*
                      *euclidean-algorithm* *gcd-lcm-concept*
                      *bezouts-identity* *modular-arithmetic*
                      *chinese-remainder-theorem*
                      ;; Primes
                      *prime-counting-function* *prime-number-theorem*
                      *riemann-hypothesis* *twin-primes-conjecture*
                      *goldbachs-conjecture* *mersenne-primes*
                      *sieve-of-eratosthenes*
                      ;; Algebraic NT
                      *algebraic-number* *transcendental-number*
                      *algebraic-integer* *ideal-number-theory*
                      *class-number* *p-adic-numbers* *dirichlets-theorem*
                      ;; Diophantine
                      *fermats-last-theorem* *pythagorean-triples*
                      *pells-equation* *diophantine-approximation*
                      ;; Cryptographic NT
                      *eulers-totient* *discrete-logarithm-problem*
                      *quadratic-residues* *quadratic-reciprocity*
                      *elliptic-curves-finite-fields*
                      ;; Number types
                      *natural-numbers* *integers* *rational-numbers*
                      *real-numbers* *complex-numbers*))
    (register-node *ontology* node)))

(defun register-all-discrete-math-nodes ()
  "Register all discrete math nodes."
  (dolist (node (list ;; Combinatorics
                      *permutation-concept* *combination-concept*
                      *binomial-coefficient* *pascals-triangle*
                      *inclusion-exclusion* *pigeonhole-principle*
                      *generating-function* *catalan-numbers*
                      *stirling-numbers* *partition-integer*
                      *ramsey-theory*
                      ;; Graph theory
                      *graph-concept* *directed-graph* *tree-concept*
                      *spanning-tree* *eulerian-path* *hamiltonian-path*
                      *graph-coloring* *chromatic-number*
                      *planar-graph* *network-flow*
                      *matching-concept* *shortest-path-concept*
                      *minimum-spanning-tree* *kuratowskis-theorem*
                      ;; Order theory
                      *partial-order-concept* *total-order-concept*
                      *lattice-concept* *boolean-lattice*
                      *fixed-point-theorem-tarski* *well-ordering-concept*
                      ;; Automata
                      *dfa-concept* *nfa-concept* *pushdown-automaton*
                      *turing-machine* *regular-language*
                      *context-free-language* *chomsky-hierarchy*
                      *halting-problem*
                      ;; Boolean algebra
                      *boolean-operations* *de-morgans-laws*
                      *boolean-function* *boolean-satisfiability*))
    (register-node *ontology* node)))

(defun register-all-probability-statistics-nodes ()
  "Register all probability and statistics nodes."
  (dolist (node (list ;; Probability
                      *sample-space* *event-concept* *probability-axioms*
                      *conditional-probability* *bayes-theorem*
                      *independence-concept* *law-of-large-numbers*
                      *central-limit-theorem* *expected-value*
                      *variance-concept*
                      ;; Distributions
                      *normal-distribution* *poisson-distribution*
                      *binomial-distribution* *exponential-distribution*
                      *uniform-distribution* *chi-squared-distribution*
                      *students-t-distribution* *bernoulli-distribution*
                      *geometric-distribution* *beta-distribution*
                      *gamma-distribution*
                      ;; Stochastic processes
                      *markov-chain* *brownian-motion*
                      *martingale-concept* *random-walk*
                      *poisson-process* *ergodic-process*
                      *birth-death-process*
                      ;; Statistics
                      *point-estimation* *maximum-likelihood*
                      *confidence-interval* *hypothesis-testing*
                      *p-value-concept* *type-errors*
                      *anova-concept* *regression-concept*
                      *bayesian-inference* *principal-component-analysis*
                      ;; Information theory
                      *entropy-information* *mutual-information*
                      *channel-capacity*))
    (register-node *ontology* node)))

(defun register-all-diffeq-nodes ()
  "Register all differential equations nodes."
  (dolist (node (list ;; ODEs
                      *first-order-ode* *second-order-ode*
                      *linear-ode* *nonlinear-ode*
                      *separable-equation* *exact-equation*
                      *picard-lindelof-theorem* *systems-of-odes*
                      *sturm-liouville-theory* *variation-of-parameters*
                      *laplace-transform-method*
                      ;; PDEs
                      *heat-equation* *wave-equation-math*
                      *laplace-equation* *poisson-equation*
                      *schrodinger-equation-math*
                      *elliptic-pde* *parabolic-pde* *hyperbolic-pde*
                      *boundary-value-problem* *greens-function*
                      ;; Dynamical systems
                      *fixed-point-dynamics* *limit-cycle*
                      *attractor-concept* *bifurcation-concept*
                      *stability-lyapunov* *phase-portrait*
                      *poincare-map*
                      ;; Chaos
                      *lorenz-attractor* *lyapunov-exponent*
                      *fractal-concept* *mandelbrot-set*
                      *julia-set* *feigenbaum-constants*
                      *sensitive-dependence*))
    (register-node *ontology* node)))

(defun register-all-applied-math-nodes ()
  "Register all applied math nodes."
  (dolist (node (list ;; Optimization
                      *linear-programming* *convex-optimization*
                      *nonlinear-programming* *simplex-method*
                      *gradient-descent* *lagrange-multipliers*
                      *kkt-conditions* *integer-programming*
                      *calculus-of-variations* *optimal-control*
                      ;; Numerical methods
                      *root-finding* *numerical-integration*
                      *interpolation-concept* *finite-difference-method*
                      *finite-element-method* *runge-kutta-methods*
                      *numerical-linear-algebra* *condition-number*
                      *numerical-stability*
                      ;; Transforms
                      *fourier-transform* *fourier-series*
                      *laplace-transform* *z-transform*
                      *dft-fft* *wavelet-transform*
                      ;; Game theory
                      *nash-equilibrium* *zero-sum-game*
                      *prisoners-dilemma* *cooperative-game*
                      *shapley-value* *mechanism-design*
                      *auction-theory*
                      ;; Operations research
                      *queueing-theory* *scheduling-concept*
                      *inventory-theory* *markov-decision-process*))
    (register-node *ontology* node)))

(defun register-all-category-theory-nodes ()
  "Register all category theory nodes."
  (dolist (node (list ;; Basics
                      *category-concept* *morphism-concept*
                      *functor-concept* *natural-transformation*
                      *isomorphism-categorical* *equivalence-of-categories*
                      ;; Constructions
                      *product-categorical* *coproduct-categorical*
                      *limit-categorical* *colimit-categorical*
                      *pullback-concept* *pushout-concept*
                      *equalizer-concept*
                      ;; Advanced
                      *adjoint-functors* *monad-concept*
                      *yoneda-lemma* *kan-extension*
                      *topos-concept* *abelian-category*
                      *derived-category* *enriched-category*))
    (register-node *ontology* node)))

;;; ===========================================================================
;;; Intra-domain relationship edges
;;; ===========================================================================

(defun relate-foundations ()
  "Create edges within the foundations subdomain."
  ;; ZFC foundations
  (relate *zfc-axioms* :foundation-of *set-concept*)
  (relate *axiom-of-choice* :is-a *zfc-axioms*
          :properties '((:note . "One of the ZFC axioms")))
  (relate *well-ordering-theorem* :proved-by *axiom-of-choice*)
  (relate *zorns-lemma* :proved-by *axiom-of-choice*)
  (relate *continuum-hypothesis* :is-a *zfc-axioms*
          :properties '((:note . "Independent of ZFC")))

  ;; Peano and induction
  (relate *peano-axioms* :foundation-of *natural-numbers*)
  (relate *mathematical-induction* :is-a *peano-axioms*
          :properties '((:note . "The induction axiom")))

  ;; Logic hierarchy
  (relate *predicate-logic* :generalizes *propositional-logic*)
  (relate *modal-logic* :generalizes *predicate-logic*)
  (relate *completeness-theorem* :governs *predicate-logic*)
  (relate *incompleteness-theorems* :governs *predicate-logic*)

  ;; Set theory structure
  (relate *function-concept* :is-a *relation-concept*)
  (relate *equivalence-relation-concept* :is-a *relation-concept*)
  (relate *partition-concept* :proved-by *equivalence-relation-concept*)
  (relate *cardinality-concept* :foundation-of *countability-concept*)
  (relate *cardinal-concept* :generalizes *cardinality-concept*)
  (relate *ordinal-concept* :generalizes *natural-numbers*)
  (relate *power-set-concept* :governs *cardinality-concept*)
  (relate *diagonal-argument* :proves *countability-concept*
          :properties '((:note . "Proves the reals are uncountable"))))

(defun relate-algebra ()
  "Create edges within the algebra subdomain."
  ;; Group hierarchy
  (relate *cyclic-group* :is-a *abelian-group*)
  (relate *lagranges-theorem-groups* :governs *cyclic-group*)
  (relate *sylow-theorems* :governs *simple-group*)
  (relate *group-homomorphism* :governs *quotient-group*)
  (relate *group-action* :governs *symmetric-group*)

  ;; Ring/field hierarchy
  (relate *euclidean-domain* :is-a *pid-concept*)
  (relate *pid-concept* :is-a *ufd-concept*)
  (relate *ufd-concept* :is-a *integral-domain*)
  (relate *integral-domain* :is-a *commutative-ring*)
  (relate *ideal-concept* :governs *quotient-ring*)
  (relate *polynomial-ring* :is-a *commutative-ring*)
  (relate *field-extension* :governs *splitting-field*)
  (relate *field-extension* :governs *algebraic-closure*)
  (relate *finite-field* :is-a *field-extension*)

  ;; Linear algebra structure
  (relate *basis-concept* :governs *dimension-concept*)
  (relate *linear-map* :governs *matrix-concept*)
  (relate *matrix-concept* :governs *determinant-concept*)
  (relate *matrix-concept* :governs *eigenvalue-concept*)
  (relate *eigenvalue-concept* :governs *eigenvector-concept*)
  (relate *eigenvalue-concept* :governs *diagonalization*)
  (relate *svd-concept* :generalizes *diagonalization*)
  (relate *inner-product-space* :is-a *vector-space*)
  (relate *inner-product-space* :governs *orthogonality-concept*)
  (relate *rank-concept* :dual-to *null-space-concept*)
  (relate *jordan-normal-form* :generalizes *diagonalization*)

  ;; Theorems
  (relate *fundamental-theorem-algebra* :governs *complex-numbers*)
  (relate *cayley-hamilton-theorem* :governs *matrix-concept*)
  (relate *spectral-theorem-algebra* :governs *diagonalization*))

(defun relate-analysis ()
  "Create edges within the analysis subdomain."
  ;; Calculus chain
  (relate *limit-concept* :foundation-of *derivative-concept*)
  (relate *limit-concept* :foundation-of *integral-concept*)
  (relate *fundamental-theorem-calculus* :governs *derivative-concept*)
  (relate *fundamental-theorem-calculus* :governs *integral-concept*)
  (relate *taylor-series* :is-a *power-series*)
  (relate *line-integral* :generalizes *integral-concept*)
  (relate *surface-integral* :generalizes *integral-concept*)
  (relate *multiple-integral* :generalizes *integral-concept*)

  ;; Real analysis
  (relate *convergence-concept* :foundation-of *uniform-convergence*)
  (relate *compactness-analysis* :proved-by *heine-borel-theorem*)
  (relate *heine-borel-theorem* :proved-by *bolzano-weierstrass-theorem*)
  (relate *metric-space-concept* :foundation-of *completeness-analysis*)
  (relate *contraction-mapping-theorem* :governs *completeness-analysis*)

  ;; Complex analysis
  (relate *holomorphic-function* :proved-by *cauchy-riemann-equations*)
  (relate *cauchy-integral-theorem* :governs *residue-theorem*)
  (relate *laurent-series* :governs *residue-theorem*)
  (relate *conformal-mapping* :proved-by *riemann-mapping-theorem*)

  ;; Functional analysis
  (relate *hilbert-space* :is-a *banach-space*)
  (relate *banach-space* :governs *bounded-linear-operator*)
  (relate *hahn-banach-theorem* :governs *dual-space*)
  (relate *spectral-theorem-operators* :generalizes *spectral-theorem-algebra*)

  ;; Measure theory chain
  (relate *sigma-algebra* :foundation-of *lebesgue-measure*)
  (relate *measurable-function* :governs *lebesgue-integral*)
  (relate *lebesgue-integral* :generalizes *integral-concept*)
  (relate *lp-spaces* :is-a *banach-space*))

(defun relate-geometry ()
  "Create edges within the geometry subdomain."
  ;; Euclidean
  (relate *pythagorean-theorem* :governs *triangle-concept*)
  (relate *eulers-formula-polyhedra* :governs *polyhedron-concept*)
  (relate *parallel-postulate* :foundation-of *euclids-axioms*)

  ;; Non-Euclidean from parallel postulate
  (relate *hyperbolic-geometry* :is-a *parallel-postulate*
          :properties '((:note . "Negation: infinitely many parallels")))
  (relate *elliptic-geometry* :is-a *parallel-postulate*
          :properties '((:note . "Negation: no parallels")))
  (relate *gaussian-curvature* :governs *hyperbolic-geometry*)
  (relate *gaussian-curvature* :governs *elliptic-geometry*)

  ;; Differential geometry
  (relate *tangent-space* :has-part *manifold-concept*)
  (relate *riemannian-metric* :governs *manifold-concept*)
  (relate *connection-concept* :governs *geodesic-math*)
  (relate *curvature-tensor* :governs *manifold-concept*)
  (relate *gauss-bonnet-theorem* :governs *gaussian-curvature*)
  (relate *stokes-theorem-general* :governs *differential-form*)

  ;; Algebraic geometry
  (relate *hilberts-nullstellensatz* :governs *affine-variety*)
  (relate *projective-variety* :generalizes *affine-variety*)
  (relate *scheme-concept* :generalizes *affine-variety*)
  (relate *sheaf-concept* :governs *scheme-concept*)
  (relate *bezouts-theorem* :governs *projective-variety*)
  (relate *elliptic-curve* :is-a *projective-variety*))

(defun relate-topology ()
  "Create edges within the topology subdomain."
  ;; Point-set structure
  (relate *open-set* :dual-to *closed-set*)
  (relate *continuity-topological* :governs *homeomorphism-concept*)
  (relate *hausdorff-space* :is-a *topological-space*)
  (relate *metric-topology* :is-a *topological-space*)

  ;; Algebraic topology
  (relate *fundamental-group* :is-a *homotopy-concept*)
  (relate *homology-group* :dual-to *cohomology-concept*)
  (relate *covering-space* :governs *fundamental-group*)
  (relate *mayer-vietoris-sequence* :is-a *exact-sequence*)
  (relate *fiber-bundle* :generalizes *covering-space*)

  ;; Invariants
  (relate *euler-characteristic* :governs *betti-numbers*)
  (relate *genus-concept* :governs *euler-characteristic*)
  (relate *jones-polynomial* :is-a *knot-invariant*)

  ;; Topology-geometry connections
  (relate *gauss-bonnet-theorem* :governs *euler-characteristic*)
  (relate *brouwer-fixed-point-theorem* :proved-by *homology-group*)
  (relate *banach-fixed-point-theorem* :proved-by *contraction-mapping-theorem*))

(defun relate-number-theory ()
  "Create edges within the number theory subdomain."
  ;; Fundamentals
  (relate *fundamental-theorem-arithmetic* :governs *prime-number*)
  (relate *euclidean-algorithm* :governs *gcd-lcm-concept*)
  (relate *bezouts-identity* :proved-by *euclidean-algorithm*)
  (relate *chinese-remainder-theorem* :governs *modular-arithmetic*)

  ;; Prime distribution
  (relate *prime-number-theorem* :governs *prime-counting-function*)
  (relate *riemann-hypothesis* :governs *prime-number-theorem*
          :properties '((:note . "Would imply strongest error term")))
  (relate *sieve-of-eratosthenes* :governs *prime-number*)

  ;; Number type hierarchy
  (relate *natural-numbers* :is-a *integers*)
  (relate *integers* :is-a *rational-numbers*)
  (relate *rational-numbers* :is-a *real-numbers*)
  (relate *real-numbers* :is-a *complex-numbers*)
  (relate *algebraic-number* :is-a *complex-numbers*)

  ;; Algebraic NT
  (relate *algebraic-integer* :governs *ideal-number-theory*)
  (relate *class-number* :governs *ideal-number-theory*)
  (relate *fermats-last-theorem* :proved-by *elliptic-curve*
          :properties '((:note . "Wiles' proof via modularity")))

  ;; Cryptographic connections
  (relate *eulers-totient* :governs *modular-arithmetic*)
  (relate *discrete-logarithm-problem* :governs *finite-field*)
  (relate *quadratic-reciprocity* :governs *quadratic-residues*)
  (relate *elliptic-curves-finite-fields* :is-a *elliptic-curve*))

(defun relate-discrete-math ()
  "Create edges within the discrete math subdomain."
  ;; Combinatorics
  (relate *combination-concept* :governs *binomial-coefficient*)
  (relate *binomial-coefficient* :governs *pascals-triangle*)
  (relate *generating-function* :governs *catalan-numbers*)
  (relate *generating-function* :governs *partition-integer*)

  ;; Graph theory
  (relate *tree-concept* :is-a *graph-concept*)
  (relate *directed-graph* :generalizes *graph-concept*)
  (relate *spanning-tree* :is-a *tree-concept*)
  (relate *planar-graph* :proved-by *kuratowskis-theorem*)
  (relate *graph-coloring* :governs *chromatic-number*)
  (relate *minimum-spanning-tree* :is-a *spanning-tree*)

  ;; Order theory
  (relate *total-order-concept* :is-a *partial-order-concept*)
  (relate *lattice-concept* :is-a *partial-order-concept*)
  (relate *boolean-lattice* :is-a *lattice-concept*)
  (relate *well-ordering-concept* :is-a *total-order-concept*)
  (relate *fixed-point-theorem-tarski* :governs *lattice-concept*)

  ;; Automata hierarchy (Chomsky)
  (relate *dfa-concept* :governs *regular-language*)
  (relate *nfa-concept* :governs *regular-language*)
  (relate *pushdown-automaton* :governs *context-free-language*)
  (relate *turing-machine* :governs *halting-problem*)
  (relate *regular-language* :is-a *context-free-language*)
  (relate *chomsky-hierarchy* :governs *regular-language*)
  (relate *chomsky-hierarchy* :governs *context-free-language*)

  ;; Boolean algebra
  (relate *de-morgans-laws* :governs *boolean-operations*)
  (relate *boolean-satisfiability* :governs *boolean-function*))

(defun relate-probability-statistics ()
  "Create edges within the probability/statistics subdomain."
  ;; Probability foundations
  (relate *probability-axioms* :foundation-of *sample-space*)
  (relate *conditional-probability* :governs *bayes-theorem*)
  (relate *law-of-large-numbers* :governs *expected-value*)
  (relate *central-limit-theorem* :governs *normal-distribution*)

  ;; Distributions
  (relate *bernoulli-distribution* :foundation-of *binomial-distribution*)
  (relate *binomial-distribution* :generalizes *bernoulli-distribution*)
  (relate *poisson-distribution* :generalizes *binomial-distribution*
          :properties '((:note . "Limit as n->inf, p->0, np->lambda")))
  (relate *exponential-distribution* :dual-to *poisson-distribution*
          :properties '((:note . "Inter-arrival times of Poisson process")))
  (relate *chi-squared-distribution* :is-a *gamma-distribution*)
  (relate *students-t-distribution* :governs *hypothesis-testing*)

  ;; Stochastic processes
  (relate *random-walk* :is-a *markov-chain*)
  (relate *brownian-motion* :generalizes *random-walk*
          :properties '((:note . "Scaling limit")))
  (relate *poisson-process* :governs *exponential-distribution*)
  (relate *birth-death-process* :is-a *markov-chain*)

  ;; Statistics
  (relate *hypothesis-testing* :governs *p-value-concept*)
  (relate *hypothesis-testing* :governs *type-errors*)
  (relate *bayesian-inference* :proved-by *bayes-theorem*)
  (relate *principal-component-analysis* :proved-by *svd-concept*)

  ;; Information theory
  (relate *entropy-information* :governs *mutual-information*)
  (relate *mutual-information* :governs *channel-capacity*))

(defun relate-diffeq ()
  "Create edges within the differential equations subdomain."
  ;; ODE hierarchy
  (relate *separable-equation* :is-a *first-order-ode*)
  (relate *exact-equation* :is-a *first-order-ode*)
  (relate *linear-ode* :governs *second-order-ode*)
  (relate *picard-lindelof-theorem* :governs *first-order-ode*)
  (relate *laplace-transform-method* :governs *linear-ode*)
  (relate *variation-of-parameters* :governs *linear-ode*)
  (relate *sturm-liouville-theory* :governs *second-order-ode*)

  ;; PDE classification
  (relate *heat-equation* :is-a *parabolic-pde*)
  (relate *wave-equation-math* :is-a *hyperbolic-pde*)
  (relate *laplace-equation* :is-a *elliptic-pde*)
  (relate *poisson-equation* :generalizes *laplace-equation*)
  (relate *greens-function* :governs *boundary-value-problem*)

  ;; Dynamical systems
  (relate *fixed-point-dynamics* :governs *stability-lyapunov*)
  (relate *limit-cycle* :governs *phase-portrait*)
  (relate *bifurcation-concept* :governs *fixed-point-dynamics*)
  (relate *bifurcation-concept* :governs *limit-cycle*)
  (relate *attractor-concept* :governs *phase-portrait*)
  (relate *poincare-map* :governs *limit-cycle*)

  ;; Chaos
  (relate *lorenz-attractor* :is-a *attractor-concept*)
  (relate *sensitive-dependence* :governs *lyapunov-exponent*)
  (relate *mandelbrot-set* :is-a *fractal-concept*)
  (relate *julia-set* :is-a *fractal-concept*)
  (relate *feigenbaum-constants* :governs *bifurcation-concept*))

(defun relate-applied-math ()
  "Create edges within the applied math subdomain."
  ;; Optimization hierarchy
  (relate *linear-programming* :is-a *convex-optimization*)
  (relate *simplex-method* :governs *linear-programming*)
  (relate *kkt-conditions* :governs *nonlinear-programming*)
  (relate *lagrange-multipliers* :is-a *kkt-conditions*
          :properties '((:note . "Equality constraints only")))
  (relate *calculus-of-variations* :generalizes *lagrange-multipliers*)
  (relate *optimal-control* :generalizes *calculus-of-variations*)
  (relate *integer-programming* :generalizes *linear-programming*)

  ;; Numerical methods
  (relate *numerical-linear-algebra* :governs *condition-number*)
  (relate *condition-number* :governs *numerical-stability*)
  (relate *runge-kutta-methods* :governs *first-order-ode*)

  ;; Transforms
  (relate *fourier-series* :is-a *fourier-transform*
          :properties '((:note . "Periodic case / discrete frequencies")))
  (relate *dft-fft* :is-a *fourier-transform*
          :properties '((:note . "Discrete / sampled case")))
  (relate *z-transform* :is-a *laplace-transform*
          :properties '((:note . "Discrete-time analog")))

  ;; Game theory
  (relate *nash-equilibrium* :proved-by *brouwer-fixed-point-theorem*)
  (relate *zero-sum-game* :is-a *linear-programming*
          :properties '((:note . "Minimax via LP duality")))
  (relate *mechanism-design* :generalizes *auction-theory*)

  ;; Operations research
  (relate *markov-decision-process* :generalizes *markov-chain*))

(defun relate-category-theory ()
  "Create edges within the category theory subdomain."
  ;; Basic structure
  (relate *functor-concept* :governs *category-concept*)
  (relate *natural-transformation* :governs *functor-concept*)
  (relate *isomorphism-categorical* :is-a *morphism-concept*)

  ;; Constructions
  (relate *limit-categorical* :generalizes *product-categorical*)
  (relate *limit-categorical* :generalizes *pullback-concept*)
  (relate *limit-categorical* :generalizes *equalizer-concept*)
  (relate *colimit-categorical* :generalizes *coproduct-categorical*)
  (relate *colimit-categorical* :generalizes *pushout-concept*)
  (relate *colimit-categorical* :dual-to *limit-categorical*)
  (relate *product-categorical* :dual-to *coproduct-categorical*)

  ;; Advanced
  (relate *adjoint-functors* :governs *monad-concept*)
  (relate *yoneda-lemma* :governs *functor-concept*)
  (relate *kan-extension* :generalizes *adjoint-functors*)
  (relate *abelian-category* :foundation-of *derived-category*)
  (relate *topos-concept* :generalizes *sheaf-concept*))

;;; ===========================================================================
;;; Cross-subdomain edges (within mathematics)
;;; ===========================================================================

(defun relate-cross-mathematics ()
  "Create edges connecting mathematics subdomains to each other."
  ;; Foundations → everything
  (relate *set-concept* :foundation-of *vector-space*)
  (relate *set-concept* :foundation-of *topological-space*)
  (relate *set-concept* :foundation-of *sample-space*)
  (relate *function-concept* :foundation-of *morphism-concept*)
  (relate *equivalence-relation-concept* :foundation-of *quotient-group*)
  (relate *equivalence-relation-concept* :foundation-of *quotient-topology*)

  ;; Algebra ↔ Analysis
  (relate *vector-space* :foundation-of *banach-space*)
  (relate *inner-product-space* :foundation-of *hilbert-space*)
  (relate *eigenvalue-concept* :governs *spectral-theorem-operators*)
  (relate *tensor-product-concept* :governs *differential-form*)

  ;; Algebra ↔ Geometry
  (relate *lie-group* :governs *manifold-concept*)
  (relate *commutative-ring* :foundation-of *affine-variety*)
  (relate *ideal-concept* :foundation-of *hilberts-nullstellensatz*)

  ;; Algebra ↔ Number theory
  (relate *integral-domain* :foundation-of *algebraic-integer*)
  (relate *field-extension* :foundation-of *algebraic-number*)
  (relate *finite-field* :foundation-of *elliptic-curves-finite-fields*)

  ;; Algebra ↔ Topology
  (relate *group-homomorphism* :foundation-of *fundamental-group*)
  (relate *abelian-group* :foundation-of *homology-group*)
  (relate *exact-sequence* :foundation-of *mayer-vietoris-sequence*)

  ;; Analysis ↔ Topology
  (relate *metric-space-concept* :foundation-of *metric-topology*)
  (relate *compactness-analysis* :is-a *compactness-topological*)
  (relate *convergence-concept* :foundation-of *topological-space*)

  ;; Analysis ↔ Probability
  (relate *lebesgue-measure* :foundation-of *probability-axioms*)
  (relate *lebesgue-integral* :foundation-of *expected-value*)
  (relate *lp-spaces* :foundation-of *normal-distribution*
          :properties '((:note . "Gaussian is in every Lp")))

  ;; Analysis ↔ Diff Eq
  (relate *derivative-concept* :foundation-of *first-order-ode*)
  (relate *hilbert-space* :foundation-of *schrodinger-equation-math*)
  (relate *fourier-series* :governs *heat-equation*)
  (relate *fourier-series* :governs *wave-equation-math*)

  ;; Geometry ↔ Topology
  (relate *manifold-concept* :is-a *topological-space*)
  (relate *gaussian-curvature* :governs *genus-concept*
          :properties '((:note . "Gauss-Bonnet")))

  ;; Geometry ↔ Analysis
  (relate *riemannian-metric* :foundation-of *geodesic-math*)
  (relate *differential-form* :foundation-of *stokes-theorem-general*)

  ;; Number theory ↔ Analysis
  (relate *riemann-hypothesis* :governs *analytic-continuation*
          :properties '((:note . "Zeta function zeros")))
  (relate *prime-number-theorem* :proved-by *holomorphic-function*
          :properties '((:note . "Proved using complex analysis of zeta")))

  ;; Discrete math ↔ Probability
  (relate *generating-function* :governs *expected-value*
          :properties '((:note . "Probability generating functions")))
  (relate *permutation-concept* :foundation-of *sample-space*)

  ;; Discrete math ↔ Algebra
  (relate *boolean-lattice* :is-a *boolean-operations*
          :properties '((:note . "Boolean algebras are complemented distributive lattices")))

  ;; Category theory ↔ Algebra
  (relate *category-concept* :generalizes *algebraic-structure*)
  (relate *functor-concept* :generalizes *group-homomorphism*)
  (relate *monad-concept* :generalizes *algebraic-structure*
          :properties '((:note . "Eilenberg-Moore algebras")))

  ;; Category theory ↔ Topology
  (relate *derived-category* :governs *cohomology-concept*)
  (relate *topos-concept* :governs *sheaf-concept*)

  ;; Optimization ↔ Analysis
  (relate *gradient-descent* :governs *derivative-concept*)
  (relate *lagrange-multipliers* :governs *derivative-concept*)

  ;; Automata ↔ Logic
  (relate *halting-problem* :proved-by *diagonal-argument*)
  (relate *turing-machine* :governs *decidability-concept*))

;;; ===========================================================================
;;; Cross-domain edges: Mathematics → Physics
;;; ===========================================================================

(defun relate-math-to-physics ()
  "Create edges linking mathematics nodes to physics nodes."
  ;; Differential equations → physics equations
  (relate *schrodinger-equation-math* :models-mathematically
          whole-world.physics:*schrodinger-equation*)
  (relate *wave-equation-math* :models-mathematically
          whole-world.physics:*wave-equation*)
  (relate *heat-equation* :models-mathematically
          whole-world.physics:*navier-stokes-equations*
          :properties '((:note . "Diffusion limit")))
  (relate *nonlinear-ode* :models-mathematically
          whole-world.physics:*navier-stokes-equations*)
  (relate *second-order-ode* :models-mathematically
          whole-world.physics:*simple-harmonic-oscillation*)
  (relate *second-order-ode* :models-mathematically
          whole-world.physics:*damped-oscillation*)
  (relate *second-order-ode* :models-mathematically
          whole-world.physics:*forced-oscillation*)
  (relate *systems-of-odes* :models-mathematically
          whole-world.physics:*coupled-oscillation*)
  (relate *pde-concept* :models-mathematically
          whole-world.physics:*einstein-field-equations*)

  ;; Vector calculus / differential forms → Maxwell's equations
  (relate *stokes-theorem-general* :models-mathematically
          whole-world.physics:*gauss-law-electric*)
  (relate *stokes-theorem-general* :models-mathematically
          whole-world.physics:*gauss-law-magnetic*)
  (relate *stokes-theorem-general* :models-mathematically
          whole-world.physics:*faradays-law-maxwell*)
  (relate *stokes-theorem-general* :models-mathematically
          whole-world.physics:*ampere-maxwell-law*)
  (relate *line-integral* :models-mathematically
          whole-world.physics:*lorentz-force-law*)
  (relate *line-integral* :models-mathematically
          whole-world.physics:*biot-savart-law*)

  ;; Group theory / symmetry → physics
  (relate *lie-group* :models-mathematically
          whole-world.physics:*standard-model*)
  (relate *lie-group* :models-mathematically
          whole-world.physics:*electroweak-unification*)
  (relate *lie-group* :models-mathematically
          whole-world.physics:*supersymmetry*)
  (relate *group-action* :models-mathematically
          whole-world.physics:*bloch-theorem*)
  (relate *group-action* :models-mathematically
          whole-world.physics:*brillouin-zone*)
  (relate *group-action* :models-mathematically
          whole-world.physics:*spin-statistics-theorem*)

  ;; Tensor calculus / differential geometry → relativity
  (relate *riemannian-metric* :models-mathematically
          whole-world.physics:*metric-tensor*)
  (relate *curvature-tensor* :models-mathematically
          whole-world.physics:*einstein-field-equations*)
  (relate *geodesic-math* :models-mathematically
          whole-world.physics:*geodesic*)
  (relate *curvature-tensor* :models-mathematically
          whole-world.physics:*spacetime-curvature*)
  (relate *manifold-concept* :models-mathematically
          whole-world.physics:*schwarzschild-metric*)
  (relate *linear-map* :models-mathematically
          whole-world.physics:*lorentz-transformation*)

  ;; Hilbert spaces / linear algebra → quantum mechanics
  (relate *hilbert-space* :models-mathematically
          whole-world.physics:*heisenberg-matrix-mechanics*)
  (relate *hilbert-space* :models-mathematically
          whole-world.physics:*quantum-superposition*)
  (relate *hilbert-space* :models-mathematically
          whole-world.physics:*born-rule*)

  ;; Probability distributions → statistical mechanics
  (relate *normal-distribution* :models-mathematically
          whole-world.physics:*maxwell-boltzmann-distribution*)
  (relate *probability-concept* :models-mathematically
          whole-world.physics:*fermi-dirac-distribution*)
  (relate *probability-concept* :models-mathematically
          whole-world.physics:*bose-einstein-distribution*)
  (relate *generating-function* :models-mathematically
          whole-world.physics:*partition-function*)

  ;; Fourier analysis → wave physics
  (relate *fourier-transform* :models-mathematically
          whole-world.physics:*diffraction-phenomenon*)
  (relate *fourier-transform* :models-mathematically
          whole-world.physics:*interference-phenomenon*)
  (relate *fourier-transform* :models-mathematically
          whole-world.physics:*large-scale-structure*))

;;; ===========================================================================
;;; Cross-domain edges: Mathematics → Computation
;;; ===========================================================================

(defun relate-math-to-computation ()
  "Create edges linking mathematics nodes to computation nodes."
  ;; Graph theory → CS graph algorithms
  (relate *graph-concept* :models-mathematically
          whole-world.computation:*graph-structure*)
  (relate *shortest-path-concept* :models-mathematically
          whole-world.computation:*graph-algorithm*)
  (relate *shortest-path-concept* :models-mathematically
          whole-world.computation:*ospf-protocol*)

  ;; Number theory / algebra → cryptography
  (relate *eulers-totient* :models-mathematically
          whole-world.computation:*rsa-cipher*)
  (relate *elliptic-curves-finite-fields* :models-mathematically
          whole-world.computation:*elliptic-curve-crypto*)
  (relate *discrete-logarithm-problem* :models-mathematically
          whole-world.computation:*diffie-hellman-exchange*)
  (relate *discrete-logarithm-problem* :models-mathematically
          whole-world.computation:*dsa-algorithm*)
  (relate *discrete-logarithm-problem* :models-mathematically
          whole-world.computation:*elgamal-cipher*)
  (relate *modular-arithmetic* :models-mathematically
          whole-world.computation:*secret-sharing-scheme*)

  ;; Automata / formal languages → string algorithms
  (relate *dfa-concept* :models-mathematically
          whole-world.computation:*string-matching-algorithm*)

  ;; Boolean algebra → data structures
  (relate *boolean-operations* :models-mathematically
          whole-world.computation:*bitmap-index*)

  ;; Probability / statistics → ML and probabilistic data structures
  (relate *bayesian-inference* :models-mathematically
          whole-world.computation:*machine-learning-algorithm*)
  (relate *probability-concept* :models-mathematically
          whole-world.computation:*bloom-filter*)

  ;; Optimization → algorithm design
  (relate *optimal-control* :models-mathematically
          whole-world.computation:*dynamic-programming*)
  (relate *convex-optimization* :models-mathematically
          whole-world.computation:*greedy-algorithm*)
  (relate *linear-programming* :models-mathematically
          whole-world.computation:*query-optimization*)

  ;; Information theory → compression
  (relate *entropy-information* :models-mathematically
          whole-world.computation:*compression-algorithm*)

  ;; Lambda calculus / category theory → functional programming
  (relate *category-concept* :models-mathematically
          whole-world.computation:*functional-paradigm*)
  (relate *monad-concept* :models-mathematically
          whole-world.computation:*type-inference*)

  ;; Recurrence relations → divide and conquer / sorting
  (relate *generating-function* :models-mathematically
          whole-world.computation:*divide-and-conquer*)
  (relate *combinatorics-concept* :models-mathematically
          whole-world.computation:*sorting-algorithm*)

  ;; Partial orders / lattices → distributed clocks
  (relate *partial-order-concept* :models-mathematically
          whole-world.computation:*vector-clock*)
  (relate *total-order-concept* :models-mathematically
          whole-world.computation:*lamport-clock*)

  ;; Relational algebra → SQL
  (relate *set-concept* :models-mathematically
          whole-world.computation:*sql-language-concept*)
  (relate *relation-concept* :models-mathematically
          whole-world.computation:*first-normal-form*)

  ;; Complexity / decidability → algorithms
  (relate *boolean-satisfiability* :models-mathematically
          whole-world.computation:*backtracking-algorithm*)
  (relate *modular-arithmetic* :models-mathematically
          whole-world.computation:*hashing-algorithm*)

  ;; Polynomial algebra → cryptographic MACs
  (relate *polynomial-ring* :models-mathematically
          whole-world.computation:*poly1305-mac*)
  (relate *finite-field* :models-mathematically
          whole-world.computation:*gcm-mode*))

;;; ===========================================================================
;;; Cross-domain edges: Mathematics → Chemistry
;;; ===========================================================================

(defun relate-math-to-chemistry ()
  "Create edges linking mathematics nodes to chemistry nodes."
  ;; Thermodynamic equations
  (relate *calculus-of-variations* :models-mathematically
          whole-world.chemistry:*gibbs-free-energy*)
  (relate *calculus-of-variations* :models-mathematically
          whole-world.chemistry:*helmholtz-free-energy*)
  (relate *derivative-concept* :models-mathematically
          whole-world.chemistry:*clausius-clapeyron-equation*)
  (relate *derivative-concept* :models-mathematically
          whole-world.chemistry:*vant-hoff-equation*)
  (relate *entropy-information* :models-mathematically
          whole-world.chemistry:*boltzmann-entropy-equation*)

  ;; Differential equations → kinetics
  (relate *first-order-ode* :models-mathematically
          whole-world.chemistry:*first-order-reaction*)
  (relate *second-order-ode* :models-mathematically
          whole-world.chemistry:*second-order-reaction*)
  (relate *derivative-concept* :models-mathematically
          whole-world.chemistry:*reaction-rate*)
  (relate *nonlinear-ode* :models-mathematically
          whole-world.chemistry:*michaelis-menten-kinetics*)
  (relate *nonlinear-ode* :models-mathematically
          whole-world.chemistry:*autocatalysis*)

  ;; Group theory / symmetry → crystal structures
  (relate *group-action* :models-mathematically
          whole-world.chemistry:*cubic-system*)
  (relate *group-action* :models-mathematically
          whole-world.chemistry:*hexagonal-system*)
  (relate *group-action* :models-mathematically
          whole-world.chemistry:*bravais-lattice*)
  (relate *group-action* :models-mathematically
          whole-world.chemistry:*woodward-hoffmann-rules*)

  ;; Exponential / logarithmic → kinetics
  (relate *exponential-distribution* :models-mathematically
          whole-world.chemistry:*arrhenius-equation*)
  (relate *exponential-distribution* :models-mathematically
          whole-world.chemistry:*half-life-concept*)
  (relate *exponential-distribution* :models-mathematically
          whole-world.chemistry:*radioactive-decay-node*)

  ;; Combinatorics → stereochemistry and genetics
  (relate *permutation-concept* :models-mathematically
          whole-world.chemistry:*le-bel-vant-hoff*)

  ;; Complex numbers → spectroscopy
  (relate *complex-numbers* :models-mathematically
          whole-world.chemistry:*impedance-spectroscopy*)

  ;; Linear algebra → stoichiometry
  (relate *linear-map* :models-mathematically
          whole-world.chemistry:*law-conservation-mass*))

;;; ===========================================================================
;;; Cross-domain edges: Mathematics → Biology
;;; ===========================================================================

(defun relate-math-to-biology ()
  "Create edges linking mathematics nodes to biology nodes."
  ;; Population dynamics (ODEs)
  (relate *first-order-ode* :models-mathematically
          whole-world.biology:*exponential-growth*)
  (relate *nonlinear-ode* :models-mathematically
          whole-world.biology:*logistic-growth*)

  ;; Probability / genetics
  (relate *binomial-distribution* :models-mathematically
          whole-world.biology:*hardy-weinberg-principle*)
  (relate *probability-axioms* :models-mathematically
          whole-world.biology:*hardy-weinberg-equilibrium*)
  (relate *markov-chain* :models-mathematically
          whole-world.biology:*genetic-drift-concept*)
  (relate *random-walk* :models-mathematically
          whole-world.biology:*genetic-drift-mechanism*)
  (relate *probability-concept* :models-mathematically
          whole-world.biology:*allele-frequency*)
  (relate *normal-distribution* :models-mathematically
          whole-world.biology:*polygenic-inheritance*)

  ;; Graph theory → phylogenetics and ecology
  (relate *tree-concept* :models-mathematically
          whole-world.biology:*phylogenetic-tree*)
  (relate *graph-concept* :models-mathematically
          whole-world.biology:*food-web*)
  (relate *graph-concept* :models-mathematically
          whole-world.biology:*cladistics-concept*)

  ;; Information theory → biodiversity
  (relate *entropy-information* :models-mathematically
          whole-world.biology:*species-diversity*)

  ;; Differential equations → neuroscience
  (relate *nonlinear-ode* :models-mathematically
          whole-world.biology:*action-potential*)

  ;; Statistics → molecular evolution
  (relate *hypothesis-testing* :models-mathematically
          whole-world.biology:*molecular-clock*)

  ;; Combinatorics → genetic code
  (relate *combination-concept* :models-mathematically
          whole-world.biology:*genetic-code-concept*)

  ;; Combinatorics → Mendelian genetics
  (relate *binomial-coefficient* :models-mathematically
          whole-world.biology:*mendels-laws*))

;;; ===========================================================================
;;; Master initialization functions
;;; ===========================================================================

(defun initialize-mathematics ()
  "Initialize the mathematics domain: define mathematics relations, register all
nodes, and create all edges. Must be called AFTER initialize-physics."
  ;; 1. Define mathematics-specific relation types
  (define-mathematics-relations)

  ;; 2. Register all mathematics nodes
  (register-all-foundation-nodes)
  (register-all-algebra-nodes)
  (register-all-analysis-nodes)
  (register-all-geometry-nodes)
  (register-all-topology-nodes)
  (register-all-number-theory-nodes)
  (register-all-discrete-math-nodes)
  (register-all-probability-statistics-nodes)
  (register-all-diffeq-nodes)
  (register-all-applied-math-nodes)
  (register-all-category-theory-nodes)

  ;; 3. Create all intra-mathematics edges
  (relate-foundations)
  (relate-algebra)
  (relate-analysis)
  (relate-geometry)
  (relate-topology)
  (relate-number-theory)
  (relate-discrete-math)
  (relate-probability-statistics)
  (relate-diffeq)
  (relate-applied-math)
  (relate-category-theory)

  ;; 4. Cross-subdomain edges (within mathematics)
  (relate-cross-mathematics)

  ;; 5. Cross-domain edges
  (relate-math-to-physics)
  (relate-math-to-computation)
  (relate-math-to-chemistry)
  (relate-math-to-biology)

  ;; Report
  (format t "~&Mathematics domain initialized: ~A~%" *ontology*)
  *ontology*)

