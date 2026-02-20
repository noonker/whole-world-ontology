;;;; relativity.lisp — Special relativity, general relativity, spacetime,
;;;;   Lorentz transformations, gravitational waves

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Special relativity concepts
;;; ===========================================================================

(defnode *special-relativity* relativity-concept
  :name "Special relativity"
  :description "Einstein's theory (1905) for inertial reference frames.
Two postulates: (1) laws of physics are the same in all inertial frames,
(2) the speed of light is constant in all inertial frames.
Consequences: time dilation, length contraction, mass-energy equivalence.")

(defnode *general-relativity* relativity-concept
  :name "General relativity"
  :description "Einstein's theory (1915) of gravitation. Gravity is the curvature of
spacetime caused by mass-energy. Reduces to Newtonian gravity in weak-field limit.
Predicts black holes, gravitational waves, gravitational lensing, frame dragging.")

(defnode *lorentz-transformation* relativity-concept
  :name "Lorentz transformation"
  :description "Coordinate transformation between inertial frames in special relativity.
x' = γ(x − vt), t' = γ(t − vx/c²), where γ = 1/√(1 − v²/c²).
Reduces to Galilean transformation when v << c.")

(defnode *lorentz-factor* relativity-concept
  :name "Lorentz factor"
  :description "γ = 1/√(1 − v²/c²). Determines magnitude of relativistic effects.
γ → 1 as v → 0 (classical limit). γ → ∞ as v → c.")

;;; ===========================================================================
;;; Relativistic effects
;;; ===========================================================================

(defnode *time-dilation* relativistic-effect
  :name "Time dilation"
  :description "Moving clocks run slower. Δt' = γΔt₀.
Confirmed by muon decay, GPS satellites, Hafele-Keating experiment.
Twin paradox: the traveling twin ages less.")

(defnode *length-contraction* relativistic-effect
  :name "Length contraction"
  :description "Objects moving relative to an observer are shortened in the direction
of motion. L = L₀/γ. Only along the direction of motion.")

(defnode *mass-energy-equivalence* relativistic-effect
  :name "Mass-energy equivalence"
  :description "Mass and energy are interchangeable. Rest energy E₀ = mc².
Total energy E = γmc². Kinetic energy KE = (γ−1)mc².
Basis of nuclear energy, particle physics.")

(defnode *relativistic-momentum* relativity-concept
  :name "Relativistic momentum"
  :description "p = γmv. Approaches infinity as v → c; no massive object can reach c.
For massless particles (photons): p = E/c = h/λ.")

(defnode *relativistic-doppler-effect* relativistic-effect
  :name "Relativistic Doppler effect"
  :description "Change in frequency of light due to relative motion between source and
observer. Includes transverse Doppler effect (time dilation component).
f_obs = f_src √((1 − β)/(1 + β)) (receding source).")

(defnode *relativistic-kinetic-energy* relativity-concept
  :name "Relativistic kinetic energy"
  :description "KE = (γ − 1)mc². Reduces to ½mv² when v << c (Taylor expansion).")

;;; ===========================================================================
;;; Spacetime concepts
;;; ===========================================================================

(defnode *spacetime* spacetime-concept
  :name "Spacetime"
  :description "Four-dimensional manifold combining three spatial dimensions with time.
Special relativity: flat Minkowski spacetime. General relativity: curved by mass-energy.
Spacetime interval ds² = −c²dt² + dx² + dy² + dz² is invariant.")

(defnode *light-cone* spacetime-concept
  :name "Light cone"
  :description "The set of all points in spacetime connected to an event by light signals.
Future light cone: causal future. Past light cone: causal past.
Events outside the light cone are spacelike-separated (no causal connection).")

(defnode *worldline* spacetime-concept
  :name "Worldline"
  :description "The path of an object through spacetime. Massive objects: timelike worldlines
(always inside the light cone). Light: null worldlines (on the light cone).
Free particles follow geodesics.")

(defnode *minkowski-spacetime* spacetime-concept
  :name "Minkowski spacetime"
  :description "The flat (non-curved) spacetime of special relativity.
Metric: ds² = −c²dt² + dx² + dy² + dz². Named after Hermann Minkowski.")

(defnode *metric-tensor* spacetime-concept
  :name "Metric tensor"
  :description "The fundamental object of (semi-)Riemannian geometry describing the
geometry of spacetime. In GR: gμν determines distances, angles, and curvature.
Einstein field equations relate gμν to the stress-energy tensor.")

(defnode *geodesic* spacetime-concept
  :name "Geodesic"
  :description "The straightest possible path in curved spacetime. Free-falling objects
follow geodesics. In flat spacetime: straight lines. In GR: curved paths near masses.")

;;; ===========================================================================
;;; General relativity concepts
;;; ===========================================================================

(defnode *equivalence-principle* gr-concept
  :name "Equivalence principle"
  :description "Local effects of gravity are indistinguishable from acceleration.
Weak: gravitational and inertial mass are equal. Einstein: all laws of physics are
the same in freely falling frames. Cornerstone of general relativity.")

(defnode *spacetime-curvature* gr-concept
  :name "Spacetime curvature"
  :description "Mass-energy curves spacetime. Objects follow geodesics in curved spacetime,
which appear as gravitational attraction. Riemann curvature tensor quantifies curvature.")

(defnode *einstein-field-equations* physical-law
  :name "Einstein field equations"
  :description "The fundamental equations of general relativity relating spacetime curvature
(geometry) to mass-energy content (matter). 10 coupled nonlinear PDEs."
  :formula "Gμν + Λgμν = (8πG/c⁴) Tμν")

(defnode *schwarzschild-metric* gr-concept
  :name "Schwarzschild metric"
  :description "Exact solution of Einstein's equations for a spherically symmetric,
non-rotating mass. Describes spacetime outside stars and non-rotating black holes.
Schwarzschild radius: rs = 2GM/c².")

(defnode *frame-dragging* gr-concept
  :name "Frame dragging (Lense-Thirring effect)"
  :description "A rotating mass drags spacetime around it. Nearby objects are pulled
in the direction of rotation. Confirmed by Gravity Probe B (2011).")

(defnode *gravitational-lensing* gr-concept
  :name "Gravitational lensing"
  :description "Bending of light by gravity. Massive objects act as lenses, bending and
magnifying light from background sources. Strong lensing: Einstein rings and arcs.
Weak lensing: statistical distortion of galaxy shapes. Used to map dark matter.")

(defnode *gravitational-waves* gr-concept
  :name "Gravitational waves"
  :description "Ripples in spacetime produced by accelerating masses. Travel at c.
Detected by LIGO (2015) from merging black holes. Strain: h ~ 10⁻²¹.
Quadrupole radiation: requires asymmetric mass distribution.")

(defnode *gravitational-redshift* gr-concept
  :name "Gravitational redshift"
  :description "Light climbing out of a gravitational well loses energy, shifting to
longer wavelengths. Δf/f = −ΔΦ/c². Confirmed by Pound-Rebka experiment (1959).
Important for GPS accuracy.")

(defnode *cosmological-constant* gr-concept
  :name "Cosmological constant"
  :description "Λ term in Einstein's field equations representing the energy density
of the vacuum. Originally introduced to allow a static universe; now associated with
dark energy driving accelerated expansion.")
