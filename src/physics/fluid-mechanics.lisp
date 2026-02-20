;;;; fluid-mechanics.lisp — Fluid statics, fluid dynamics, Bernoulli,
;;;;   viscosity, turbulence, aerodynamics

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Fluid properties
;;; ===========================================================================

(defnode *viscosity-property* fluid-property
  :name "Viscosity"
  :description "Resistance of a fluid to shear deformation. Dynamic viscosity μ (Pa·s).
Kinematic viscosity ν = μ/ρ (m²/s). Water at 20°C: μ ≈ 10⁻³ Pa·s.
Newtonian fluids: constant μ. Non-Newtonian: μ depends on shear rate.")

(defnode *density-property* fluid-property
  :name "Fluid density"
  :description "Mass per unit volume ρ = m/V. Water: 1000 kg/m³. Air at STP: 1.225 kg/m³.
Compressible fluids: ρ varies with pressure (gases). Incompressible: ρ ≈ constant (liquids).")

(defnode *pressure-property* fluid-property
  :name "Pressure"
  :description "Force per unit area. P = F/A. Scalar quantity; acts equally in all directions
(Pascal's law). Atmospheric: 101.325 kPa. Hydrostatic: P = ρgh.")

(defnode *surface-tension-property* fluid-property
  :name "Surface tension"
  :description "Energy per unit area at a fluid interface. Caused by cohesive intermolecular
forces. Water: 72.8 mN/m at 20°C. Responsible for capillary action, meniscus, droplet shape.")

(defnode *buoyancy-property* fluid-property
  :name "Buoyancy"
  :description "Upward force on a body immersed in fluid. Archimedes' principle:
Fb = ρ_fluid · V_displaced · g. Object floats when Fb ≥ weight.")

;;; ===========================================================================
;;; Fluid flow types
;;; ===========================================================================

(defnode *laminar-flow* fluid-flow-type
  :name "Laminar flow"
  :description "Smooth, orderly fluid motion in parallel layers. No mixing between layers.
Occurs at low Reynolds numbers (Re < ~2300 for pipe flow). Velocity profile: parabolic.")

(defnode *turbulent-flow* fluid-flow-type
  :name "Turbulent flow"
  :description "Chaotic, irregular fluid motion with eddies and mixing. Occurs at high Reynolds
numbers (Re > ~4000 for pipe flow). Enhanced mixing and heat transfer. Energy cascade.")

(defnode *steady-flow* fluid-flow-type
  :name "Steady flow"
  :description "Flow properties at any point do not change with time. ∂/∂t = 0.
Streamlines are fixed. Most engineering analysis assumes steady flow.")

(defnode *unsteady-flow* fluid-flow-type
  :name "Unsteady flow"
  :description "Flow properties at a point change with time. Transient phenomena:
startup, oscillation, turbulence.")

(defnode *compressible-flow* fluid-flow-type
  :name "Compressible flow"
  :description "Flow where density changes are significant. Mach number > ~0.3.
Shock waves, expansion fans. Relevant for high-speed aerodynamics and gas dynamics.")

(defnode *incompressible-flow* fluid-flow-type
  :name "Incompressible flow"
  :description "Flow where density is approximately constant. Good approximation for liquids
and gases at low Mach number (< 0.3). Simplifies Navier-Stokes equations.")

(defnode *potential-flow* fluid-flow-type
  :name "Potential (irrotational) flow"
  :description "Inviscid, irrotational flow where velocity derives from a scalar potential.
∇ × v = 0. Laplace's equation: ∇²φ = 0. Good approximation away from boundaries.")

;;; ===========================================================================
;;; Fluid dynamics laws and equations
;;; ===========================================================================

(defnode *bernoulli-equation* fluid-dynamics-law
  :name "Bernoulli's equation"
  :description "Conservation of energy along a streamline for steady, incompressible,
inviscid flow. Higher velocity → lower pressure (Venturi effect)."
  :formula "P + ½ρv² + ρgh = constant")

(defnode *navier-stokes-equations* fluid-dynamics-law
  :name "Navier-Stokes equations"
  :description "Fundamental equations of fluid dynamics. Newton's second law for fluids
with viscosity. Nonlinear PDEs. Existence and smoothness of solutions in 3D is a
Millennium Prize Problem."
  :formula "ρ(∂v/∂t + v·∇v) = −∇P + μ∇²v + ρg")

(defnode *continuity-equation* fluid-dynamics-law
  :name "Continuity equation"
  :description "Conservation of mass for fluid flow. For incompressible flow:
A₁v₁ = A₂v₂ (pipe flow). Narrower → faster."
  :formula "∂ρ/∂t + ∇·(ρv) = 0")

(defnode *pascals-law* fluid-dynamics-law
  :name "Pascal's law"
  :description "Pressure applied to a confined fluid is transmitted equally in all
directions. Basis of hydraulic systems: F₂/F₁ = A₂/A₁."
  :formula "ΔP = F/A (transmitted equally)")

(defnode *archimedes-principle* fluid-dynamics-law
  :name "Archimedes' principle"
  :description "Buoyant force on a submerged or floating body equals the weight
of fluid displaced."
  :formula "Fb = ρ_fluid · V_displaced · g")

(defnode *stokes-law* fluid-dynamics-law
  :name "Stokes' law"
  :description "Drag force on a small sphere moving through viscous fluid at low Reynolds number."
  :formula "Fd = 6πμrv")

(defnode *poiseuille-law* fluid-dynamics-law
  :name "Hagen-Poiseuille law"
  :description "Volumetric flow rate of a Newtonian fluid through a pipe under laminar flow.
Flow rate ∝ r⁴ (radius has a huge effect)."
  :formula "Q = πr⁴ΔP / (8μL)")

;;; ===========================================================================
;;; Fluid mechanics concepts
;;; ===========================================================================

(defnode *reynolds-number* fluid-concept
  :name "Reynolds number"
  :description "Dimensionless number predicting flow regime. Re = ρvL/μ = vL/ν.
Low Re: laminar. High Re: turbulent. Critical Re ≈ 2300 for pipe flow.")

(defnode *mach-number* fluid-concept
  :name "Mach number"
  :description "Ratio of flow speed to local speed of sound. Ma = v/c_sound.
Subsonic: Ma < 1. Transonic: Ma ≈ 1. Supersonic: Ma > 1. Hypersonic: Ma > 5.")

(defnode *boundary-layer* fluid-concept
  :name "Boundary layer"
  :description "Thin layer near a solid surface where viscous effects dominate.
Velocity varies from zero (no-slip condition) to free-stream value.
Laminar or turbulent. Thickness grows with distance.")

(defnode *vortex* fluid-concept
  :name "Vortex"
  :description "Rotating fluid flow. Free vortex: v ∝ 1/r. Forced vortex: v ∝ r.
Vorticity ω = ∇ × v. Kelvin circulation theorem: circulation conserved.")

(defnode *cavitation* fluid-concept
  :name "Cavitation"
  :description "Formation and collapse of vapor bubbles in a liquid due to local pressure
drops below vapor pressure. Causes erosion, noise, and vibration in pumps and propellers.")

(defnode *shock-wave* fluid-concept
  :name "Shock wave"
  :description "Thin region of abrupt pressure, temperature, and density increase in
supersonic flow. Irreversible compression. Normal and oblique shocks. Sonic boom.")

(defnode *aerodynamic-lift* fluid-concept
  :name "Aerodynamic lift"
  :description "Force perpendicular to relative airflow on an airfoil. Explained by
pressure difference (Bernoulli) and flow turning (Newton's third law).
L = ½ρv²SCL. Depends on angle of attack.")

(defnode *aerodynamic-drag* fluid-concept
  :name "Aerodynamic drag"
  :description "Force opposing motion through a fluid. D = ½ρv²SCD.
Components: pressure (form) drag and skin friction drag. Minimized by streamlining.")
