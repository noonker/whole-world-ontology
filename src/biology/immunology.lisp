;;;; immunology.lisp — Innate/adaptive immunity, immune cells, antibodies, immune responses

(in-package #:whole-world.biology)

;;; ===========================================================================
;;; 1. Innate Immunity Concepts
;;; ===========================================================================

(defnode *innate-immunity* immune-concept
  :name "Innate Immunity"
  :description "The first line of host defense, consisting of pre-existing physical,
chemical, and cellular mechanisms that respond rapidly and non-specifically to
pathogens. Innate immunity does not confer long-lasting protective immunity
and lacks immunological memory.")

(defnode *complement-system* immune-concept
  :name "Complement System"
  :description "A cascade of more than 30 plasma proteins that, when sequentially
activated, enhance opsonization, promote inflammation, and directly lyse
pathogen membranes through formation of the membrane attack complex. The
system can be triggered via the classical, lectin, or alternative pathways.")

(defnode *inflammation-concept* immune-concept
  :name "Inflammation"
  :description "A protective tissue response to injury or infection characterized by
redness, heat, swelling, and pain. Inflammatory signaling recruits immune
cells and plasma proteins to the site of damage, facilitating pathogen
clearance and initiating tissue repair.")

(defnode *phagocytosis-immune* immune-concept
  :name "Phagocytosis"
  :description "The process by which specialized immune cells engulf and internalize
particulate matter such as bacteria, dead cells, and debris. Phagocytes
degrade ingested material within phagolysosomes using reactive oxygen
species and hydrolytic enzymes.")

(defnode *natural-killer-cells* immune-concept
  :name "Natural Killer Cells"
  :description "Large granular lymphocytes of the innate immune system that detect and
destroy virus-infected and tumor cells without prior sensitization. NK cells
recognize the absence of MHC class I molecules on target cells and kill
through release of perforin and granzymes.")

(defnode *pattern-recognition-receptors* immune-concept
  :name "Pattern Recognition Receptors"
  :description "Germline-encoded receptors on innate immune cells that detect conserved
molecular structures known as pathogen-associated molecular patterns. Major
families include Toll-like receptors, NOD-like receptors, and RIG-I-like
receptors, each triggering distinct downstream signaling cascades.")

;;; ===========================================================================
;;; 2. Adaptive Immunity Concepts
;;; ===========================================================================

(defnode *adaptive-immunity* immune-concept
  :name "Adaptive Immunity"
  :description "The branch of the immune system that mounts antigen-specific responses
through clonal expansion of lymphocytes bearing somatically rearranged
receptors. Adaptive immunity develops over days following initial exposure
but confers long-lasting immunological memory.")

(defnode *humoral-immunity* immune-concept
  :name "Humoral Immunity"
  :description "The component of adaptive immunity mediated by antibodies secreted by
plasma cells derived from activated B lymphocytes. Circulating antibodies
neutralize toxins, opsonize pathogens, and activate the complement system
to eliminate extracellular microorganisms.")

(defnode *cell-mediated-immunity* immune-concept
  :name "Cell-Mediated Immunity"
  :description "The arm of adaptive immunity that does not rely on antibodies but instead
employs T lymphocytes to eliminate intracellular pathogens and abnormal
cells. Cytotoxic T cells directly kill infected cells, while helper T cells
coordinate broader immune responses through cytokine secretion.")

(defnode *clonal-selection* immune-concept
  :name "Clonal Selection"
  :description "The principle that each lymphocyte bears receptors of a single specificity
and that antigen binding selects and activates only those clones with
complementary receptors. Selected clones undergo rapid proliferation and
differentiation into effector and memory cells.")

(defnode *immunological-memory* immune-concept
  :name "Immunological Memory"
  :description "The capacity of the adaptive immune system to mount faster, stronger, and
more sustained responses upon re-encounter with a previously recognized
antigen. Memory is maintained by long-lived memory B and T cells that
persist after the primary response has resolved.")

(defnode *antigen-presentation* immune-concept
  :name "Antigen Presentation"
  :description "The process by which antigen-presenting cells degrade proteins into
peptide fragments and display them on MHC molecules for recognition by
T lymphocytes. Professional antigen-presenting cells include dendritic
cells, macrophages, and B lymphocytes.")

;;; ===========================================================================
;;; 3. Immune Cells
;;; ===========================================================================

(defnode *b-lymphocyte* immune-cell-type
  :name "B Lymphocyte"
  :description "A lymphocyte that matures in the bone marrow and expresses a unique
surface immunoglobulin serving as its antigen receptor. Upon activation,
B cells differentiate into antibody-secreting plasma cells or long-lived
memory B cells central to humoral immunity.")

(defnode *t-helper-cell* immune-cell-type
  :name "T Helper Cell"
  :description "A CD4-positive T lymphocyte that orchestrates immune responses by
secreting cytokines upon recognition of peptide-MHC class II complexes.
Subsets including Th1, Th2, and Th17 direct distinct effector programs
ranging from macrophage activation to antibody class switching.")

(defnode *cytotoxic-t-cell* immune-cell-type
  :name "Cytotoxic T Cell"
  :description "A CD8-positive T lymphocyte that directly kills target cells presenting
foreign peptides on MHC class I molecules. Cytotoxic T cells deliver
lethal hits through the perforin-granzyme pathway and Fas-FasL
interactions, playing a critical role against viruses and tumors.")

(defnode *regulatory-t-cell* immune-cell-type
  :name "Regulatory T Cell"
  :description "A specialized subset of CD4-positive T lymphocytes that suppresses
immune responses to maintain self-tolerance and prevent autoimmunity.
Regulatory T cells express the transcription factor FoxP3 and exert
suppression through cytokines such as IL-10 and TGF-beta.")

(defnode *macrophage* immune-cell-type
  :name "Macrophage"
  :description "A large mononuclear phagocyte derived from circulating monocytes that
resides in tissues throughout the body. Macrophages engulf and digest
pathogens, present antigens to T cells, and secrete cytokines that
regulate inflammation and tissue remodeling.")

(defnode *dendritic-cell* immune-cell-type
  :name "Dendritic Cell"
  :description "A highly specialized antigen-presenting cell that captures antigens in
peripheral tissues, processes them, and migrates to lymph nodes where
it activates naive T lymphocytes. Dendritic cells serve as a critical
bridge between innate and adaptive immunity.")

(defnode *neutrophil-immune* immune-cell-type
  :name "Neutrophil"
  :description "The most abundant circulating white blood cell and the first responder
to sites of bacterial infection. Neutrophils kill pathogens through
phagocytosis, degranulation of antimicrobial peptides, and formation
of neutrophil extracellular traps composed of chromatin and enzymes.")

(defnode *eosinophil* immune-cell-type
  :name "Eosinophil"
  :description "A granulocyte containing cytoplasmic granules rich in major basic
protein and eosinophil peroxidase. Eosinophils play a central role in
defense against helminth parasites and contribute to allergic inflammation
and tissue damage in conditions such as asthma.")

(defnode *basophil* immune-cell-type
  :name "Basophil"
  :description "The rarest circulating granulocyte, containing granules loaded with
histamine and heparin. Basophils express high-affinity IgE receptors
and degranulate upon cross-linking, contributing to allergic responses
and playing a role in Th2-mediated immunity against parasites.")

(defnode *mast-cell* immune-cell-type
  :name "Mast Cell"
  :description "A tissue-resident granulocyte found in mucosal and connective tissues
that serves as a sentinel for infection and allergen exposure. Mast cells
release preformed mediators including histamine and proteases upon
IgE-mediated activation, initiating immediate hypersensitivity reactions.")

;;; ===========================================================================
;;; 4. Antibody Classes
;;; ===========================================================================

(defnode *immunoglobulin-g* antibody-class
  :name "Immunoglobulin G"
  :description "The most abundant antibody isotype in serum, comprising approximately
75 percent of circulating immunoglobulins. IgG crosses the placenta to
confer passive immunity to the fetus, opsonizes pathogens, activates
complement via the classical pathway, and mediates antibody-dependent
cellular cytotoxicity.")

(defnode *immunoglobulin-m* antibody-class
  :name "Immunoglobulin M"
  :description "The first antibody isotype produced during a primary immune response,
typically secreted as a pentameric complex with high avidity for
multivalent antigens. IgM is highly efficient at activating the
complement cascade and serves as the predominant B cell surface receptor.")

(defnode *immunoglobulin-a* antibody-class
  :name "Immunoglobulin A"
  :description "The principal antibody isotype found in mucosal secretions including
saliva, tears, breast milk, and intestinal fluid. Secretory IgA exists
as a dimer joined by a J chain and protected by a secretory component,
serving as the first line of adaptive defense at mucosal surfaces.")

(defnode *immunoglobulin-e* antibody-class
  :name "Immunoglobulin E"
  :description "The least abundant serum immunoglobulin, present at very low
concentrations in healthy individuals. IgE binds with extremely high
affinity to Fc-epsilon receptors on mast cells and basophils, triggering
degranulation upon allergen cross-linking and mediating defense against
helminth parasites.")

(defnode *immunoglobulin-d* antibody-class
  :name "Immunoglobulin D"
  :description "An immunoglobulin isotype co-expressed with IgM on the surface of
mature naive B lymphocytes, where it functions as part of the B cell
antigen receptor complex. Although its precise role remains incompletely
understood, IgD may participate in B cell activation and homeostasis.")

;;; ===========================================================================
;;; 5. Immune Responses
;;; ===========================================================================

(defnode *primary-immune-response* immune-response-type
  :name "Primary Immune Response"
  :description "The adaptive immune response generated upon first encounter with a
novel antigen. The primary response is characterized by a lag period of
several days, initial production of IgM antibodies, and subsequent class
switching, culminating in establishment of immunological memory.")

(defnode *secondary-immune-response* immune-response-type
  :name "Secondary Immune Response"
  :description "The accelerated and amplified immune response elicited upon re-exposure
to a previously encountered antigen. Memory lymphocytes respond within
hours, producing higher-affinity IgG antibodies at greater concentrations
and with more rapid kinetics than the primary response.")

(defnode *allergic-response* immune-response-type
  :name "Allergic Response"
  :description "An inappropriate immune reaction to otherwise harmless environmental
antigens known as allergens. Allergic responses are typically mediated
by IgE antibodies bound to mast cells, causing release of histamine and
other inflammatory mediators that produce symptoms ranging from mild
irritation to life-threatening systemic reactions.")

(defnode *anaphylaxis* immune-response-type
  :name "Anaphylaxis"
  :description "A severe, rapid-onset systemic allergic reaction resulting from
widespread mast cell and basophil degranulation. Anaphylaxis causes
vasodilation, bronchospasm, and increased vascular permeability that can
lead to circulatory collapse and death without prompt treatment with
epinephrine.")

(defnode *graft-rejection* immune-response-type
  :name "Graft Rejection"
  :description "An immune response directed against transplanted tissue recognized as
foreign due to differences in major histocompatibility complex molecules.
Rejection can be hyperacute, acute, or chronic, involving antibody-mediated
and cell-mediated mechanisms that destroy the grafted organ.")

(defnode *vaccination-concept* immune-response-type
  :name "Vaccination"
  :description "The deliberate administration of an antigen or attenuated pathogen to
stimulate adaptive immunity and generate immunological memory without
causing disease. Vaccination exploits the secondary immune response,
providing protection upon subsequent natural exposure to the pathogen.")

;;; ===========================================================================
;;; 6. Immune Barriers
;;; ===========================================================================

(defnode *skin-barrier* immune-barrier
  :name "Skin Barrier"
  :description "The body's largest physical barrier against pathogen entry, composed of
multiple layers of tightly packed keratinized epithelial cells. The skin's
low pH, antimicrobial peptides such as defensins, and constant shedding
of outer layers collectively prevent microbial colonization.")

(defnode *mucous-membrane* immune-barrier
  :name "Mucous Membrane"
  :description "Epithelial linings of the respiratory, gastrointestinal, and
urogenital tracts that secrete mucus to trap and expel pathogens. Mucous
membranes contain secretory IgA, antimicrobial enzymes, and ciliated
cells that together form an effective mucosal defense system.")

(defnode *stomach-acid-barrier* immune-barrier
  :name "Stomach Acid Barrier"
  :description "The highly acidic environment of the stomach, maintained at a pH of
approximately 1.5 to 3.5 by hydrochloric acid secreted by parietal cells.
This chemical barrier destroys the majority of ingested microorganisms
and their toxins before they can reach the intestinal tract.")

(defnode *lysozyme-barrier* immune-barrier
  :name "Lysozyme Barrier"
  :description "An enzymatic defense provided by lysozyme, a hydrolytic enzyme present
in tears, nasal secretions, saliva, and other body fluids. Lysozyme
cleaves the beta-1,4-glycosidic bond between N-acetylmuramic acid and
N-acetylglucosamine in bacterial peptidoglycan, causing cell lysis.")

(defnode *microbiome-barrier* immune-barrier
  :name "Microbiome Barrier"
  :description "The protective role of commensal microorganisms that colonize body
surfaces, particularly the gastrointestinal tract and skin. Resident
microbiota compete with pathogens for nutrients and attachment sites,
produce antimicrobial substances, and stimulate development of mucosal
immune defenses.")

;;; ===========================================================================
;;; 7. Cytokines
;;; ===========================================================================

(defnode *interleukin-concept* cytokine
  :name "Interleukin"
  :description "A large family of cytokines primarily produced by leukocytes that
mediate communication between immune cells. Interleukins regulate
lymphocyte proliferation, differentiation, and activation, with
individual members such as IL-2, IL-4, and IL-6 playing distinct roles
in shaping innate and adaptive immune responses.")

(defnode *interferon-concept* cytokine
  :name "Interferon"
  :description "A family of signaling proteins released by host cells in response to
viral infection. Type I interferons, including IFN-alpha and IFN-beta,
induce an antiviral state in neighboring cells by upregulating genes
that inhibit viral replication, while type II interferon activates
macrophages and enhances antigen presentation.")

(defnode *tumor-necrosis-factor* cytokine
  :name "Tumor Necrosis Factor"
  :description "A pro-inflammatory cytokine primarily produced by activated macrophages
that plays a central role in systemic inflammation. TNF promotes
endothelial activation, leukocyte recruitment, and fever induction, and
at high concentrations can trigger septic shock through widespread
vascular permeability and coagulation.")

(defnode *chemokine-concept* cytokine
  :name "Chemokine"
  :description "A superfamily of small chemotactic cytokines that direct the migration
of leukocytes along concentration gradients to sites of infection or
tissue damage. Chemokines are classified into CC, CXC, C, and CX3C
subfamilies based on the arrangement of conserved cysteine residues
near the amino terminus.")

(defnode *colony-stimulating-factor* cytokine
  :name "Colony-Stimulating Factor"
  :description "A group of glycoprotein cytokines that stimulate the proliferation
and differentiation of hematopoietic progenitor cells in the bone
marrow. Granulocyte-CSF, macrophage-CSF, and granulocyte-macrophage-CSF
each promote the development of specific myeloid lineages critical
for immune defense.")

(defnode *transforming-growth-factor* cytokine
  :name "Transforming Growth Factor"
  :description "A pleiotropic cytokine superfamily with potent immunoregulatory
properties. TGF-beta suppresses proliferation and effector functions
of T cells and macrophages, promotes differentiation of regulatory
T cells, stimulates IgA class switching in B cells, and plays a key
role in tissue repair and fibrosis.")

;;; ===========================================================================
;;; 8. Immune Disorders
;;; ===========================================================================

(defnode *autoimmune-disease* immune-disorder
  :name "Autoimmune Disease"
  :description "A pathological condition in which the immune system mounts an adaptive
response against the body's own tissues due to a breakdown in
self-tolerance. Autoimmune diseases can be organ-specific or systemic
and involve autoreactive T cells, autoantibodies, or both in mediating
tissue destruction.")

(defnode *immunodeficiency* immune-disorder
  :name "Immunodeficiency"
  :description "A state in which the immune system's ability to fight infection is
compromised or entirely absent. Immunodeficiencies may be primary,
arising from inherited genetic defects in immune components, or
secondary, resulting from external factors such as infection,
malnutrition, or immunosuppressive therapy.")

(defnode *hypersensitivity* immune-disorder
  :name "Hypersensitivity"
  :description "An exaggerated or inappropriate immune response that causes tissue
damage to the host. Hypersensitivity reactions are classified into four
types: type I immediate, type II antibody-mediated, type III immune
complex-mediated, and type IV delayed-type, each involving distinct
immunological mechanisms.")

(defnode *hiv-aids* immune-disorder
  :name "HIV/AIDS"
  :description "A progressive immunodeficiency caused by the human immunodeficiency
virus, which selectively infects and depletes CD4-positive T helper
cells. Without treatment, HIV infection leads to acquired immunodeficiency
syndrome, characterized by severely compromised immunity and
susceptibility to opportunistic infections and malignancies.")

(defnode *lupus-disease* immune-disorder
  :name "Systemic Lupus Erythematosus"
  :description "A chronic systemic autoimmune disease characterized by production of
autoantibodies against nuclear antigens, including double-stranded DNA
and histones. Immune complex deposition in tissues causes inflammation
affecting the kidneys, joints, skin, and central nervous system with
relapsing and remitting clinical course.")

(defnode *rheumatoid-arthritis* immune-disorder
  :name "Rheumatoid Arthritis"
  :description "A chronic systemic autoimmune disease primarily targeting the synovial
membranes of joints. Autoreactive T cells and autoantibodies, including
rheumatoid factor, drive persistent synovial inflammation that leads to
progressive cartilage erosion, bone destruction, and joint deformity.")

;;; ===========================================================================
;;; 9. Additional Immune Concepts
;;; ===========================================================================

(defnode *antigen-concept* immune-concept
  :name "Antigen"
  :description "Any molecule or molecular fragment capable of being recognized by the
adaptive immune system through binding to specific receptors on
lymphocytes. Antigens may be proteins, polysaccharides, lipids, or
nucleic acids derived from pathogens, transplanted tissues, or
the host's own cells in the case of autoantigens.")

(defnode *epitope-concept* immune-concept
  :name "Epitope"
  :description "The specific molecular region of an antigen that is recognized and
bound by an antibody or T cell receptor. A single antigen may contain
multiple distinct epitopes, and the immune response typically involves
simultaneous recognition of several epitopes by different lymphocyte
clones.")

(defnode *mhc-class-i* immune-concept
  :name "MHC Class I"
  :description "A family of cell surface glycoproteins expressed on virtually all
nucleated cells that present endogenous peptide fragments to CD8-positive
cytotoxic T lymphocytes. MHC class I molecules consist of a polymorphic
alpha chain non-covalently associated with beta-2-microglobulin and are
essential for immune surveillance against intracellular pathogens.")

(defnode *mhc-class-ii* immune-concept
  :name "MHC Class II"
  :description "Cell surface glycoproteins expressed primarily on professional
antigen-presenting cells that display exogenous peptide fragments to
CD4-positive T helper cells. MHC class II molecules are composed of
alpha and beta chains and play a crucial role in initiating adaptive
immune responses against extracellular pathogens.")

(defnode *t-cell-receptor* immune-concept
  :name "T Cell Receptor"
  :description "A heterodimeric surface receptor on T lymphocytes composed of alpha
and beta chains generated through somatic V(D)J recombination. The TCR
recognizes peptide fragments presented in the context of MHC molecules
and signals through the associated CD3 complex to initiate T cell
activation.")

(defnode *antibody-concept* immune-concept
  :name "Antibody"
  :description "A Y-shaped glycoprotein produced by plasma cells that specifically
binds antigens through its variable regions. Antibodies consist of two
identical heavy chains and two identical light chains, with the Fab
regions mediating antigen recognition and the Fc region mediating
effector functions such as complement activation and opsonization.")

(defnode *opsonization* immune-concept
  :name "Opsonization"
  :description "The process by which pathogens or particles are coated with opsonins
such as antibodies and complement fragments, thereby enhancing their
recognition and uptake by phagocytic cells. Opsonization bridges innate
and adaptive immunity by linking humoral recognition to cellular
destruction mechanisms.")

(defnode *tolerance-concept* immune-concept
  :name "Immune Tolerance"
  :description "The state of immunological unresponsiveness to specific antigens,
particularly self-antigens. Central tolerance eliminates autoreactive
lymphocytes during development in the thymus and bone marrow, while
peripheral tolerance mechanisms including anergy, deletion, and
regulatory T cell suppression maintain self-tolerance in mature cells.")

(defnode *passive-immunity* immune-concept
  :name "Passive Immunity"
  :description "Protection against infection conferred by transfer of preformed
antibodies from one individual to another rather than by the recipient's
own immune response. Natural passive immunity occurs through placental
transfer of IgG and secretion of IgA in breast milk, while artificial
passive immunity is provided by administration of immune serum or
monoclonal antibodies.")
