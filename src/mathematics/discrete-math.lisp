;;;; discrete-math.lisp — Combinatorics, graph theory, order theory, automata,
;;;;                      Boolean algebra
;;;;
;;;; The mathematics of finite and countable structures: counting, graphs,
;;;; partial orders, formal languages, and logical circuits.

(in-package #:whole-world.mathematics)

;;; ===========================================================================
;;; Combinatorics
;;; ===========================================================================

(defnode *permutation-concept* combinatorics-concept
  :name "Permutation"
  :description "An ordered arrangement of objects. The number of permutations of
n objects taken k at a time is P(n,k) = n!/(n-k)!. Permutations form the
symmetric group S_n. Cycle notation decomposes permutations into disjoint cycles.")

(defnode *combination-concept* combinatorics-concept
  :name "Combination"
  :description "An unordered selection of objects. C(n,k) = n!/(k!(n-k)!)
= the binomial coefficient. Counts subsets of size k from a set of size n.
Satisfies C(n,k) = C(n,n-k) and the Pascal recurrence C(n,k) = C(n-1,k-1)+C(n-1,k).")

(defnode *binomial-coefficient* combinatorics-concept
  :name "Binomial coefficient"
  :description "C(n,k) = n!/(k!(n-k)!), the coefficient of x^k in (1+x)^n.
The binomial theorem: (a+b)^n = sum C(n,k) a^(n-k) b^k. Appears in probability,
algebra, and combinatorial identities. Generalized to negative and real n.")

(defnode *pascals-triangle* combinatorics-concept
  :name "Pascal's triangle"
  :description "A triangular array where each entry is the sum of the two above:
row n contains C(n,0), C(n,1), ..., C(n,n). Encodes binomial coefficients,
Fibonacci numbers (diagonal sums), and many combinatorial identities.")

(defnode *inclusion-exclusion* combinatorics-concept
  :name "Inclusion-exclusion principle"
  :description "|A1 union ... union An| = sum|Ai| - sum|Ai intersect Aj| + ...
Alternating sum over all intersections. Counts elements in unions by correcting
for overcounting. Applications: derangements, Euler's totient, chromatic polynomial.")

(defnode *pigeonhole-principle* combinatorics-concept
  :name "Pigeonhole principle"
  :description "If n items are placed in m containers with n > m, then at least
one container has more than one item. Generalized: some container has at least
ceil(n/m) items. Simple but powerful: proves existence results in number theory and combinatorics.")

(defnode *generating-function* combinatorics-concept
  :name "Generating function"
  :description "A formal power series sum a_n x^n encoding a sequence {a_n}.
Ordinary generating functions for sequences, exponential for labeled structures.
Algebraic operations on series correspond to combinatorial operations on sequences.")

(defnode *catalan-numbers* combinatorics-concept
  :name "Catalan numbers"
  :description "C_n = C(2n,n)/(n+1) = 1, 1, 2, 5, 14, 42, 132, ...
Count parenthesizations, binary trees, Dyck paths, triangulations, and 200+
other combinatorial structures. Generating function: (1 - sqrt(1-4x))/(2x).")

(defnode *stirling-numbers* combinatorics-concept
  :name "Stirling numbers"
  :description "Stirling numbers of the first kind count permutations by cycle
number; of the second kind count partitions of a set into nonempty subsets.
Connect falling factorials and ordinary powers: x^n = sum S(n,k) x_falling_k.")

(defnode *partition-integer* combinatorics-concept
  :name "Partition (integer)"
  :description "A way to write n as an unordered sum of positive integers.
p(5) = 7: {5, 4+1, 3+2, 3+1+1, 2+2+1, 2+1+1+1, 1+1+1+1+1}. Hardy-Ramanujan
asymptotic: p(n) ~ exp(pi*sqrt(2n/3))/(4n*sqrt(3)). Generating function: product 1/(1-x^k).")

(defnode *ramsey-theory* combinatorics-concept
  :name "Ramsey theory"
  :description "The study of conditions guaranteeing structure in large enough
systems. R(s,t) = smallest n such that any 2-coloring of edges of K_n contains
a monochromatic K_s or K_t. R(3,3) = 6. Most Ramsey numbers are unknown.
'Complete disorder is impossible.'")

;;; ===========================================================================
;;; Graph theory
;;; ===========================================================================

(defnode *graph-concept* graph-theory-concept
  :name "Graph"
  :description "A set of vertices (nodes) connected by edges. Simple graphs have
no loops or multiple edges. Degree of a vertex = number of incident edges.
Handshaking lemma: sum of degrees = 2|E|. The basic object of network science.")

(defnode *directed-graph* graph-theory-concept
  :name "Directed graph (digraph)"
  :description "A graph where edges have a direction, from source to target.
In-degree and out-degree may differ. Represents asymmetric relations: web links,
dependencies, state machines. Strongly connected components partition vertices.")

(defnode *tree-concept* graph-theory-concept
  :name "Tree"
  :description "A connected acyclic graph. n vertices, n-1 edges. Every pair
of vertices connected by a unique path. Rooted trees have a designated root;
binary trees have at most two children per node. Fundamental in CS and combinatorics.")

(defnode *spanning-tree* graph-theory-concept
  :name "Spanning tree"
  :description "A subgraph that is a tree including all vertices of the original
graph. Every connected graph has a spanning tree. Kirchhoff's matrix tree theorem
counts them. Minimum spanning trees minimize total edge weight.")

(defnode *eulerian-path* graph-theory-concept
  :name "Eulerian path"
  :description "A path visiting every edge exactly once. Exists iff the graph
is connected and has 0 or 2 vertices of odd degree (Euler's theorem, 1736).
The Konigsberg bridge problem. An Eulerian circuit visits all edges and returns
to the start.")

(defnode *hamiltonian-path* graph-theory-concept
  :name "Hamiltonian path"
  :description "A path visiting every vertex exactly once. Determining existence
is NP-complete. Sufficient conditions: Dirac (degree >= n/2), Ore (sum of
non-adjacent degrees >= n). The Hamiltonian cycle problem is central to TSP.")

(defnode *graph-coloring* graph-theory-concept
  :name "Graph coloring"
  :description "Assigning colors to vertices such that no two adjacent vertices
share a color. The chromatic number chi(G) is the minimum number of colors needed.
The four color theorem: every planar graph is 4-colorable.")

(defnode *chromatic-number* graph-theory-concept
  :name "Chromatic number"
  :description "The minimum number of colors needed to properly color a graph.
chi(K_n) = n, chi(bipartite) = 2, chi(planar) <= 4. Computing chi is NP-hard.
The chromatic polynomial P(G,k) counts proper k-colorings.")

(defnode *planar-graph* graph-theory-concept
  :name "Planar graph"
  :description "A graph that can be drawn in the plane without edge crossings.
Euler's formula: V - E + F = 2. Consequence: E <= 3V - 6. Kuratowski's theorem:
a graph is planar iff it contains no K_5 or K_{3,3} subdivision.")

(defnode *network-flow* graph-theory-concept
  :name "Network flow"
  :description "The problem of sending maximum flow through a network from source
to sink respecting edge capacities. Max-flow min-cut theorem: max flow equals
the minimum capacity of a cut. Ford-Fulkerson method, push-relabel algorithm.")

(defnode *matching-concept* graph-theory-concept
  :name "Matching"
  :description "A set of edges with no shared vertices. Maximum matching has
the most edges. Perfect matching covers all vertices. Hall's theorem gives
conditions for perfect matchings in bipartite graphs. Konig's theorem relates
matching and vertex cover.")

(defnode *shortest-path-concept* graph-theory-concept
  :name "Shortest path"
  :description "The path between two vertices minimizing total edge weight.
Dijkstra's algorithm for non-negative weights, Bellman-Ford for general weights,
Floyd-Warshall for all pairs. Foundation of routing algorithms and GPS navigation.")

(defnode *minimum-spanning-tree* graph-theory-concept
  :name "Minimum spanning tree"
  :description "A spanning tree of minimum total edge weight. Unique if all
edge weights are distinct. Kruskal's algorithm (greedy by edges), Prim's
algorithm (greedy by vertices). Applications in network design and clustering.")

(defnode *kuratowskis-theorem* graph-theory-concept
  :name "Kuratowski's theorem"
  :description "A graph is planar if and only if it contains no subdivision of
K_5 (complete graph on 5 vertices) or K_{3,3} (complete bipartite graph).
Equivalent to Wagner's theorem using minors instead of subdivisions.")

;;; ===========================================================================
;;; Order theory
;;; ===========================================================================

(defnode *partial-order-concept* order-theory-concept
  :name "Partial order"
  :description "A reflexive, antisymmetric, transitive relation on a set.
Not every pair need be comparable. Examples: subset inclusion, divisibility.
Hasse diagrams visualize finite posets. Maximal/minimal elements need not be
greatest/least.")

(defnode *total-order-concept* order-theory-concept
  :name "Total order"
  :description "A partial order where every two elements are comparable.
Examples: R with <=, N with <=. Every finite total order is isomorphic to
{1, ..., n}. Well-orders are total orders where every nonempty subset has
a minimum.")

(defnode *lattice-concept* order-theory-concept
  :name "Lattice"
  :description "A partially ordered set where every two elements have a
join (least upper bound) and meet (greatest lower bound). Complete lattices
have joins and meets for all subsets. Examples: power sets, divisibility lattice
of N, subgroup lattice of a group.")

(defnode *boolean-lattice* order-theory-concept
  :name "Boolean lattice"
  :description "A complemented distributive lattice. Isomorphic to the power
set lattice of a finite set. Every element has a unique complement.
The lattice of divisors of a squarefree integer is a Boolean lattice.")

(defnode *fixed-point-theorem-tarski* order-theory-concept
  :name "Tarski's fixed-point theorem"
  :description "Every monotone function on a complete lattice has a fixed point;
indeed, the set of fixed points is itself a complete lattice. Applications in
semantics of programming languages, database theory, and game theory.")

(defnode *well-ordering-concept* order-theory-concept
  :name "Well-ordering"
  :description "A total order where every nonempty subset has a minimum element.
N is well-ordered; Z and R are not. The well-ordering principle for N is
equivalent to induction. The well-ordering theorem (equivalent to choice)
says every set can be well-ordered.")

;;; ===========================================================================
;;; Automata theory
;;; ===========================================================================

(defnode *dfa-concept* automata-theory-concept
  :name "Deterministic finite automaton (DFA)"
  :description "A finite-state machine that accepts or rejects strings.
Exactly one transition per state-symbol pair. Recognizes exactly the regular
languages. Minimization yields a unique canonical DFA. O(n) string acceptance.")

(defnode *nfa-concept* automata-theory-concept
  :name "Nondeterministic finite automaton (NFA)"
  :description "A finite automaton with multiple possible transitions per
state-symbol pair, including epsilon-transitions. Equivalent in power to DFAs
(subset construction). Often exponentially more compact than equivalent DFA.")

(defnode *pushdown-automaton* automata-theory-concept
  :name "Pushdown automaton (PDA)"
  :description "A finite automaton augmented with an unbounded stack.
Nondeterministic PDAs recognize exactly the context-free languages.
Deterministic PDAs recognize a proper subset: the DCFL. Used in parsing.")

(defnode *turing-machine* automata-theory-concept
  :name "Turing machine"
  :description "An abstract machine with an infinite tape, read/write head,
and finite control. Defines the notion of computability (Church-Turing thesis).
Recognizes recursively enumerable languages; decides recursive languages.
Universal Turing machines can simulate any other TM.")

(defnode *regular-language* automata-theory-concept
  :name "Regular language"
  :description "A language recognized by a DFA/NFA, described by regular
expressions, or generated by a regular grammar. Closed under union, intersection,
complement, concatenation, and Kleene star. Pumping lemma provides a non-regularity test.")

(defnode *context-free-language* automata-theory-concept
  :name "Context-free language"
  :description "A language generated by a context-free grammar or recognized by
a PDA. Includes regular languages. Closed under union, concatenation, Kleene star
but NOT intersection or complement. CYK algorithm parses in O(n^3).")

(defnode *chomsky-hierarchy* automata-theory-concept
  :name "Chomsky hierarchy"
  :description "A containment hierarchy of formal language classes:
Type 3 (regular) subset Type 2 (context-free) subset Type 1 (context-sensitive)
subset Type 0 (recursively enumerable). Each level has corresponding automata
and grammar restrictions.")

(defnode *halting-problem* automata-theory-concept
  :name "Halting problem"
  :description "The problem of determining whether a given program halts on a
given input. Proved undecidable by Turing (1936) via diagonalization.
The prototypical undecidable problem. Implies Rice's theorem: nontrivial
semantic properties of programs are undecidable.")

;;; ===========================================================================
;;; Boolean algebra
;;; ===========================================================================

(defnode *boolean-operations* boolean-algebra-concept
  :name "Boolean operations (AND, OR, NOT)"
  :description "The fundamental operations of Boolean algebra: conjunction (AND),
disjunction (OR), and negation (NOT). With these, all Boolean functions can be
expressed. AND and OR are dual via De Morgan's laws.")

(defnode *de-morgans-laws* boolean-algebra-concept
  :name "De Morgan's laws"
  :description "NOT(A AND B) = (NOT A) OR (NOT B) and NOT(A OR B) = (NOT A) AND
(NOT B). Duality between AND and OR under negation. Hold in Boolean algebras,
set theory, and logic. Foundation of circuit simplification.")

(defnode *boolean-function* boolean-algebra-concept
  :name "Boolean function"
  :description "A function from {0,1}^n to {0,1}. The 2^(2^n) Boolean functions
on n variables can be expressed in DNF or CNF. Represented by truth tables,
BDDs, or circuits. Complexity measures: circuit depth, formula size.")

(defnode *boolean-satisfiability* boolean-algebra-concept
  :name "Boolean satisfiability (SAT)"
  :description "The problem of determining whether a Boolean formula has a
satisfying assignment. The first problem proved NP-complete (Cook-Levin theorem).
3-SAT is NP-complete; 2-SAT is in P. DPLL and CDCL are practical SAT solvers.")
