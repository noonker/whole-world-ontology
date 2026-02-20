;;;; relationships.lisp — Physics domain relationships (edges) and initialization
;;;;
;;;; All intra-domain edges and cross-domain links to chemistry and biology.

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Define physics-specific relation types
;;; ===========================================================================

(defun define-physics-relations ()
  "Define all relation types specific to the physics domain."
  ;; Force mediation
  (define-relation :mediated-by
    :inverse :mediates
    :description "Force or interaction mediated by a particle")
  ;; Conservation
  (define-relation :conserves
    :inverse :conserved-by
    :description "Law conserves a physical quantity")
  ;; Spectral ordering
  (define-relation :higher-energy-than
    :inverse :lower-energy-than
    :description "EM band has higher energy (shorter wavelength) than another")
  ;; Stellar evolution
  (define-relation :evolves-into
    :inverse :evolves-from
    :description "Stellar evolution stage transitions")
  ;; Operates on
  (define-relation :operates-on
    :inverse :operated-on-by
    :description "Force or interaction operates on a class of particles")
  ;; Described by
  (define-relation :described-by
    :inverse :describes
    :description "Phenomenon or system described by a law or theory")
  ;; Quantized as
  (define-relation :quantized-as
    :inverse :quantization-of
    :description "Classical quantity has a quantum counterpart")
  ;; Produces (physics)
  (define-relation :emits
    :inverse :emitted-by
    :description "Process emits a particle or radiation")
  ;; Analogy between domains
  (define-relation :analogous-in-physics
    :symmetric t
    :description "Analogous concepts between physics subdomains"))

;;; ===========================================================================
;;; Node registration functions
;;; ===========================================================================

(defun register-all-constant-nodes ()
  "Register all physical constant nodes."
  (dolist (node (list *speed-of-light* *planck-constant* *reduced-planck-constant*
                      *gravitational-constant* *boltzmann-constant*
                      *elementary-charge* *avogadro-constant*
                      *vacuum-permittivity* *vacuum-permeability*
                      *electron-mass* *proton-mass* *neutron-mass*
                      *fine-structure-constant* *stefan-boltzmann-constant*
                      *coulomb-constant* *gas-constant*
                      *wien-displacement-constant* *rydberg-constant*
                      *bohr-radius* *bohr-magneton* *nuclear-magneton*
                      *planck-length* *planck-time* *planck-mass* *planck-temperature*))
    (register-node *ontology* node)))

(defun register-all-unit-nodes ()
  "Register all SI unit nodes."
  (dolist (node (list ;; Base units
                      *meter* *kilogram* *second-unit* *ampere* *kelvin-unit*
                      *mole-unit* *candela*
                      ;; Derived units
                      *newton-unit* *joule-unit* *watt-unit* *pascal-unit*
                      *coulomb-unit* *volt-unit* *ohm-unit* *farad-unit*
                      *henry-unit* *tesla-unit* *weber-unit* *hertz-unit*
                      *siemens-unit* *becquerel-unit* *gray-unit* *sievert-unit*
                      *lumen-unit* *lux-unit*))
    (register-node *ontology* node)))

(defun register-all-mechanics-nodes ()
  "Register all mechanics nodes."
  (dolist (node (list ;; Laws
                      *newtons-first-law* *newtons-second-law* *newtons-third-law*
                      *newtons-law-of-gravitation*
                      ;; Forces
                      *gravitational-force* *electromagnetic-force*
                      *strong-nuclear-force* *weak-nuclear-force*
                      *friction-force* *normal-force* *tension-force*
                      *spring-force* *drag-force* *buoyancy-force*
                      *centripetal-force* *coriolis-force*
                      ;; Quantities
                      *velocity-quantity* *acceleration-quantity*
                      *momentum-quantity* *angular-momentum-quantity*
                      *torque-quantity* *impulse-quantity*
                      *moment-of-inertia-quantity* *work-quantity* *power-quantity*
                      ;; Energy types
                      *kinetic-energy* *gravitational-potential-energy*
                      *elastic-potential-energy* *thermal-energy*
                      *chemical-energy* *nuclear-energy*
                      *electrical-energy* *radiant-energy*
                      ;; Conservation
                      *conservation-of-energy* *conservation-of-momentum*
                      *conservation-of-angular-momentum* *conservation-of-charge*
                      ;; Motion
                      *linear-motion* *projectile-motion* *circular-motion*
                      *simple-harmonic-motion* *rotational-motion*
                      ;; Simple machines
                      *lever* *pulley* *inclined-plane* *wheel-and-axle* *wedge* *screw*
                      ;; Theorems and laws
                      *work-energy-theorem* *impulse-momentum-theorem*
                      *keplers-first-law* *keplers-second-law* *keplers-third-law*))
    (register-node *ontology* node)))

(defun register-all-wave-nodes ()
  "Register all wave and oscillation nodes."
  (dolist (node (list ;; Mechanical waves
                      *sound-wave* *seismic-p-wave* *seismic-s-wave*
                      *surface-wave* *standing-wave*
                      ;; EM spectrum
                      *radio-waves* *microwaves* *infrared-radiation*
                      *visible-light* *ultraviolet-radiation*
                      *x-rays* *gamma-rays*
                      ;; Matter waves
                      *de-broglie-wave*
                      ;; Phenomena
                      *interference-phenomenon* *diffraction-phenomenon*
                      *refraction-phenomenon* *reflection-phenomenon*
                      *polarization-phenomenon* *dispersion-phenomenon*
                      *doppler-effect* *resonance-phenomenon*
                      *superposition-principle* *total-internal-reflection*
                      ;; Oscillations
                      *simple-harmonic-oscillation* *damped-oscillation*
                      *forced-oscillation* *coupled-oscillation*
                      ;; Wave laws
                      *wave-equation* *snells-law* *malus-law*))
    (register-node *ontology* node)))

(defun register-all-thermodynamics-nodes ()
  "Register all physics thermodynamics nodes."
  (dolist (node (list ;; Concepts
                      *zeroth-law-physics* *first-law-physics*
                      *second-law-physics* *third-law-physics*
                      ;; Engines
                      *carnot-engine* *otto-cycle* *diesel-cycle*
                      *stirling-engine* *rankine-cycle*
                      *refrigeration-cycle* *heat-pump*
                      ;; Entropy
                      *entropy-physics* *arrow-of-time*
                      *maxwells-demon* *heat-death*
                      ;; Statistical mechanics
                      *equipartition-theorem* *maxwell-boltzmann-distribution*
                      *fermi-dirac-distribution* *bose-einstein-distribution*
                      *partition-function* *ergodic-hypothesis*
                      *fluctuation-dissipation-theorem*
                      ;; Laws
                      *stefan-boltzmann-law* *wiens-displacement-law*
                      *plancks-law* *fouriers-law*))
    (register-node *ontology* node)))

(defun register-all-em-nodes ()
  "Register all electromagnetism nodes."
  (dolist (node (list ;; Fields
                      *electric-field* *magnetic-field*
                      *gravitational-field* *electromagnetic-field*
                      ;; Concepts
                      *electric-potential* *capacitance-concept*
                      *inductance-concept* *electric-current*
                      *electric-resistance* *magnetic-flux*
                      *electromotive-force-concept*
                      ;; Maxwell
                      *gauss-law-electric* *gauss-law-magnetic*
                      *faradays-law-maxwell* *ampere-maxwell-law*
                      ;; Induction
                      *faradays-law-induction* *lenz-law*
                      *self-inductance* *mutual-inductance* *eddy-currents*
                      ;; Circuit elements
                      *resistor* *capacitor* *inductor*
                      *diode* *transistor* *battery* *transformer*
                      ;; Circuit laws
                      *ohms-law* *kirchhoffs-voltage-law* *kirchhoffs-current-law*
                      *coulombs-law* *biot-savart-law* *lorentz-force-law*
                      *lenz-law-physics* *joule-heating-law*))
    (register-node *ontology* node)))

(defun register-all-optics-nodes ()
  "Register all optics nodes."
  (dolist (node (list ;; Phenomena
                      *specular-reflection* *diffuse-reflection*
                      *total-internal-reflection-optics*
                      *chromatic-aberration* *spherical-aberration*
                      *thin-film-interference* *brewster-angle*
                      *rayleigh-scattering*
                      ;; Instruments
                      *converging-lens* *diverging-lens*
                      *concave-mirror* *convex-mirror* *plane-mirror*
                      *prism* *telescope* *microscope*
                      *diffraction-grating* *optical-fiber*
                      ;; Lasers
                      *gas-laser* *solid-state-laser*
                      *semiconductor-laser* *fiber-laser* *excimer-laser*
                      ;; Laws
                      *thin-lens-equation* *mirror-equation*
                      *lensmakers-equation* *rayleigh-criterion*
                      *huygens-principle*))
    (register-node *ontology* node)))

(defun register-all-quantum-nodes ()
  "Register all quantum mechanics nodes."
  (dolist (node (list ;; Quantum numbers
                      *principal-quantum-number*
                      *angular-momentum-quantum-number*
                      *magnetic-quantum-number*
                      *spin-quantum-number*
                      ;; Effects
                      *quantum-tunneling* *quantum-entanglement*
                      *quantum-superposition* *wave-particle-duality*
                      *uncertainty-principle* *quantum-decoherence*
                      *zero-point-energy* *quantum-zeno-effect*
                      *photoelectric-effect* *compton-scattering*
                      ;; Models
                      *bohr-model* *schrodinger-equation*
                      *heisenberg-matrix-mechanics*
                      *dirac-equation* *feynman-path-integral*
                      ;; Interpretations
                      *copenhagen-interpretation* *many-worlds-interpretation*
                      *pilot-wave-theory* *decoherence-interpretation*
                      ;; Concepts
                      *born-rule* *pauli-exclusion-physics*
                      *correspondence-principle* *ehrenfest-theorem*
                      *spin-statistics-theorem* *bell-theorem*))
    (register-node *ontology* node)))

(defun register-all-nuclear-particle-nodes ()
  "Register all nuclear and particle physics nodes."
  (dolist (node (list ;; Interactions
                      *strong-interaction* *electromagnetic-interaction*
                      *weak-interaction* *gravitational-interaction*
                      ;; Decay modes
                      *alpha-decay* *beta-minus-decay* *beta-plus-decay*
                      *gamma-emission* *electron-capture*
                      *neutron-emission* *spontaneous-fission*
                      ;; Reaction types
                      *nuclear-fission* *nuclear-fusion*
                      *nuclear-transmutation* *spallation*
                      ;; Nuclear concepts
                      *binding-energy* *mass-defect*
                      *liquid-drop-model* *nuclear-shell-model*
                      *radioactive-half-life* *critical-mass*
                      *nuclear-cross-section*
                      ;; Standard Model
                      *standard-model* *higgs-mechanism*
                      *quark-confinement* *asymptotic-freedom*
                      *electroweak-unification* *cp-violation*
                      *generation-concept* *antimatter-concept*
                      ;; Beyond SM
                      *grand-unified-theory* *supersymmetry*
                      *string-theory-concept*))
    (register-node *ontology* node)))

(defun register-all-relativity-nodes ()
  "Register all relativity nodes."
  (dolist (node (list ;; Concepts
                      *special-relativity* *general-relativity*
                      *lorentz-transformation* *lorentz-factor*
                      ;; Effects
                      *time-dilation* *length-contraction*
                      *mass-energy-equivalence* *relativistic-momentum*
                      *relativistic-doppler-effect* *relativistic-kinetic-energy*
                      ;; Spacetime
                      *spacetime* *light-cone* *worldline*
                      *minkowski-spacetime* *metric-tensor* *geodesic*
                      ;; GR concepts
                      *equivalence-principle* *spacetime-curvature*
                      *einstein-field-equations* *schwarzschild-metric*
                      *frame-dragging* *gravitational-lensing*
                      *gravitational-waves* *gravitational-redshift*
                      *cosmological-constant*))
    (register-node *ontology* node)))

(defun register-all-astrophysics-nodes ()
  "Register all astrophysics nodes."
  (dolist (node (list ;; Spectral classes
                      *spectral-class-o* *spectral-class-b* *spectral-class-a*
                      *spectral-class-f* *spectral-class-g* *spectral-class-k*
                      *spectral-class-m*
                      ;; Star types
                      *main-sequence-star* *red-giant* *red-supergiant*
                      *white-dwarf* *neutron-star* *pulsar* *magnetar*
                      *black-hole* *binary-star-system*
                      ;; Stellar evolution
                      *molecular-cloud* *protostar* *main-sequence-phase*
                      *red-giant-phase* *planetary-nebula-phase*
                      *supernova-event* *stellar-remnant-phase*
                      ;; Planet types
                      *terrestrial-planet* *gas-giant* *ice-giant*
                      *dwarf-planet* *exoplanet-hot-jupiter*
                      ;; Galaxy types
                      *spiral-galaxy* *elliptical-galaxy*
                      *irregular-galaxy* *lenticular-galaxy*
                      ;; Nebula types
                      *emission-nebula* *reflection-nebula*
                      *planetary-nebula* *supernova-remnant*
                      ;; Cosmology
                      *big-bang* *cosmic-inflation*
                      *cosmic-microwave-background* *hubble-law*
                      *dark-matter* *dark-energy*
                      *primordial-nucleosynthesis* *large-scale-structure*
                      *cosmic-expansion* *olbers-paradox*))
    (register-node *ontology* node)))

(defun register-all-fluid-nodes ()
  "Register all fluid mechanics nodes."
  (dolist (node (list ;; Properties
                      *viscosity-property* *density-property*
                      *pressure-property* *surface-tension-property*
                      *buoyancy-property*
                      ;; Flow types
                      *laminar-flow* *turbulent-flow*
                      *steady-flow* *unsteady-flow*
                      *compressible-flow* *incompressible-flow*
                      *potential-flow*
                      ;; Laws
                      *bernoulli-equation* *navier-stokes-equations*
                      *continuity-equation* *pascals-law*
                      *archimedes-principle* *stokes-law* *poiseuille-law*
                      ;; Concepts
                      *reynolds-number* *mach-number*
                      *boundary-layer* *vortex* *cavitation*
                      *shock-wave* *aerodynamic-lift* *aerodynamic-drag*))
    (register-node *ontology* node)))

(defun register-all-condensed-matter-nodes ()
  "Register all condensed matter nodes."
  (dolist (node (list ;; Band structure
                      *conductor-band* *insulator-band*
                      *semiconductor-band* *semimetal-band*
                      ;; Semiconductors
                      *intrinsic-semiconductor* *n-type-semiconductor*
                      *p-type-semiconductor*
                      ;; Concepts
                      *band-gap* *fermi-level* *phonon* *exciton*
                      *cooper-pair* *bloch-theorem* *brillouin-zone*
                      *pn-junction* *hall-effect*
                      ;; Magnetic
                      *ferromagnetic-material* *paramagnetic-material*
                      *diamagnetic-material* *antiferromagnetic-material*
                      *ferrimagnetic-material*
                      ;; Superconductors
                      *type-i-superconductor* *type-ii-superconductor*
                      *high-tc-superconductor*
                      *bcs-theory* *meissner-effect*
                      ;; Nanomaterials
                      *carbon-nanotube* *graphene*
                      *quantum-dot* *nanowire*
                      *topological-insulator*))
    (register-node *ontology* node)))

;;; ===========================================================================
;;; Intra-domain relationship edges
;;; ===========================================================================

(defun relate-mechanics ()
  "Create edges within the mechanics subdomain."
  ;; Conservation laws conserve quantities
  (relate *conservation-of-energy*           :conserves *kinetic-energy*)
  (relate *conservation-of-energy*           :conserves *gravitational-potential-energy*)
  (relate *conservation-of-energy*           :conserves *elastic-potential-energy*)
  (relate *conservation-of-energy*           :conserves *thermal-energy*)
  (relate *conservation-of-momentum*         :conserves *momentum-quantity*)
  (relate *conservation-of-angular-momentum* :conserves *angular-momentum-quantity*)

  ;; Newton's laws govern motion
  (relate *newtons-first-law*  :governs *linear-motion*)
  (relate *newtons-second-law* :governs *linear-motion*)
  (relate *newtons-second-law* :governs *circular-motion*)
  (relate *newtons-third-law*  :governs *friction-force*)

  ;; Kepler's laws described by Newton's gravity
  (relate *keplers-first-law*  :described-by *newtons-law-of-gravitation*)
  (relate *keplers-second-law* :described-by *conservation-of-angular-momentum*)
  (relate *keplers-third-law*  :described-by *newtons-law-of-gravitation*)

  ;; SHM is governed by spring force
  (relate *simple-harmonic-motion* :described-by *spring-force*)

  ;; Work-energy and impulse-momentum connect quantities
  (relate *work-energy-theorem*      :governs *kinetic-energy*)
  (relate *impulse-momentum-theorem* :governs *momentum-quantity*))

(defun relate-waves ()
  "Create edges within the waves subdomain."
  ;; EM spectrum ordering (higher to lower energy)
  (relate *gamma-rays*           :higher-energy-than *x-rays*)
  (relate *x-rays*               :higher-energy-than *ultraviolet-radiation*)
  (relate *ultraviolet-radiation* :higher-energy-than *visible-light*)
  (relate *visible-light*        :higher-energy-than *infrared-radiation*)
  (relate *infrared-radiation*   :higher-energy-than *microwaves*)
  (relate *microwaves*           :higher-energy-than *radio-waves*)

  ;; Wave phenomena governed by equations
  (relate *refraction-phenomenon*  :described-by *snells-law*)
  (relate *interference-phenomenon* :described-by *superposition-principle*)
  (relate *diffraction-phenomenon* :described-by *huygens-principle*)

  ;; Oscillation hierarchy
  (relate *forced-oscillation*  :is-a *damped-oscillation*
          :properties '((:note . "Forced adds driving to damped")))
  (relate *resonance-phenomenon* :described-by *forced-oscillation*))

(defun relate-thermodynamics-physics ()
  "Create edges within the physics thermodynamics subdomain."
  ;; Laws connect to concepts
  (relate *first-law-physics*  :conserves *thermal-energy*)
  (relate *second-law-physics* :governs *entropy-physics*)
  (relate *second-law-physics* :governs *arrow-of-time*)

  ;; Engines governed by laws
  (relate *carnot-engine*  :described-by *second-law-physics*)
  (relate *otto-cycle*     :described-by *first-law-physics*)
  (relate *diesel-cycle*   :described-by *first-law-physics*)
  (relate *rankine-cycle*  :described-by *first-law-physics*)

  ;; Statistical distributions
  (relate *maxwell-boltzmann-distribution* :described-by *equipartition-theorem*)
  (relate *fermi-dirac-distribution*       :described-by *pauli-exclusion-physics*)
  (relate *bose-einstein-distribution*     :governs *quantum-superposition*)

  ;; Radiation laws
  (relate *plancks-law*           :governs *stefan-boltzmann-law*)
  (relate *plancks-law*           :governs *wiens-displacement-law*)
  (relate *stefan-boltzmann-law*  :described-by *stefan-boltzmann-constant*))

(defun relate-electromagnetism ()
  "Create edges within the electromagnetism subdomain."
  ;; Maxwell's equations describe the EM field
  (relate *gauss-law-electric*  :describes *electric-field*)
  (relate *gauss-law-magnetic*  :describes *magnetic-field*)
  (relate *faradays-law-maxwell* :describes *electromagnetic-field*)
  (relate *ampere-maxwell-law*  :describes *electromagnetic-field*)

  ;; Circuit laws
  (relate *ohms-law*              :governs *resistor*)
  (relate *kirchhoffs-voltage-law* :governs *electric-potential*)
  (relate *kirchhoffs-current-law* :governs *electric-current*)

  ;; Induction
  (relate *faradays-law-induction* :governs *mutual-inductance*)
  (relate *faradays-law-induction* :governs *self-inductance*)
  (relate *lenz-law* :governs *eddy-currents*)

  ;; Circuit elements store/dissipate energy
  (relate *capacitor* :is-a *electric-field*
          :properties '((:note . "Stores energy in electric field")))
  (relate *inductor*  :is-a *magnetic-field*
          :properties '((:note . "Stores energy in magnetic field"))))

(defun relate-optics ()
  "Create edges within the optics subdomain."
  ;; Optics governed by wave phenomena
  (relate *specular-reflection*           :described-by *reflection-phenomenon*)
  (relate *diffuse-reflection*            :described-by *reflection-phenomenon*)
  (relate *total-internal-reflection-optics* :described-by *total-internal-reflection*)
  (relate *thin-film-interference*        :described-by *interference-phenomenon*)
  (relate *chromatic-aberration*          :described-by *dispersion-phenomenon*)
  (relate *rayleigh-scattering*           :described-by *visible-light*)

  ;; Instruments use lenses/mirrors
  (relate *telescope*  :has-part *converging-lens*)
  (relate *telescope*  :has-part *concave-mirror*)
  (relate *microscope* :has-part *converging-lens*)

  ;; Fiber optics uses total internal reflection
  (relate *optical-fiber* :described-by *total-internal-reflection-optics*))

(defun relate-quantum ()
  "Create edges within the quantum mechanics subdomain."
  ;; QM models
  (relate *bohr-model*         :is-a *schrodinger-equation*
          :properties '((:note . "Bohr model is a semiclassical precursor")))
  (relate *dirac-equation*     :is-a *schrodinger-equation*
          :properties '((:note . "Relativistic generalization")))

  ;; Effects described by principles
  (relate *quantum-tunneling*     :described-by *schrodinger-equation*)
  (relate *quantum-entanglement*  :described-by *bell-theorem*)
  (relate *uncertainty-principle*  :described-by *schrodinger-equation*)
  (relate *photoelectric-effect*  :described-by *planck-constant*)
  (relate *compton-scattering*    :described-by *wave-particle-duality*)

  ;; Spin-statistics
  (relate *spin-statistics-theorem* :governs *fermi-dirac-distribution*)
  (relate *spin-statistics-theorem* :governs *bose-einstein-distribution*))

(defun relate-nuclear-particle ()
  "Create edges within the nuclear/particle subdomain."
  ;; Fundamental interactions and their forces
  (relate *strong-interaction*         :is-a *strong-nuclear-force*)
  (relate *electromagnetic-interaction* :is-a *electromagnetic-force*)
  (relate *weak-interaction*           :is-a *weak-nuclear-force*)
  (relate *gravitational-interaction*  :is-a *gravitational-force*)

  ;; Nuclear reactions
  (relate *nuclear-fission*  :described-by *binding-energy*)
  (relate *nuclear-fusion*   :described-by *binding-energy*)
  (relate *binding-energy*   :described-by *mass-defect*)
  (relate *mass-defect*      :described-by *mass-energy-equivalence*)

  ;; Decay modes emit particles
  (relate *alpha-decay*      :emits *gravitational-force*
          :properties '((:note . "Emits He-4 nucleus")))
  (relate *beta-minus-decay* :emits *weak-nuclear-force*
          :properties '((:note . "Mediated by W- boson")))
  (relate *gamma-emission*   :emits *electromagnetic-force*
          :properties '((:note . "Emits gamma photon")))

  ;; Standard Model structure
  (relate *electroweak-unification* :has-part *electromagnetic-interaction*)
  (relate *electroweak-unification* :has-part *weak-interaction*)
  (relate *higgs-mechanism*         :governs *standard-model*))

(defun relate-relativity ()
  "Create edges within the relativity subdomain."
  ;; SR effects
  (relate *time-dilation*          :described-by *special-relativity*)
  (relate *length-contraction*     :described-by *special-relativity*)
  (relate *mass-energy-equivalence* :described-by *special-relativity*)
  (relate *lorentz-transformation* :described-by *special-relativity*)

  ;; GR concepts
  (relate *spacetime-curvature*     :described-by *general-relativity*)
  (relate *gravitational-lensing*   :described-by *general-relativity*)
  (relate *gravitational-waves*     :described-by *einstein-field-equations*)
  (relate *frame-dragging*          :described-by *general-relativity*)
  (relate *gravitational-redshift*  :described-by *general-relativity*)
  (relate *schwarzschild-metric*    :described-by *einstein-field-equations*)

  ;; Spacetime hierarchy
  (relate *minkowski-spacetime*  :is-a *spacetime*)
  (relate *light-cone*           :has-part *spacetime*)
  (relate *worldline*            :has-part *spacetime*)
  (relate *geodesic*             :has-part *spacetime*))

(defun relate-astrophysics ()
  "Create edges within the astrophysics subdomain."
  ;; Stellar evolution sequence
  (relate *molecular-cloud*       :evolves-into *protostar*)
  (relate *protostar*             :evolves-into *main-sequence-phase*)
  (relate *main-sequence-phase*   :evolves-into *red-giant-phase*)
  (relate *red-giant-phase*       :evolves-into *planetary-nebula-phase*)
  (relate *red-giant-phase*       :evolves-into *supernova-event*
          :properties '((:note . "For massive stars")))
  (relate *planetary-nebula-phase* :evolves-into *stellar-remnant-phase*)
  (relate *supernova-event*       :evolves-into *stellar-remnant-phase*)

  ;; Remnant types
  (relate *white-dwarf*   :is-a *stellar-remnant-phase*
          :properties '((:note . "Low/intermediate mass endpoint")))
  (relate *neutron-star*  :is-a *stellar-remnant-phase*
          :properties '((:note . "Core-collapse SN remnant")))
  (relate *black-hole*    :is-a *stellar-remnant-phase*
          :properties '((:note . "Most massive endpoint")))

  ;; Pulsar is a neutron star
  (relate *pulsar*    :is-a *neutron-star*)
  (relate *magnetar*  :is-a *neutron-star*)

  ;; Cosmology
  (relate *big-bang*                     :evolves-into *cosmic-inflation*)
  (relate *cosmic-inflation*             :evolves-into *primordial-nucleosynthesis*)
  (relate *primordial-nucleosynthesis*   :evolves-into *cosmic-microwave-background*)
  (relate *cosmic-microwave-background*  :evolves-into *large-scale-structure*)
  (relate *hubble-law*                   :described-by *cosmic-expansion*)
  (relate *dark-energy*                  :governs *cosmic-expansion*)
  (relate *dark-matter*                  :governs *large-scale-structure*))

(defun relate-fluid-mechanics ()
  "Create edges within the fluid mechanics subdomain."
  ;; Reynolds number determines flow regime
  (relate *reynolds-number*  :governs *laminar-flow*)
  (relate *reynolds-number*  :governs *turbulent-flow*)

  ;; Laws govern fluid behavior
  (relate *bernoulli-equation*     :governs *aerodynamic-lift*)
  (relate *navier-stokes-equations* :governs *turbulent-flow*)
  (relate *navier-stokes-equations* :governs *laminar-flow*)
  (relate *continuity-equation*    :governs *incompressible-flow*)
  (relate *stokes-law*             :governs *laminar-flow*)
  (relate *poiseuille-law*         :governs *laminar-flow*)

  ;; Mach number governs compressible flow
  (relate *mach-number*     :governs *compressible-flow*)
  (relate *mach-number*     :governs *shock-wave*))

(defun relate-condensed-matter ()
  "Create edges within the condensed matter subdomain."
  ;; Band structure hierarchy
  (relate *conductor-band*     :is-a *band-gap*
          :properties '((:note . "Zero or negative band gap")))
  (relate *insulator-band*     :is-a *band-gap*
          :properties '((:note . "Large band gap > 3 eV")))
  (relate *semiconductor-band* :is-a *band-gap*
          :properties '((:note . "Small band gap 0.1-3 eV")))

  ;; Semiconductor doping
  (relate *n-type-semiconductor*  :is-a *intrinsic-semiconductor*)
  (relate *p-type-semiconductor*  :is-a *intrinsic-semiconductor*)
  (relate *pn-junction*           :has-part *n-type-semiconductor*)
  (relate *pn-junction*           :has-part *p-type-semiconductor*)

  ;; Superconductivity
  (relate *bcs-theory*           :describes *cooper-pair*)
  (relate *meissner-effect*      :described-by *bcs-theory*)
  (relate *type-i-superconductor*  :described-by *meissner-effect*)
  (relate *type-ii-superconductor* :described-by *meissner-effect*)

  ;; Magnetism
  (relate *ferromagnetic-material* :described-by *magnetic-field*)
  (relate *paramagnetic-material*  :described-by *magnetic-field*)
  (relate *diamagnetic-material*   :described-by *magnetic-field*)

  ;; Nanomaterials
  (relate *quantum-dot*    :described-by *quantum-superposition*)
  (relate *graphene*       :is-a *carbon-nanotube*
          :properties '((:note . "Unrolled nanotube; related 2D material"))))

;;; ===========================================================================
;;; Cross-subdomain edges (within physics)
;;; ===========================================================================

(defun relate-cross-physics ()
  "Create edges connecting physics subdomains to each other."
  ;; Mechanics ↔ Waves
  (relate *sound-wave*       :described-by *newtons-second-law*)
  (relate *simple-harmonic-motion* :analogous-in-physics *simple-harmonic-oscillation*)

  ;; Mechanics ↔ Thermodynamics
  (relate *thermal-energy*   :described-by *first-law-physics*)
  (relate *kinetic-energy*   :described-by *equipartition-theorem*)

  ;; Waves ↔ Optics
  (relate *visible-light*    :described-by *snells-law*)
  (relate *visible-light*    :described-by *thin-lens-equation*)

  ;; Waves ↔ Quantum
  (relate *de-broglie-wave*  :described-by *schrodinger-equation*)
  (relate *de-broglie-wave*  :described-by *uncertainty-principle*)

  ;; EM ↔ Optics
  (relate *electromagnetic-field* :governs *visible-light*)
  (relate *electromagnetic-field* :governs *radio-waves*)
  (relate *electromagnetic-field* :governs *gamma-rays*)

  ;; EM ↔ Quantum
  (relate *photoelectric-effect* :described-by *planck-constant*)

  ;; Quantum ↔ Nuclear
  (relate *quantum-tunneling*    :governs *alpha-decay*)
  (relate *pauli-exclusion-physics* :governs *nuclear-shell-model*)

  ;; Quantum ↔ Condensed Matter
  (relate *schrodinger-equation* :governs *bloch-theorem*)
  (relate *fermi-dirac-distribution* :governs *fermi-level*)
  (relate *bose-einstein-distribution* :governs *phonon*)

  ;; Relativity ↔ Nuclear
  (relate *mass-energy-equivalence* :governs *binding-energy*)
  (relate *mass-energy-equivalence* :governs *nuclear-fission*)
  (relate *mass-energy-equivalence* :governs *nuclear-fusion*)

  ;; Relativity ↔ Astrophysics
  (relate *general-relativity*  :governs *black-hole*)
  (relate *general-relativity*  :governs *neutron-star*)
  (relate *special-relativity*  :governs *cosmic-expansion*)

  ;; Thermodynamics ↔ Astrophysics
  (relate *stefan-boltzmann-law* :governs *main-sequence-star*)
  (relate *plancks-law*          :governs *cosmic-microwave-background*)
  (relate *nuclear-fusion*       :governs *main-sequence-star*)

  ;; Fluid mechanics ↔ Astrophysics
  (relate *navier-stokes-equations* :governs *molecular-cloud*)

  ;; EM ↔ Condensed Matter
  (relate *electric-resistance* :described-by *conductor-band*)
  (relate *diode*     :described-by *pn-junction*)
  (relate *transistor* :described-by *pn-junction*))

;;; ===========================================================================
;;; Cross-domain edges (physics ↔ chemistry)
;;; ===========================================================================

(defun relate-physics-to-chemistry ()
  "Create edges linking physics nodes to chemistry nodes."
  ;; Particles: physics forces mediated by chemistry-defined gauge bosons
  (relate *electromagnetic-force* :mediated-by whole-world.chemistry:*photon*)
  (relate *strong-nuclear-force*  :mediated-by whole-world.chemistry:*gluon*)
  (relate *weak-nuclear-force*    :mediated-by whole-world.chemistry:*w-plus-boson*)
  (relate *weak-nuclear-force*    :mediated-by whole-world.chemistry:*z-boson*)

  ;; Forces operate on chemistry particles
  (relate *strong-nuclear-force*    :operates-on whole-world.chemistry:*up-quark*)
  (relate *strong-nuclear-force*    :operates-on whole-world.chemistry:*down-quark*)
  (relate *electromagnetic-force*   :operates-on whole-world.chemistry:*electron*)
  (relate *electromagnetic-force*   :operates-on whole-world.chemistry:*proton*)
  (relate *weak-nuclear-force*      :operates-on whole-world.chemistry:*neutron*)

  ;; Physics thermodynamics ↔ chemistry thermodynamics
  (relate *first-law-physics*  :is-a whole-world.chemistry:*first-law*
          :properties '((:note . "Same law, physics perspective")))
  (relate *second-law-physics* :is-a whole-world.chemistry:*second-law*
          :properties '((:note . "Same law, physics perspective")))
  (relate *third-law-physics*  :is-a whole-world.chemistry:*third-law*
          :properties '((:note . "Same law, physics perspective")))

  ;; States of matter ↔ statistical mechanics
  (relate *maxwell-boltzmann-distribution* :governs whole-world.chemistry:*gas*)
  (relate *fermi-dirac-distribution*       :governs whole-world.chemistry:*solid*)
  (relate *bose-einstein-distribution*     :governs whole-world.chemistry:*bose-einstein-condensate*)

  ;; Crystal structures ↔ condensed matter
  (relate *bloch-theorem*      :governs whole-world.chemistry:*band-theory*)
  (relate *conductor-band*     :is-a whole-world.chemistry:*semiconductor-concept*)
  (relate *semiconductor-band* :is-a whole-world.chemistry:*semiconductor-concept*)

  ;; Chemical bonds ↔ electromagnetic force
  (relate whole-world.chemistry:*single-covalent-bond* :described-by *electromagnetic-force*)
  (relate whole-world.chemistry:*ionic-bond-node*      :described-by *electromagnetic-force*)
  (relate whole-world.chemistry:*metallic-bond-node*   :described-by *electromagnetic-force*)
  (relate whole-world.chemistry:*hydrogen-bond*        :described-by *electromagnetic-force*)

  ;; Electrochemistry ↔ electromagnetism
  (relate whole-world.chemistry:*galvanic-cell*    :described-by *electric-potential*)
  (relate whole-world.chemistry:*electrolytic-cell* :described-by *electric-current*)

  ;; Nuclear physics ↔ chemistry nuclear reactions
  (relate *nuclear-fission* :is-a whole-world.chemistry:*nuclear-fission-node*
          :properties '((:note . "Physics perspective on fission")))
  (relate *nuclear-fusion*  :is-a whole-world.chemistry:*nuclear-fusion-node*
          :properties '((:note . "Physics perspective on fusion")))
  (relate *alpha-decay*     :is-a whole-world.chemistry:*radioactive-decay-node*)
  (relate *beta-minus-decay* :is-a whole-world.chemistry:*radioactive-decay-node*)
  (relate *gamma-emission*  :is-a whole-world.chemistry:*radioactive-decay-node*)

  ;; Spectroscopy ↔ EM spectrum
  (relate whole-world.chemistry:*infrared-spectroscopy* :described-by *infrared-radiation*)
  (relate whole-world.chemistry:*uv-vis-spectroscopy*   :described-by *visible-light*)
  (relate whole-world.chemistry:*uv-vis-spectroscopy*   :described-by *ultraviolet-radiation*)
  (relate whole-world.chemistry:*x-ray-crystallography* :described-by *x-rays*)
  (relate whole-world.chemistry:*nmr-spectroscopy*      :described-by *radio-waves*)

  ;; Quantum mechanics ↔ chemistry principles
  (relate *pauli-exclusion-physics* :is-a whole-world.chemistry:*pauli-exclusion*
          :properties '((:note . "Same principle, physics perspective")))
  (relate *uncertainty-principle*   :is-a whole-world.chemistry:*heisenberg-uncertainty*
          :properties '((:note . "Same principle, physics perspective")))
  (relate *schrodinger-equation*   :governs whole-world.chemistry:*aufbau-principle*))

;;; ===========================================================================
;;; Convenience lookup functions
;;; ===========================================================================

(defvar *constants-by-symbol* (make-hash-table :test #'equal)
  "Map from constant symbol string to physical-constant node.")

(defun populate-constants-map ()
  "Populate the constants-by-symbol lookup map."
  (dolist (node (list *speed-of-light* *planck-constant* *reduced-planck-constant*
                      *gravitational-constant* *boltzmann-constant*
                      *elementary-charge* *avogadro-constant*
                      *vacuum-permittivity* *vacuum-permeability*
                      *electron-mass* *proton-mass* *neutron-mass*
                      *fine-structure-constant* *stefan-boltzmann-constant*
                      *coulomb-constant* *gas-constant*
                      *wien-displacement-constant* *rydberg-constant*
                      *bohr-radius* *bohr-magneton* *nuclear-magneton*
                      *planck-length* *planck-time* *planck-mass* *planck-temperature*))
    (when (constant-symbol node)
      (setf (gethash (constant-symbol node) *constants-by-symbol*) node))))

(defun find-constant-by-symbol (symbol-string)
  "Find a physical constant by its symbol string (e.g. \"c\", \"h\", \"G\")."
  (gethash symbol-string *constants-by-symbol*))

;;; ===========================================================================
;;; Master initialization functions
;;; ===========================================================================

(defun initialize-physics ()
  "Initialize the physics domain: define physics relations, register all nodes,
and create all edges. Must be called AFTER initialize-biology."
  ;; 1. Define physics-specific relation types
  (define-physics-relations)

  ;; 2. Register all physics nodes
  (register-all-constant-nodes)
  (register-all-unit-nodes)
  (register-all-mechanics-nodes)
  (register-all-wave-nodes)
  (register-all-thermodynamics-nodes)
  (register-all-em-nodes)
  (register-all-optics-nodes)
  (register-all-quantum-nodes)
  (register-all-nuclear-particle-nodes)
  (register-all-relativity-nodes)
  (register-all-astrophysics-nodes)
  (register-all-fluid-nodes)
  (register-all-condensed-matter-nodes)

  ;; 3. Create all intra-physics edges
  (relate-mechanics)
  (relate-waves)
  (relate-thermodynamics-physics)
  (relate-electromagnetism)
  (relate-optics)
  (relate-quantum)
  (relate-nuclear-particle)
  (relate-relativity)
  (relate-astrophysics)
  (relate-fluid-mechanics)
  (relate-condensed-matter)

  ;; 4. Cross-subdomain edges (within physics)
  (relate-cross-physics)

  ;; 5. Cross-domain edges (physics ↔ chemistry)
  (relate-physics-to-chemistry)

  ;; 6. Populate lookup maps
  (populate-constants-map)

  ;; Report
  (format t "~&Physics domain initialized: ~A~%" *ontology*)
  *ontology*)

