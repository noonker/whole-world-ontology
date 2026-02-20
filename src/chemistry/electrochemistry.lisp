;;;; electrochemistry.lisp — Electrochemistry concepts

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Classes
;;; ===========================================================================

(defclass electrochemical-concept (ontology-node) ()
  (:documentation "A concept from electrochemistry."))

(defclass electrode-type (electrochemical-concept) ()
  (:documentation "A type of electrode."))

(defclass electrochemical-cell-type (electrochemical-concept) ()
  (:documentation "A type of electrochemical cell."))

(defclass half-reaction (ontology-node)
  ((standard-potential :initarg :E0 :accessor standard-potential :initform nil
    :documentation "Standard reduction potential in volts vs. SHE.")
   (reaction-string :initarg :reaction :accessor reaction-string :initform nil)
   (n-electrons :initarg :n :accessor n-electrons :initform nil))
  (:documentation "A standard electrochemical half-reaction."))

;;; ===========================================================================
;;; Core concepts
;;; ===========================================================================

(defnode *standard-hydrogen-electrode* electrode-type
  :name "Standard hydrogen electrode (SHE)"
  :description "Reference electrode: Pt | H2(1 atm) | H+(1 M). Defined as E° = 0.000 V.
All standard reduction potentials are measured relative to SHE.")

(defnode *standard-cell-potential* electrochemical-concept
  :name "Standard cell potential"
  :description "E°cell = E°cathode - E°anode. Positive E°cell means spontaneous reaction.
Related to Gibbs energy: ΔG° = -nFE°cell.")

(defnode *overpotential* electrochemical-concept
  :name "Overpotential"
  :description "Extra voltage beyond thermodynamic E° needed to drive an electrode reaction
at a finite rate. Due to activation, concentration, and ohmic losses.")

(defnode *faraday-constant* electrochemical-concept
  :name "Faraday constant"
  :description "F = 96485 C/mol. Charge of one mole of electrons. Links electrochemistry
to thermodynamics: ΔG° = -nFE°.")

(defnode *electromotive-force* electrochemical-concept
  :name "Electromotive force (EMF)"
  :description "Maximum potential difference between two electrodes of an electrochemical cell.
Equal to E°cell under standard conditions; given by Nernst equation otherwise.")

;;; ===========================================================================
;;; Electrochemical cell types
;;; ===========================================================================

(defnode *galvanic-cell* electrochemical-cell-type
  :name "Galvanic (voltaic) cell"
  :description "Electrochemical cell that produces electrical energy from a spontaneous redox
reaction (ΔG < 0). Examples: Daniell cell, batteries, fuel cells.")

(defnode *electrolytic-cell* electrochemical-cell-type
  :name "Electrolytic cell"
  :description "Electrochemical cell that uses external electrical energy to drive a non-spontaneous
redox reaction (ΔG > 0). Examples: electrolysis of water, electroplating, aluminum smelting.")

(defnode *concentration-cell* electrochemical-cell-type
  :name "Concentration cell"
  :description "Galvanic cell where both half-cells have the same electrode and electrolyte,
but at different concentrations. EMF arises from concentration difference.")

(defnode *fuel-cell* electrochemical-cell-type
  :name "Fuel cell"
  :description "Galvanic cell with continuous fuel supply. H2/O2 fuel cells: 2H2 + O2 → 2H2O.
High efficiency (up to ~60%). Types: PEM, SOFC, alkaline, phosphoric acid.")

;;; ===========================================================================
;;; Electrode types
;;; ===========================================================================

(defnode *anode-concept* electrode-type
  :name "Anode"
  :description "Electrode where oxidation occurs. Negative terminal in galvanic cells,
positive terminal in electrolytic cells. Anions migrate toward the anode.")

(defnode *cathode-concept* electrode-type
  :name "Cathode"
  :description "Electrode where reduction occurs. Positive terminal in galvanic cells,
negative terminal in electrolytic cells. Cations migrate toward the cathode.")

(defnode *reference-electrode* electrode-type
  :name "Reference electrode"
  :description "Electrode with stable, well-known potential. Used as a reference for measuring
other electrode potentials. Examples: SHE, Ag/AgCl, saturated calomel (SCE).")

(defnode *ion-selective-electrode* electrode-type
  :name "Ion-selective electrode"
  :description "Electrode that responds selectively to a specific ion. The glass pH electrode
is the most common example. Potentiometric measurement.")

;;; ===========================================================================
;;; Battery types
;;; ===========================================================================

(defclass battery-type (electrochemical-cell-type) ()
  (:documentation "A type of practical battery."))

(defnode *lead-acid-battery* battery-type
  :name "Lead-acid battery"
  :description "Pb | PbSO4 | H2SO4 | PbO2. Rechargeable. 2.0 V per cell.
Used in automobiles. Oldest rechargeable battery (Planté, 1859).")

(defnode *lithium-ion-battery* battery-type
  :name "Lithium-ion battery"
  :description "LiCoO2/graphite. Rechargeable. ~3.7 V per cell. High energy density.
Dominant in portable electronics and electric vehicles.")

(defnode *nickel-metal-hydride-battery* battery-type
  :name "Nickel-metal hydride battery (NiMH)"
  :description "NiOOH | KOH | MH. Rechargeable. 1.2 V per cell.
Used in hybrid vehicles, replaced NiCd in many applications.")

(defnode *alkaline-battery* battery-type
  :name "Alkaline battery"
  :description "Zn | KOH | MnO2. Primary (non-rechargeable). 1.5 V.
Most common disposable battery.")

(defnode *zinc-air-battery* battery-type
  :name "Zinc-air battery"
  :description "Zn | KOH | O2(air). Very high energy density. Used in hearing aids.
Activated by removing seal to admit air.")

(defnode *sodium-ion-battery* battery-type
  :name "Sodium-ion battery"
  :description "Emerging rechargeable battery using Na+ intercalation. Lower energy density
than Li-ion but uses abundant, low-cost sodium. Promising for grid storage.")

(defnode *solid-state-battery* battery-type
  :name "Solid-state battery"
  :description "Battery with solid electrolyte instead of liquid. Promises higher energy density,
faster charging, improved safety. Active area of research.")

;;; ===========================================================================
;;; Standard reduction potentials (selected important half-reactions)
;;; ===========================================================================

(defnode *li-half-reaction* half-reaction
  :name "Li+/Li"
  :description "Li+(aq) + e- → Li(s). Most negative standard potential; lithium is the
strongest reducing agent in aqueous electrochemistry."
  :reaction "Li+(aq) + e- → Li(s)" :E0 -3.04 :n 1)

(defnode *k-half-reaction* half-reaction
  :name "K+/K"
  :reaction "K+(aq) + e- → K(s)" :E0 -2.93 :n 1)

(defnode *na-half-reaction* half-reaction
  :name "Na+/Na"
  :reaction "Na+(aq) + e- → Na(s)" :E0 -2.71 :n 1)

(defnode *mg-half-reaction* half-reaction
  :name "Mg2+/Mg"
  :reaction "Mg2+(aq) + 2e- → Mg(s)" :E0 -2.37 :n 2)

(defnode *al-half-reaction* half-reaction
  :name "Al3+/Al"
  :reaction "Al3+(aq) + 3e- → Al(s)" :E0 -1.66 :n 3)

(defnode *zn-half-reaction* half-reaction
  :name "Zn2+/Zn"
  :reaction "Zn2+(aq) + 2e- → Zn(s)" :E0 -0.76 :n 2)

(defnode *fe-half-reaction* half-reaction
  :name "Fe2+/Fe"
  :reaction "Fe2+(aq) + 2e- → Fe(s)" :E0 -0.44 :n 2)

(defnode *ni-half-reaction* half-reaction
  :name "Ni2+/Ni"
  :reaction "Ni2+(aq) + 2e- → Ni(s)" :E0 -0.26 :n 2)

(defnode *sn-half-reaction* half-reaction
  :name "Sn2+/Sn"
  :reaction "Sn2+(aq) + 2e- → Sn(s)" :E0 -0.14 :n 2)

(defnode *pb-half-reaction* half-reaction
  :name "Pb2+/Pb"
  :reaction "Pb2+(aq) + 2e- → Pb(s)" :E0 -0.13 :n 2)

(defnode *h-half-reaction* half-reaction
  :name "H+/H2 (SHE)"
  :description "The reference half-reaction. E° defined as 0.000 V."
  :reaction "2H+(aq) + 2e- → H2(g)" :E0 0.00 :n 2)

(defnode *cu-half-reaction* half-reaction
  :name "Cu2+/Cu"
  :reaction "Cu2+(aq) + 2e- → Cu(s)" :E0 0.34 :n 2)

(defnode *i2-half-reaction* half-reaction
  :name "I2/I-"
  :reaction "I2(s) + 2e- → 2I-(aq)" :E0 0.54 :n 2)

(defnode *ag-half-reaction* half-reaction
  :name "Ag+/Ag"
  :reaction "Ag+(aq) + e- → Ag(s)" :E0 0.80 :n 1)

(defnode *br2-half-reaction* half-reaction
  :name "Br2/Br-"
  :reaction "Br2(l) + 2e- → 2Br-(aq)" :E0 1.07 :n 2)

(defnode *o2-half-reaction* half-reaction
  :name "O2/H2O"
  :description "Reduction of O2 in acidic solution."
  :reaction "O2(g) + 4H+(aq) + 4e- → 2H2O(l)" :E0 1.23 :n 4)

(defnode *cl2-half-reaction* half-reaction
  :name "Cl2/Cl-"
  :reaction "Cl2(g) + 2e- → 2Cl-(aq)" :E0 1.36 :n 2)

(defnode *au-half-reaction* half-reaction
  :name "Au3+/Au"
  :reaction "Au3+(aq) + 3e- → Au(s)" :E0 1.50 :n 3)

(defnode *mno4-half-reaction* half-reaction
  :name "MnO4-/Mn2+"
  :description "Permanganate reduction in acidic solution. Strong oxidizing agent."
  :reaction "MnO4-(aq) + 8H+ + 5e- → Mn2+(aq) + 4H2O" :E0 1.51 :n 5)

(defnode *f2-half-reaction* half-reaction
  :name "F2/F-"
  :description "Fluorine is the strongest oxidizing agent."
  :reaction "F2(g) + 2e- → 2F-(aq)" :E0 2.87 :n 2)

;;; ===========================================================================
;;; Electrochemical techniques
;;; ===========================================================================

(defclass electrochemical-technique (electrochemical-concept) ()
  (:documentation "An electroanalytical measurement technique."))

(defnode *cyclic-voltammetry* electrochemical-technique
  :name "Cyclic voltammetry"
  :description "Potential is swept linearly then reversed; current measured. Reveals
reversibility, redox potentials, and electron transfer kinetics. Signature duck-shaped curve.")

(defnode *potentiometry* electrochemical-technique
  :name "Potentiometry"
  :description "Measurement of cell potential at zero current. pH meters, ion-selective
electrodes. Nernst equation relates potential to analyte concentration.")

(defnode *coulometry* electrochemical-technique
  :name "Coulometry"
  :description "Measurement of total charge passed. Faraday's laws relate charge to amount
of substance electrolyzed. Absolute method (no calibration needed).")

(defnode *amperometry* electrochemical-technique
  :name "Amperometry"
  :description "Measurement of current at fixed potential. Current proportional to analyte
concentration. Used in glucose sensors, dissolved oxygen meters.")

(defnode *impedance-spectroscopy* electrochemical-technique
  :name "Electrochemical impedance spectroscopy"
  :description "AC perturbation over frequency range. Nyquist/Bode plots reveal charge transfer
resistance, diffusion, capacitance. Used in battery and corrosion research.")
