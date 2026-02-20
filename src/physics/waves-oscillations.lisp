;;;; waves-oscillations.lisp — Wave types, wave phenomena, sound, oscillations
;;;;
;;;; Mechanical waves, electromagnetic spectrum bands, matter waves,
;;;; wave phenomena, and oscillatory motion.

(in-package #:whole-world.physics)

;;; ===========================================================================
;;; Mechanical waves
;;; ===========================================================================

(defnode *sound-wave* mechanical-wave
  :name "Sound wave"
  :description "A longitudinal mechanical wave propagating through a medium (gas, liquid, solid).
Speed in air ≈ 343 m/s at 20°C. Human hearing range: 20 Hz to 20 kHz.")

(defnode *seismic-p-wave* mechanical-wave
  :name "Seismic P-wave"
  :description "Primary seismic wave; longitudinal (compressional). Fastest seismic wave,
travels through solids and liquids.")

(defnode *seismic-s-wave* mechanical-wave
  :name "Seismic S-wave"
  :description "Secondary seismic wave; transverse (shear). Cannot travel through liquids
or gases. Slower than P-waves.")

(defnode *surface-wave* mechanical-wave
  :name "Surface wave"
  :description "A wave that propagates along the interface between two media.
Water surface waves, Rayleigh waves, Love waves.")

(defnode *standing-wave* mechanical-wave
  :name "Standing wave"
  :description "A wave pattern formed by superposition of two waves traveling in
opposite directions. Has fixed nodes and antinodes. Basis of musical instruments.")

;;; ===========================================================================
;;; Electromagnetic spectrum bands
;;; ===========================================================================

(defnode *radio-waves* electromagnetic-wave-type
  :name "Radio waves"
  :description "Lowest frequency EM radiation. Used in telecommunications, broadcasting, radar."
  :wavelength-range "> 1 mm"
  :frequency-range "< 300 GHz")

(defnode *microwaves* electromagnetic-wave-type
  :name "Microwaves"
  :description "EM radiation between radio and infrared. Used in microwave ovens,
radar, satellite communication, and cosmic microwave background studies."
  :wavelength-range "1 mm – 1 m"
  :frequency-range "300 MHz – 300 GHz")

(defnode *infrared-radiation* electromagnetic-wave-type
  :name "Infrared radiation"
  :description "EM radiation between visible light and microwaves. Emitted by warm objects;
used in thermal imaging, remote controls, fiber optics."
  :wavelength-range "700 nm – 1 mm"
  :frequency-range "300 GHz – 430 THz")

(defnode *visible-light* electromagnetic-wave-type
  :name "Visible light"
  :description "EM radiation detectable by the human eye. ROYGBIV spectrum from red to violet."
  :wavelength-range "380 – 700 nm"
  :frequency-range "430 – 790 THz")

(defnode *ultraviolet-radiation* electromagnetic-wave-type
  :name "Ultraviolet radiation"
  :description "EM radiation between visible light and X-rays. Causes sunburn,
vitamin D synthesis, fluorescence. UV-A, UV-B, UV-C bands."
  :wavelength-range "10 – 380 nm"
  :frequency-range "790 THz – 30 PHz")

(defnode *x-rays* electromagnetic-wave-type
  :name "X-rays"
  :description "High-energy EM radiation. Penetrates soft tissue; used in medical imaging,
crystallography, and astronomy."
  :wavelength-range "0.01 – 10 nm"
  :frequency-range "30 PHz – 30 EHz")

(defnode *gamma-rays* electromagnetic-wave-type
  :name "Gamma rays"
  :description "Highest energy EM radiation. Emitted in nuclear transitions and
matter-antimatter annihilation. Highly penetrating; used in cancer treatment."
  :wavelength-range "< 0.01 nm"
  :frequency-range "> 30 EHz")

;;; ===========================================================================
;;; Matter waves
;;; ===========================================================================

(defnode *de-broglie-wave* matter-wave
  :name "de Broglie wave"
  :description "Quantum mechanical wave associated with all matter. λ = h/p = h/(mv).
Significant for microscopic particles; negligible for macroscopic objects.
Confirmed by Davisson-Germer electron diffraction experiment.")

;;; ===========================================================================
;;; Wave phenomena
;;; ===========================================================================

(defnode *interference-phenomenon* wave-phenomenon
  :name "Interference"
  :description "Superposition of two or more waves producing regions of constructive
(amplitude addition) and destructive (amplitude cancellation) interference.
Young's double-slit experiment demonstrates this for light.")

(defnode *diffraction-phenomenon* wave-phenomenon
  :name "Diffraction"
  :description "Bending and spreading of waves when they encounter obstacles or pass through
apertures. Significant when aperture size ≈ wavelength. Single-slit, double-slit, grating.")

(defnode *refraction-phenomenon* wave-phenomenon
  :name "Refraction"
  :description "Change in wave direction when passing between media of different speeds.
Snell's law: n₁ sin θ₁ = n₂ sin θ₂.")

(defnode *reflection-phenomenon* wave-phenomenon
  :name "Reflection"
  :description "Bouncing of waves off a surface. Law of reflection: angle of incidence =
angle of reflection. Specular (smooth surface) vs. diffuse (rough surface).")

(defnode *polarization-phenomenon* wave-phenomenon
  :name "Polarization"
  :description "Restriction of transverse wave oscillation to a single plane.
Only transverse waves can be polarized. Methods: absorption, reflection, scattering.")

(defnode *dispersion-phenomenon* wave-phenomenon
  :name "Dispersion"
  :description "Dependence of wave speed on frequency/wavelength. Causes white light to
separate into colors through a prism. Normal vs. anomalous dispersion.")

(defnode *doppler-effect* wave-phenomenon
  :name "Doppler effect"
  :description "Change in observed frequency when source and observer are in relative motion.
Approaching: higher frequency (blueshift). Receding: lower frequency (redshift).
f_obs = f_src · (v ± v_obs) / (v ∓ v_src).")

(defnode *resonance-phenomenon* wave-phenomenon
  :name "Resonance"
  :description "Dramatic increase in amplitude when driving frequency matches natural frequency.
Examples: Tacoma Narrows Bridge, tuning forks, orbital resonances.")

(defnode *superposition-principle* wave-phenomenon
  :name "Superposition principle"
  :description "When two or more waves overlap, the resultant displacement is the sum
of individual displacements. Basis of interference and standing waves.")

(defnode *total-internal-reflection* wave-phenomenon
  :name "Total internal reflection"
  :description "Complete reflection of a wave at a boundary when the angle of incidence
exceeds the critical angle. θc = arcsin(n₂/n₁). Basis of fiber optics.")

;;; ===========================================================================
;;; Oscillation types
;;; ===========================================================================

(defnode *simple-harmonic-oscillation* oscillation-type
  :name "Simple harmonic oscillation"
  :description "Oscillation with restoring force proportional to displacement.
x(t) = A cos(ωt + φ). Isochronous: period independent of amplitude (for small angles).")

(defnode *damped-oscillation* oscillation-type
  :name "Damped oscillation"
  :description "Oscillation with energy loss due to friction or resistance.
Amplitude decreases exponentially. Three regimes: underdamped, critically damped, overdamped.")

(defnode *forced-oscillation* oscillation-type
  :name "Forced (driven) oscillation"
  :description "Oscillation maintained by an external periodic force.
Steady-state amplitude depends on driving frequency. Maximum at resonance.")

(defnode *coupled-oscillation* oscillation-type
  :name "Coupled oscillation"
  :description "Two or more oscillators connected so energy transfers between them.
Normal modes: patterns where all parts oscillate at the same frequency.")

;;; ===========================================================================
;;; Wave equations and laws
;;; ===========================================================================

(defnode *wave-equation* physical-law
  :name "Wave equation"
  :description "The classical wave equation relating spatial and temporal variation.
Second-order linear PDE."
  :formula "∂²ψ/∂x² = (1/v²) ∂²ψ/∂t²")

(defnode *snells-law* physical-law
  :name "Snell's law"
  :description "Relates angles of incidence and refraction to refractive indices.
Derived from Fermat's principle of least time."
  :formula "n₁ sin θ₁ = n₂ sin θ₂")

(defnode *malus-law* physical-law
  :name "Malus's law"
  :description "Intensity of polarized light after passing through a polarizer."
  :formula "I = I₀ cos² θ")
