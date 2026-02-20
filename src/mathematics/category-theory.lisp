;;;; category-theory.lisp — Categories, functors, natural transformations,
;;;;                        adjunctions, monads, toposes
;;;;
;;;; The mathematics of mathematical structure itself: abstract patterns
;;;; that recur across algebra, topology, logic, and computation.

(in-package #:whole-world.mathematics)

;;; ===========================================================================
;;; Basic concepts
;;; ===========================================================================

(defnode *category-concept* category-theory-concept
  :name "Category"
  :description "A collection of objects and morphisms (arrows) between them,
with associative composition and identity morphisms. Examples: Set (sets and
functions), Grp (groups and homomorphisms), Top (topological spaces and
continuous maps), Vect_k (vector spaces and linear maps).")

(defnode *morphism-concept* category-theory-concept
  :name "Morphism"
  :description "An arrow f: A -> B between objects in a category. Generalizes
functions, group homomorphisms, continuous maps. Composition is associative.
Isomorphisms are morphisms with two-sided inverses. Endomorphisms: f: A -> A.
Automorphisms: invertible endomorphisms.")

(defnode *functor-concept* category-theory-concept
  :name "Functor"
  :description "A structure-preserving map F: C -> D between categories, sending
objects to objects and morphisms to morphisms while preserving composition and
identities. Covariant: preserves direction. Contravariant: reverses direction.
Examples: forgetful functors, free functors, Hom functors.")

(defnode *natural-transformation* category-theory-concept
  :name "Natural transformation"
  :description "A family of morphisms eta_A: F(A) -> G(A), one for each object A,
making all naturality squares commute. A 'morphism between functors.'
The Yoneda lemma: natural transformations from Hom(A,-) to F correspond to
elements of F(A).")

(defnode *isomorphism-categorical* category-theory-concept
  :name "Isomorphism (categorical)"
  :description "A morphism f: A -> B with a two-sided inverse g: B -> A.
Two objects are isomorphic if an isomorphism exists between them. Categorical
properties are invariant under isomorphism. 'Isomorphic objects are the same
for all categorical purposes.'")

(defnode *equivalence-of-categories* category-theory-concept
  :name "Equivalence of categories"
  :description "A functor F: C -> D that is full, faithful, and essentially
surjective. Weaker than isomorphism of categories but the right notion of
'sameness.' Example: the category of finite-dimensional vector spaces is
equivalent (not isomorphic) to a skeleton.")

;;; ===========================================================================
;;; Universal constructions
;;; ===========================================================================

(defnode *product-categorical* categorical-construction
  :name "Product (categorical)"
  :description "The universal object A x B with projections to A and B, such that
any object with maps to A and B factors uniquely through A x B. In Set: Cartesian
product. In Grp: direct product. In Top: product topology. Generalizes to
arbitrary indexed products.")

(defnode *coproduct-categorical* categorical-construction
  :name "Coproduct"
  :description "The dual of product: the universal object A + B with injections
from A and B. In Set: disjoint union. In Grp: free product. In Ab: direct sum.
In Top: disjoint union topology. The 'sum' in a category.")

(defnode *limit-categorical* categorical-construction
  :name "Limit (categorical)"
  :description "The universal cone over a diagram. Generalizes products, equalizers,
pullbacks, and inverse limits. A category is complete if all small limits exist
(e.g., Set, Grp, Top). Representable functors preserve limits.")

(defnode *colimit-categorical* categorical-construction
  :name "Colimit"
  :description "The dual of limit: the universal cocone under a diagram.
Generalizes coproducts, coequalizers, pushouts, and direct limits. A category
is cocomplete if all small colimits exist. Left adjoint functors preserve colimits.")

(defnode *pullback-concept* categorical-construction
  :name "Pullback"
  :description "The limit of a diagram A -> C <- B. The fiber product: pairs
(a,b) with f(a) = g(b). In Set: the subset of A x B agreeing on C. In Top:
the subspace of the product. Fundamental to intersection and base change.")

(defnode *pushout-concept* categorical-construction
  :name "Pushout"
  :description "The colimit of a diagram A <- C -> B. Dual to pullback.
In Set and Top: glue A and B along C. Constructs amalgamated free products
in Grp. CW complex attachments are pushouts in Top.")

(defnode *equalizer-concept* categorical-construction
  :name "Equalizer"
  :description "The limit of a parallel pair f, g: A -> B. The subobject of A
where f and g agree. In Set: {a in A : f(a) = g(a)}. Kernels of group
homomorphisms are equalizers. The dual is the coequalizer.")

;;; ===========================================================================
;;; Adjunctions and advanced concepts
;;; ===========================================================================

(defnode *adjoint-functors* categorical-adjunction
  :name "Adjoint functors"
  :description "A pair F: C -> D, G: D -> C with a natural bijection
Hom_D(F(A), B) ~ Hom_C(A, G(B)). F is left adjoint to G. Left adjoints
preserve colimits; right adjoints preserve limits. The most important concept
in category theory. Examples: free/forgetful, tensor/hom, abelianization/inclusion.")

(defnode *monad-concept* categorical-adjunction
  :name "Monad"
  :description "An endofunctor T: C -> C with natural transformations unit
eta: Id -> T and multiplication mu: T^2 -> T satisfying associativity and unit
laws. Every adjunction gives a monad. In CS: monads structure effects in
functional programming. Algebras over a monad generalize module theory.")

(defnode *yoneda-lemma* category-theory-concept
  :name "Yoneda lemma"
  :description "Nat(Hom(A,-), F) is naturally isomorphic to F(A). Every object
is determined up to isomorphism by its morphisms (Yoneda embedding is fully
faithful). 'Tell me all the maps into X and I'll tell you what X is.'
The most fundamental result in category theory.")

(defnode *kan-extension* categorical-adjunction
  :name "Kan extension"
  :description "The universal way to extend a functor along another functor.
Left and right Kan extensions. Mac Lane: 'All concepts are Kan extensions.'
Subsumes limits, colimits, adjunctions, and ends/coends as special cases.")

(defnode *topos-concept* category-theory-concept
  :name "Topos"
  :description "A category that behaves like a generalized universe of sets:
has finite limits, exponentials, and a subobject classifier. Grothendieck toposes
generalize sheaf categories; elementary toposes generalize set theory. Internal
logic of a topos is intuitionistic.")

(defnode *abelian-category* category-theory-concept
  :name "Abelian category"
  :description "An additive category where every morphism has a kernel and cokernel,
and the canonical map from coimage to image is an isomorphism. Examples:
Ab, R-Mod, sheaves of abelian groups. The natural setting for homological algebra.")

(defnode *derived-category* category-theory-concept
  :name "Derived category"
  :description "Obtained from chain complexes by formally inverting quasi-isomorphisms.
The setting for derived functors (Ext, Tor, sheaf cohomology). Objects are
complexes up to quasi-isomorphism. Triangulated structure encodes long exact sequences.")

(defnode *enriched-category* category-theory-concept
  :name "Enriched category"
  :description "A category where hom-sets are objects in a monoidal category V
rather than mere sets. V = Ab gives additive categories, V = Cat gives
2-categories, V = [0,infinity] gives metric spaces. Unifies diverse mathematical
structures under a common framework.")
