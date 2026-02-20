;;;; particles.lisp — Fundamental and subatomic particles
;;;;
;;;; Nodes: quarks, leptons, gauge bosons, the Higgs, proton, neutron, electron.

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Quarks (6 flavors)
;;; ===========================================================================

(defnode *up-quark* quark
  :name "Up quark"
  :description "Lightest quark; charge +2/3 e."
  :mass "2.2 MeV/c^2" :charge 2/3 :spin 1/2)

(defnode *down-quark* quark
  :name "Down quark"
  :description "Second-lightest quark; charge -1/3 e."
  :mass "4.7 MeV/c^2" :charge -1/3 :spin 1/2)

(defnode *charm-quark* quark
  :name "Charm quark"
  :description "Third-generation quark; charge +2/3 e."
  :mass "1.27 GeV/c^2" :charge 2/3 :spin 1/2)

(defnode *strange-quark* quark
  :name "Strange quark"
  :description "Quark with strangeness quantum number; charge -1/3 e."
  :mass "95 MeV/c^2" :charge -1/3 :spin 1/2)

(defnode *top-quark* quark
  :name "Top quark"
  :description "Heaviest known quark; charge +2/3 e."
  :mass "173.0 GeV/c^2" :charge 2/3 :spin 1/2)

(defnode *bottom-quark* quark
  :name "Bottom quark"
  :description "Heavy quark; charge -1/3 e."
  :mass "4.18 GeV/c^2" :charge -1/3 :spin 1/2)

;;; ===========================================================================
;;; Leptons (6 leptons)
;;; ===========================================================================

(defnode *electron* lepton
  :name "Electron"
  :description "Stable charged lepton; carrier of electric current."
  :mass "0.511 MeV/c^2" :charge -1 :spin 1/2)

(defnode *electron-neutrino* lepton
  :name "Electron neutrino"
  :description "Nearly massless neutral lepton associated with the electron."
  :mass "<2 eV/c^2" :charge 0 :spin 1/2)

(defnode *muon* lepton
  :name "Muon"
  :description "Unstable heavy electron analog."
  :mass "105.7 MeV/c^2" :charge -1 :spin 1/2)

(defnode *muon-neutrino* lepton
  :name "Muon neutrino"
  :description "Neutral lepton associated with the muon."
  :mass "<0.17 MeV/c^2" :charge 0 :spin 1/2)

(defnode *tau* lepton
  :name "Tau"
  :description "Heaviest charged lepton."
  :mass "1.777 GeV/c^2" :charge -1 :spin 1/2)

(defnode *tau-neutrino* lepton
  :name "Tau neutrino"
  :description "Neutral lepton associated with the tau."
  :mass "<18.2 MeV/c^2" :charge 0 :spin 1/2)

;;; ===========================================================================
;;; Gauge bosons (force carriers)
;;; ===========================================================================

(defnode *photon* gauge-boson
  :name "Photon"
  :description "Massless gauge boson mediating the electromagnetic force."
  :mass "0" :charge 0 :spin 1)

(defnode *gluon* gauge-boson
  :name "Gluon"
  :description "Massless gauge boson mediating the strong nuclear force."
  :mass "0" :charge 0 :spin 1)

(defnode *w-plus-boson* gauge-boson
  :name "W+ boson"
  :description "Massive gauge boson mediating the weak nuclear force (positive charge)."
  :mass "80.4 GeV/c^2" :charge 1 :spin 1)

(defnode *w-minus-boson* gauge-boson
  :name "W- boson"
  :description "Massive gauge boson mediating the weak nuclear force (negative charge)."
  :mass "80.4 GeV/c^2" :charge -1 :spin 1)

(defnode *z-boson* gauge-boson
  :name "Z boson"
  :description "Massive neutral gauge boson mediating the weak nuclear force."
  :mass "91.2 GeV/c^2" :charge 0 :spin 1)

;;; ===========================================================================
;;; Scalar boson (Higgs)
;;; ===========================================================================

(defnode *higgs-boson* scalar-boson
  :name "Higgs boson"
  :description "Scalar boson associated with the Higgs field; gives mass to particles."
  :mass "125.1 GeV/c^2" :charge 0 :spin 0)

;;; ===========================================================================
;;; Composite / subatomic particles
;;; ===========================================================================

(defnode *proton* baryon
  :name "Proton"
  :description "Stable baryon (uud); nucleus of hydrogen."
  :mass "938.3 MeV/c^2" :charge 1 :spin 1/2)

(defnode *neutron* baryon
  :name "Neutron"
  :description "Baryon (udd); neutral nucleon, decays via beta-minus."
  :mass "939.6 MeV/c^2" :charge 0 :spin 1/2)

(defnode *pion-plus* meson
  :name "Pion (pi+)"
  :description "Lightest meson (ud-bar); mediates residual strong force."
  :mass "139.6 MeV/c^2" :charge 1 :spin 0)

(defnode *pion-zero* meson
  :name "Pion (pi0)"
  :description "Neutral pion (uu-bar/dd-bar superposition)."
  :mass "135.0 MeV/c^2" :charge 0 :spin 0)

(defnode *pion-minus* meson
  :name "Pion (pi-)"
  :description "Lightest negatively charged meson (du-bar)."
  :mass "139.6 MeV/c^2" :charge -1 :spin 0)
