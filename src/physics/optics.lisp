;;;; optics.lisp — Geometric optics, wave optics, optical instruments, laser physics

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Optical phenomena
;;; ===========================================================================

(defnode *specular-reflection* optical-phenomenon
  :name "Specular reflection"
  :description "Mirror-like reflection from a smooth surface.
Angle of incidence equals angle of reflection.")

(defnode *diffuse-reflection* optical-phenomenon
  :name "Diffuse reflection"
  :description "Reflection from a rough surface scattering light in many directions.
Why we can see non-luminous objects from any angle.")

(defnode *total-internal-reflection-optics* optical-phenomenon
  :name "Total internal reflection (optics)"
  :description "Complete reflection when light hits a boundary at an angle exceeding
the critical angle θc = arcsin(n₂/n₁). Basis of fiber optics and diamond brilliance.")

(defnode *chromatic-aberration* optical-phenomenon
  :name "Chromatic aberration"
  :description "Failure of a lens to focus all colors to the same point due to dispersion.
Corrected with achromatic doublets (crown + flint glass).")

(defnode *spherical-aberration* optical-phenomenon
  :name "Spherical aberration"
  :description "Failure of a spherical lens/mirror to focus parallel rays to a single point.
Rays far from axis focus at different points. Corrected with parabolic mirrors or aspheric lenses.")

(defnode *thin-film-interference* optical-phenomenon
  :name "Thin-film interference"
  :description "Interference of light reflected from top and bottom surfaces of a thin film.
Produces iridescent colors in soap bubbles, oil slicks, butterfly wings.
Constructive when 2nt = (m+½)λ (reflected).")

(defnode *brewster-angle* optical-phenomenon
  :name "Brewster's angle"
  :description "Angle of incidence at which reflected light is completely polarized.
tan θB = n₂/n₁. Used in laser windows (Brewster windows).")

(defnode *rayleigh-scattering* optical-phenomenon
  :name "Rayleigh scattering"
  :description "Elastic scattering of light by particles much smaller than wavelength.
Intensity ∝ 1/λ⁴. Explains why the sky is blue and sunsets are red.")

;;; ===========================================================================
;;; Optical instruments
;;; ===========================================================================

(defnode *converging-lens* lens-type
  :name "Converging (convex) lens"
  :description "Lens thicker at the center; converges parallel rays to a focal point.
Real images when object beyond f. Virtual, upright, magnified when object within f.")

(defnode *diverging-lens* lens-type
  :name "Diverging (concave) lens"
  :description "Lens thinner at the center; diverges parallel rays.
Always produces virtual, upright, reduced images.")

(defnode *concave-mirror* mirror-type
  :name "Concave mirror"
  :description "Curved mirror reflecting from the inner surface. Converges parallel rays.
Real images when object beyond f. Used in telescopes, headlights, solar furnaces.")

(defnode *convex-mirror* mirror-type
  :name "Convex mirror"
  :description "Curved mirror reflecting from the outer surface. Diverges parallel rays.
Always virtual, upright, reduced image. Wide field of view; used as safety mirrors.")

(defnode *plane-mirror* mirror-type
  :name "Plane mirror"
  :description "Flat mirror. Image is virtual, upright, same size, and laterally inverted.
Image distance equals object distance.")

(defnode *prism* optical-instrument
  :name "Prism"
  :description "Transparent optical element with flat polished surfaces at angles.
Disperses white light into spectrum. Minimum deviation angle depends on refractive index.")

(defnode *telescope* optical-instrument
  :name "Telescope"
  :description "Optical instrument for viewing distant objects. Refracting (lenses) or
reflecting (mirrors). Angular magnification M = fo/fe. Aperture determines resolution.")

(defnode *microscope* optical-instrument
  :name "Microscope"
  :description "Optical instrument for viewing small objects. Compound microscope uses
objective and eyepiece lenses. Total magnification = Mo × Me. Diffraction-limited resolution.")

(defnode *diffraction-grating* optical-instrument
  :name "Diffraction grating"
  :description "Optical element with many parallel slits or grooves. Produces sharp interference
maxima at d sin θ = mλ. Higher resolution than prisms for spectroscopy.")

(defnode *optical-fiber* optical-instrument
  :name "Optical fiber"
  :description "Thin glass or plastic fiber guiding light via total internal reflection.
Core-cladding structure. Single-mode and multi-mode. Telecommunications backbone.")

;;; ===========================================================================
;;; Laser types
;;; ===========================================================================

(defnode *gas-laser* laser-type
  :name "Gas laser"
  :description "Laser using a gas as gain medium. He-Ne (632.8 nm), CO₂ (10.6 μm),
Ar-ion. Good beam quality. CO₂ lasers powerful enough for cutting."
  :medium "Gas (He-Ne, CO₂, Ar)")

(defnode *solid-state-laser* laser-type
  :name "Solid-state laser"
  :description "Laser using a crystalline or glass host doped with ions.
Nd:YAG (1064 nm), Ti:Sapphire (tunable 650-1100 nm), Ruby (694 nm)."
  :medium "Doped crystal (Nd:YAG, Ti:Sapphire)")

(defnode *semiconductor-laser* laser-type
  :name "Semiconductor (diode) laser"
  :description "Laser using a p-n junction as gain medium. Compact, efficient, cheap.
CD/DVD/Blu-ray players, fiber telecom, laser pointers."
  :medium "Semiconductor (GaAs, InGaAs)")

(defnode *fiber-laser* laser-type
  :name "Fiber laser"
  :description "Laser using a doped optical fiber as gain medium. High beam quality,
high power, compact. Erbium-doped for telecom (1550 nm)."
  :medium "Doped optical fiber (Er, Yb)")

(defnode *excimer-laser* laser-type
  :name "Excimer laser"
  :description "Laser using excited noble gas dimers. UV output: ArF (193 nm), KrF (248 nm).
Used in lithography, eye surgery (LASIK), and materials processing."
  :medium "Excimer (ArF, KrF, XeCl)")

;;; ===========================================================================
;;; Optics laws and equations
;;; ===========================================================================

(defnode *thin-lens-equation* physical-law
  :name "Thin lens equation"
  :description "Relates object distance, image distance, and focal length for a thin lens."
  :formula "1/f = 1/do + 1/di")

(defnode *mirror-equation* physical-law
  :name "Mirror equation"
  :description "Relates object distance, image distance, and focal length for a spherical mirror.
Same form as thin lens equation."
  :formula "1/f = 1/do + 1/di")

(defnode *lensmakers-equation* physical-law
  :name "Lensmaker's equation"
  :description "Relates focal length to refractive index and radii of curvature."
  :formula "1/f = (n−1)(1/R₁ − 1/R₂)")

(defnode *rayleigh-criterion* physical-law
  :name "Rayleigh criterion"
  :description "Minimum angular separation for resolving two point sources through
a circular aperture."
  :formula "θ_min = 1.22 λ/D")

(defnode *huygens-principle* physical-law
  :name "Huygens' principle"
  :description "Every point on a wavefront acts as a source of secondary spherical wavelets.
The new wavefront is the envelope of these wavelets. Explains diffraction and refraction."
  :formula "Wavelet construction")
