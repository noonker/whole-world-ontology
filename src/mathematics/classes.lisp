;;;; classes.lisp — CLOS class hierarchy for the mathematics domain
;;;;
;;;; The class hierarchy itself encodes the primary taxonomic (is-a)
;;;; relationships.  Additional cross-cutting relationships are captured
;;;; as edges in relationships.lisp.

(in-package #:whole-world.mathematics)

;;; ===========================================================================
;;; MATHEMATICAL-CONCEPT — general mathematical concept
;;; ===========================================================================

(defclass mathematical-concept (ontology-node) ()
  (:documentation "A general mathematical concept or object."))

;;; ===========================================================================
;;; FOUNDATIONS & LOGIC hierarchy
;;; ===========================================================================

(defclass axiom-system (ontology-node) ()
  (:documentation "A formal axiom system or axiomatic framework."))

(defclass proof-technique (ontology-node) ()
  (:documentation "A method of mathematical proof."))

(defclass logical-concept (ontology-node) ()
  (:documentation "A concept in mathematical logic."))

(defclass set-theory-concept (ontology-node) ()
  (:documentation "A concept in set theory."))

;;; ===========================================================================
;;; ALGEBRA hierarchy
;;; ===========================================================================

(defclass algebraic-structure (ontology-node) ()
  (:documentation "An algebraic structure: group, ring, field, module, algebra."))

(defclass group-type (algebraic-structure) ()
  (:documentation "A type of group."))

(defclass ring-type (algebraic-structure) ()
  (:documentation "A type of ring."))

(defclass field-type-math (algebraic-structure) ()
  (:documentation "A type of field (algebraic). Named field-type-math to avoid
clash with physics field-type."))

(defclass linear-algebra-concept (ontology-node) ()
  (:documentation "A concept in linear algebra: vectors, matrices, eigenvalues."))

(defclass algebraic-theorem (ontology-node) ()
  (:documentation "A fundamental theorem in algebra."))

;;; ===========================================================================
;;; ANALYSIS hierarchy
;;; ===========================================================================

(defclass analysis-concept (ontology-node) ()
  (:documentation "A concept in mathematical analysis."))

(defclass calculus-concept (ontology-node) ()
  (:documentation "A concept in differential or integral calculus."))

(defclass real-analysis-concept (analysis-concept) ()
  (:documentation "A concept in real analysis."))

(defclass complex-analysis-concept (analysis-concept) ()
  (:documentation "A concept in complex analysis."))

(defclass functional-analysis-concept (analysis-concept) ()
  (:documentation "A concept in functional analysis: Banach/Hilbert spaces, operators."))

(defclass measure-theory-concept (analysis-concept) ()
  (:documentation "A concept in measure theory and Lebesgue integration."))

;;; ===========================================================================
;;; GEOMETRY hierarchy
;;; ===========================================================================

(defclass geometry-concept (ontology-node) ()
  (:documentation "A general concept in geometry."))

(defclass euclidean-geometry-concept (geometry-concept) ()
  (:documentation "A concept in Euclidean geometry."))

(defclass non-euclidean-geometry (geometry-concept) ()
  (:documentation "A non-Euclidean geometry: hyperbolic or elliptic."))

(defclass differential-geometry-concept (geometry-concept) ()
  (:documentation "A concept in differential geometry: manifolds, curvature, connections."))

(defclass algebraic-geometry-concept (geometry-concept) ()
  (:documentation "A concept in algebraic geometry: varieties, schemes, sheaves."))

(defclass geometric-object (ontology-node) ()
  (:documentation "A geometric object: point, line, plane, circle, sphere, etc."))

;;; ===========================================================================
;;; TOPOLOGY hierarchy
;;; ===========================================================================

(defclass topology-concept (ontology-node) ()
  (:documentation "A concept in point-set topology."))

(defclass algebraic-topology-concept (ontology-node) ()
  (:documentation "A concept in algebraic topology: homotopy, homology, cohomology."))

(defclass topological-invariant (ontology-node) ()
  (:documentation "A topological invariant: Euler characteristic, genus, Betti numbers."))

(defclass topological-space-type (ontology-node) ()
  (:documentation "A type of topological space: Hausdorff, compact, connected, metrizable."))

;;; ===========================================================================
;;; NUMBER THEORY hierarchy
;;; ===========================================================================

(defclass number-theory-concept (ontology-node) ()
  (:documentation "A concept in number theory."))

(defclass number-type (ontology-node) ()
  (:documentation "A type of number: natural, integer, rational, real, complex, algebraic."))

(defclass prime-concept (number-theory-concept) ()
  (:documentation "A concept related to prime numbers."))

(defclass diophantine-concept (number-theory-concept) ()
  (:documentation "A concept in Diophantine equations and number theory."))

(defclass number-theory-theorem (ontology-node) ()
  (:documentation "A fundamental theorem in number theory."))

;;; ===========================================================================
;;; DISCRETE MATHEMATICS hierarchy
;;; ===========================================================================

(defclass combinatorics-concept (ontology-node) ()
  (:documentation "A concept in combinatorics and counting."))

(defclass graph-theory-concept (ontology-node) ()
  (:documentation "A concept in graph theory."))

(defclass order-theory-concept (ontology-node) ()
  (:documentation "A concept in order theory: partial orders, lattices."))

(defclass automata-theory-concept (ontology-node) ()
  (:documentation "A concept in automata theory and formal languages."))

(defclass boolean-algebra-concept (ontology-node) ()
  (:documentation "A concept in Boolean algebra."))

;;; ===========================================================================
;;; PROBABILITY & STATISTICS hierarchy
;;; ===========================================================================

(defclass probability-concept (ontology-node) ()
  (:documentation "A concept in probability theory."))

(defclass probability-distribution (ontology-node) ()
  (:documentation "A probability distribution."))

(defclass stochastic-process (ontology-node) ()
  (:documentation "A stochastic process."))

(defclass statistical-concept (ontology-node) ()
  (:documentation "A concept in mathematical statistics."))

(defclass statistical-method (ontology-node) ()
  (:documentation "A statistical method or technique."))

(defclass information-theory-concept (ontology-node) ()
  (:documentation "A concept in information theory."))

;;; ===========================================================================
;;; DIFFERENTIAL EQUATIONS hierarchy
;;; ===========================================================================

(defclass ode-concept (ontology-node) ()
  (:documentation "A concept in ordinary differential equations."))

(defclass pde-concept (ontology-node) ()
  (:documentation "A concept in partial differential equations."))

(defclass dynamical-system-concept (ontology-node) ()
  (:documentation "A concept in dynamical systems theory."))

(defclass chaos-theory-concept (ontology-node) ()
  (:documentation "A concept in chaos theory."))

;;; ===========================================================================
;;; APPLIED MATHEMATICS hierarchy
;;; ===========================================================================

(defclass optimization-concept (ontology-node) ()
  (:documentation "A concept in mathematical optimization."))

(defclass numerical-method (ontology-node) ()
  (:documentation "A numerical method or algorithm."))

(defclass transform-type (ontology-node) ()
  (:documentation "A mathematical transform: Fourier, Laplace, Z, wavelet."))

(defclass game-theory-concept (ontology-node) ()
  (:documentation "A concept in game theory."))

;;; ===========================================================================
;;; CATEGORY THEORY hierarchy
;;; ===========================================================================

(defclass category-theory-concept (ontology-node) ()
  (:documentation "A concept in category theory."))

(defclass categorical-construction (category-theory-concept) ()
  (:documentation "A categorical construction: limits, colimits, products, pullbacks."))

(defclass categorical-adjunction (category-theory-concept) ()
  (:documentation "An adjunction or related concept: adjoint functors, monads, Kan extensions."))
