;;;; elements.lisp — All 118 chemical elements of the periodic table

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Period 1
;;; ===========================================================================

(defnode *hydrogen* reactive-nonmetal
  :name "Hydrogen"
  :symbol "H"
  :atomic-number 1
  :atomic-mass 1.008
  :group 1
  :period 1
  :block :s
  :phase :gas
  :electronegativity 2.20
  :electron-configuration "1s1")

(defnode *helium* noble-gas
  :name "Helium"
  :symbol "He"
  :atomic-number 2
  :atomic-mass 4.003
  :group 18
  :period 1
  :block :s
  :phase :gas
  :electronegativity nil
  :electron-configuration "1s2")

;;; ===========================================================================
;;; Period 2
;;; ===========================================================================

(defnode *lithium* alkali-metal
  :name "Lithium"
  :symbol "Li"
  :atomic-number 3
  :atomic-mass 6.941
  :group 1
  :period 2
  :block :s
  :phase :solid
  :electronegativity 0.98
  :electron-configuration "[He] 2s1")

(defnode *beryllium* alkaline-earth-metal
  :name "Beryllium"
  :symbol "Be"
  :atomic-number 4
  :atomic-mass 9.012
  :group 2
  :period 2
  :block :s
  :phase :solid
  :electronegativity 1.57
  :electron-configuration "[He] 2s2")

(defnode *boron* metalloid
  :name "Boron"
  :symbol "B"
  :atomic-number 5
  :atomic-mass 10.81
  :group 13
  :period 2
  :block :p
  :phase :solid
  :electronegativity 2.04
  :electron-configuration "[He] 2s2 2p1")

(defnode *carbon* reactive-nonmetal
  :name "Carbon"
  :symbol "C"
  :atomic-number 6
  :atomic-mass 12.011
  :group 14
  :period 2
  :block :p
  :phase :solid
  :electronegativity 2.55
  :electron-configuration "[He] 2s2 2p2")

(defnode *nitrogen* reactive-nonmetal
  :name "Nitrogen"
  :symbol "N"
  :atomic-number 7
  :atomic-mass 14.007
  :group 15
  :period 2
  :block :p
  :phase :gas
  :electronegativity 3.04
  :electron-configuration "[He] 2s2 2p3")

(defnode *oxygen* reactive-nonmetal
  :name "Oxygen"
  :symbol "O"
  :atomic-number 8
  :atomic-mass 15.999
  :group 16
  :period 2
  :block :p
  :phase :gas
  :electronegativity 3.44
  :electron-configuration "[He] 2s2 2p4")

(defnode *fluorine* reactive-nonmetal
  :name "Fluorine"
  :symbol "F"
  :atomic-number 9
  :atomic-mass 18.998
  :group 17
  :period 2
  :block :p
  :phase :gas
  :electronegativity 3.98
  :electron-configuration "[He] 2s2 2p5")

(defnode *neon* noble-gas
  :name "Neon"
  :symbol "Ne"
  :atomic-number 10
  :atomic-mass 20.180
  :group 18
  :period 2
  :block :p
  :phase :gas
  :electronegativity nil
  :electron-configuration "[He] 2s2 2p6")

;;; ===========================================================================
;;; Period 3
;;; ===========================================================================

(defnode *sodium* alkali-metal
  :name "Sodium"
  :symbol "Na"
  :atomic-number 11
  :atomic-mass 22.990
  :group 1
  :period 3
  :block :s
  :phase :solid
  :electronegativity 0.93
  :electron-configuration "[Ne] 3s1")

(defnode *magnesium* alkaline-earth-metal
  :name "Magnesium"
  :symbol "Mg"
  :atomic-number 12
  :atomic-mass 24.305
  :group 2
  :period 3
  :block :s
  :phase :solid
  :electronegativity 1.31
  :electron-configuration "[Ne] 3s2")

(defnode *aluminium* post-transition-metal
  :name "Aluminium"
  :symbol "Al"
  :atomic-number 13
  :atomic-mass 26.982
  :group 13
  :period 3
  :block :p
  :phase :solid
  :electronegativity 1.61
  :electron-configuration "[Ne] 3s2 3p1")

(defnode *silicon* metalloid
  :name "Silicon"
  :symbol "Si"
  :atomic-number 14
  :atomic-mass 28.085
  :group 14
  :period 3
  :block :p
  :phase :solid
  :electronegativity 1.90
  :electron-configuration "[Ne] 3s2 3p2")

(defnode *phosphorus* reactive-nonmetal
  :name "Phosphorus"
  :symbol "P"
  :atomic-number 15
  :atomic-mass 30.974
  :group 15
  :period 3
  :block :p
  :phase :solid
  :electronegativity 2.19
  :electron-configuration "[Ne] 3s2 3p3")

(defnode *sulfur* reactive-nonmetal
  :name "Sulfur"
  :symbol "S"
  :atomic-number 16
  :atomic-mass 32.06
  :group 16
  :period 3
  :block :p
  :phase :solid
  :electronegativity 2.58
  :electron-configuration "[Ne] 3s2 3p4")

(defnode *chlorine* reactive-nonmetal
  :name "Chlorine"
  :symbol "Cl"
  :atomic-number 17
  :atomic-mass 35.45
  :group 17
  :period 3
  :block :p
  :phase :gas
  :electronegativity 3.16
  :electron-configuration "[Ne] 3s2 3p5")

(defnode *argon* noble-gas
  :name "Argon"
  :symbol "Ar"
  :atomic-number 18
  :atomic-mass 39.948
  :group 18
  :period 3
  :block :p
  :phase :gas
  :electronegativity nil
  :electron-configuration "[Ne] 3s2 3p6")

;;; ===========================================================================
;;; Period 4
;;; ===========================================================================

(defnode *potassium* alkali-metal
  :name "Potassium"
  :symbol "K"
  :atomic-number 19
  :atomic-mass 39.098
  :group 1
  :period 4
  :block :s
  :phase :solid
  :electronegativity 0.82
  :electron-configuration "[Ar] 4s1")

(defnode *calcium* alkaline-earth-metal
  :name "Calcium"
  :symbol "Ca"
  :atomic-number 20
  :atomic-mass 40.078
  :group 2
  :period 4
  :block :s
  :phase :solid
  :electronegativity 1.00
  :electron-configuration "[Ar] 4s2")

(defnode *scandium* transition-metal
  :name "Scandium"
  :symbol "Sc"
  :atomic-number 21
  :atomic-mass 44.956
  :group 3
  :period 4
  :block :d
  :phase :solid
  :electronegativity 1.36
  :electron-configuration "[Ar] 3d1 4s2")

(defnode *titanium* transition-metal
  :name "Titanium"
  :symbol "Ti"
  :atomic-number 22
  :atomic-mass 47.867
  :group 4
  :period 4
  :block :d
  :phase :solid
  :electronegativity 1.54
  :electron-configuration "[Ar] 3d2 4s2")

(defnode *vanadium* transition-metal
  :name "Vanadium"
  :symbol "V"
  :atomic-number 23
  :atomic-mass 50.942
  :group 5
  :period 4
  :block :d
  :phase :solid
  :electronegativity 1.63
  :electron-configuration "[Ar] 3d3 4s2")

(defnode *chromium* transition-metal
  :name "Chromium"
  :symbol "Cr"
  :atomic-number 24
  :atomic-mass 51.996
  :group 6
  :period 4
  :block :d
  :phase :solid
  :electronegativity 1.66
  :electron-configuration "[Ar] 3d5 4s1")

(defnode *manganese* transition-metal
  :name "Manganese"
  :symbol "Mn"
  :atomic-number 25
  :atomic-mass 54.938
  :group 7
  :period 4
  :block :d
  :phase :solid
  :electronegativity 1.55
  :electron-configuration "[Ar] 3d5 4s2")

(defnode *iron* transition-metal
  :name "Iron"
  :symbol "Fe"
  :atomic-number 26
  :atomic-mass 55.845
  :group 8
  :period 4
  :block :d
  :phase :solid
  :electronegativity 1.83
  :electron-configuration "[Ar] 3d6 4s2")

(defnode *cobalt* transition-metal
  :name "Cobalt"
  :symbol "Co"
  :atomic-number 27
  :atomic-mass 58.933
  :group 9
  :period 4
  :block :d
  :phase :solid
  :electronegativity 1.88
  :electron-configuration "[Ar] 3d7 4s2")

(defnode *nickel* transition-metal
  :name "Nickel"
  :symbol "Ni"
  :atomic-number 28
  :atomic-mass 58.693
  :group 10
  :period 4
  :block :d
  :phase :solid
  :electronegativity 1.91
  :electron-configuration "[Ar] 3d8 4s2")

(defnode *copper* transition-metal
  :name "Copper"
  :symbol "Cu"
  :atomic-number 29
  :atomic-mass 63.546
  :group 11
  :period 4
  :block :d
  :phase :solid
  :electronegativity 1.90
  :electron-configuration "[Ar] 3d10 4s1")

(defnode *zinc* transition-metal
  :name "Zinc"
  :symbol "Zn"
  :atomic-number 30
  :atomic-mass 65.38
  :group 12
  :period 4
  :block :d
  :phase :solid
  :electronegativity 1.65
  :electron-configuration "[Ar] 3d10 4s2")

(defnode *gallium* post-transition-metal
  :name "Gallium"
  :symbol "Ga"
  :atomic-number 31
  :atomic-mass 69.723
  :group 13
  :period 4
  :block :p
  :phase :solid
  :electronegativity 1.81
  :electron-configuration "[Ar] 3d10 4s2 4p1")

(defnode *germanium* metalloid
  :name "Germanium"
  :symbol "Ge"
  :atomic-number 32
  :atomic-mass 72.630
  :group 14
  :period 4
  :block :p
  :phase :solid
  :electronegativity 2.01
  :electron-configuration "[Ar] 3d10 4s2 4p2")

(defnode *arsenic* metalloid
  :name "Arsenic"
  :symbol "As"
  :atomic-number 33
  :atomic-mass 74.922
  :group 15
  :period 4
  :block :p
  :phase :solid
  :electronegativity 2.18
  :electron-configuration "[Ar] 3d10 4s2 4p3")

(defnode *selenium* reactive-nonmetal
  :name "Selenium"
  :symbol "Se"
  :atomic-number 34
  :atomic-mass 78.971
  :group 16
  :period 4
  :block :p
  :phase :solid
  :electronegativity 2.55
  :electron-configuration "[Ar] 3d10 4s2 4p4")

(defnode *bromine* reactive-nonmetal
  :name "Bromine"
  :symbol "Br"
  :atomic-number 35
  :atomic-mass 79.904
  :group 17
  :period 4
  :block :p
  :phase :liquid
  :electronegativity 2.96
  :electron-configuration "[Ar] 3d10 4s2 4p5")

(defnode *krypton* noble-gas
  :name "Krypton"
  :symbol "Kr"
  :atomic-number 36
  :atomic-mass 83.798
  :group 18
  :period 4
  :block :p
  :phase :gas
  :electronegativity 3.00
  :electron-configuration "[Ar] 3d10 4s2 4p6")

;;; ===========================================================================
;;; Period 5
;;; ===========================================================================

(defnode *rubidium* alkali-metal
  :name "Rubidium"
  :symbol "Rb"
  :atomic-number 37
  :atomic-mass 85.468
  :group 1
  :period 5
  :block :s
  :phase :solid
  :electronegativity 0.82
  :electron-configuration "[Kr] 5s1")

(defnode *strontium* alkaline-earth-metal
  :name "Strontium"
  :symbol "Sr"
  :atomic-number 38
  :atomic-mass 87.62
  :group 2
  :period 5
  :block :s
  :phase :solid
  :electronegativity 0.95
  :electron-configuration "[Kr] 5s2")

(defnode *yttrium* transition-metal
  :name "Yttrium"
  :symbol "Y"
  :atomic-number 39
  :atomic-mass 88.906
  :group 3
  :period 5
  :block :d
  :phase :solid
  :electronegativity 1.22
  :electron-configuration "[Kr] 4d1 5s2")

(defnode *zirconium* transition-metal
  :name "Zirconium"
  :symbol "Zr"
  :atomic-number 40
  :atomic-mass 91.224
  :group 4
  :period 5
  :block :d
  :phase :solid
  :electronegativity 1.33
  :electron-configuration "[Kr] 4d2 5s2")

(defnode *niobium* transition-metal
  :name "Niobium"
  :symbol "Nb"
  :atomic-number 41
  :atomic-mass 92.906
  :group 5
  :period 5
  :block :d
  :phase :solid
  :electronegativity 1.6
  :electron-configuration "[Kr] 4d4 5s1")

(defnode *molybdenum* transition-metal
  :name "Molybdenum"
  :symbol "Mo"
  :atomic-number 42
  :atomic-mass 95.95
  :group 6
  :period 5
  :block :d
  :phase :solid
  :electronegativity 2.16
  :electron-configuration "[Kr] 4d5 5s1")

(defnode *technetium* transition-metal
  :name "Technetium"
  :symbol "Tc"
  :atomic-number 43
  :atomic-mass [97]
  :group 7
  :period 5
  :block :d
  :phase :solid
  :electronegativity 1.9
  :electron-configuration "[Kr] 4d5 5s2")

(defnode *ruthenium* transition-metal
  :name "Ruthenium"
  :symbol "Ru"
  :atomic-number 44
  :atomic-mass 101.07
  :group 8
  :period 5
  :block :d
  :phase :solid
  :electronegativity 2.2
  :electron-configuration "[Kr] 4d7 5s1")

(defnode *rhodium* transition-metal
  :name "Rhodium"
  :symbol "Rh"
  :atomic-number 45
  :atomic-mass 102.906
  :group 9
  :period 5
  :block :d
  :phase :solid
  :electronegativity 2.28
  :electron-configuration "[Kr] 4d8 5s1")

(defnode *palladium* transition-metal
  :name "Palladium"
  :symbol "Pd"
  :atomic-number 46
  :atomic-mass 106.42
  :group 10
  :period 5
  :block :d
  :phase :solid
  :electronegativity 2.20
  :electron-configuration "[Kr] 4d10")

(defnode *silver* transition-metal
  :name "Silver"
  :symbol "Ag"
  :atomic-number 47
  :atomic-mass 107.868
  :group 11
  :period 5
  :block :d
  :phase :solid
  :electronegativity 1.93
  :electron-configuration "[Kr] 4d10 5s1")

(defnode *cadmium* transition-metal
  :name "Cadmium"
  :symbol "Cd"
  :atomic-number 48
  :atomic-mass 112.414
  :group 12
  :period 5
  :block :d
  :phase :solid
  :electronegativity 1.69
  :electron-configuration "[Kr] 4d10 5s2")

(defnode *indium* post-transition-metal
  :name "Indium"
  :symbol "In"
  :atomic-number 49
  :atomic-mass 114.818
  :group 13
  :period 5
  :block :p
  :phase :solid
  :electronegativity 1.78
  :electron-configuration "[Kr] 4d10 5s2 5p1")

(defnode *tin* post-transition-metal
  :name "Tin"
  :symbol "Sn"
  :atomic-number 50
  :atomic-mass 118.710
  :group 14
  :period 5
  :block :p
  :phase :solid
  :electronegativity 1.96
  :electron-configuration "[Kr] 4d10 5s2 5p2")

(defnode *antimony* metalloid
  :name "Antimony"
  :symbol "Sb"
  :atomic-number 51
  :atomic-mass 121.760
  :group 15
  :period 5
  :block :p
  :phase :solid
  :electronegativity 2.05
  :electron-configuration "[Kr] 4d10 5s2 5p3")

(defnode *tellurium* metalloid
  :name "Tellurium"
  :symbol "Te"
  :atomic-number 52
  :atomic-mass 127.60
  :group 16
  :period 5
  :block :p
  :phase :solid
  :electronegativity 2.1
  :electron-configuration "[Kr] 4d10 5s2 5p4")

(defnode *iodine* reactive-nonmetal
  :name "Iodine"
  :symbol "I"
  :atomic-number 53
  :atomic-mass 126.904
  :group 17
  :period 5
  :block :p
  :phase :solid
  :electronegativity 2.66
  :electron-configuration "[Kr] 4d10 5s2 5p5")

(defnode *xenon* noble-gas
  :name "Xenon"
  :symbol "Xe"
  :atomic-number 54
  :atomic-mass 131.293
  :group 18
  :period 5
  :block :p
  :phase :gas
  :electronegativity 2.60
  :electron-configuration "[Kr] 4d10 5s2 5p6")

;;; ===========================================================================
;;; Period 6
;;; ===========================================================================

(defnode *caesium* alkali-metal
  :name "Caesium"
  :symbol "Cs"
  :atomic-number 55
  :atomic-mass 132.905
  :group 1
  :period 6
  :block :s
  :phase :solid
  :electronegativity 0.79
  :electron-configuration "[Xe] 6s1")

(defnode *barium* alkaline-earth-metal
  :name "Barium"
  :symbol "Ba"
  :atomic-number 56
  :atomic-mass 137.327
  :group 2
  :period 6
  :block :s
  :phase :solid
  :electronegativity 0.89
  :electron-configuration "[Xe] 6s2")

;;; --- Lanthanides (Z=57–71) ---

(defnode *lanthanum* lanthanide
  :name "Lanthanum"
  :symbol "La"
  :atomic-number 57
  :atomic-mass 138.905
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.10
  :electron-configuration "[Xe] 5d1 6s2")

(defnode *cerium* lanthanide
  :name "Cerium"
  :symbol "Ce"
  :atomic-number 58
  :atomic-mass 140.116
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.12
  :electron-configuration "[Xe] 4f1 5d1 6s2")

(defnode *praseodymium* lanthanide
  :name "Praseodymium"
  :symbol "Pr"
  :atomic-number 59
  :atomic-mass 140.908
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.13
  :electron-configuration "[Xe] 4f3 6s2")

(defnode *neodymium* lanthanide
  :name "Neodymium"
  :symbol "Nd"
  :atomic-number 60
  :atomic-mass 144.242
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.14
  :electron-configuration "[Xe] 4f4 6s2")

(defnode *promethium* lanthanide
  :name "Promethium"
  :symbol "Pm"
  :atomic-number 61
  :atomic-mass [145]
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.13
  :electron-configuration "[Xe] 4f5 6s2")

(defnode *samarium* lanthanide
  :name "Samarium"
  :symbol "Sm"
  :atomic-number 62
  :atomic-mass 150.36
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.17
  :electron-configuration "[Xe] 4f6 6s2")

(defnode *europium* lanthanide
  :name "Europium"
  :symbol "Eu"
  :atomic-number 63
  :atomic-mass 151.964
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.2
  :electron-configuration "[Xe] 4f7 6s2")

(defnode *gadolinium* lanthanide
  :name "Gadolinium"
  :symbol "Gd"
  :atomic-number 64
  :atomic-mass 157.25
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.20
  :electron-configuration "[Xe] 4f7 5d1 6s2")

(defnode *terbium* lanthanide
  :name "Terbium"
  :symbol "Tb"
  :atomic-number 65
  :atomic-mass 158.925
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.2
  :electron-configuration "[Xe] 4f9 6s2")

(defnode *dysprosium* lanthanide
  :name "Dysprosium"
  :symbol "Dy"
  :atomic-number 66
  :atomic-mass 162.500
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.22
  :electron-configuration "[Xe] 4f10 6s2")

(defnode *holmium* lanthanide
  :name "Holmium"
  :symbol "Ho"
  :atomic-number 67
  :atomic-mass 164.930
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.23
  :electron-configuration "[Xe] 4f11 6s2")

(defnode *erbium* lanthanide
  :name "Erbium"
  :symbol "Er"
  :atomic-number 68
  :atomic-mass 167.259
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.24
  :electron-configuration "[Xe] 4f12 6s2")

(defnode *thulium* lanthanide
  :name "Thulium"
  :symbol "Tm"
  :atomic-number 69
  :atomic-mass 168.934
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.25
  :electron-configuration "[Xe] 4f13 6s2")

(defnode *ytterbium* lanthanide
  :name "Ytterbium"
  :symbol "Yb"
  :atomic-number 70
  :atomic-mass 173.045
  :group nil
  :period 6
  :block :f
  :phase :solid
  :electronegativity 1.1
  :electron-configuration "[Xe] 4f14 6s2")

(defnode *lutetium* lanthanide
  :name "Lutetium"
  :symbol "Lu"
  :atomic-number 71
  :atomic-mass 174.967
  :group nil
  :period 6
  :block :d
  :phase :solid
  :electronegativity 1.27
  :electron-configuration "[Xe] 4f14 5d1 6s2")

;;; --- Period 6, d-block (Z=72–80) ---

(defnode *hafnium* transition-metal
  :name "Hafnium"
  :symbol "Hf"
  :atomic-number 72
  :atomic-mass 178.49
  :group 4
  :period 6
  :block :d
  :phase :solid
  :electronegativity 1.3
  :electron-configuration "[Xe] 4f14 5d2 6s2")

(defnode *tantalum* transition-metal
  :name "Tantalum"
  :symbol "Ta"
  :atomic-number 73
  :atomic-mass 180.948
  :group 5
  :period 6
  :block :d
  :phase :solid
  :electronegativity 1.5
  :electron-configuration "[Xe] 4f14 5d3 6s2")

(defnode *tungsten* transition-metal
  :name "Tungsten"
  :symbol "W"
  :atomic-number 74
  :atomic-mass 183.84
  :group 6
  :period 6
  :block :d
  :phase :solid
  :electronegativity 2.36
  :electron-configuration "[Xe] 4f14 5d4 6s2")

(defnode *rhenium* transition-metal
  :name "Rhenium"
  :symbol "Re"
  :atomic-number 75
  :atomic-mass 186.207
  :group 7
  :period 6
  :block :d
  :phase :solid
  :electronegativity 1.9
  :electron-configuration "[Xe] 4f14 5d5 6s2")

(defnode *osmium* transition-metal
  :name "Osmium"
  :symbol "Os"
  :atomic-number 76
  :atomic-mass 190.23
  :group 8
  :period 6
  :block :d
  :phase :solid
  :electronegativity 2.2
  :electron-configuration "[Xe] 4f14 5d6 6s2")

(defnode *iridium* transition-metal
  :name "Iridium"
  :symbol "Ir"
  :atomic-number 77
  :atomic-mass 192.217
  :group 9
  :period 6
  :block :d
  :phase :solid
  :electronegativity 2.20
  :electron-configuration "[Xe] 4f14 5d7 6s2")

(defnode *platinum* transition-metal
  :name "Platinum"
  :symbol "Pt"
  :atomic-number 78
  :atomic-mass 195.084
  :group 10
  :period 6
  :block :d
  :phase :solid
  :electronegativity 2.28
  :electron-configuration "[Xe] 4f14 5d9 6s1")

(defnode *gold* transition-metal
  :name "Gold"
  :symbol "Au"
  :atomic-number 79
  :atomic-mass 196.967
  :group 11
  :period 6
  :block :d
  :phase :solid
  :electronegativity 2.54
  :electron-configuration "[Xe] 4f14 5d10 6s1")

(defnode *mercury* transition-metal
  :name "Mercury"
  :symbol "Hg"
  :atomic-number 80
  :atomic-mass 200.592
  :group 12
  :period 6
  :block :d
  :phase :liquid
  :electronegativity 2.00
  :electron-configuration "[Xe] 4f14 5d10 6s2")

;;; --- Period 6, p-block (Z=81–86) ---

(defnode *thallium* post-transition-metal
  :name "Thallium"
  :symbol "Tl"
  :atomic-number 81
  :atomic-mass 204.38
  :group 13
  :period 6
  :block :p
  :phase :solid
  :electronegativity 1.62
  :electron-configuration "[Xe] 4f14 5d10 6s2 6p1")

(defnode *lead* post-transition-metal
  :name "Lead"
  :symbol "Pb"
  :atomic-number 82
  :atomic-mass 207.2
  :group 14
  :period 6
  :block :p
  :phase :solid
  :electronegativity 1.87
  :electron-configuration "[Xe] 4f14 5d10 6s2 6p2")

(defnode *bismuth* post-transition-metal
  :name "Bismuth"
  :symbol "Bi"
  :atomic-number 83
  :atomic-mass 208.980
  :group 15
  :period 6
  :block :p
  :phase :solid
  :electronegativity 2.02
  :electron-configuration "[Xe] 4f14 5d10 6s2 6p3")

(defnode *polonium* post-transition-metal
  :name "Polonium"
  :symbol "Po"
  :atomic-number 84
  :atomic-mass [209]
  :group 16
  :period 6
  :block :p
  :phase :solid
  :electronegativity 2.0
  :electron-configuration "[Xe] 4f14 5d10 6s2 6p4")

(defnode *astatine* metalloid
  :name "Astatine"
  :symbol "At"
  :atomic-number 85
  :atomic-mass [210]
  :group 17
  :period 6
  :block :p
  :phase :solid
  :electronegativity 2.2
  :electron-configuration "[Xe] 4f14 5d10 6s2 6p5")

(defnode *radon* noble-gas
  :name "Radon"
  :symbol "Rn"
  :atomic-number 86
  :atomic-mass [222]
  :group 18
  :period 6
  :block :p
  :phase :gas
  :electronegativity 2.2
  :electron-configuration "[Xe] 4f14 5d10 6s2 6p6")

;;; ===========================================================================
;;; Period 7
;;; ===========================================================================

(defnode *francium* alkali-metal
  :name "Francium"
  :symbol "Fr"
  :atomic-number 87
  :atomic-mass [223]
  :group 1
  :period 7
  :block :s
  :phase :solid
  :electronegativity 0.7
  :electron-configuration "[Rn] 7s1")

(defnode *radium* alkaline-earth-metal
  :name "Radium"
  :symbol "Ra"
  :atomic-number 88
  :atomic-mass [226]
  :group 2
  :period 7
  :block :s
  :phase :solid
  :electronegativity 0.9
  :electron-configuration "[Rn] 7s2")

;;; --- Actinides (Z=89–103) ---

(defnode *actinium* actinide
  :name "Actinium"
  :symbol "Ac"
  :atomic-number 89
  :atomic-mass [227]
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.1
  :electron-configuration "[Rn] 6d1 7s2")

(defnode *thorium* actinide
  :name "Thorium"
  :symbol "Th"
  :atomic-number 90
  :atomic-mass 232.038
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.3
  :electron-configuration "[Rn] 6d2 7s2")

(defnode *protactinium* actinide
  :name "Protactinium"
  :symbol "Pa"
  :atomic-number 91
  :atomic-mass 231.036
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.5
  :electron-configuration "[Rn] 5f2 6d1 7s2")

(defnode *uranium* actinide
  :name "Uranium"
  :symbol "U"
  :atomic-number 92
  :atomic-mass 238.029
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.38
  :electron-configuration "[Rn] 5f3 6d1 7s2")

(defnode *neptunium* actinide
  :name "Neptunium"
  :symbol "Np"
  :atomic-number 93
  :atomic-mass [237]
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.36
  :electron-configuration "[Rn] 5f4 6d1 7s2")

(defnode *plutonium* actinide
  :name "Plutonium"
  :symbol "Pu"
  :atomic-number 94
  :atomic-mass [244]
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.28
  :electron-configuration "[Rn] 5f6 7s2")

(defnode *americium* actinide
  :name "Americium"
  :symbol "Am"
  :atomic-number 95
  :atomic-mass [243]
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.13
  :electron-configuration "[Rn] 5f7 7s2")

(defnode *curium* actinide
  :name "Curium"
  :symbol "Cm"
  :atomic-number 96
  :atomic-mass [247]
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.28
  :electron-configuration "[Rn] 5f7 6d1 7s2")

(defnode *berkelium* actinide
  :name "Berkelium"
  :symbol "Bk"
  :atomic-number 97
  :atomic-mass [247]
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.3
  :electron-configuration "[Rn] 5f9 7s2")

(defnode *californium* actinide
  :name "Californium"
  :symbol "Cf"
  :atomic-number 98
  :atomic-mass [251]
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.3
  :electron-configuration "[Rn] 5f10 7s2")

(defnode *einsteinium* actinide
  :name "Einsteinium"
  :symbol "Es"
  :atomic-number 99
  :atomic-mass [252]
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.3
  :electron-configuration "[Rn] 5f11 7s2")

(defnode *fermium* actinide
  :name "Fermium"
  :symbol "Fm"
  :atomic-number 100
  :atomic-mass [257]
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.3
  :electron-configuration "[Rn] 5f12 7s2")

(defnode *mendelevium* actinide
  :name "Mendelevium"
  :symbol "Md"
  :atomic-number 101
  :atomic-mass [258]
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.3
  :electron-configuration "[Rn] 5f13 7s2")

(defnode *nobelium* actinide
  :name "Nobelium"
  :symbol "No"
  :atomic-number 102
  :atomic-mass [259]
  :group nil
  :period 7
  :block :f
  :phase :solid
  :electronegativity 1.3
  :electron-configuration "[Rn] 5f14 7s2")

(defnode *lawrencium* actinide
  :name "Lawrencium"
  :symbol "Lr"
  :atomic-number 103
  :atomic-mass [266]
  :group nil
  :period 7
  :block :d
  :phase :solid
  :electronegativity 1.3
  :electron-configuration "[Rn] 5f14 7s2 7p1")

;;; --- Period 7, d-block (Z=104–112) ---

(defnode *rutherfordium* transition-metal
  :name "Rutherfordium"
  :symbol "Rf"
  :atomic-number 104
  :atomic-mass [267]
  :group 4
  :period 7
  :block :d
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d2 7s2")

(defnode *dubnium* transition-metal
  :name "Dubnium"
  :symbol "Db"
  :atomic-number 105
  :atomic-mass [268]
  :group 5
  :period 7
  :block :d
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d3 7s2")

(defnode *seaborgium* transition-metal
  :name "Seaborgium"
  :symbol "Sg"
  :atomic-number 106
  :atomic-mass [269]
  :group 6
  :period 7
  :block :d
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d4 7s2")

(defnode *bohrium* transition-metal
  :name "Bohrium"
  :symbol "Bh"
  :atomic-number 107
  :atomic-mass [270]
  :group 7
  :period 7
  :block :d
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d5 7s2")

(defnode *hassium* transition-metal
  :name "Hassium"
  :symbol "Hs"
  :atomic-number 108
  :atomic-mass [277]
  :group 8
  :period 7
  :block :d
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d6 7s2")

(defnode *meitnerium* transition-metal
  :name "Meitnerium"
  :symbol "Mt"
  :atomic-number 109
  :atomic-mass [278]
  :group 9
  :period 7
  :block :d
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d7 7s2")

(defnode *darmstadtium* transition-metal
  :name "Darmstadtium"
  :symbol "Ds"
  :atomic-number 110
  :atomic-mass [281]
  :group 10
  :period 7
  :block :d
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d8 7s2")

(defnode *roentgenium* transition-metal
  :name "Roentgenium"
  :symbol "Rg"
  :atomic-number 111
  :atomic-mass [282]
  :group 11
  :period 7
  :block :d
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d9 7s2")

(defnode *copernicium* transition-metal
  :name "Copernicium"
  :symbol "Cn"
  :atomic-number 112
  :atomic-mass [285]
  :group 12
  :period 7
  :block :d
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d10 7s2")

;;; --- Period 7, p-block (Z=113–118) ---

(defnode *nihonium* post-transition-metal
  :name "Nihonium"
  :symbol "Nh"
  :atomic-number 113
  :atomic-mass [286]
  :group 13
  :period 7
  :block :p
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d10 7s2 7p1")

(defnode *flerovium* post-transition-metal
  :name "Flerovium"
  :symbol "Fl"
  :atomic-number 114
  :atomic-mass [289]
  :group 14
  :period 7
  :block :p
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d10 7s2 7p2")

(defnode *moscovium* post-transition-metal
  :name "Moscovium"
  :symbol "Mc"
  :atomic-number 115
  :atomic-mass [290]
  :group 15
  :period 7
  :block :p
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d10 7s2 7p3")

(defnode *livermorium* post-transition-metal
  :name "Livermorium"
  :symbol "Lv"
  :atomic-number 116
  :atomic-mass [293]
  :group 16
  :period 7
  :block :p
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d10 7s2 7p4")

(defnode *tennessine* unknown-category-element
  :name "Tennessine"
  :symbol "Ts"
  :atomic-number 117
  :atomic-mass [294]
  :group 17
  :period 7
  :block :p
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d10 7s2 7p5")

(defnode *oganesson* noble-gas
  :name "Oganesson"
  :symbol "Og"
  :atomic-number 118
  :atomic-mass [294]
  :group 18
  :period 7
  :block :p
  :phase :unknown
  :electronegativity nil
  :electron-configuration "[Rn] 5f14 6d10 7s2 7p6")
