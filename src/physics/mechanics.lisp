;;;; mechanics.lisp — Classical mechanics: forces, energy, conservation laws, kinematics
;;;;
;;;; Newton's laws, types of forces, energy forms, conservation principles,
;;;; motion types, rotational mechanics, and simple machines.

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Newton's laws of motion
;;; ===========================================================================

(defnode *newtons-first-law* physical-law
  :name "Newton's first law (law of inertia)"
  :description "An object at rest stays at rest, and an object in motion stays in
uniform motion, unless acted upon by a net external force. Defines inertial frames."
  :formula "ΣF = 0 ⟹ a = 0")

(defnode *newtons-second-law* physical-law
  :name "Newton's second law"
  :description "The net force on an object equals its mass times its acceleration.
Foundation of classical dynamics."
  :formula "F = ma")

(defnode *newtons-third-law* physical-law
  :name "Newton's third law"
  :description "For every action there is an equal and opposite reaction.
Forces always come in pairs: FAB = −FBA."
  :formula "F₁₂ = −F₂₁")

(defnode *newtons-law-of-gravitation* physical-law
  :name "Newton's law of universal gravitation"
  :description "Every mass attracts every other mass with a force proportional to the
product of their masses and inversely proportional to the square of the distance."
  :formula "F = GMm/r²")

;;; ===========================================================================
;;; Types of forces
;;; ===========================================================================

;; Fundamental forces (defined here; detailed in nuclear-particle.lisp)
(defnode *gravitational-force* fundamental-force
  :name "Gravitational force"
  :description "The weakest fundamental force; acts on all massive particles.
Infinite range, always attractive. Mediated by the hypothetical graviton."
  :mediator "Graviton (hypothetical)"
  :relative-strength "6 × 10⁻³⁹"
  :effective-range "Infinite")

(defnode *electromagnetic-force* fundamental-force
  :name "Electromagnetic force"
  :description "Force between electrically charged particles. Infinite range;
can be attractive or repulsive. Mediated by the photon."
  :mediator "Photon"
  :relative-strength "1/137"
  :effective-range "Infinite")

(defnode *strong-nuclear-force* fundamental-force
  :name "Strong nuclear force"
  :description "The strongest fundamental force; binds quarks into hadrons and
nucleons into nuclei. Exhibits confinement and asymptotic freedom."
  :mediator "Gluon"
  :relative-strength "1"
  :effective-range "~10⁻¹⁵ m")

(defnode *weak-nuclear-force* fundamental-force
  :name "Weak nuclear force"
  :description "Responsible for beta decay and neutrino interactions.
The only force that changes quark flavor."
  :mediator "W±, Z⁰ bosons"
  :relative-strength "10⁻⁶"
  :effective-range "~10⁻¹⁸ m")

;; Contact forces
(defnode *friction-force* contact-force
  :name "Friction"
  :description "Force opposing relative motion between surfaces in contact.
Static friction ≤ μsN; kinetic friction = μkN.")

(defnode *normal-force* contact-force
  :name "Normal force"
  :description "Contact force perpendicular to a surface. Prevents objects from
passing through each other. A manifestation of EM repulsion at the atomic level.")

(defnode *tension-force* contact-force
  :name "Tension"
  :description "Pulling force transmitted through a string, rope, cable, or rod.
Always directed along the length of the connector.")

(defnode *spring-force* contact-force
  :name "Spring force (Hooke's law)"
  :description "Restoring force proportional to displacement from equilibrium.
F = −kx. Foundation of simple harmonic motion.")

(defnode *drag-force* contact-force
  :name "Drag force"
  :description "Resistive force opposing motion through a fluid.
At low speeds: F ∝ v (Stokes). At high speeds: F ∝ v² (turbulent).")

(defnode *buoyancy-force* non-contact-force
  :name "Buoyancy"
  :description "Upward force on an object immersed in a fluid, equal to the weight
of fluid displaced. Archimedes' principle: Fb = ρVg.")

;; Non-contact forces (beyond fundamental)
(defnode *centripetal-force* mechanical-concept
  :name "Centripetal force"
  :description "Net force directed toward the center of circular motion.
Fc = mv²/r = mω²r. Not a distinct force type but the resultant of other forces.")

(defnode *coriolis-force* mechanical-concept
  :name "Coriolis force"
  :description "Fictitious force in a rotating reference frame, perpendicular to velocity.
F = −2m(ω × v). Responsible for cyclonic weather patterns.")

;;; ===========================================================================
;;; Physical quantities in mechanics
;;; ===========================================================================

(defnode *velocity-quantity* physical-quantity
  :name "Velocity"
  :description "Rate of change of position. Vector quantity with magnitude (speed)
and direction."
  :symbol "v"
  :unit "m/s")

(defnode *acceleration-quantity* physical-quantity
  :name "Acceleration"
  :description "Rate of change of velocity. a = dv/dt = d²x/dt²."
  :symbol "a"
  :unit "m/s²")

(defnode *momentum-quantity* physical-quantity
  :name "Momentum"
  :description "Product of mass and velocity. p = mv. Conserved in isolated systems."
  :symbol "p"
  :unit "kg·m/s")

(defnode *angular-momentum-quantity* physical-quantity
  :name "Angular momentum"
  :description "Rotational analog of linear momentum. L = r × p = Iω."
  :symbol "L"
  :unit "kg·m²/s")

(defnode *torque-quantity* physical-quantity
  :name "Torque"
  :description "Rotational analog of force. τ = r × F = Iα. Causes angular acceleration."
  :symbol "τ"
  :unit "N·m")

(defnode *impulse-quantity* physical-quantity
  :name "Impulse"
  :description "Change in momentum. J = FΔt = Δp."
  :symbol "J"
  :unit "N·s")

(defnode *moment-of-inertia-quantity* physical-quantity
  :name "Moment of inertia"
  :description "Rotational analog of mass; resistance to angular acceleration. I = Σmr²."
  :symbol "I"
  :unit "kg·m²")

(defnode *work-quantity* physical-quantity
  :name "Work"
  :description "Energy transferred by a force acting over a displacement. W = F·d cos θ."
  :symbol "W"
  :unit "J")

(defnode *power-quantity* physical-quantity
  :name "Power"
  :description "Rate of doing work or transferring energy. P = dW/dt = Fv."
  :symbol "P"
  :unit "W")

;;; ===========================================================================
;;; Types of energy
;;; ===========================================================================

(defnode *kinetic-energy* energy-type
  :name "Kinetic energy"
  :description "Energy of motion. KE = ½mv². Translational, rotational, and vibrational forms.")

(defnode *gravitational-potential-energy* energy-type
  :name "Gravitational potential energy"
  :description "Energy due to position in a gravitational field. Near Earth: PE = mgh.
General: PE = −GMm/r.")

(defnode *elastic-potential-energy* energy-type
  :name "Elastic potential energy"
  :description "Energy stored in a deformed elastic material. For a spring: PE = ½kx².")

(defnode *thermal-energy* energy-type
  :name "Thermal energy"
  :description "Internal energy associated with random molecular motion.
Related to temperature via the equipartition theorem.")

(defnode *chemical-energy* energy-type
  :name "Chemical energy"
  :description "Energy stored in chemical bonds. Released or absorbed during chemical reactions.")

(defnode *nuclear-energy* energy-type
  :name "Nuclear energy"
  :description "Energy stored in atomic nuclei. Released in fission (splitting) or fusion (combining).
E = Δmc². Much larger than chemical energy per unit mass.")

(defnode *electrical-energy* energy-type
  :name "Electrical energy"
  :description "Energy associated with electric charges and currents.
E = qV = ½CV² = ½LI².")

(defnode *radiant-energy* energy-type
  :name "Radiant energy"
  :description "Energy carried by electromagnetic waves. E = hν per photon.")

;;; ===========================================================================
;;; Conservation laws
;;; ===========================================================================

(defnode *conservation-of-energy* conservation-law
  :name "Conservation of energy"
  :description "Total energy of an isolated system remains constant. Energy can change form
but cannot be created or destroyed. First law of thermodynamics."
  :formula "ΔE_total = 0")

(defnode *conservation-of-momentum* conservation-law
  :name "Conservation of linear momentum"
  :description "Total momentum of an isolated system remains constant.
Σpi = constant when ΣF_ext = 0."
  :formula "Σp = constant")

(defnode *conservation-of-angular-momentum* conservation-law
  :name "Conservation of angular momentum"
  :description "Total angular momentum of an isolated system remains constant.
Explains ice skater spin, planetary orbits, gyroscopic stability."
  :formula "ΣL = constant when Στ_ext = 0")

(defnode *conservation-of-charge* conservation-law
  :name "Conservation of electric charge"
  :description "Net electric charge in an isolated system is constant.
Charge is neither created nor destroyed, only transferred."
  :formula "ΔQ_total = 0")

;;; ===========================================================================
;;; Types of motion
;;; ===========================================================================

(defnode *linear-motion* motion-type
  :name "Linear (translational) motion"
  :description "Motion along a straight line. Described by kinematics equations:
v = v₀ + at, x = x₀ + v₀t + ½at².")

(defnode *projectile-motion* motion-type
  :name "Projectile motion"
  :description "Motion under gravity with initial horizontal velocity.
Parabolic trajectory; horizontal and vertical components independent.")

(defnode *circular-motion* motion-type
  :name "Circular motion"
  :description "Motion along a circular path. Requires centripetal acceleration ac = v²/r.
Uniform: constant speed. Non-uniform: speed changes.")

(defnode *simple-harmonic-motion* motion-type
  :name "Simple harmonic motion"
  :description "Oscillatory motion with restoring force proportional to displacement.
x = A cos(ωt + φ). Period T = 2π/ω = 2π√(m/k).")

(defnode *rotational-motion* motion-type
  :name "Rotational motion"
  :description "Motion about an axis. Described by angular displacement θ, angular velocity ω,
and angular acceleration α. Governed by τ = Iα.")

;;; ===========================================================================
;;; Simple machines
;;; ===========================================================================

(defnode *lever* simple-machine
  :name "Lever"
  :description "A rigid bar pivoting on a fulcrum. Three classes depending on
fulcrum, effort, and load positions. Mechanical advantage = effort arm / load arm.")

(defnode *pulley* simple-machine
  :name "Pulley"
  :description "A wheel on an axle with a rope. Fixed pulley changes direction;
movable pulley provides mechanical advantage. Compound pulleys multiply force.")

(defnode *inclined-plane* simple-machine
  :name "Inclined plane"
  :description "A flat surface tilted at an angle. Reduces force needed to raise an
object. MA = length / height = 1/sin θ.")

(defnode *wheel-and-axle* simple-machine
  :name "Wheel and axle"
  :description "A large wheel rigidly attached to a smaller axle.
MA = wheel radius / axle radius.")

(defnode *wedge* simple-machine
  :name "Wedge"
  :description "Two inclined planes joined back to back. Converts force applied to
the blunt end into splitting force. Examples: axe, knife, nail.")

(defnode *screw* simple-machine
  :name "Screw"
  :description "An inclined plane wrapped around a cylinder. Converts rotational force
to linear force. MA = 2πr / pitch.")

;;; ===========================================================================
;;; Key mechanical equations / principles
;;; ===========================================================================

(defnode *work-energy-theorem* physical-law
  :name "Work-energy theorem"
  :description "The net work done on an object equals its change in kinetic energy.
W_net = ΔKE = ½mv² − ½mv₀²."
  :formula "W_net = ΔKE")

(defnode *impulse-momentum-theorem* physical-law
  :name "Impulse-momentum theorem"
  :description "The impulse acting on an object equals the change in its momentum.
J = ∫F dt = Δp."
  :formula "J = Δp")

(defnode *keplers-first-law* physical-law
  :name "Kepler's first law"
  :description "Planets orbit the Sun in ellipses with the Sun at one focus."
  :formula "r = a(1−e²)/(1+e cos θ)")

(defnode *keplers-second-law* physical-law
  :name "Kepler's second law"
  :description "A line from planet to Sun sweeps equal areas in equal times.
Consequence of conservation of angular momentum."
  :formula "dA/dt = L/(2m) = constant")

(defnode *keplers-third-law* physical-law
  :name "Kepler's third law"
  :description "The square of the orbital period is proportional to the cube of
the semi-major axis."
  :formula "T² = (4π²/GM)a³")
