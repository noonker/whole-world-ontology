;;;; development-economics.lisp — Poverty, inequality, growth traps,
;;;;                             institutions, aid
;;;;
;;;; The study of economic development in low- and middle-income countries:
;;;; why some countries are rich and others poor, and how to promote
;;;; broad-based prosperity.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Poverty
;;; ===========================================================================

(defnode *absolute-poverty* poverty-concept
  :name "Absolute poverty"
  :description "Inability to meet basic needs for survival: food, shelter, clothing,
healthcare. World Bank poverty line: $2.15/day (2017 PPP). Extreme poverty
fallen from ~36% (1990) to ~9% (2019). Concentrated in Sub-Saharan Africa
and South Asia. Multidimensional poverty index captures deprivations beyond
income.")

(defnode *relative-poverty* poverty-concept
  :name "Relative poverty"
  :description "Income below a threshold relative to the society's median or mean.
Typically 50% or 60% of median income. Measures social exclusion and inequality
rather than absolute deprivation. Can increase even as absolute living standards
rise. More relevant in developed countries.")

(defnode *poverty-trap* poverty-concept
  :name "Poverty trap"
  :description "Self-reinforcing mechanism keeping individuals or countries poor.
Mechanisms: nutrition-based (low income leads to poor health leads to low
productivity), savings-based (too poor to save leads to no investment),
institutional. Big push theory: coordinated investment to escape trap.
Banerjee and Duflo challenge sharp trap evidence.")

(defnode *poverty-line* poverty-concept
  :name "Poverty line"
  :description "Income or consumption threshold below which a person is considered poor.
Absolute: minimum cost of basic needs. Relative: fraction of median income.
World Bank: $2.15 (extreme), $3.65 (lower-middle), $6.85 (upper-middle) per
day in 2017 PPP. National poverty lines vary. Measurement sensitive to
definition.")

(defnode *multidimensional-poverty* poverty-concept
  :name "Multidimensional poverty"
  :description "Poverty measured across multiple dimensions beyond income: health,
education, living standards. Alkire-Foster method (2011). UNDP's
Multidimensional Poverty Index: 10 indicators across 3 dimensions. Person is
MPI-poor if deprived in at least one-third of weighted indicators. Captures
overlapping deprivations.")

;;; ===========================================================================
;;; Inequality
;;; ===========================================================================

(defnode *Gini-coefficient* inequality-concept
  :name "Gini coefficient"
  :description "Measure of inequality ranging from 0 (perfect equality) to 1 (perfect
inequality). Ratio of area between Lorenz curve and equality line to total area
under equality line. US Gini ~0.39, Nordic countries ~0.25, South Africa ~0.63.
Sensitive to middle of distribution, less to tails.")

(defnode *Lorenz-curve* inequality-concept
  :name "Lorenz curve"
  :description "Graphical representation of income or wealth distribution. Plots cumulative
share of income against cumulative share of population (ranked poorest to richest).
Perfect equality: 45-degree line. Greater inequality: curve bows further from
diagonal. Gini coefficient derived from area between curve and diagonal.")

(defnode *income-distribution* inequality-concept
  :name "Income distribution"
  :description "How total income is divided among a population. Functional distribution:
between labor and capital (declining labor share since 1980s). Personal
distribution: among individuals or households. Top 1% share: risen from ~10%
(1980) to ~20% (2020) in US. Piketty: r > g drives wealth concentration.")

(defnode *wealth-inequality* inequality-concept
  :name "Wealth inequality"
  :description "Distribution of assets minus liabilities. Far more unequal than income:
top 1% hold ~30-40% of wealth in US. Bottom 50% hold ~2%. Wealth enables
political influence and inheritance of advantage. Piketty (2014): wealth
concentration inherent to capitalism when r > g. Progressive wealth tax proposed.")

(defnode *Kuznets-curve* inequality-concept
  :name "Kuznets curve"
  :description "Hypothesis that inequality first rises then falls with economic development.
Inverted-U shape. Kuznets (1955): structural change from agriculture to industry
initially increases inequality; later democratization and education reduce it.
Evidence: mixed. Many developing countries show persistent inequality. Not an
automatic process.")

(defnode *intergenerational-mobility* inequality-concept
  :name "Intergenerational mobility"
  :description "Extent to which children's economic outcomes differ from parents'.
Measured by intergenerational income elasticity: US ~0.5 (low mobility),
Nordic countries ~0.2 (high mobility). Great Gatsby curve: more inequality
correlates with less mobility. Chetty et al.: geography matters enormously
within US.")

;;; ===========================================================================
;;; Growth strategies and traps
;;; ===========================================================================

(defnode *big-push-theory* development-concept
  :name "Big push theory"
  :description "Large coordinated investment across sectors needed to escape poverty traps
and achieve industrialization. Rosenstein-Rodan (1943). Complementarities between
sectors: demand spillovers. Murphy, Shleifer, Vishny (1989) formalization.
Influenced development aid and industrial policy. Critiqued for ignoring
institutions.")

(defnode *balanced-growth* development-concept
  :name "Balanced growth strategy"
  :description "Simultaneous investment across multiple sectors to generate mutual demand.
Nurkse (1953): vicious circle of poverty requires balanced growth. Each sector's
output becomes demand for others. Critiqued: requires massive resources,
ignores comparative advantage. Contrast with unbalanced growth.")

(defnode *unbalanced-growth* development-concept
  :name "Unbalanced growth strategy"
  :description "Concentrate investment in strategic sectors with strong forward and
backward linkages. Hirschman (1958). Induced investment through supply
bottlenecks and demand pressures. More realistic resource requirements than
balanced growth. Input-output analysis identifies key sectors.")

(defnode *import-substitution* development-concept
  :name "Import substitution industrialization"
  :description "Development strategy replacing imports with domestic production behind
tariff walls. Prebisch-Singer hypothesis: declining terms of trade for primary
exporters. Latin America 1950s-1980s. Initial success then inefficiency from
lack of competition. Most countries shifted to export-led strategies.")

(defnode *export-led-growth* development-concept
  :name "Export-led growth"
  :description "Development strategy emphasizing manufactured exports to world markets.
East Asian tigers (South Korea, Taiwan, Singapore, Hong Kong) 1960s-1990s.
China post-1978. Benefits: economies of scale, technology transfer, competitive
pressure. Challenges: dependent on global demand, potential race to bottom
in labor standards.")

(defnode *middle-income-trap* development-concept
  :name "Middle income trap"
  :description "Countries reaching middle-income status stagnate, unable to transition
to high income. Cheap labor advantage erodes but innovation capacity not yet
developed. Examples: many Latin American and MENA countries. Solutions: invest
in education, R&D, institutions, move up value chain. Concept debated.")

;;; ===========================================================================
;;; Institutions
;;; ===========================================================================

(defnode *property-rights-econ* institutional-concept
  :name "Property rights (economics)"
  :description "Legal rights to use, earn from, transfer, and exclude others from
assets. De Soto (2000): secure property rights enable capital formation.
Acemoglu, Johnson, Robinson (2001): institutions explaining colonial development
paths. Security of property rights central to investment and growth.")

(defnode *rule-of-law-econ* institutional-concept
  :name "Rule of law (economics)"
  :description "Legal framework where rules are applied consistently and impartially.
Contract enforcement, judicial independence, constraint on government power.
Hayek: rule of law essential for market economy. Cross-country regressions:
strong predictor of development outcomes. World Bank governance indicators.")

(defnode *governance-quality* institutional-concept
  :name "Governance quality"
  :description "Effectiveness of government institutions: voice and accountability,
political stability, government effectiveness, regulatory quality, rule of law,
control of corruption. World Bank Worldwide Governance Indicators. Kaufmann,
Kraay, Mastruzzi. Strong correlation with development outcomes.")

(defnode *extractive-institutions* institutional-concept
  :name "Extractive institutions"
  :description "Economic and political institutions designed to extract wealth from the
many for the benefit of the few. Concentrate power, limit economic opportunity.
Acemoglu and Robinson (2012): Why Nations Fail. Colonial institutions, dictatorships.
Tend to be self-reinforcing through political power concentration.")

(defnode *inclusive-institutions* institutional-concept
  :name "Inclusive institutions"
  :description "Economic and political institutions enabling broad participation and
opportunity. Secure property rights, rule of law, competitive markets, pluralistic
politics. Acemoglu and Robinson (2012). Enable creative destruction and sustained
growth. Critical junctures can shift from extractive to inclusive.")
