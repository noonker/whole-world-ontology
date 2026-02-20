;;;; foundations.lisp — Logic, set theory, proof techniques, axiom systems
;;;;
;;;; The foundational layer of mathematics: formal logic, axiomatic set theory,
;;;; proof methods, and the meta-mathematical results that shape the discipline.

(in-package #:whole-world.mathematics)

;;; ===========================================================================
;;; Axiom systems
;;; ===========================================================================

(defnode *zfc-axioms* axiom-system
  :name "Zermelo-Fraenkel set theory with Choice (ZFC)"
  :description "The standard axiomatic framework for most of modern mathematics.
Includes axioms of extensionality, pairing, union, power set, infinity,
replacement, regularity, and the axiom of choice.")

(defnode *peano-axioms* axiom-system
  :name "Peano axioms"
  :description "Axioms defining the natural numbers: zero is a natural number,
every natural number has a successor, no two distinct numbers have the same
successor, zero is not a successor, and the principle of mathematical induction.")

(defnode *euclids-axioms* axiom-system
  :name "Euclid's axioms"
  :description "The five postulates of Euclidean geometry, including the
parallel postulate. The first four are absolute geometry; the fifth
distinguishes Euclidean from non-Euclidean geometries.")

(defnode *axiom-of-choice* set-theory-concept
  :name "Axiom of choice"
  :description "For any collection of non-empty sets, there exists a function
choosing exactly one element from each set. Equivalent to Zorn's lemma and
the well-ordering theorem. Independent of ZF.")

(defnode *continuum-hypothesis* set-theory-concept
  :name "Continuum hypothesis"
  :description "There is no set whose cardinality is strictly between that of
the integers and the real numbers. Proved independent of ZFC by Godel (consistency)
and Cohen (independence via forcing).")

;;; ===========================================================================
;;; Proof techniques
;;; ===========================================================================

(defnode *direct-proof* proof-technique
  :name "Direct proof"
  :description "A proof that proceeds from hypotheses to conclusion using
logical deductions, definitions, and previously established results.")

(defnode *proof-by-contradiction* proof-technique
  :name "Proof by contradiction (reductio ad absurdum)"
  :description "Assume the negation of the statement to be proved and derive
a logical contradiction, thereby establishing the original statement.")

(defnode *mathematical-induction* proof-technique
  :name "Mathematical induction"
  :description "Prove a base case and an inductive step: if P(k) implies P(k+1)
for all k, then P(n) holds for all natural numbers n. Foundation of recursive
reasoning in number theory and combinatorics.")

(defnode *strong-induction* proof-technique
  :name "Strong induction (complete induction)"
  :description "A variant of induction where the inductive hypothesis assumes
P(j) for all j <= k to prove P(k+1). Equivalent in power to ordinary induction
but often more convenient.")

(defnode *proof-by-construction* proof-technique
  :name "Proof by construction"
  :description "Prove an existential statement by explicitly constructing the
object whose existence is claimed. Preferred in constructive mathematics.")

(defnode *proof-by-exhaustion* proof-technique
  :name "Proof by exhaustion (case analysis)"
  :description "Divide the problem into a finite number of cases and verify
the statement for each case. Used when no general argument is apparent.")

(defnode *diagonal-argument* proof-technique
  :name "Cantor's diagonal argument"
  :description "A proof technique showing that certain sets are uncountable
by constructing an element not in any proposed enumeration. Cantor used it
to prove the reals are uncountable.")

;;; ===========================================================================
;;; Logical concepts
;;; ===========================================================================

(defnode *propositional-logic* logical-concept
  :name "Propositional logic"
  :description "The study of logical connectives (AND, OR, NOT, IMPLIES, IFF)
and truth values. Foundation of Boolean algebra and digital circuit design.
Decidable via truth tables.")

(defnode *predicate-logic* logical-concept
  :name "Predicate logic (first-order logic)"
  :description "Extends propositional logic with quantifiers (forall, exists)
and predicates over variables. The standard language of mathematical reasoning.
Complete (Godel) but undecidable (Church-Turing).")

(defnode *modal-logic* logical-concept
  :name "Modal logic"
  :description "Logic of necessity and possibility. Extends classical logic
with modal operators. Applications in computer science (temporal logic, program
verification), philosophy, and linguistics.")

(defnode *completeness-theorem* logical-concept
  :name "Godel's completeness theorem"
  :description "Every consistent set of first-order sentences has a model.
Equivalently, every logically valid first-order formula is provable.
Not to be confused with the incompleteness theorems.")

(defnode *incompleteness-theorems* logical-concept
  :name "Godel's incompleteness theorems"
  :description "First: any consistent formal system capable of expressing
arithmetic contains true but unprovable statements. Second: such a system
cannot prove its own consistency. Fundamental limits on formal reasoning.")

(defnode *decidability-concept* logical-concept
  :name "Decidability"
  :description "A theory is decidable if there exists an algorithm to determine
whether any given sentence is a theorem. Propositional logic is decidable;
first-order arithmetic is not (Church, Turing, 1936).")

(defnode *consistency-concept* logical-concept
  :name "Consistency"
  :description "A formal system is consistent if it does not derive a
contradiction. By Godel's second incompleteness theorem, sufficiently strong
consistent systems cannot prove their own consistency.")

;;; ===========================================================================
;;; Set theory concepts
;;; ===========================================================================

(defnode *set-concept* set-theory-concept
  :name "Set"
  :description "A well-defined collection of distinct objects (elements).
The fundamental object of mathematics in the ZFC framework. Sets can contain
other sets, forming the cumulative hierarchy.")

(defnode *relation-concept* set-theory-concept
  :name "Relation"
  :description "A subset of a Cartesian product. Binary relations on a set
include equivalence relations, partial orders, and functions. Foundational
to algebra, order theory, and database theory.")

(defnode *function-concept* set-theory-concept
  :name "Function (map)"
  :description "A relation from a domain to a codomain assigning each input
exactly one output. Injections, surjections, and bijections characterize
different structure-preserving properties.")

(defnode *cardinality-concept* set-theory-concept
  :name "Cardinality"
  :description "A measure of the 'size' of a set. Two sets have the same
cardinality if there exists a bijection between them. Leads to the hierarchy
of infinite cardinals: aleph-0, aleph-1, etc.")

(defnode *countability-concept* set-theory-concept
  :name "Countability"
  :description "A set is countable if it can be put in bijection with a subset
of the natural numbers. The rationals are countable (Cantor's pairing);
the reals are uncountable (diagonal argument).")

(defnode *ordinal-concept* set-theory-concept
  :name "Ordinal number"
  :description "Generalization of natural numbers to describe order types
of well-ordered sets. Transfinite ordinals extend beyond all finite numbers:
omega, omega+1, omega*2, epsilon-0, etc.")

(defnode *cardinal-concept* set-theory-concept
  :name "Cardinal number"
  :description "A measure of set size that abstracts from ordering. The
cardinal of the naturals is aleph-0; the cardinal of the reals is the
continuum c = 2^(aleph-0). Generalized continuum hypothesis relates successive alephs.")

(defnode *well-ordering-theorem* set-theory-concept
  :name "Well-ordering theorem"
  :description "Every set can be well-ordered. Equivalent to the axiom of
choice and Zorn's lemma. Proved by Zermelo (1904).")

(defnode *zorns-lemma* set-theory-concept
  :name "Zorn's lemma"
  :description "If every chain in a partially ordered set has an upper bound,
then the set contains a maximal element. Equivalent to the axiom of choice.
Used extensively in algebra and functional analysis.")

(defnode *power-set-concept* set-theory-concept
  :name "Power set"
  :description "The set of all subsets of a given set S, denoted P(S) or 2^S.
|P(S)| = 2^|S|. Cantor's theorem: |P(S)| > |S| for all sets S, yielding
the hierarchy of infinite cardinalities.")

(defnode *cartesian-product-concept* set-theory-concept
  :name "Cartesian product"
  :description "The set of all ordered pairs (a, b) with a in A and b in B.
Generalizes to n-fold products. Foundation of coordinate geometry, relations,
and product topologies.")

(defnode *equivalence-relation-concept* set-theory-concept
  :name "Equivalence relation"
  :description "A relation that is reflexive, symmetric, and transitive.
Partitions a set into disjoint equivalence classes. Fundamental to quotient
constructions in algebra and topology.")

(defnode *partition-concept* set-theory-concept
  :name "Partition (set theory)"
  :description "A decomposition of a set into non-empty, pairwise disjoint
subsets whose union is the original set. In bijective correspondence with
equivalence relations on the set.")
