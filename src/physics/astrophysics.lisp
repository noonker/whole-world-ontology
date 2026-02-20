;;;; astrophysics.lisp — Stellar objects, stellar evolution, HR diagram,
;;;;   cosmology, Big Bang, dark matter/energy

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Stellar spectral classes (OBAFGKM)
;;; ===========================================================================

(defnode *spectral-class-o* spectral-class
  :name "Spectral class O"
  :description "Hottest, most luminous main-sequence stars. Blue. Rare; short-lived.
Strong He II, N III lines. Examples: Naos, Theta Muscae."
  :temperature-range "≥ 30,000 K"
  :color "Blue")

(defnode *spectral-class-b* spectral-class
  :name "Spectral class B"
  :description "Hot, luminous blue-white stars. He I lines prominent.
Examples: Rigel, Spica."
  :temperature-range "10,000 – 30,000 K"
  :color "Blue-white")

(defnode *spectral-class-a* spectral-class
  :name "Spectral class A"
  :description "White stars with strong hydrogen Balmer lines.
Examples: Sirius, Vega, Altair."
  :temperature-range "7,500 – 10,000 K"
  :color "White")

(defnode *spectral-class-f* spectral-class
  :name "Spectral class F"
  :description "Yellow-white stars. Ca II lines strengthening.
Examples: Canopus, Procyon."
  :temperature-range "6,000 – 7,500 K"
  :color "Yellow-white")

(defnode *spectral-class-g* spectral-class
  :name "Spectral class G"
  :description "Yellow stars like our Sun. Strong Ca II, weak H lines, many metal lines.
Examples: Sun, Alpha Centauri A."
  :temperature-range "5,200 – 6,000 K"
  :color "Yellow")

(defnode *spectral-class-k* spectral-class
  :name "Spectral class K"
  :description "Orange stars. Strong metal absorption lines, weak H lines.
Examples: Arcturus, Aldebaran."
  :temperature-range "3,700 – 5,200 K"
  :color "Orange")

(defnode *spectral-class-m* spectral-class
  :name "Spectral class M"
  :description "Coolest main-sequence stars. Red. TiO molecular bands.
Most common type (75% of stars). Examples: Proxima Centauri, Betelgeuse."
  :temperature-range "2,400 – 3,700 K"
  :color "Red")

;;; ===========================================================================
;;; Star types
;;; ===========================================================================

(defnode *main-sequence-star* star-type
  :name "Main-sequence star"
  :description "Star fusing hydrogen to helium in its core. Occupies the main sequence
on the HR diagram. Lifetime depends on mass: massive stars live millions of years,
low-mass stars live trillions. ~90% of stars are on the main sequence.")

(defnode *red-giant* star-type
  :name "Red giant"
  :description "Evolved star that has exhausted core hydrogen. Shell hydrogen burning;
expanded and cooled envelope. Luminosity 100-1000× Sun. Radius up to ~1 AU.")

(defnode *red-supergiant* star-type
  :name "Red supergiant"
  :description "Massive evolved star. Radii up to ~1500 R☉ (Betelgeuse, UY Scuti).
End-stage of massive stellar evolution before supernova.")

(defnode *white-dwarf* compact-object
  :name "White dwarf"
  :description "Stellar remnant supported by electron degeneracy pressure.
Mass ≤ 1.4 M☉ (Chandrasekhar limit). Earth-sized. Gradually cools.
Final state of low/intermediate-mass stars.")

(defnode *neutron-star* compact-object
  :name "Neutron star"
  :description "Ultra-dense remnant supported by neutron degeneracy pressure.
Mass 1.4-2.1 M☉, radius ~10 km. Density ~10¹⁷ kg/m³. Formed in core-collapse supernovae.")

(defnode *pulsar* star-type
  :name "Pulsar"
  :description "Rapidly rotating neutron star with beamed electromagnetic radiation.
Period: milliseconds to seconds. Extremely precise clocks.
Discovered by Jocelyn Bell Burnell (1967).")

(defnode *magnetar* star-type
  :name "Magnetar"
  :description "Neutron star with extremely strong magnetic field (10⁹-10¹¹ T).
Source of soft gamma repeaters and anomalous X-ray pulsars.")

(defnode *black-hole* compact-object
  :name "Black hole"
  :description "Region of spacetime where gravity is so strong that nothing can escape.
Defined by event horizon at Schwarzschild radius rs = 2GM/c².
Stellar BH: 3-100 M☉. Supermassive BH: 10⁶-10¹⁰ M☉ (galactic centers).")

(defnode *binary-star-system* star-type
  :name "Binary star system"
  :description "Two stars orbiting their common center of mass. Visual, spectroscopic,
eclipsing, or astrometric binaries. >50% of stars are in binary/multiple systems.
Important for mass determination.")

;;; ===========================================================================
;;; Stellar evolution stages
;;; ===========================================================================

(defnode *molecular-cloud* stellar-evolution-stage
  :name "Molecular cloud"
  :description "Dense region of gas and dust (mainly H₂) where stars form.
Temperature ~10 K, density ~10³ cm⁻³. Giant molecular clouds: 10⁵ M☉."
  :stage-order 1)

(defnode *protostar* stellar-evolution-stage
  :name "Protostar"
  :description "Collapsing cloud core before nuclear fusion begins. Accreting material from
surrounding envelope. T Tauri phase (low-mass). Duration: ~100,000 years."
  :stage-order 2)

(defnode *main-sequence-phase* stellar-evolution-stage
  :name "Main-sequence phase"
  :description "Longest phase of stellar evolution. Core hydrogen fusion: 4H → He.
Duration: ~10 Myr (O stars) to ~10 Tyr (M dwarfs). Sun: ~10 Gyr."
  :stage-order 3)

(defnode *red-giant-phase* stellar-evolution-stage
  :name "Red giant phase"
  :description "Post-main-sequence expansion. Shell H burning, then core He burning
(helium flash for low-mass stars). Thermal pulses on AGB."
  :stage-order 4)

(defnode *planetary-nebula-phase* stellar-evolution-stage
  :name "Planetary nebula"
  :description "Ionized shell of gas ejected by a dying low/intermediate-mass star.
Central star becomes a white dwarf. Beautiful but short-lived (~10,000 years)."
  :stage-order 5)

(defnode *supernova-event* stellar-evolution-stage
  :name "Supernova"
  :description "Explosive death of a massive star (Type II: core collapse) or white dwarf
(Type Ia: thermonuclear). Briefly outshines entire galaxy. Disperses heavy elements.
Produces neutron stars or black holes."
  :stage-order 5)

(defnode *stellar-remnant-phase* stellar-evolution-stage
  :name "Stellar remnant"
  :description "Final state after stellar evolution: white dwarf (low mass),
neutron star (intermediate mass), or black hole (high mass)."
  :stage-order 6)

;;; ===========================================================================
;;; Planet types
;;; ===========================================================================

(defnode *terrestrial-planet* planet-type
  :name "Terrestrial planet"
  :description "Rocky planet with solid surface. Composed of silicates and metals.
Solar system: Mercury, Venus, Earth, Mars. Relatively small, high density.")

(defnode *gas-giant* planet-type
  :name "Gas giant"
  :description "Massive planet primarily composed of hydrogen and helium.
No well-defined solid surface. Jupiter and Saturn. Bands, storms, ring systems.")

(defnode *ice-giant* planet-type
  :name "Ice giant"
  :description "Giant planet with significant volatile content (water, ammonia, methane)
surrounding a rocky core. Uranus and Neptune.")

(defnode *dwarf-planet* planet-type
  :name "Dwarf planet"
  :description "Orbits the Sun, massive enough to be round, but has not cleared its orbit.
Pluto, Eris, Ceres, Makemake, Haumea.")

(defnode *exoplanet-hot-jupiter* planet-type
  :name "Hot Jupiter"
  :description "Gas giant orbiting very close to its host star. Orbital period < 10 days.
Tidally locked. High atmospheric temperatures. First exoplanet type discovered.")

;;; ===========================================================================
;;; Galaxy types
;;; ===========================================================================

(defnode *spiral-galaxy* galaxy-type
  :name "Spiral galaxy"
  :description "Galaxy with a flat rotating disk of stars, gas, and dust with spiral arms.
Central bulge and dark matter halo. Milky Way, Andromeda. Sa to Sc classification.")

(defnode *elliptical-galaxy* galaxy-type
  :name "Elliptical galaxy"
  :description "Galaxy with smooth, featureless ellipsoidal shape. Little gas or dust;
mostly old stars. E0 (spherical) to E7 (elongated). Often found in galaxy cluster centers.")

(defnode *irregular-galaxy* galaxy-type
  :name "Irregular galaxy"
  :description "Galaxy without a regular shape. Active star formation.
Large and Small Magellanic Clouds. Often result of gravitational interactions.")

(defnode *lenticular-galaxy* galaxy-type
  :name "Lenticular galaxy"
  :description "Galaxy intermediate between spiral and elliptical. Disk structure but
no spiral arms. Little ongoing star formation. S0 classification.")

;;; ===========================================================================
;;; Nebula types
;;; ===========================================================================

(defnode *emission-nebula* nebula-type
  :name "Emission nebula"
  :description "Cloud of ionized gas emitting light. Energized by UV from nearby hot stars.
H II regions. Examples: Orion Nebula, Eagle Nebula.")

(defnode *reflection-nebula* nebula-type
  :name "Reflection nebula"
  :description "Cloud reflecting light from nearby stars. Appears blue (Rayleigh scattering).
Often near emission nebulae.")

(defnode *planetary-nebula* nebula-type
  :name "Planetary nebula"
  :description "Expanding shell of ionized gas ejected by a dying intermediate-mass star.
Central white dwarf remnant. Ring Nebula, Cat's Eye Nebula. Nothing to do with planets.")

(defnode *supernova-remnant* nebula-type
  :name "Supernova remnant"
  :description "Expanding shell of gas from a supernova explosion. Enriches ISM with heavy
elements. Crab Nebula (SNR from 1054 CE supernova). Vela remnant.")

;;; ===========================================================================
;;; Cosmological concepts
;;; ===========================================================================

(defnode *big-bang* cosmological-concept
  :name "Big Bang"
  :description "The origin event of the observable universe ~13.8 billion years ago.
Not an explosion in space, but an expansion of space itself. Evidence: CMB,
Hubble expansion, primordial nucleosynthesis, large-scale structure.")

(defnode *cosmic-inflation* cosmological-concept
  :name "Cosmic inflation"
  :description "Hypothetical exponential expansion of the very early universe (~10⁻³⁶ s to ~10⁻³² s).
Solves the horizon, flatness, and magnetic monopole problems. Predicts nearly
scale-invariant perturbations and gravitational waves.")

(defnode *cosmic-microwave-background* cosmological-concept
  :name "Cosmic microwave background"
  :description "Thermal radiation filling the universe from ~380,000 years after the Big Bang.
Temperature: 2.7255 K. Nearly perfect blackbody. Tiny anisotropies (10⁻⁵) seed
cosmic structure. Discovered by Penzias & Wilson (1965).")

(defnode *hubble-law* physical-law
  :name "Hubble-Lemaître law"
  :description "Recession velocity of galaxies is proportional to their distance.
v = H₀d. H₀ ≈ 70 km/s/Mpc. Evidence for expanding universe."
  :formula "v = H₀d")

(defnode *dark-matter* cosmological-concept
  :name "Dark matter"
  :description "Non-luminous matter comprising ~27% of the universe's mass-energy.
Detected through gravitational effects: galaxy rotation curves, gravitational lensing,
CMB anisotropies, large-scale structure. Nature unknown; candidates: WIMPs, axions.")

(defnode *dark-energy* cosmological-concept
  :name "Dark energy"
  :description "Mysterious form of energy comprising ~68% of the universe's mass-energy.
Drives accelerated expansion of the universe. Discovered via Type Ia supernovae (1998).
Consistent with cosmological constant Λ, but nature unknown.")

(defnode *primordial-nucleosynthesis* cosmological-concept
  :name "Big Bang nucleosynthesis"
  :description "Formation of light nuclei (H, He-4, D, He-3, Li-7) in the first ~3 minutes
after the Big Bang. Predicts ~75% H, ~25% He by mass. Observed abundances match
predictions; strong evidence for Big Bang model.")

(defnode *large-scale-structure* cosmological-concept
  :name "Large-scale structure"
  :description "The distribution of galaxies on cosmic scales forms a web-like pattern:
filaments, walls, clusters, and voids. Grew from tiny density fluctuations
(visible in CMB) through gravitational instability.")

(defnode *cosmic-expansion* cosmological-concept
  :name "Expansion of the universe"
  :description "Space itself is expanding, carrying galaxies apart. Rate characterized by
Hubble parameter H(t). Currently accelerating due to dark energy.
Scale factor a(t) describes the expansion.")

(defnode *olbers-paradox* cosmological-concept
  :name "Olbers' paradox"
  :description "Why is the night sky dark if the universe has infinitely many stars?
Resolved by: finite age of universe (light hasn't reached us), expansion (redshift),
and finite stellar lifetimes.")
