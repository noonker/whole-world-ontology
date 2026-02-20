;;;; geometry.lisp — Euclidean, non-Euclidean, differential, algebraic geometry
;;;;
;;;; From ancient constructions to modern manifold theory and algebraic varieties.

(in-package #:whole-world.mathematics)

;;; ===========================================================================
;;; Euclidean geometry
;;; ===========================================================================

(defnode *triangle-concept* euclidean-geometry-concept
  :name "Triangle"
  :description "A polygon with three edges and three vertices. Sum of interior
angles = 180 degrees in Euclidean geometry. Classified by sides (equilateral,
isosceles, scalene) and angles (acute, right, obtuse).")

(defnode *circle-concept* euclidean-geometry-concept
  :name "Circle"
  :description "The locus of points at a fixed distance (radius) from a center.
Circumference = 2*pi*r, area = pi*r^2. Central to Euclidean constructions,
trigonometry, and the definition of pi.")

(defnode *polygon-concept* euclidean-geometry-concept
  :name "Polygon"
  :description "A closed plane figure bounded by straight line segments.
Regular polygons have equal sides and angles. Interior angle sum = (n-2)*180.
Convex polygons have all interior angles < 180 degrees.")

(defnode *polyhedron-concept* euclidean-geometry-concept
  :name "Polyhedron"
  :description "A 3D solid bounded by flat polygonal faces. The five Platonic
solids are the only convex regular polyhedra. Euler's formula: V - E + F = 2
for convex polyhedra.")

(defnode *congruence-concept* euclidean-geometry-concept
  :name "Congruence"
  :description "Two figures are congruent if one can be transformed into the
other by rigid motions (translations, rotations, reflections). The group of
congruences is the Euclidean group E(n). Criteria: SSS, SAS, ASA, AAS.")

(defnode *similarity-concept* euclidean-geometry-concept
  :name "Similarity"
  :description "Two figures are similar if one is a scaled copy of the other.
Preserves angles but not distances. The group of similarities extends the
Euclidean group by dilations. Criteria: AA, SAS, SSS for triangles.")

(defnode *pythagorean-theorem* euclidean-geometry-concept
  :name "Pythagorean theorem"
  :description "In a right triangle, a^2 + b^2 = c^2 where c is the hypotenuse.
Over 400 known proofs. Generalizes to the law of cosines, inner product spaces,
and the distance formula in R^n.")

(defnode *eulers-formula-polyhedra* euclidean-geometry-concept
  :name "Euler's formula for polyhedra"
  :description "For any convex polyhedron, V - E + F = 2 where V = vertices,
E = edges, F = faces. More generally, the Euler characteristic chi = V - E + F
is a topological invariant. Generalizes to higher dimensions.")

(defnode *area-volume-formulas* euclidean-geometry-concept
  :name "Area and volume formulas"
  :description "Classical formulas: triangle area = bh/2, circle area = pi*r^2,
sphere volume = 4*pi*r^3/3, sphere surface = 4*pi*r^2. Generalize via
integration, the divergence theorem, and differential forms.")

;;; ===========================================================================
;;; Non-Euclidean geometry
;;; ===========================================================================

(defnode *hyperbolic-geometry* non-euclidean-geometry
  :name "Hyperbolic geometry"
  :description "Geometry where the parallel postulate fails: through a point
not on a line, infinitely many parallels exist. Constant negative curvature.
Models: Poincare disk, upper half-plane, hyperboloid. Triangle angle sum < 180.")

(defnode *elliptic-geometry* non-euclidean-geometry
  :name "Elliptic geometry"
  :description "Geometry with no parallel lines: any two lines intersect.
Constant positive curvature. Modeled by the sphere with antipodal identification
(real projective plane). Triangle angle sum > 180.")

(defnode *spherical-geometry* non-euclidean-geometry
  :name "Spherical geometry"
  :description "Geometry on the surface of a sphere. Great circles are geodesics.
Triangle angle sum > 180; excess proportional to area. Important in navigation,
astronomy, and the geometry of the Earth.")

(defnode *gaussian-curvature* geometry-concept
  :name "Gaussian curvature"
  :description "An intrinsic measure of curvature at a point on a surface:
the product of the principal curvatures K = k1*k2. Positive for spheres,
zero for planes and cylinders, negative for saddle surfaces. Gauss's Theorema Egregium:
K is an intrinsic invariant.")

(defnode *parallel-postulate* euclidean-geometry-concept
  :name "Parallel postulate (Euclid's fifth postulate)"
  :description "Through a point not on a given line, exactly one parallel exists.
Equivalent formulations: angle sum of triangle = 180, existence of similar
non-congruent figures. Its negation yields hyperbolic or elliptic geometry.")

;;; ===========================================================================
;;; Differential geometry
;;; ===========================================================================

(defnode *manifold-concept* differential-geometry-concept
  :name "Manifold"
  :description "A topological space locally homeomorphic to R^n. Smooth manifolds
have compatible differentiable coordinate charts. The natural setting for
calculus on curved spaces. Examples: spheres, tori, Lie groups, spacetime.")

(defnode *tangent-space* differential-geometry-concept
  :name "Tangent space"
  :description "The vector space of tangent vectors at a point of a manifold.
Dimension equals the manifold dimension. The tangent bundle TM collects all
tangent spaces. Derivations on smooth functions provide an intrinsic definition.")

(defnode *differential-form* differential-geometry-concept
  :name "Differential form"
  :description "An antisymmetric multilinear function on tangent vectors.
0-forms are functions, 1-forms are covectors, n-forms are volume elements.
The exterior derivative d generalizes grad, curl, div. Integration of forms
via Stokes' theorem.")

(defnode *riemannian-metric* differential-geometry-concept
  :name "Riemannian metric"
  :description "A smoothly varying positive-definite inner product on each
tangent space of a manifold. Defines distances, angles, volumes, and curvature.
Every smooth manifold admits a Riemannian metric.")

(defnode *connection-concept* differential-geometry-concept
  :name "Connection (covariant derivative)"
  :description "A rule for differentiating vector fields along curves on a
manifold. The Levi-Civita connection is the unique torsion-free metric-compatible
connection. Parallel transport and geodesics are defined via connections.")

(defnode *geodesic-math* differential-geometry-concept
  :name "Geodesic (mathematics)"
  :description "A curve that locally minimizes distance on a Riemannian manifold.
Satisfies the geodesic equation involving Christoffel symbols. Straight lines
in Euclidean space, great circles on spheres, free-fall paths in spacetime.")

(defnode *curvature-tensor* differential-geometry-concept
  :name "Curvature tensor (Riemann)"
  :description "The Riemann curvature tensor R measures the failure of parallel
transport around infinitesimal loops. Contains all curvature information.
Contractions give the Ricci tensor and scalar curvature. Vanishes iff the
manifold is locally flat.")

(defnode *gauss-bonnet-theorem* differential-geometry-concept
  :name "Gauss-Bonnet theorem"
  :description "For a compact surface, the integral of Gaussian curvature equals
2*pi*chi where chi is the Euler characteristic. Deep connection between local
geometry and global topology. Generalized by the Chern-Gauss-Bonnet theorem.")

(defnode *stokes-theorem-general* differential-geometry-concept
  :name "Stokes' theorem (general)"
  :description "The integral of a differential form over the boundary of a
manifold equals the integral of its exterior derivative over the manifold:
integral of d*omega over M = integral of omega over dM. Unifies Green's,
classical Stokes', and the divergence theorem.")

;;; ===========================================================================
;;; Algebraic geometry
;;; ===========================================================================

(defnode *affine-variety* algebraic-geometry-concept
  :name "Affine variety"
  :description "The common zero locus of a set of polynomials in affine space.
The coordinate ring k[V] = k[x1,...,xn]/I(V) encodes the geometry algebraically.
Hilbert's Nullstellensatz provides the dictionary between ideals and varieties.")

(defnode *projective-variety* algebraic-geometry-concept
  :name "Projective variety"
  :description "The zero locus of homogeneous polynomials in projective space.
Projective space compactifies affine space by adding points at infinity.
Bezout's theorem: two projective curves of degrees d and e meet in d*e points
(counted with multiplicity).")

(defnode *scheme-concept* algebraic-geometry-concept
  :name "Scheme"
  :description "Grothendieck's generalization of varieties: a locally ringed space
locally isomorphic to Spec(R) for a ring R. Captures nilpotent and arithmetic
information lost by varieties. Foundation of modern algebraic geometry.")

(defnode *sheaf-concept* algebraic-geometry-concept
  :name "Sheaf"
  :description "A tool for tracking local data on a topological space that can
be glued together consistently. Sheaves of rings, modules, and OX-modules
are fundamental to scheme theory. Sheaf cohomology measures obstructions to gluing.")

(defnode *elliptic-curve* algebraic-geometry-concept
  :name "Elliptic curve"
  :description "A smooth projective curve of genus 1 with a specified point.
Has a natural group law. Over Q, the Mordell-Weil theorem: the rational points
form a finitely generated abelian group. Central to number theory and cryptography.")

(defnode *bezouts-theorem* algebraic-geometry-concept
  :name "Bezout's theorem"
  :description "Two projective plane curves of degrees m and n intersect in
exactly m*n points, counted with multiplicity, over an algebraically closed field.
Requires projective space to avoid 'missing' intersections at infinity.")

(defnode *hilberts-nullstellensatz* algebraic-geometry-concept
  :name "Hilbert's Nullstellensatz"
  :description "The radical of an ideal I in k[x1,...,xn] equals the ideal of
functions vanishing on V(I). Establishes a bijection between radical ideals and
algebraic varieties. The foundation of the algebra-geometry dictionary.")

;;; ===========================================================================
;;; Geometric objects
;;; ===========================================================================

(defnode *point-object* geometric-object
  :name "Point"
  :description "The most basic geometric object: a location with no size.
In R^n, specified by n coordinates. In projective space, represented by
homogeneous coordinates. Axiomatically, the primitive undefined term in Euclid.")

(defnode *line-object* geometric-object
  :name "Line"
  :description "A one-dimensional geometric object extending infinitely in both
directions. In R^n, parameterized by a point and direction. In projective
geometry, the dual of a point. Two distinct points determine a unique line.")

(defnode *plane-object* geometric-object
  :name "Plane"
  :description "A flat two-dimensional surface extending infinitely. In R^3,
determined by a point and normal vector, or three non-collinear points.
The Euclidean plane R^2 is the setting for classical geometry.")

(defnode *sphere-object* geometric-object
  :name "Sphere"
  :description "The locus of points at distance r from a center in R^3.
Surface area = 4*pi*r^2, volume = 4*pi*r^3/3. The n-sphere S^n generalizes
to arbitrary dimensions. Topologically, a compact simply connected 2-manifold.")

(defnode *torus-object* geometric-object
  :name "Torus"
  :description "A surface of revolution shaped like a doughnut. Topologically,
the product S^1 x S^1. Genus 1, Euler characteristic 0. The flat torus R^2/Z^2
has zero Gaussian curvature. Important in dynamical systems and physics.")

(defnode *klein-bottle* geometric-object
  :name "Klein bottle"
  :description "A non-orientable closed surface that cannot be embedded in R^3
without self-intersection. Formed by gluing a cylinder with a twist.
Euler characteristic 0. The non-orientable genus-1 surface.")

(defnode *mobius-strip* geometric-object
  :name "Mobius strip"
  :description "A non-orientable surface with one side and one boundary component.
Formed by gluing a strip with a half-twist. The boundary is a single closed
curve. Demonstrates non-orientability in the simplest setting.")
