;;;; relationships.lisp — Chemistry domain relationships (edges) and initialization

(in-package #:whole-world.chemistry)

;;; ===========================================================================
;;; Helper lookup functions for periodic table structural nodes
;;; ===========================================================================

(defvar *group-nodes* (make-hash-table :test #'eql)
  "Map from group number (1-18) to periodic-group node.")

(defvar *period-nodes* (make-hash-table :test #'eql)
  "Map from period number (1-7) to periodic-period node.")

(defvar *block-nodes* (make-hash-table :test #'eq)
  "Map from block keyword (:s :p :d :f) to periodic-block node.")

(defun get-group-node (number)
  "Return the periodic-group node for group NUMBER (1-18)."
  (gethash number *group-nodes*))

(defun get-period-node (number)
  "Return the periodic-period node for period NUMBER (1-7)."
  (gethash number *period-nodes*))

(defun get-block-node (block-keyword)
  "Return the periodic-block node for BLOCK-KEYWORD (:s, :p, :d, or :f)."
  (gethash block-keyword *block-nodes*))

;;; ===========================================================================
;;; Periodic table structural node variables
;;; ===========================================================================

(defvar *group-1* nil)
(defvar *group-2* nil)
(defvar *group-3* nil)
(defvar *group-4* nil)
(defvar *group-5* nil)
(defvar *group-6* nil)
(defvar *group-7* nil)
(defvar *group-8* nil)
(defvar *group-9* nil)
(defvar *group-10* nil)
(defvar *group-11* nil)
(defvar *group-12* nil)
(defvar *group-13* nil)
(defvar *group-14* nil)
(defvar *group-15* nil)
(defvar *group-16* nil)
(defvar *group-17* nil)
(defvar *group-18* nil)

(defvar *period-1* nil)
(defvar *period-2* nil)
(defvar *period-3* nil)
(defvar *period-4* nil)
(defvar *period-5* nil)
(defvar *period-6* nil)
(defvar *period-7* nil)

(defvar *s-block* nil)
(defvar *p-block* nil)
(defvar *d-block* nil)
(defvar *f-block* nil)

;;; ===========================================================================
;;; Property / concept nodes for chemistry relationships
;;; ===========================================================================

(defvar *chemical-inertness* nil)
(defvar *water-concept* nil)
(defvar *diatomic-property* nil)
(defvar *high-electronegativity* nil)
(defvar *radioactivity-property* nil)

;;; ===========================================================================
;;; Create periodic table structural nodes
;;; ===========================================================================

(defun create-periodic-table-structure ()
  "Create group, period, and block nodes for the periodic table."
  ;; Groups 1-18
  (let ((group-vars (list '*group-1* '*group-2* '*group-3* '*group-4*
                          '*group-5* '*group-6* '*group-7* '*group-8*
                          '*group-9* '*group-10* '*group-11* '*group-12*
                          '*group-13* '*group-14* '*group-15* '*group-16*
                          '*group-17* '*group-18*))
        (group-names '("Group 1 (Alkali metals)"
                       "Group 2 (Alkaline earth metals)"
                       "Group 3"
                       "Group 4"
                       "Group 5"
                       "Group 6"
                       "Group 7"
                       "Group 8"
                       "Group 9"
                       "Group 10"
                       "Group 11 (Coinage metals)"
                       "Group 12"
                       "Group 13 (Boron group)"
                       "Group 14 (Carbon group)"
                       "Group 15 (Pnictogens)"
                       "Group 16 (Chalcogens)"
                       "Group 17 (Halogens)"
                       "Group 18 (Noble gases)")))
    (loop for var in group-vars
          for name in group-names
          for i from 1
          do (let ((node (make-instance 'periodic-group
                                        :name name
                                        :number i
                                        :description (format nil "Periodic table group ~D" i))))
               (register-node *ontology* node)
               (set var node)
               (setf (gethash i *group-nodes*) node))))

  ;; Periods 1-7
  (let ((period-vars (list '*period-1* '*period-2* '*period-3* '*period-4*
                           '*period-5* '*period-6* '*period-7*)))
    (loop for var in period-vars
          for i from 1
          do (let ((node (make-instance 'periodic-period
                                        :name (format nil "Period ~D" i)
                                        :number i
                                        :description (format nil "Periodic table period ~D" i))))
               (register-node *ontology* node)
               (set var node)
               (setf (gethash i *period-nodes*) node))))

  ;; Blocks: s, p, d, f
  (let ((block-data (list (list '*s-block* :s "s-block" "Elements filling s orbitals (groups 1-2 and He)")
                          (list '*p-block* :p "p-block" "Elements filling p orbitals (groups 13-18)")
                          (list '*d-block* :d "d-block" "Elements filling d orbitals (groups 3-12)")
                          (list '*f-block* :f "f-block" "Elements filling f orbitals (lanthanides and actinides)"))))
    (dolist (entry block-data)
      (destructuring-bind (var keyword name desc) entry
        (let ((node (make-instance 'periodic-block
                                   :name name
                                   :label keyword
                                   :description desc)))
          (register-node *ontology* node)
          (set var node)
          (setf (gethash keyword *block-nodes*) node))))))

;;; ===========================================================================
;;; Create property/concept nodes
;;; ===========================================================================

(defun create-property-nodes ()
  "Create property and concept nodes used in chemistry relationships."
  (setf *chemical-inertness*
        (let ((node (make-instance 'ontology-node
                                   :name "Chemical inertness"
                                   :description "Tendency to resist chemical reactions due to stable electron configuration.")))
          (register-node *ontology* node)
          node))
  (setf *water-concept*
        (let ((node (make-instance 'ontology-node
                                   :name "Water"
                                   :description "H2O; universal solvent and key reactant in many chemical processes.")))
          (register-node *ontology* node)
          node))
  (setf *diatomic-property*
        (let ((node (make-instance 'ontology-node
                                   :name "Diatomic molecular form"
                                   :description "Elements that naturally exist as diatomic molecules (X2) under standard conditions.")))
          (register-node *ontology* node)
          node))
  (setf *high-electronegativity*
        (let ((node (make-instance 'ontology-node
                                   :name "High electronegativity"
                                   :description "Tendency to strongly attract bonding electrons.")))
          (register-node *ontology* node)
          node))
  (setf *radioactivity-property*
        (let ((node (make-instance 'ontology-node
                                   :name "Radioactivity"
                                   :description "Spontaneous emission of radiation due to unstable nuclear configuration.")))
          (register-node *ontology* node)
          node)))

;;; ===========================================================================
;;; Re-register all nodes from original files
;;; ===========================================================================

(defun register-all-element-nodes ()
  "Re-register all 118 element nodes in the current ontology."
  (dolist (node (list *hydrogen* *helium* *lithium* *beryllium* *boron*
                      *carbon* *nitrogen* *oxygen* *fluorine* *neon*
                      *sodium* *magnesium* *aluminium* *silicon* *phosphorus*
                      *sulfur* *chlorine* *argon* *potassium* *calcium*
                      *scandium* *titanium* *vanadium* *chromium* *manganese*
                      *iron* *cobalt* *nickel* *copper* *zinc*
                      *gallium* *germanium* *arsenic* *selenium* *bromine*
                      *krypton* *rubidium* *strontium* *yttrium* *zirconium*
                      *niobium* *molybdenum* *technetium* *ruthenium* *rhodium*
                      *palladium* *silver* *cadmium* *indium* *tin*
                      *antimony* *tellurium* *iodine* *xenon* *caesium*
                      *barium* *lanthanum* *cerium* *praseodymium* *neodymium*
                      *promethium* *samarium* *europium* *gadolinium* *terbium*
                      *dysprosium* *holmium* *erbium* *thulium* *ytterbium*
                      *lutetium* *hafnium* *tantalum* *tungsten* *rhenium*
                      *osmium* *iridium* *platinum* *gold* *mercury*
                      *thallium* *lead* *bismuth* *polonium* *astatine*
                      *radon* *francium* *radium* *actinium* *thorium*
                      *protactinium* *uranium* *neptunium* *plutonium* *americium*
                      *curium* *berkelium* *californium* *einsteinium* *fermium*
                      *mendelevium* *nobelium* *lawrencium* *rutherfordium* *dubnium*
                      *seaborgium* *bohrium* *hassium* *meitnerium* *darmstadtium*
                      *roentgenium* *copernicium* *nihonium* *flerovium* *moscovium*
                      *livermorium* *tennessine* *oganesson*))
    (register-node *ontology* node)))

(defun register-all-particle-nodes ()
  "Re-register all particle nodes in the current ontology."
  (dolist (node (list *up-quark* *down-quark* *charm-quark* *strange-quark*
                      *top-quark* *bottom-quark*
                      *electron* *electron-neutrino* *muon* *muon-neutrino*
                      *tau* *tau-neutrino*
                      *photon* *gluon* *w-plus-boson* *w-minus-boson* *z-boson*
                      *higgs-boson*
                      *proton* *neutron*
                      *pion-plus* *pion-zero* *pion-minus*))
    (register-node *ontology* node)))

(defun register-all-bond-nodes ()
  "Re-register all chemical bond nodes in the current ontology."
  (dolist (node (list *single-covalent-bond* *double-covalent-bond*
                      *triple-covalent-bond* *aromatic-bond*
                      *coordinate-covalent-bond* *polar-covalent-bond*
                      *nonpolar-covalent-bond*
                      *ionic-bond-node* *metallic-bond-node*
                      *hydrogen-bond* *london-dispersion-force*
                      *dipole-dipole-force* *ion-dipole-force*))
    (register-node *ontology* node)))

(defun register-all-state-nodes ()
  "Re-register all state-of-matter and phase-transition nodes in the current ontology."
  (dolist (node (list *solid* *liquid* *gas* *plasma*
                      *bose-einstein-condensate* *fermionic-condensate*
                      *superfluid* *supercritical-fluid*
                      *glass-state* *liquid-crystal*
                      *melting* *freezing* *vaporization* *condensation*
                      *sublimation* *deposition*
                      *ionization-transition* *recombination-transition*))
    (register-node *ontology* node)))

(defun register-all-functional-group-nodes ()
  "Re-register all functional group nodes in the current ontology."
  (dolist (node (list *alkyl-group* *alkenyl-group* *alkynyl-group*
                      *phenyl-group* *methyl-group*
                      *hydroxyl-group* *carbonyl-group* *aldehyde-group*
                      *ketone-group* *carboxyl-group* *ester-group*
                      *ether-group* *peroxide-group* *epoxide-group*
                      *anhydride-group*
                      *amino-group* *amide-group* *imine-group*
                      *nitrile-group* *nitro-group* *azo-group*
                      *azide-group* *isocyanate-group*
                      *thiol-group* *thioether-group* *disulfide-group*
                      *sulfonyl-group* *sulfonate-group*
                      *phosphate-group* *phosphonate-group*
                      *fluoro-group* *chloro-group* *bromo-group*
                      *iodo-group* *acyl-halide-group*))
    (register-node *ontology* node)))

(defun register-all-reaction-nodes ()
  "Re-register all reaction type nodes in the current ontology."
  (dolist (node (list *synthesis-reaction-node* *decomposition-reaction-node*
                      *single-replacement-node* *double-replacement-node*
                      *combustion-reaction-node* *acid-base-reaction-node*
                      *redox-reaction-node* *precipitation-reaction-node*
                      *nuclear-fission-node* *nuclear-fusion-node*
                      *radioactive-decay-node*
                      *addition-reaction-node* *elimination-reaction-node*
                      *substitution-reaction-node* *polymerization-reaction-node*
                      *hydrolysis-reaction-node* *condensation-reaction-node*
                      *isomerization-reaction-node* *disproportionation-reaction-node*
                      *complexation-reaction-node* *electrochemical-reaction-node*))
    (register-node *ontology* node)))

;;; ===========================================================================
;;; Re-register all nodes from new files
;;; ===========================================================================

(defun register-all-compound-nodes ()
  "Re-register all compound nodes in the current ontology."
  (dolist (node (list *water* *heavy-water* *hydrogen-peroxide-compound*
                      *hydrochloric-acid* *sulfuric-acid* *nitric-acid*
                      *hydrobromic-acid* *hydroiodic-acid* *perchloric-acid*
                      *acetic-acid* *carbonic-acid* *phosphoric-acid*
                      *hydrofluoric-acid* *citric-acid* *formic-acid*
                      *oxalic-acid* *boric-acid* *hydrocyanic-acid*
                      *sulfurous-acid* *nitrous-acid*
                      *sodium-hydroxide* *potassium-hydroxide* *calcium-hydroxide*
                      *barium-hydroxide* *lithium-hydroxide*
                      *ammonia* *sodium-bicarbonate* *magnesium-hydroxide*
                      *sodium-chloride* *potassium-chloride* *calcium-chloride-compound*
                      *sodium-sulfate* *potassium-nitrate* *silver-nitrate*
                      *copper-sulfate* *iron-sulfate* *sodium-carbonate*
                      *calcium-carbonate-compound* *ammonium-chloride* *ammonium-nitrate*
                      *sodium-nitrate* *potassium-permanganate* *barium-sulfate*
                      *carbon-dioxide* *carbon-monoxide*
                      *sulfur-dioxide-compound* *sulfur-trioxide*
                      *nitrogen-dioxide-compound* *nitric-oxide-compound*
                      *nitrous-oxide* *dinitrogen-tetroxide*
                      *silicon-dioxide* *aluminium-oxide*
                      *iron-oxide-iii* *iron-oxide-ii*
                      *calcium-oxide-compound* *magnesium-oxide*
                      *titanium-dioxide-compound* *zinc-oxide*
                      *manganese-dioxide* *phosphorus-pentoxide* *chromium-trioxide*
                      *methane-compound* *hydrogen-sulfide* *phosphine* *silane* *diborane*
                      *methanol* *ethanol* *acetone-compound* *benzene* *toluene*
                      *ethylene* *acetylene* *formaldehyde* *acetaldehyde*
                      *glucose* *sucrose* *urea* *glycerol*
                      *phenol-compound* *aniline* *chloroform-compound*
                      *carbon-tetrachloride* *dimethyl-sulfoxide*
                      *acetic-anhydride* *ethyl-acetate*
                      *aspirin* *caffeine-compound* *naphthalene* *styrene*
                      *polyethylene* *polypropylene* *polyvinyl-chloride*
                      *polystyrene* *nylon* *teflon* *kevlar-compound*
                      *ozone* *nitrogen-gas* *oxygen-gas* *chlorine-gas*))
    (register-node *ontology* node)))

(defun register-all-isotope-nodes ()
  "Re-register all isotope nodes in the current ontology."
  (dolist (node (list *protium* *deuterium* *tritium*
                      *helium-3* *helium-4*
                      *carbon-12* *carbon-13* *carbon-14*
                      *nitrogen-14* *nitrogen-15*
                      *oxygen-16* *oxygen-17* *oxygen-18*
                      *fluorine-19*
                      *phosphorus-31* *phosphorus-32*
                      *sulfur-32* *sulfur-35*
                      *chlorine-35* *chlorine-37*
                      *potassium-39* *potassium-40*
                      *iron-56*
                      *cobalt-60*
                      *strontium-90*
                      *technetium-99m*
                      *iodine-127* *iodine-131*
                      *caesium-137*
                      *radon-222*
                      *radium-226*
                      *thorium-232*
                      *uranium-235* *uranium-238*
                      *plutonium-239* *plutonium-238*
                      *americium-241*
                      *lead-206* *lead-207* *lead-208*))
    (register-node *ontology* node)))

(defun register-all-amino-acid-nodes ()
  "Re-register all amino acid nodes in the current ontology."
  (dolist (node (list *glycine* *alanine* *valine* *leucine* *isoleucine*
                      *proline* *phenylalanine* *tryptophan* *methionine*
                      *serine* *threonine* *asparagine* *glutamine*
                      *tyrosine* *cysteine*
                      *lysine* *arginine* *histidine*
                      *aspartic-acid* *glutamic-acid*))
    (register-node *ontology* node)))

(defun register-all-organic-class-nodes ()
  "Re-register all organic class nodes in the current ontology."
  (dolist (node (list *alkanes-class* *cycloalkanes-class* *alkenes-class*
                      *dienes-class* *alkynes-class*
                      *aromatics-class* *polycyclic-aromatics-class*
                      *alcohols-class* *diols-class* *polyols-class* *phenols-class*
                      *ethers-class* *epoxides-class*
                      *aldehydes-class* *ketones-class*
                      *carboxylic-acids-class* *esters-class*
                      *acid-anhydrides-class* *lactones-class* *lactams-class*
                      *acetals-class* *hemiacetals-class*
                      *amines-class* *primary-amines-class* *secondary-amines-class*
                      *tertiary-amines-class* *quaternary-ammonium-class*
                      *amides-class* *imines-class* *nitriles-class*
                      *nitro-compounds-class* *azo-compounds-class*
                      *hydrazines-class* *imides-class*
                      *isocyanates-class* *cyanates-class* *oximes-class*
                      *thiols-class* *thioethers-class* *disulfides-class*
                      *sulfoxides-class* *sulfones-class* *sulfonamides-class*
                      *thioesters-class* *thioamides-class*
                      *phosphines-class* *phosphates-class* *phosphonates-class*
                      *alkyl-halides-class* *aryl-halides-class* *acyl-halides-class*
                      *organolithium-class* *grignard-reagents-class* *organozinc-class*
                      *furans-class* *pyrroles-class* *thiophenes-class*
                      *pyridines-class* *pyrimidines-class* *purines-class*
                      *indoles-class* *imidazoles-class*
                      *oxazoles-class* *thiazoles-class*
                      *piperidines-class* *piperazines-class* *morpholines-class*
                      *polymers-class* *addition-polymers-class*
                      *condensation-polymers-class* *copolymers-class*
                      *proteins-class* *nucleic-acids-class* *polysaccharides-class*))
    (register-node *ontology* node)))

(defun register-all-thermodynamics-nodes ()
  "Re-register all thermodynamics nodes in the current ontology."
  (dolist (node (list *zeroth-law* *first-law* *second-law* *third-law*
                      *internal-energy* *enthalpy* *entropy-quantity*
                      *gibbs-free-energy* *helmholtz-free-energy*
                      *chemical-potential*
                      *heat-capacity-cp* *heat-capacity-cv*
                      *standard-enthalpy-of-formation* *standard-entropy*
                      *standard-gibbs-energy-of-formation*
                      *bond-dissociation-energy* *lattice-energy*
                      *ionization-energy* *electron-affinity* *activation-energy*
                      *equilibrium-constant* *reaction-quotient*
                      *isothermal-process* *adiabatic-process*
                      *isobaric-process* *isochoric-process*
                      *reversible-process* *irreversible-process*
                      *carnot-cycle*
                      *hess-law* *gibbs-helmholtz-equation*
                      *clausius-clapeyron-equation* *vant-hoff-equation*
                      *boltzmann-entropy-equation* *nernst-equation*
                      *arrhenius-equation* *ideal-gas-law*
                      *van-der-waals-equation* *raoults-law* *henrys-law*
                      *microcanonical-ensemble* *canonical-ensemble*
                      *grand-canonical-ensemble* *isothermal-isobaric-ensemble*))
    (register-node *ontology* node)))

(defun register-all-kinetics-nodes ()
  "Re-register all kinetics nodes in the current ontology."
  (dolist (node (list *reaction-rate* *rate-constant* *rate-law-concept*
                      *half-life-concept* *transition-state-theory*
                      *collision-theory* *reaction-coordinate*
                      *pre-exponential-factor*
                      *zero-order-reaction* *first-order-reaction*
                      *second-order-reaction* *pseudo-first-order*
                      *mixed-order-reaction*
                      *elementary-reaction* *unimolecular-reaction*
                      *bimolecular-reaction* *termolecular-reaction*
                      *chain-reaction-mechanism*
                      *sn1-mechanism* *sn2-mechanism*
                      *e1-mechanism* *e2-mechanism*
                      *electrophilic-aromatic-sub* *nucleophilic-aromatic-sub*
                      *radical-mechanism* *concerted-mechanism*
                      *homogeneous-catalysis* *heterogeneous-catalysis*
                      *enzyme-catalysis* *acid-catalysis-type* *base-catalysis-type*
                      *autocatalysis* *photocatalysis*
                      *michaelis-menten-kinetics*
                      *competitive-inhibition* *noncompetitive-inhibition*
                      *uncompetitive-inhibition* *allosteric-regulation*))
    (register-node *ontology* node)))

(defun register-all-electrochemistry-nodes ()
  "Re-register all electrochemistry nodes in the current ontology."
  (dolist (node (list *standard-hydrogen-electrode* *standard-cell-potential*
                      *overpotential* *faraday-constant* *electromotive-force*
                      *galvanic-cell* *electrolytic-cell*
                      *concentration-cell* *fuel-cell*
                      *anode-concept* *cathode-concept*
                      *reference-electrode* *ion-selective-electrode*
                      *lead-acid-battery* *lithium-ion-battery*
                      *nickel-metal-hydride-battery* *alkaline-battery*
                      *zinc-air-battery* *sodium-ion-battery* *solid-state-battery*
                      *li-half-reaction* *k-half-reaction*
                      *na-half-reaction* *mg-half-reaction*
                      *al-half-reaction* *zn-half-reaction*
                      *fe-half-reaction* *ni-half-reaction*
                      *sn-half-reaction* *pb-half-reaction*
                      *h-half-reaction* *cu-half-reaction*
                      *i2-half-reaction* *ag-half-reaction*
                      *br2-half-reaction* *o2-half-reaction*
                      *cl2-half-reaction* *au-half-reaction*
                      *mno4-half-reaction* *f2-half-reaction*
                      *cyclic-voltammetry* *potentiometry*
                      *coulometry* *amperometry* *impedance-spectroscopy*))
    (register-node *ontology* node)))

(defun register-all-acid-base-nodes ()
  "Re-register all acid-base nodes in the current ontology."
  (dolist (node (list *arrhenius-theory* *bronsted-lowry-theory* *lewis-theory*
                      *hard-soft-acid-base*
                      *ph-concept* *poh-concept* *pka-concept* *pkb-concept*
                      *ka-concept* *kb-concept* *kw-concept*
                      *conjugate-acid-base-pair* *amphoteric-concept*
                      *buffer-solution* *henderson-hasselbalch*
                      *equivalence-point* *titration-concept*
                      *neutralization-concept*
                      *polyprotic-acid-concept* *leveling-effect*
                      *methyl-orange* *bromothymol-blue* *phenolphthalein*
                      *litmus-indicator* *universal-indicator* *thymol-blue*))
    (register-node *ontology* node)))

(defun register-all-solutions-nodes ()
  "Re-register all solutions nodes in the current ontology."
  (dolist (node (list *solution-concept-node* *saturated-solution*
                      *unsaturated-solution* *supersaturated-solution*
                      *ideal-solution* *colloid* *suspension-concept*
                      *electrolyte-concept* *nonelectrolyte*
                      *molarity* *molality* *mole-fraction*
                      *mass-percent* *parts-per-million* *normality*
                      *boiling-point-elevation* *freezing-point-depression*
                      *osmotic-pressure-concept* *vapor-pressure-lowering*
                      *solubility-concept* *ksp-concept*
                      *like-dissolves-like* *common-ion-effect*
                      *solvation-concept*
                      *water-solvent* *ethanol-solvent* *acetone-solvent*
                      *dmso-solvent* *dmf-solvent* *hexane-solvent*
                      *dichloromethane-solvent* *thf-solvent*
                      *toluene-solvent* *diethyl-ether-solvent*))
    (register-node *ontology* node)))

(defun register-all-spectroscopy-nodes ()
  "Re-register all spectroscopy and analytical technique nodes in the current ontology."
  (dolist (node (list *uv-vis-spectroscopy* *infrared-spectroscopy*
                      *nmr-spectroscopy* *proton-nmr* *carbon-13-nmr*
                      *mass-spectrometry* *x-ray-crystallography*
                      *x-ray-fluorescence* *raman-spectroscopy*
                      *fluorescence-spectroscopy* *atomic-absorption*
                      *icp-oes* *icp-ms* *epr-spectroscopy*
                      *mossbauer-spectroscopy*
                      *distillation* *filtration* *extraction*
                      *recrystallization* *centrifugation*
                      *electrophoresis-technique*
                      *gas-chromatography* *hplc*
                      *thin-layer-chromatography* *column-chromatography*
                      *ion-exchange-chromatography* *size-exclusion-chromatography*
                      *affinity-chromatography*))
    (register-node *ontology* node)))

(defun register-all-crystal-structure-nodes ()
  "Re-register all crystal structure nodes in the current ontology."
  (dolist (node (list *cubic-system* *tetragonal-system* *orthorhombic-system*
                      *hexagonal-system* *trigonal-system*
                      *monoclinic-system* *triclinic-system*
                      *fcc-structure* *bcc-structure* *hcp-structure*
                      *simple-cubic-structure* *diamond-cubic-structure*
                      *rock-salt-structure* *cesium-chloride-structure*
                      *zinc-blende-structure* *wurtzite-structure*
                      *fluorite-structure* *rutile-structure*
                      *perovskite-structure* *spinel-structure*
                      *unit-cell* *bravais-lattice* *miller-indices*
                      *braggs-law* *band-theory*
                      *semiconductor-concept* *superconductor-concept*
                      *defect-concept* *alloy-concept*))
    (register-node *ontology* node)))

(defun register-all-biochemistry-nodes ()
  "Re-register all biochemistry nodes in the current ontology."
  (dolist (node (list *adenine* *guanine* *cytosine* *thymine* *uracil*
                      *atp* *adp* *gtp* *camp*
                      *nad-plus* *nadph* *fadh2* *coenzyme-a*
                      *d-glucose* *d-fructose* *d-galactose* *d-mannose*
                      *d-ribose* *d-deoxyribose* *d-xylose*
                      *sucrose-sugar* *lactose* *maltose* *cellobiose*
                      *starch-molecule* *glycogen-molecule*
                      *cellulose-molecule* *chitin-molecule*
                      *fatty-acid-concept* *triglyceride* *phospholipid*
                      *cholesterol-molecule* *sphingolipid* *prostaglandin*
                      *vitamin-a* *vitamin-b1* *vitamin-b2* *vitamin-b3*
                      *vitamin-b5* *vitamin-b6* *vitamin-b7* *vitamin-b9*
                      *vitamin-b12* *vitamin-c* *vitamin-d* *vitamin-e* *vitamin-k*
                      *glycolysis* *citric-acid-cycle* *oxidative-phosphorylation*
                      *photosynthesis-pathway* *beta-oxidation*
                      *gluconeogenesis* *pentose-phosphate-pathway*
                      *urea-cycle* *fatty-acid-synthesis*
                      *oxidoreductases* *transferases* *hydrolases*
                      *lyases* *isomerases* *ligases* *translocases*))
    (register-node *ontology* node)))

(defun register-all-laws-nodes ()
  "Re-register all chemical laws and principles nodes in the current ontology."
  (dolist (node (list *law-conservation-mass* *law-definite-proportions*
                      *law-multiple-proportions* *law-combining-volumes*
                      *avogadros-law* *daltons-law*
                      *boyles-law* *charles-law* *grahams-law*
                      *faradays-laws* *law-mass-action*
                      *le-chatelier-principle*
                      *aufbau-principle* *pauli-exclusion* *hunds-rule*
                      *heisenberg-uncertainty* *octet-rule* *vsepr-theory*
                      *markovnikov-rule* *zaitsev-rule*
                      *le-bel-vant-hoff* *woodward-hoffmann-rules*
                      *curtin-hammett-principle* *hammonds-postulate*
                      *chatelier-braun*
                      *atomic-radius-trend* *ionization-energy-trend*
                      *electronegativity-trend* *electron-affinity-trend*
                      *metallic-character-trend*))
    (register-node *ontology* node)))

;;; ===========================================================================
;;; Define all relation types
;;; ===========================================================================

(defun define-all-relations ()
  "Define all relation types used in the chemistry domain."
  (define-relation :is-a
    :inverse :has-subtype :transitive t
    :description "Taxonomic subsumption")
  (define-relation :has-part
    :inverse :part-of
    :description "Mereological composition")
  (define-relation :composed-of
    :inverse :component-of
    :description "Material composition")
  (define-relation :bonded-to
    :symmetric t
    :description "Chemical bond between atoms/elements")
  (define-relation :reacts-with
    :symmetric t
    :description "Can undergo chemical reaction with")
  (define-relation :produces
    :inverse :produced-by
    :description "Reaction produces product")
  (define-relation :catalyzes
    :description "Speeds up a reaction without being consumed")
  (define-relation :inhibits
    :description "Slows or prevents a reaction")
  (define-relation :dissolves-in
    :description "Soluble in the target solvent")
  (define-relation :in-group
    :inverse :group-contains
    :description "Element belongs to periodic group")
  (define-relation :in-period
    :inverse :period-contains
    :description "Element belongs to periodic period")
  (define-relation :in-block
    :inverse :block-contains
    :description "Element belongs to orbital block")
  (define-relation :has-allotrope
    :symmetric t
    :description "Different structural forms of same element")
  (define-relation :isotope-of
    :symmetric t
    :description "Same element, different neutron count")
  (define-relation :decays-to
    :description "Radioactive decay product")
  (define-relation :oxidation-state
    :description "Accessible oxidation state")
  (define-relation :exhibits-property
    :description "Node exhibits a chemical/physical property")
  (define-relation :transition-from
    :description "Phase transition starts from this state")
  (define-relation :transition-to
    :description "Phase transition goes to this state")
  (define-relation :subtype-of
    :inverse :supertype-of :transitive t
    :description "Reaction/bond subtype hierarchy")
  (define-relation :contains-group
    :inverse :group-found-in
    :description "Molecule contains functional group")

  ;; New relation types for expanded ontology
  (define-relation :precursor-to
    :inverse :derived-from
    :description "Biosynthetic or chemical precursor relationship")
  (define-relation :participates-in
    :inverse :has-participant
    :description "Entity participates in a pathway or process")
  (define-relation :used-in
    :inverse :uses
    :description "Technique or method used in a context")
  (define-relation :governed-by
    :inverse :governs
    :description "Phenomenon governed by a law or principle")
  (define-relation :pairs-with
    :symmetric t
    :description "Base pairing in nucleic acids")
  (define-relation :has-structure
    :inverse :structure-of
    :description "Crystal structure type of a compound or element")
  (define-relation :measured-by
    :inverse :measures
    :description "Quantity measured by a technique"))

;;; ===========================================================================
;;; Periodic table element-to-structure edges
;;; ===========================================================================

(defun relate-elements-to-periodic-table ()
  "Create :in-group, :in-period, and :in-block edges for all elements."
  ;; Each entry: (element-var group period block)
  ;; group is NIL for lanthanides/actinides (they have no standard group assignment)
  (let ((elements-data
          (list
           ;; Period 1
           (list *hydrogen*    1  1 :s)
           (list *helium*     18  1 :s)
           ;; Period 2
           (list *lithium*     1  2 :s)
           (list *beryllium*   2  2 :s)
           (list *boron*      13  2 :p)
           (list *carbon*     14  2 :p)
           (list *nitrogen*   15  2 :p)
           (list *oxygen*     16  2 :p)
           (list *fluorine*   17  2 :p)
           (list *neon*       18  2 :p)
           ;; Period 3
           (list *sodium*      1  3 :s)
           (list *magnesium*   2  3 :s)
           (list *aluminium*  13  3 :p)
           (list *silicon*    14  3 :p)
           (list *phosphorus* 15  3 :p)
           (list *sulfur*     16  3 :p)
           (list *chlorine*   17  3 :p)
           (list *argon*      18  3 :p)
           ;; Period 4
           (list *potassium*   1  4 :s)
           (list *calcium*     2  4 :s)
           (list *scandium*    3  4 :d)
           (list *titanium*    4  4 :d)
           (list *vanadium*    5  4 :d)
           (list *chromium*    6  4 :d)
           (list *manganese*   7  4 :d)
           (list *iron*        8  4 :d)
           (list *cobalt*      9  4 :d)
           (list *nickel*     10  4 :d)
           (list *copper*     11  4 :d)
           (list *zinc*       12  4 :d)
           (list *gallium*    13  4 :p)
           (list *germanium*  14  4 :p)
           (list *arsenic*    15  4 :p)
           (list *selenium*   16  4 :p)
           (list *bromine*    17  4 :p)
           (list *krypton*    18  4 :p)
           ;; Period 5
           (list *rubidium*    1  5 :s)
           (list *strontium*   2  5 :s)
           (list *yttrium*     3  5 :d)
           (list *zirconium*   4  5 :d)
           (list *niobium*     5  5 :d)
           (list *molybdenum*  6  5 :d)
           (list *technetium*  7  5 :d)
           (list *ruthenium*   8  5 :d)
           (list *rhodium*     9  5 :d)
           (list *palladium*  10  5 :d)
           (list *silver*     11  5 :d)
           (list *cadmium*    12  5 :d)
           (list *indium*     13  5 :p)
           (list *tin*        14  5 :p)
           (list *antimony*   15  5 :p)
           (list *tellurium*  16  5 :p)
           (list *iodine*     17  5 :p)
           (list *xenon*      18  5 :p)
           ;; Period 6
           (list *caesium*     1  6 :s)
           (list *barium*      2  6 :s)
           ;; Lanthanides (group = nil, period 6, f-block)
           (list *lanthanum*   nil 6 :f)
           (list *cerium*      nil 6 :f)
           (list *praseodymium* nil 6 :f)
           (list *neodymium*   nil 6 :f)
           (list *promethium*  nil 6 :f)
           (list *samarium*    nil 6 :f)
           (list *europium*    nil 6 :f)
           (list *gadolinium*  nil 6 :f)
           (list *terbium*     nil 6 :f)
           (list *dysprosium*  nil 6 :f)
           (list *holmium*     nil 6 :f)
           (list *erbium*      nil 6 :f)
           (list *thulium*     nil 6 :f)
           (list *ytterbium*   nil 6 :f)
           (list *lutetium*    nil 6 :d)
           ;; Back to period 6 d-block and p-block
           (list *hafnium*     4  6 :d)
           (list *tantalum*    5  6 :d)
           (list *tungsten*    6  6 :d)
           (list *rhenium*     7  6 :d)
           (list *osmium*      8  6 :d)
           (list *iridium*     9  6 :d)
           (list *platinum*   10  6 :d)
           (list *gold*       11  6 :d)
           (list *mercury*    12  6 :d)
           (list *thallium*   13  6 :p)
           (list *lead*       14  6 :p)
           (list *bismuth*    15  6 :p)
           (list *polonium*   16  6 :p)
           (list *astatine*   17  6 :p)
           (list *radon*      18  6 :p)
           ;; Period 7
           (list *francium*    1  7 :s)
           (list *radium*      2  7 :s)
           ;; Actinides (group = nil, period 7, f-block)
           (list *actinium*    nil 7 :f)
           (list *thorium*     nil 7 :f)
           (list *protactinium* nil 7 :f)
           (list *uranium*     nil 7 :f)
           (list *neptunium*   nil 7 :f)
           (list *plutonium*   nil 7 :f)
           (list *americium*   nil 7 :f)
           (list *curium*      nil 7 :f)
           (list *berkelium*   nil 7 :f)
           (list *californium* nil 7 :f)
           (list *einsteinium* nil 7 :f)
           (list *fermium*     nil 7 :f)
           (list *mendelevium* nil 7 :f)
           (list *nobelium*    nil 7 :f)
           (list *lawrencium*  nil 7 :d)
           ;; Back to period 7 d-block and p-block
           (list *rutherfordium* 4  7 :d)
           (list *dubnium*       5  7 :d)
           (list *seaborgium*    6  7 :d)
           (list *bohrium*       7  7 :d)
           (list *hassium*       8  7 :d)
           (list *meitnerium*    9  7 :d)
           (list *darmstadtium* 10  7 :d)
           (list *roentgenium*  11  7 :d)
           (list *copernicium*  12  7 :d)
           (list *nihonium*     13  7 :p)
           (list *flerovium*    14  7 :p)
           (list *moscovium*    15  7 :p)
           (list *livermorium*  16  7 :p)
           (list *tennessine*   17  7 :p)
           (list *oganesson*    18  7 :p))))
    (dolist (entry elements-data)
      (destructuring-bind (element group period block) entry
        (when group
          (relate element :in-group (get-group-node group)))
        (relate element :in-period (get-period-node period))
        (relate element :in-block (get-block-node block))))))

;;; ===========================================================================
;;; Particle composition edges
;;; ===========================================================================

(defun relate-particle-composition ()
  "Create composition edges for composite particles."
  ;; Proton = uud
  (relate *proton* :composed-of *up-quark*)
  (relate *proton* :composed-of *down-quark*)
  ;; Neutron = udd
  (relate *neutron* :composed-of *up-quark*)
  (relate *neutron* :composed-of *down-quark*)
  ;; Pion+ = u d-bar
  (relate *pion-plus* :composed-of *up-quark*)
  (relate *pion-plus* :composed-of *down-quark*)
  ;; Pion- = d u-bar
  (relate *pion-minus* :composed-of *down-quark*)
  (relate *pion-minus* :composed-of *up-quark*)
  ;; Pion0 = (uu-bar + dd-bar)/sqrt(2)
  (relate *pion-zero* :composed-of *up-quark*)
  (relate *pion-zero* :composed-of *down-quark*)
  ;; Atoms have protons, neutrons, and electrons
  (relate *hydrogen* :has-part *proton*)
  (relate *hydrogen* :has-part *electron*))

;;; ===========================================================================
;;; Phase transition edges
;;; ===========================================================================

(defun relate-phase-transitions ()
  "Create :transition-from and :transition-to edges for all phase transitions."
  (let ((transitions (list *melting* *freezing* *vaporization* *condensation*
                           *sublimation* *deposition*
                           *ionization-transition* *recombination-transition*)))
    (dolist (pt transitions)
      (relate pt :transition-from (transition-from pt))
      (relate pt :transition-to (transition-to pt)))))

;;; ===========================================================================
;;; Bond type hierarchy edges
;;; ===========================================================================

(defun relate-bond-hierarchy ()
  "Create :subtype-of edges for the bond type hierarchy."
  ;; Covalent bond subtypes
  (relate *single-covalent-bond*     :subtype-of *polar-covalent-bond*
          :properties '((:note . "Single bonds can be polar")))
  (relate *single-covalent-bond*     :subtype-of *nonpolar-covalent-bond*
          :properties '((:note . "Single bonds can be nonpolar")))
  ;; Polar and nonpolar are subtypes of a general covalent category
  ;; but we model them as bond nodes, not abstract types.
  ;; Coordinate bond is a special case of covalent bonding.
  (relate *coordinate-covalent-bond* :subtype-of *single-covalent-bond*)
  ;; Aromatic bond as special delocalized covalent bond
  ;; Van der Waals subtypes
  (relate *london-dispersion-force*  :subtype-of *dipole-dipole-force*
          :properties '((:note . "London dispersion is a subset of van der Waals forces")))
  ;; Ion-dipole as a distinct intermolecular force
  )

;;; ===========================================================================
;;; Reaction type hierarchy edges
;;; ===========================================================================

(defun relate-reaction-hierarchy ()
  "Create :subtype-of edges for reaction type hierarchy."
  ;; Nuclear reactions
  (relate *nuclear-fission-node*      :subtype-of *redox-reaction-node*
          :properties '((:note . "Nuclear fission involves extreme changes in oxidation")))
  (relate *nuclear-fusion-node*       :subtype-of *redox-reaction-node*
          :properties '((:note . "Nuclear fusion involves extreme changes in oxidation")))
  (relate *radioactive-decay-node*    :subtype-of *nuclear-fission-node*
          :properties '((:note . "Decay is spontaneous nuclear transformation")))
  ;; Electrochemical is a subtype of redox
  (relate *electrochemical-reaction-node* :subtype-of *redox-reaction-node*)
  ;; Combustion is a type of redox reaction
  (relate *combustion-reaction-node*  :subtype-of *redox-reaction-node*)
  ;; Disproportionation is a special type of redox
  (relate *disproportionation-reaction-node* :subtype-of *redox-reaction-node*)
  ;; Precipitation is a subtype of double replacement
  (relate *precipitation-reaction-node* :subtype-of *double-replacement-node*)
  ;; Acid-base (neutralization) is a type of double replacement
  (relate *acid-base-reaction-node*   :subtype-of *double-replacement-node*)
  ;; Hydrolysis and condensation are inverses conceptually; both relate to substitution
  (relate *hydrolysis-reaction-node*  :subtype-of *substitution-reaction-node*)
  ;; Polymerization can be via addition or condensation
  (relate *polymerization-reaction-node* :subtype-of *addition-reaction-node*
          :properties '((:note . "Addition polymerization")))
  (relate *polymerization-reaction-node* :subtype-of *condensation-reaction-node*
          :properties '((:note . "Condensation polymerization"))))

;;; ===========================================================================
;;; Key chemistry relationship edges
;;; ===========================================================================

(defun relate-chemistry-properties ()
  "Create property and reactivity edges for elements and groups."
  ;; Noble gases exhibit chemical inertness
  (dolist (elem (list *helium* *neon* *argon* *krypton* *xenon* *radon* *oganesson*))
    (relate elem :exhibits-property *chemical-inertness*))

  ;; Alkali metals react vigorously with water
  (dolist (elem (list *lithium* *sodium* *potassium* *rubidium* *caesium* *francium*))
    (relate elem :reacts-with *water-concept*))

  ;; Halogens form diatomic molecules
  (dolist (elem (list *fluorine* *chlorine* *bromine* *iodine* *astatine*))
    (relate elem :exhibits-property *diatomic-property*))

  ;; Other diatomic elements (H2, N2, O2)
  (dolist (elem (list *hydrogen* *nitrogen* *oxygen*))
    (relate elem :exhibits-property *diatomic-property*))

  ;; Halogens exhibit high electronegativity
  (dolist (elem (list *fluorine* *chlorine* *bromine* *iodine*))
    (relate elem :exhibits-property *high-electronegativity*))

  ;; Oxygen and nitrogen also exhibit high electronegativity
  (relate *oxygen*   :exhibits-property *high-electronegativity*)
  (relate *nitrogen* :exhibits-property *high-electronegativity*)

  ;; Radioactive elements
  (dolist (elem (list *technetium* *promethium* *polonium* *astatine* *radon*
                      *francium* *radium* *actinium* *thorium* *protactinium*
                      *uranium* *neptunium* *plutonium* *americium* *curium*
                      *berkelium* *californium* *einsteinium* *fermium*
                      *mendelevium* *nobelium* *lawrencium*
                      *rutherfordium* *dubnium* *seaborgium* *bohrium*
                      *hassium* *meitnerium* *darmstadtium* *roentgenium*
                      *copernicium* *nihonium* *flerovium* *moscovium*
                      *livermorium* *tennessine* *oganesson*))
    (relate elem :exhibits-property *radioactivity-property*))

  ;; Alkali metals form ionic bonds with halogens
  (dolist (metal (list *lithium* *sodium* *potassium* *rubidium* *caesium*))
    (dolist (halogen (list *fluorine* *chlorine* *bromine* *iodine*))
      (relate metal :reacts-with halogen)))

  ;; Alkaline earth metals react with water (less vigorously)
  (dolist (elem (list *calcium* *strontium* *barium* *radium*))
    (relate elem :reacts-with *water-concept*))

  ;; Hydrogen reacts with oxygen (combustion / synthesis of water)
  (relate *hydrogen* :reacts-with *oxygen*)

  ;; Carbon allotropes: carbon has allotropes (represented as a self-relation note)
  (relate *carbon* :has-allotrope *carbon*
          :properties '((:forms . "diamond, graphite, fullerene, graphene, amorphous carbon")))

  ;; Tin has allotropes
  (relate *tin* :has-allotrope *tin*
          :properties '((:forms . "white tin (beta), gray tin (alpha)")))

  ;; Iron reacts with oxygen (rusting / corrosion)
  (relate *iron* :reacts-with *oxygen*))

;;; ===========================================================================
;;; Bond-element relationships
;;; ===========================================================================

(defun relate-bond-properties ()
  "Create edges connecting bond types to relevant elements and properties."
  ;; Metallic bonding is exhibited by metals
  (dolist (elem (list *iron* *copper* *gold* *silver* *platinum*
                      *aluminium* *titanium* *tungsten* *zinc* *nickel*))
    (relate elem :bonded-to *metallic-bond-node*))

  ;; Hydrogen bonding involves F, O, N with H
  (dolist (elem (list *fluorine* *oxygen* *nitrogen*))
    (relate elem :bonded-to *hydrogen-bond*))

  ;; Common covalent bonds
  (relate *carbon* :bonded-to *single-covalent-bond*)
  (relate *carbon* :bonded-to *double-covalent-bond*)
  (relate *carbon* :bonded-to *triple-covalent-bond*)
  (relate *carbon* :bonded-to *aromatic-bond*)
  (relate *nitrogen* :bonded-to *triple-covalent-bond*)
  (relate *oxygen* :bonded-to *double-covalent-bond*))

;;; ===========================================================================
;;; Functional group relationships
;;; ===========================================================================

(defun relate-functional-group-hierarchy ()
  "Create hierarchy and composition edges for functional groups."
  ;; Methyl is a specific alkyl group
  (relate *methyl-group* :subtype-of *alkyl-group*)
  ;; Aldehyde and ketone contain carbonyl
  (relate *aldehyde-group* :has-part *carbonyl-group*)
  (relate *ketone-group*   :has-part *carbonyl-group*)
  ;; Carboxyl contains carbonyl and hydroxyl
  (relate *carboxyl-group* :has-part *carbonyl-group*)
  (relate *carboxyl-group* :has-part *hydroxyl-group*)
  ;; Ester contains carbonyl
  (relate *ester-group*    :has-part *carbonyl-group*)
  ;; Amide contains carbonyl
  (relate *amide-group*    :has-part *carbonyl-group*)
  ;; Anhydride contains two carbonyls conceptually
  (relate *anhydride-group* :has-part *carbonyl-group*)
  ;; Acyl halide contains carbonyl
  (relate *acyl-halide-group* :has-part *carbonyl-group*)
  ;; Functional groups composed of specific elements
  (relate *hydroxyl-group*  :composed-of *oxygen*)
  (relate *hydroxyl-group*  :composed-of *hydrogen*)
  (relate *amino-group*     :composed-of *nitrogen*)
  (relate *amino-group*     :composed-of *hydrogen*)
  (relate *thiol-group*     :composed-of *sulfur*)
  (relate *thiol-group*     :composed-of *hydrogen*)
  (relate *phosphate-group* :composed-of *phosphorus*)
  (relate *phosphate-group* :composed-of *oxygen*)
  (relate *nitro-group*     :composed-of *nitrogen*)
  (relate *nitro-group*     :composed-of *oxygen*)
  (relate *nitrile-group*   :composed-of *carbon*)
  (relate *nitrile-group*   :composed-of *nitrogen*)
  (relate *carbonyl-group*  :composed-of *carbon*)
  (relate *carbonyl-group*  :composed-of *oxygen*)
  (relate *sulfonyl-group*  :composed-of *sulfur*)
  (relate *sulfonyl-group*  :composed-of *oxygen*)
  (relate *fluoro-group*    :composed-of *fluorine*)
  (relate *chloro-group*    :composed-of *chlorine*)
  (relate *bromo-group*     :composed-of *bromine*)
  (relate *iodo-group*      :composed-of *iodine*))

;;; ===========================================================================
;;; Reaction-element relationships
;;; ===========================================================================

(defun relate-reaction-properties ()
  "Create edges connecting reactions to relevant elements and concepts."
  ;; Combustion requires oxygen
  (relate *combustion-reaction-node* :reacts-with *oxygen*)
  ;; Platinum catalyzes many reactions
  (relate *platinum* :catalyzes *combustion-reaction-node*)
  (relate *platinum* :catalyzes *redox-reaction-node*)
  ;; Iron catalyzes Haber process (synthesis)
  (relate *iron* :catalyzes *synthesis-reaction-node*)
  ;; Nickel catalyzes hydrogenation (addition)
  (relate *nickel* :catalyzes *addition-reaction-node*)
  ;; Palladium catalyzes cross-coupling (substitution)
  (relate *palladium* :catalyzes *substitution-reaction-node*)
  ;; Uranium undergoes fission
  (relate *uranium* :reacts-with *nuclear-fission-node*)
  ;; Hydrogen undergoes fusion
  (relate *hydrogen* :reacts-with *nuclear-fusion-node*))

;;; ===========================================================================
;;; Isotope relationships
;;; ===========================================================================

(defun relate-isotopes ()
  "Create :isotope-of edges from each isotope to its parent element,
:exhibits-property edges for radioactive isotopes, and decay chain edges."
  ;; Each isotope :isotope-of its parent element
  (dolist (iso (list *protium* *deuterium* *tritium*
                     *helium-3* *helium-4*
                     *carbon-12* *carbon-13* *carbon-14*
                     *nitrogen-14* *nitrogen-15*
                     *oxygen-16* *oxygen-17* *oxygen-18*
                     *fluorine-19*
                     *phosphorus-31* *phosphorus-32*
                     *sulfur-32* *sulfur-35*
                     *chlorine-35* *chlorine-37*
                     *potassium-39* *potassium-40*
                     *iron-56*
                     *cobalt-60*
                     *strontium-90*
                     *technetium-99m*
                     *iodine-127* *iodine-131*
                     *caesium-137*
                     *radon-222*
                     *radium-226*
                     *thorium-232*
                     *uranium-235* *uranium-238*
                     *plutonium-239* *plutonium-238*
                     *americium-241*
                     *lead-206* *lead-207* *lead-208*))
    (relate iso :isotope-of (isotope-element iso)))

  ;; Radioactive isotopes :exhibits-property *radioactivity-property*
  (dolist (iso (list *tritium* *carbon-14* *phosphorus-32* *sulfur-35*
                     *potassium-40* *cobalt-60* *strontium-90*
                     *technetium-99m* *iodine-131* *caesium-137*
                     *radon-222* *radium-226* *thorium-232*
                     *uranium-235* *uranium-238*
                     *plutonium-239* *plutonium-238* *americium-241*))
    (relate iso :exhibits-property *radioactivity-property*))

  ;; Decay chains
  (relate *uranium-238* :decays-to *lead-206*)
  (relate *uranium-235* :decays-to *lead-207*)
  (relate *thorium-232* :decays-to *lead-208*)
  (relate *radium-226*  :decays-to *radon-222*))

;;; ===========================================================================
;;; Compound-to-element composition edges
;;; ===========================================================================

(defun relate-compounds-to-elements ()
  "Create :composed-of edges from key compounds to their constituent elements."
  (relate *water* :composed-of *hydrogen*)
  (relate *water* :composed-of *oxygen*)

  (relate *carbon-dioxide* :composed-of *carbon*)
  (relate *carbon-dioxide* :composed-of *oxygen*)

  (relate *carbon-monoxide* :composed-of *carbon*)
  (relate *carbon-monoxide* :composed-of *oxygen*)

  (relate *ammonia* :composed-of *nitrogen*)
  (relate *ammonia* :composed-of *hydrogen*)

  (relate *sodium-chloride* :composed-of *sodium*)
  (relate *sodium-chloride* :composed-of *chlorine*)

  (relate *sulfuric-acid* :composed-of *hydrogen*)
  (relate *sulfuric-acid* :composed-of *sulfur*)
  (relate *sulfuric-acid* :composed-of *oxygen*)

  (relate *hydrochloric-acid* :composed-of *hydrogen*)
  (relate *hydrochloric-acid* :composed-of *chlorine*)

  (relate *nitric-acid* :composed-of *hydrogen*)
  (relate *nitric-acid* :composed-of *nitrogen*)
  (relate *nitric-acid* :composed-of *oxygen*)

  (relate *methane-compound* :composed-of *carbon*)
  (relate *methane-compound* :composed-of *hydrogen*)

  (relate *hydrogen-sulfide* :composed-of *hydrogen*)
  (relate *hydrogen-sulfide* :composed-of *sulfur*)

  (relate *ozone* :composed-of *oxygen*)

  (relate *sodium-hydroxide* :composed-of *sodium*)
  (relate *sodium-hydroxide* :composed-of *oxygen*)
  (relate *sodium-hydroxide* :composed-of *hydrogen*)

  (relate *calcium-carbonate-compound* :composed-of *calcium*)
  (relate *calcium-carbonate-compound* :composed-of *carbon*)
  (relate *calcium-carbonate-compound* :composed-of *oxygen*)

  (relate *silicon-dioxide* :composed-of *silicon*)
  (relate *silicon-dioxide* :composed-of *oxygen*)

  (relate *aluminium-oxide* :composed-of *aluminium*)
  (relate *aluminium-oxide* :composed-of *oxygen*)

  (relate *iron-oxide-iii* :composed-of *iron*)
  (relate *iron-oxide-iii* :composed-of *oxygen*)

  (relate *benzene* :composed-of *carbon*)
  (relate *benzene* :composed-of *hydrogen*))

;;; ===========================================================================
;;; Amino acid property edges
;;; ===========================================================================

(defun relate-amino-acid-properties ()
  "Create :contains-group edges for amino acids."
  ;; All amino acids contain amino and carboxyl groups
  (dolist (aa (list *glycine* *alanine* *valine* *leucine* *isoleucine*
                    *proline* *phenylalanine* *tryptophan* *methionine*
                    *serine* *threonine* *asparagine* *glutamine*
                    *tyrosine* *cysteine*
                    *lysine* *arginine* *histidine*
                    *aspartic-acid* *glutamic-acid*))
    (relate aa :contains-group *amino-group*)
    (relate aa :contains-group *carboxyl-group*))

  ;; Specific side-chain functional groups
  (relate *cysteine*      :contains-group *thiol-group*)
  (relate *methionine*    :contains-group *thioether-group*)
  (relate *phenylalanine* :contains-group *phenyl-group*)
  (relate *tyrosine*      :contains-group *hydroxyl-group*)
  (relate *histidine*     :contains-group *imine-group*))

;;; ===========================================================================
;;; Organic class hierarchy edges
;;; ===========================================================================

(defun relate-organic-class-hierarchy ()
  "Create :subtype-of edges for the organic compound class hierarchy."
  (relate *cycloalkanes-class*           :subtype-of *alkanes-class*)
  (relate *dienes-class*                 :subtype-of *alkenes-class*)
  (relate *polycyclic-aromatics-class*   :subtype-of *aromatics-class*)
  (relate *diols-class*                  :subtype-of *alcohols-class*)
  (relate *polyols-class*                :subtype-of *alcohols-class*)
  (relate *phenols-class*                :subtype-of *alcohols-class*)
  (relate *epoxides-class*               :subtype-of *ethers-class*)
  (relate *primary-amines-class*         :subtype-of *amines-class*)
  (relate *secondary-amines-class*       :subtype-of *amines-class*)
  (relate *tertiary-amines-class*        :subtype-of *amines-class*)
  (relate *addition-polymers-class*      :subtype-of *polymers-class*)
  (relate *condensation-polymers-class*  :subtype-of *polymers-class*)
  (relate *copolymers-class*             :subtype-of *polymers-class*)
  (relate *proteins-class*               :subtype-of *condensation-polymers-class*)
  (relate *nucleic-acids-class*          :subtype-of *condensation-polymers-class*)
  (relate *polysaccharides-class*        :subtype-of *condensation-polymers-class*))

;;; ===========================================================================
;;; Half-reaction to element edges
;;; ===========================================================================

(defun relate-half-reactions-to-elements ()
  "Create :composed-of edges from half-reactions to the relevant element."
  (relate *li-half-reaction*   :composed-of *lithium*)
  (relate *k-half-reaction*    :composed-of *potassium*)
  (relate *na-half-reaction*   :composed-of *sodium*)
  (relate *mg-half-reaction*   :composed-of *magnesium*)
  (relate *al-half-reaction*   :composed-of *aluminium*)
  (relate *zn-half-reaction*   :composed-of *zinc*)
  (relate *fe-half-reaction*   :composed-of *iron*)
  (relate *ni-half-reaction*   :composed-of *nickel*)
  (relate *sn-half-reaction*   :composed-of *tin*)
  (relate *pb-half-reaction*   :composed-of *lead*)
  (relate *h-half-reaction*    :composed-of *hydrogen*)
  (relate *cu-half-reaction*   :composed-of *copper*)
  (relate *ag-half-reaction*   :composed-of *silver*)
  (relate *au-half-reaction*   :composed-of *gold*)
  (relate *f2-half-reaction*   :composed-of *fluorine*)
  (relate *cl2-half-reaction*  :composed-of *chlorine*)
  (relate *br2-half-reaction*  :composed-of *bromine*)
  (relate *i2-half-reaction*   :composed-of *iodine*))

;;; ===========================================================================
;;; Biochemistry relationship edges
;;; ===========================================================================

(defun relate-biochemistry ()
  "Create edges for biochemistry: base pairing, pathway participation, and vitamin precursors."
  ;; Base pairing
  (relate *adenine* :pairs-with *thymine*)
  (relate *adenine* :pairs-with *uracil*)
  (relate *guanine* :pairs-with *cytosine*)

  ;; ATP metabolism
  (relate *atp* :participates-in *glycolysis*)
  (relate *atp* :participates-in *oxidative-phosphorylation*)

  ;; Pathway connections
  (relate *d-glucose*   :participates-in *glycolysis*)
  (relate *coenzyme-a*  :participates-in *citric-acid-cycle*)
  (relate *coenzyme-a*  :participates-in *beta-oxidation*)
  (relate *nad-plus*    :participates-in *oxidative-phosphorylation*)
  (relate *fadh2*       :participates-in *oxidative-phosphorylation*)
  (relate *nadph*       :participates-in *fatty-acid-synthesis*)
  (relate *d-ribose*    :participates-in *pentose-phosphate-pathway*)

  ;; Vitamin -> cofactor precursor relationships
  (relate *vitamin-b3* :precursor-to *nad-plus*)
  (relate *vitamin-b2* :precursor-to *fadh2*)
  (relate *vitamin-b5* :precursor-to *coenzyme-a*))

;;; ===========================================================================
;;; Crystal structure to element edges
;;; ===========================================================================

(defun relate-crystal-structures-to-elements ()
  "Create :has-structure edges from elements/compounds to their crystal structure types."
  ;; FCC metals
  (relate *copper*    :has-structure *fcc-structure*)
  (relate *gold*      :has-structure *fcc-structure*)
  (relate *silver*    :has-structure *fcc-structure*)
  (relate *aluminium* :has-structure *fcc-structure*)

  ;; BCC metals
  (relate *iron*      :has-structure *bcc-structure*)
  (relate *chromium*  :has-structure *bcc-structure*)
  (relate *tungsten*  :has-structure *bcc-structure*)

  ;; HCP metals
  (relate *magnesium* :has-structure *hcp-structure*)
  (relate *titanium*  :has-structure *hcp-structure*)
  (relate *zinc*      :has-structure *hcp-structure*)

  ;; Diamond cubic
  (relate *carbon*    :has-structure *diamond-cubic-structure*)
  (relate *silicon*   :has-structure *diamond-cubic-structure*)

  ;; Ionic crystal structures
  (relate *sodium-chloride* :has-structure *rock-salt-structure*))

;;; ===========================================================================
;;; Spectroscopy hierarchy edges
;;; ===========================================================================

(defun relate-spectroscopy-hierarchy ()
  "Create :subtype-of edges for spectroscopy technique hierarchy."
  (relate *proton-nmr*    :subtype-of *nmr-spectroscopy*)
  (relate *carbon-13-nmr* :subtype-of *nmr-spectroscopy*)
  (relate *icp-ms*        :subtype-of *mass-spectrometry*))

;;; ===========================================================================
;;; Laws to domain edges
;;; ===========================================================================

(defun relate-laws-to-domains ()
  "Create :governs edges from laws/principles to the phenomena they govern."
  (relate *law-conservation-mass*   :governs *synthesis-reaction-node*)
  (relate *le-chatelier-principle*  :governs *equilibrium-constant*)
  (relate *hunds-rule*              :governs *aufbau-principle*)
  (relate *markovnikov-rule*        :governs *addition-reaction-node*)
  (relate *zaitsev-rule*            :governs *elimination-reaction-node*)
  (relate *woodward-hoffmann-rules* :governs *concerted-mechanism*)
  (relate *arrhenius-equation*      :governs *rate-constant*))

;;; ===========================================================================
;;; Convenience lookup functions
;;; ===========================================================================

(defun find-element (name)
  "Find a chemical element node by its name string (case-insensitive)."
  (let ((results (find-nodes :type 'chemical-element
                             :name-contains name)))
    (find name results
          :key #'node-name
          :test #'string-equal)))

(defun find-element-by-symbol (sym)
  "Find a chemical element node by its element symbol string (e.g. \"H\", \"He\")."
  (dolist (node (nodes-of-type 'chemical-element))
    (when (string-equal (element-symbol node) sym)
      (return node))))

(defun find-element-by-number (z)
  "Find a chemical element node by its atomic number Z."
  (dolist (node (nodes-of-type 'chemical-element))
    (when (eql (atomic-number node) z)
      (return node))))

;;; ===========================================================================
;;; Master initialization function
;;; ===========================================================================

(defun initialize-chemistry ()
  "Initialize the chemistry domain: create the ontology, define relations,
register all nodes, create periodic table structure, and establish all edges."
  ;; 1. Create/reset the global ontology
  (setf *ontology* (make-ontology "whole-world"))

  ;; 2. Define all relation types
  (define-all-relations)

  ;; 3. Re-register all nodes from original files
  (register-all-element-nodes)
  (register-all-particle-nodes)
  (register-all-bond-nodes)
  (register-all-state-nodes)
  (register-all-functional-group-nodes)
  (register-all-reaction-nodes)

  ;; 4. Re-register all nodes from new files
  (register-all-compound-nodes)
  (register-all-isotope-nodes)
  (register-all-amino-acid-nodes)
  (register-all-organic-class-nodes)
  (register-all-thermodynamics-nodes)
  (register-all-kinetics-nodes)
  (register-all-electrochemistry-nodes)
  (register-all-acid-base-nodes)
  (register-all-solutions-nodes)
  (register-all-spectroscopy-nodes)
  (register-all-crystal-structure-nodes)
  (register-all-biochemistry-nodes)
  (register-all-laws-nodes)

  ;; 5. Create periodic table structural nodes (groups, periods, blocks)
  (create-periodic-table-structure)

  ;; 6. Create property/concept nodes
  (create-property-nodes)

  ;; 7. Create all edges

  ;; 7a. Elements -> periodic table structure
  (relate-elements-to-periodic-table)

  ;; 7b. Particle composition
  (relate-particle-composition)

  ;; 7c. Phase transitions
  (relate-phase-transitions)

  ;; 7d. Bond type hierarchy
  (relate-bond-hierarchy)

  ;; 7e. Reaction type hierarchy
  (relate-reaction-hierarchy)

  ;; 7f. Chemistry property and reactivity edges
  (relate-chemistry-properties)

  ;; 7g. Bond-element relationships
  (relate-bond-properties)

  ;; 7h. Functional group hierarchy and composition
  (relate-functional-group-hierarchy)

  ;; 7i. Reaction-element relationships
  (relate-reaction-properties)

  ;; 7j. Isotope relationships (isotope-of, radioactivity, decay chains)
  (relate-isotopes)

  ;; 7k. Compound-to-element composition
  (relate-compounds-to-elements)

  ;; 7l. Amino acid functional group properties
  (relate-amino-acid-properties)

  ;; 7m. Organic class hierarchy
  (relate-organic-class-hierarchy)

  ;; 7n. Half-reaction to element composition
  (relate-half-reactions-to-elements)

  ;; 7o. Biochemistry relationships (base pairing, pathways, vitamins)
  (relate-biochemistry)

  ;; 7p. Crystal structure assignments
  (relate-crystal-structures-to-elements)

  ;; 7q. Spectroscopy technique hierarchy
  (relate-spectroscopy-hierarchy)

  ;; 7r. Laws governing domains
  (relate-laws-to-domains)

  ;; Report
  (format t "~&Chemistry ontology initialized: ~A~%" *ontology*)
  *ontology*)
