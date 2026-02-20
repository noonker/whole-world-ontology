;;;; number-theory.lisp — Primes, congruences, Diophantine equations,
;;;;                      analytic and algebraic number theory
;;;;
;;;; The queen of mathematics: properties of integers, prime distribution,
;;;; and the deep connections to analysis and algebra.

(in-package #:whole-world.mathematics)

;;; ===========================================================================
;;; Fundamentals
;;; ===========================================================================

(defnode *prime-number* prime-concept
  :name "Prime number"
  :description "A natural number > 1 divisible only by 1 and itself. The atoms
of multiplicative number theory. Infinitely many primes (Euclid). Primes become
rarer but never cease: approximately n/ln(n) primes up to n.")

(defnode *composite-number* number-theory-concept
  :name "Composite number"
  :description "A natural number > 1 that is not prime: it has at least one
divisor other than 1 and itself. Every composite number has a unique prime
factorization by the fundamental theorem of arithmetic.")

(defnode *fundamental-theorem-arithmetic* number-theory-theorem
  :name "Fundamental theorem of arithmetic"
  :description "Every integer > 1 has a unique factorization into primes
(up to order). Equivalently, Z is a unique factorization domain. Fails in
some rings of algebraic integers, motivating the theory of ideals.")

(defnode *euclidean-algorithm* number-theory-concept
  :name "Euclidean algorithm"
  :description "An efficient algorithm for computing the GCD of two integers
using repeated division: gcd(a,b) = gcd(b, a mod b). Time complexity O(log min(a,b)).
Extended version also finds Bezout coefficients: gcd(a,b) = ax + by.")

(defnode *gcd-lcm-concept* number-theory-concept
  :name "GCD and LCM"
  :description "The greatest common divisor gcd(a,b) is the largest integer
dividing both a and b. The least common multiple lcm(a,b) is the smallest
integer divisible by both. gcd(a,b) * lcm(a,b) = |a*b|.")

(defnode *bezouts-identity* number-theory-theorem
  :name "Bezout's identity"
  :description "For any integers a, b, there exist integers x, y such that
ax + by = gcd(a,b). Computed by the extended Euclidean algorithm. Generalizes
to principal ideal domains.")

(defnode *modular-arithmetic* number-theory-concept
  :name "Modular arithmetic"
  :description "Arithmetic on equivalence classes modulo n. The ring Z/nZ.
A field iff n is prime. Foundation of cryptography, coding theory, and
computational number theory. Fermat's little theorem: a^p = a (mod p).")

(defnode *chinese-remainder-theorem* number-theory-theorem
  :name "Chinese remainder theorem"
  :description "If m1, ..., mk are pairwise coprime, the system x = a_i (mod m_i)
has a unique solution modulo m1*...*mk. Equivalently, Z/(m1*...*mk) is isomorphic
to the product Z/m1 x ... x Z/mk. Used in RSA and fast computation.")

;;; ===========================================================================
;;; Primes
;;; ===========================================================================

(defnode *prime-counting-function* prime-concept
  :name "Prime-counting function"
  :description "pi(x) = number of primes <= x. The prime number theorem gives
pi(x) ~ x/ln(x). More precisely, pi(x) ~ Li(x) = integral from 2 to x of
dt/ln(t). The error term is controlled by the Riemann hypothesis.")

(defnode *prime-number-theorem* number-theory-theorem
  :name "Prime number theorem"
  :description "The number of primes up to x is asymptotically x/ln(x).
Proved independently by Hadamard and de la Vallee Poussin in 1896 using
complex analysis of the Riemann zeta function. Equivalent to: the nth prime ~ n*ln(n).")

(defnode *riemann-hypothesis* number-theory-concept
  :name "Riemann hypothesis"
  :description "All nontrivial zeros of the Riemann zeta function have real
part 1/2. The most important open problem in mathematics. Implies the strongest
known error term for the prime number theorem. Millennium Prize Problem.")

(defnode *twin-primes-conjecture* prime-concept
  :name "Twin prime conjecture"
  :description "There are infinitely many pairs of primes differing by 2
(e.g., 11,13 and 29,31). Unproved, but Zhang (2013) showed infinitely many
prime pairs with gap < 70,000,000, subsequently reduced to 246.")

(defnode *goldbachs-conjecture* prime-concept
  :name "Goldbach's conjecture"
  :description "Every even integer > 2 is the sum of two primes. Unproved
since 1742. Verified computationally to 4*10^18. Helfgott (2013) proved the
weak version: every odd integer > 5 is the sum of three primes.")

(defnode *mersenne-primes* prime-concept
  :name "Mersenne primes"
  :description "Primes of the form 2^p - 1 (p must itself be prime). 51 known
as of 2024. The largest known primes are Mersenne primes, found by the GIMPS
distributed computing project. Connected to perfect numbers via Euclid-Euler theorem.")

(defnode *sieve-of-eratosthenes* prime-concept
  :name "Sieve of Eratosthenes"
  :description "An ancient algorithm for finding all primes up to n: iteratively
mark multiples of each prime starting from 2. Time O(n log log n), space O(n).
Segmented sieves reduce space to O(sqrt(n)).")

;;; ===========================================================================
;;; Algebraic number theory
;;; ===========================================================================

(defnode *algebraic-number* number-type
  :name "Algebraic number"
  :description "A complex number that is a root of a nonzero polynomial with
rational coefficients. The algebraic numbers form a field, algebraically closed.
Contains all rationals, sqrt(2), roots of unity, etc.")

(defnode *transcendental-number* number-type
  :name "Transcendental number"
  :description "A complex number that is not algebraic: not a root of any
polynomial with rational coefficients. Examples: pi (Lindemann, 1882) and e
(Hermite, 1873). 'Almost all' real numbers are transcendental.")

(defnode *algebraic-integer* number-theory-concept
  :name "Algebraic integer"
  :description "A root of a monic polynomial with integer coefficients.
Forms a ring. In a number field Q(alpha), the ring of integers O_K generalizes Z.
Unique factorization may fail, but ideals factor uniquely (Dedekind domains).")

(defnode *ideal-number-theory* number-theory-concept
  :name "Ideal (number theory)"
  :description "In the ring of integers of a number field, ideals factor uniquely
into prime ideals (Dedekind's theorem). This restores 'unique factorization'
at the level of ideals when element factorization fails.")

(defnode *class-number* number-theory-concept
  :name "Class number"
  :description "The order of the ideal class group of a number field: measures
the failure of unique factorization. Class number 1 means the ring of integers
is a UFD. Class number formula connects it to L-functions and regulators.")

(defnode *p-adic-numbers* number-type
  :name "p-adic numbers"
  :description "The completion of Q with respect to the p-adic absolute value
|a|_p = p^(-v_p(a)). A non-Archimedean field. The p-adic integers Z_p are
compact. Hasse's local-global principle connects p-adic and real solutions to
Diophantine equations.")

(defnode *dirichlets-theorem* number-theory-theorem
  :name "Dirichlet's theorem on primes in arithmetic progressions"
  :description "For coprime a and d, the arithmetic progression a, a+d, a+2d, ...
contains infinitely many primes. Proved using Dirichlet L-functions and characters.
Quantitatively, primes are equidistributed among residue classes.")

;;; ===========================================================================
;;; Diophantine equations
;;; ===========================================================================

(defnode *fermats-last-theorem* number-theory-theorem
  :name "Fermat's last theorem"
  :description "x^n + y^n = z^n has no positive integer solutions for n > 2.
Conjectured by Fermat (1637), proved by Andrew Wiles (1995) via the modularity
theorem for elliptic curves. One of the most celebrated results in mathematics.")

(defnode *pythagorean-triples* diophantine-concept
  :name "Pythagorean triples"
  :description "Integer solutions to a^2 + b^2 = c^2. Parameterized by
a = m^2-n^2, b = 2mn, c = m^2+n^2 for m > n > 0 coprime with m-n odd.
The simplest Diophantine equation with infinitely many solutions.")

(defnode *pells-equation* diophantine-concept
  :name "Pell's equation"
  :description "x^2 - Dy^2 = 1 for non-square positive integer D. Has
infinitely many solutions generated by the fundamental solution via the
continued fraction expansion of sqrt(D). Connected to units in Z[sqrt(D)].")

(defnode *diophantine-approximation* diophantine-concept
  :name "Diophantine approximation"
  :description "Approximating real numbers by rationals. Dirichlet's theorem:
for any alpha and N, there exists p/q with |alpha - p/q| < 1/(qN) and q <= N.
Continued fractions give best approximations. Roth's theorem: algebraic irrationals
have finite irrationality measure 2.")

;;; ===========================================================================
;;; Cryptographic number theory
;;; ===========================================================================

(defnode *eulers-totient* number-theory-concept
  :name "Euler's totient function"
  :description "phi(n) = number of integers from 1 to n coprime to n.
Euler's theorem: a^phi(n) = 1 (mod n) for gcd(a,n) = 1. Multiplicative:
phi(mn) = phi(m)phi(n) for coprime m, n. Formula: phi(n) = n * prod(1 - 1/p).")

(defnode *discrete-logarithm-problem* number-theory-concept
  :name "Discrete logarithm problem"
  :description "Given g, h in a group, find x such that g^x = h. Believed
computationally hard in certain groups (Z/pZ*, elliptic curves). Security
foundation of Diffie-Hellman, ElGamal, DSA. Subexponential algorithms exist
for Z/pZ*; no known subexponential for elliptic curves.")

(defnode *quadratic-residues* number-theory-concept
  :name "Quadratic residues"
  :description "An integer a is a quadratic residue mod p if x^2 = a (mod p)
has a solution. Exactly (p-1)/2 nonzero residues mod an odd prime p. The Legendre
symbol (a/p) encodes residuosity. Euler's criterion: (a/p) = a^((p-1)/2) mod p.")

(defnode *quadratic-reciprocity* number-theory-theorem
  :name "Quadratic reciprocity"
  :description "For distinct odd primes p, q: (p/q)(q/p) = (-1)^((p-1)/2 * (q-1)/2).
The 'golden theorem' of number theory (Gauss). Over 240 published proofs.
Supplementary laws cover (-1/p) and (2/p).")

(defnode *elliptic-curves-finite-fields* number-theory-concept
  :name "Elliptic curves over finite fields"
  :description "Elliptic curves E over GF(p) or GF(2^n). The group of rational
points has order approximately p (Hasse's theorem: |#E - p - 1| <= 2*sqrt(p)).
Foundation of elliptic curve cryptography and primality proving (ECPP).")

;;; ===========================================================================
;;; Number types
;;; ===========================================================================

(defnode *natural-numbers* number-type
  :name "Natural numbers"
  :description "The counting numbers N = {0, 1, 2, 3, ...} or {1, 2, 3, ...}
(convention varies). Characterized by the Peano axioms. The foundation of
arithmetic. Well-ordered, countably infinite.")

(defnode *integers* number-type
  :name "Integers"
  :description "Z = {..., -2, -1, 0, 1, 2, ...}. The ring of integers: closed
under addition, subtraction, and multiplication. A principal ideal domain and
unique factorization domain. The prototype of algebraic number theory.")

(defnode *rational-numbers* number-type
  :name "Rational numbers"
  :description "Q = {p/q : p, q in Z, q != 0}. The field of fractions of Z.
Dense in R but countable (Cantor's pairing). Every rational has a terminating
or eventually periodic decimal expansion. The prime subfield of characteristic 0.")

(defnode *real-numbers* number-type
  :name "Real numbers"
  :description "R, the complete ordered field. Constructed from Q by Dedekind
cuts or Cauchy completion. Uncountable (Cantor's diagonal argument). Contains
both algebraic and transcendental numbers. The continuum.")

(defnode *complex-numbers* number-type
  :name "Complex numbers"
  :description "C = {a + bi : a, b in R, i^2 = -1}. The algebraic closure of R.
Algebraically closed (fundamental theorem of algebra). R^2 with multiplication.
The natural domain for holomorphic functions and the Riemann zeta function.")
