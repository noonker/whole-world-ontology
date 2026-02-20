;;;; classes.lisp — CLOS class hierarchy for the physics domain
;;;;
;;;; The class hierarchy itself encodes the primary taxonomic (is-a)
;;;; relationships.  Additional cross-cutting relationships are captured
;;;; as edges in relationships.lisp.

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; PHYSICAL-QUANTITY — measurable quantities
;;; ===========================================================================

(defclass physical-quantity (ontology-node)
  ((quantity-symbol
    :initarg :symbol
    :accessor quantity-symbol
    :initform nil
    :documentation "Standard symbol, e.g. \"F\", \"E\", \"p\".")
   (quantity-unit
    :initarg :unit
    :accessor quantity-unit
    :initform nil
    :documentation "SI unit string, e.g. \"N\", \"J\", \"kg·m/s\"."))
  (:documentation "A measurable physical quantity."))

;;; ===========================================================================
;;; PHYSICAL-LAW — fundamental laws and equations
;;; ===========================================================================

(defclass physical-law (ontology-node)
  ((law-formula
    :initarg :formula
    :accessor law-formula
    :initform nil
    :documentation "Mathematical expression of the law."))
  (:documentation "A fundamental law or equation of physics."))

;;; ===========================================================================
;;; PHYSICAL-CONSTANT — fundamental constants of nature
;;; ===========================================================================

(defclass physical-constant (ontology-node)
  ((constant-value
    :initarg :value
    :accessor constant-value
    :initform nil
    :documentation "Numerical value of the constant.")
   (constant-unit
    :initarg :unit
    :accessor constant-unit
    :initform nil
    :documentation "Unit of the constant, e.g. \"m/s\", \"J·s\".")
   (constant-symbol
    :initarg :symbol
    :accessor constant-symbol
    :initform nil
    :documentation "Standard symbol, e.g. \"c\", \"h\", \"G\"."))
  (:documentation "A fundamental constant of nature."))

;;; ===========================================================================
;;; PHYSICAL-UNIT — units of measurement
;;; ===========================================================================

(defclass physical-unit (ontology-node)
  ((unit-symbol
    :initarg :symbol
    :accessor unit-symbol
    :initform nil
    :documentation "Symbol for the unit, e.g. \"m\", \"kg\", \"N\".")
   (unit-dimension
    :initarg :dimension
    :accessor unit-dimension
    :initform nil
    :documentation "Physical dimension, e.g. :length, :mass, :force."))
  (:documentation "A unit of measurement."))

(defclass si-base-unit (physical-unit) ()
  (:documentation "One of the 7 SI base units."))

(defclass si-derived-unit (physical-unit)
  ((unit-derivation
    :initarg :derivation
    :accessor unit-derivation
    :initform nil
    :documentation "Expression in terms of base units."))
  (:documentation "A derived SI unit."))

;;; ===========================================================================
;;; MECHANICAL-CONCEPT hierarchy
;;; ===========================================================================

(defclass mechanical-concept (ontology-node) ()
  (:documentation "A concept in classical mechanics."))

(defclass force-type (ontology-node) ()
  (:documentation "A type of physical force."))

(defclass fundamental-force (force-type)
  ((mediator-particle
    :initarg :mediator
    :accessor mediator-particle
    :initform nil
    :documentation "The gauge boson that mediates this force.")
   (relative-strength
    :initarg :relative-strength
    :accessor relative-strength
    :initform nil
    :documentation "Relative strength compared to the strong force.")
   (effective-range
    :initarg :effective-range
    :accessor effective-range
    :initform nil
    :documentation "Effective range of the force."))
  (:documentation "One of the four fundamental interactions."))

(defclass contact-force (force-type) ()
  (:documentation "A force requiring physical contact (friction, normal, tension)."))

(defclass non-contact-force (force-type) ()
  (:documentation "A force acting at a distance (gravity, electromagnetic)."))

(defclass energy-type (ontology-node) ()
  (:documentation "A form of energy (kinetic, potential, thermal, etc.)."))

(defclass conservation-law (physical-law) ()
  (:documentation "A law stating that some quantity is conserved in an isolated system."))

(defclass motion-type (ontology-node) ()
  (:documentation "A type of motion (linear, circular, projectile, harmonic, rotational)."))

(defclass simple-machine (ontology-node) ()
  (:documentation "One of the six classical simple machines."))

;;; ===========================================================================
;;; WAVES & OSCILLATIONS hierarchy
;;; ===========================================================================

(defclass wave-type (ontology-node) ()
  (:documentation "A type of wave."))

(defclass mechanical-wave (wave-type) ()
  (:documentation "A wave requiring a medium (sound, water, seismic)."))

(defclass electromagnetic-wave-type (wave-type)
  ((wavelength-range
    :initarg :wavelength-range
    :accessor wavelength-range
    :initform nil
    :documentation "Typical wavelength range for this EM band.")
   (frequency-range
    :initarg :frequency-range
    :accessor frequency-range
    :initform nil
    :documentation "Typical frequency range for this EM band."))
  (:documentation "A type of electromagnetic wave / EM spectrum band."))

(defclass matter-wave (wave-type) ()
  (:documentation "A de Broglie matter wave."))

(defclass wave-phenomenon (ontology-node) ()
  (:documentation "A wave behavior: interference, diffraction, refraction, etc."))

(defclass oscillation-type (ontology-node) ()
  (:documentation "A type of oscillation: simple harmonic, damped, driven/forced."))

;;; ===========================================================================
;;; THERMODYNAMIC-PHYSICS-CONCEPT hierarchy
;;; ===========================================================================

(defclass thermodynamic-physics-concept (ontology-node) ()
  (:documentation "A physics-specific thermodynamic concept (complements chemistry thermodynamics)."))

(defclass heat-engine-type (ontology-node)
  ((engine-efficiency
    :initarg :efficiency
    :accessor engine-efficiency
    :initform nil
    :documentation "Theoretical maximum efficiency."))
  (:documentation "A type of heat engine."))

(defclass statistical-mechanics-concept (ontology-node) ()
  (:documentation "A concept in statistical mechanics."))

;;; ===========================================================================
;;; ELECTROMAGNETISM hierarchy
;;; ===========================================================================

(defclass em-concept (ontology-node) ()
  (:documentation "A concept in electromagnetism."))

(defclass field-type (ontology-node) ()
  (:documentation "A type of physical field (electric, magnetic, gravitational, EM)."))

(defclass circuit-element (ontology-node)
  ((circuit-symbol
    :initarg :circuit-symbol
    :accessor circuit-symbol
    :initform nil
    :documentation "Schematic symbol identifier."))
  (:documentation "An electrical circuit component."))

(defclass maxwell-equation (physical-law) ()
  (:documentation "One of Maxwell's four equations."))

(defclass em-induction-concept (ontology-node) ()
  (:documentation "A concept related to electromagnetic induction."))

;;; ===========================================================================
;;; OPTICS hierarchy
;;; ===========================================================================

(defclass optical-concept (ontology-node) ()
  (:documentation "A concept in optics."))

(defclass optical-phenomenon (ontology-node) ()
  (:documentation "An optical phenomenon: reflection, refraction, diffraction, etc."))

(defclass optical-instrument (ontology-node) ()
  (:documentation "An optical device or instrument."))

(defclass lens-type (optical-instrument) ()
  (:documentation "A type of lens (converging, diverging)."))

(defclass mirror-type (optical-instrument) ()
  (:documentation "A type of mirror (plane, concave, convex)."))

(defclass laser-type (ontology-node)
  ((lasing-medium
    :initarg :medium
    :accessor lasing-medium
    :initform nil
    :documentation "The gain medium (gas, solid-state, semiconductor, fiber)."))
  (:documentation "A type of laser."))

;;; ===========================================================================
;;; QUANTUM MECHANICS hierarchy
;;; ===========================================================================

(defclass quantum-concept (ontology-node) ()
  (:documentation "A concept in quantum mechanics."))

(defclass quantum-number-type (ontology-node)
  ((qn-symbol
    :initarg :qn-symbol
    :accessor qn-symbol
    :initform nil
    :documentation "Symbol for this quantum number, e.g. \"n\", \"l\".")
   (qn-allowed-values
    :initarg :qn-values
    :accessor qn-allowed-values
    :initform nil
    :documentation "Description of allowed values."))
  (:documentation "A quantum number characterizing quantum states."))

(defclass quantum-effect (ontology-node) ()
  (:documentation "A quantum phenomenon: tunneling, entanglement, superposition, etc."))

(defclass quantum-model (ontology-node) ()
  (:documentation "A theoretical model or formulation of quantum mechanics."))

(defclass qm-interpretation (ontology-node) ()
  (:documentation "An interpretation of quantum mechanics."))

;;; ===========================================================================
;;; NUCLEAR & PARTICLE PHYSICS hierarchy
;;; ===========================================================================

(defclass nuclear-concept (ontology-node) ()
  (:documentation "A concept in nuclear physics."))

(defclass decay-mode (ontology-node) ()
  (:documentation "A mode of radioactive decay."))

(defclass nuclear-reaction-type (ontology-node) ()
  (:documentation "A type of nuclear reaction (fission, fusion, transmutation)."))

(defclass fundamental-interaction (ontology-node)
  ((interaction-mediator
    :initarg :mediator
    :accessor interaction-mediator
    :initform nil
    :documentation "Mediating particle of the interaction.")
   (interaction-relative-strength
    :initarg :relative-strength
    :accessor interaction-relative-strength
    :initform nil
    :documentation "Approximate relative strength.")
   (interaction-range
    :initarg :range
    :accessor interaction-range
    :initform nil
    :documentation "Effective range of the interaction."))
  (:documentation "A fundamental interaction of nature."))

(defclass standard-model-concept (ontology-node) ()
  (:documentation "A concept in the Standard Model of particle physics."))

;;; ===========================================================================
;;; RELATIVITY hierarchy
;;; ===========================================================================

(defclass relativity-concept (ontology-node) ()
  (:documentation "A concept in special or general relativity."))

(defclass relativistic-effect (ontology-node) ()
  (:documentation "A relativistic effect: time dilation, length contraction, etc."))

(defclass spacetime-concept (ontology-node) ()
  (:documentation "A concept related to spacetime geometry."))

(defclass gr-concept (ontology-node) ()
  (:documentation "A concept specific to general relativity."))

;;; ===========================================================================
;;; ASTROPHYSICS hierarchy
;;; ===========================================================================

(defclass celestial-object (ontology-node) ()
  (:documentation "An astronomical object."))

(defclass star-type (celestial-object) ()
  (:documentation "A class of star."))

(defclass planet-type (celestial-object) ()
  (:documentation "A class of planet."))

(defclass galaxy-type (celestial-object) ()
  (:documentation "A morphological class of galaxy."))

(defclass nebula-type (celestial-object) ()
  (:documentation "A type of nebula."))

(defclass compact-object (celestial-object) ()
  (:documentation "A compact stellar remnant (black hole, neutron star, white dwarf)."))

(defclass stellar-evolution-stage (ontology-node)
  ((stage-order
    :initarg :stage-order
    :accessor stage-order
    :initform nil
    :documentation "Ordinal position in the stellar evolution sequence."))
  (:documentation "A stage in the life cycle of a star."))

(defclass cosmological-concept (ontology-node) ()
  (:documentation "A concept in cosmology."))

(defclass spectral-class (ontology-node)
  ((temperature-range
    :initarg :temperature-range
    :accessor temperature-range
    :initform nil
    :documentation "Effective temperature range in Kelvin.")
   (spectral-color
    :initarg :color
    :accessor spectral-color
    :initform nil
    :documentation "Characteristic color of stars in this class."))
  (:documentation "A stellar spectral classification (O, B, A, F, G, K, M)."))

;;; ===========================================================================
;;; FLUID MECHANICS hierarchy
;;; ===========================================================================

(defclass fluid-concept (ontology-node) ()
  (:documentation "A concept in fluid mechanics."))

(defclass fluid-flow-type (ontology-node) ()
  (:documentation "A type of fluid flow."))

(defclass fluid-property (ontology-node) ()
  (:documentation "A physical property of fluids."))

(defclass fluid-dynamics-law (physical-law) ()
  (:documentation "A law or equation governing fluid dynamics."))

;;; ===========================================================================
;;; CONDENSED MATTER hierarchy
;;; ===========================================================================

(defclass condensed-matter-concept (ontology-node) ()
  (:documentation "A concept in condensed matter physics."))

(defclass band-structure-type (ontology-node) ()
  (:documentation "A band structure classification (conductor, insulator, semiconductor)."))

(defclass semiconductor-type (ontology-node) ()
  (:documentation "A type of semiconductor (intrinsic, n-type, p-type)."))

(defclass magnetic-material-type (ontology-node) ()
  (:documentation "A type of magnetic material behavior."))

(defclass superconductor-type (ontology-node) ()
  (:documentation "A type of superconductor (Type I, Type II, high-Tc)."))

(defclass nanomaterial-type (ontology-node) ()
  (:documentation "A type of nanomaterial."))
