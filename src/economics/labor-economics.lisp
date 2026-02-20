;;;; labor-economics.lisp — Wages, human capital, labor markets, institutions
;;;;
;;;; The study of how labor markets work: wage determination, employment
;;;; decisions, human capital investment, and the role of institutions.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Wage theories
;;; ===========================================================================

(defnode *marginal-productivity-wages* wage-theory
  :name "Marginal productivity theory of wages"
  :description "In competitive labor markets, wages equal the marginal revenue product
of labor: w = MRP_L = P * MP_L. Firms hire until the cost of an additional
worker equals the revenue that worker generates. Clark (1899). Foundation of
neoclassical labor economics but challenged by monopsony and bargaining models.")

(defnode *efficiency-wages* wage-theory
  :name "Efficiency wage theory"
  :description "Firms pay above market-clearing wages to increase productivity. Mechanisms:
reduce shirking (Shapiro-Stiglitz), reduce turnover, attract better workers,
improve morale (Akerlof gift exchange). Explains involuntary unemployment: firms
won't cut wages even with excess labor supply. Ford's $5 day (1914) as example.")

(defnode *compensating-differentials* wage-theory
  :name "Compensating differentials"
  :description "Wage differences that offset non-monetary characteristics of jobs.
Dangerous, unpleasant, or unstable jobs command wage premiums. Pleasant working
conditions, flexibility, prestige allow lower wages. Adam Smith (1776).
Hedonic wage models estimate compensating differentials. Rosen (1974).")

(defnode *wage-discrimination* labor-concept
  :name "Wage discrimination"
  :description "Pay differences not justified by productivity differences. Becker (1957)
taste-based discrimination: employers, co-workers, or customers have prejudice.
Statistical discrimination: use group characteristics as proxy for individual
productivity. Phelps (1972). Audit studies document persistence of discrimination.")

(defnode *gender-wage-gap* labor-concept
  :name "Gender wage gap"
  :description "Women earn less than men on average: ~82 cents per dollar in US (2023).
Explained portion: occupation, industry, hours, experience. Unexplained portion:
discrimination, negotiation differences, social norms. Blinder-Oaxaca decomposition.
Motherhood penalty. Glass ceiling and sticky floors. Narrowing but persistent.")

(defnode *minimum-wage* labor-concept
  :name "Minimum wage"
  :description "Government-mandated wage floor. Standard model predicts unemployment
increase. Card and Krueger (1994) natural experiment: modest minimum wage increase
did not reduce employment. Monopsony model explains: wage floor can increase both
wages and employment. Nobel Prize 2021 (Card). Ongoing empirical debate.")

;;; ===========================================================================
;;; Human capital
;;; ===========================================================================

(defnode *human-capital-theory* human-capital-concept
  :name "Human capital theory"
  :description "Investment in education and training increases worker productivity and
earnings, analogous to physical capital investment. Becker (1964). Returns to
education: ~8-13% per year of schooling (Mincer equation). General vs. specific
training: who pays? Nobel Prize 1992 (Becker).")

(defnode *education-returns* human-capital-concept
  :name "Returns to education"
  :description "Additional earnings from extra schooling. Mincer equation: ln(wage) =
a + b*S + c*X + d*X^2. OLS estimates ~8-13% per year. Causal identification:
IV using compulsory schooling laws, twins studies. Sheepskin effects suggest
signaling component. Returns vary by level, field, and country.")

(defnode *on-the-job-training* human-capital-concept
  :name "On-the-job training"
  :description "Skills acquired while working. General training: transferable, worker
bears cost (lower starting wage). Specific training: firm-specific, shared costs
and returns. Apprenticeship systems. Learning-by-doing. Explains age-earnings
profiles and wage growth. Becker (1964).")

(defnode *signaling-model* human-capital-concept
  :name "Signaling model"
  :description "Education may increase wages not by raising productivity but by signaling
pre-existing ability. Spence (1973): education is costly, more costly for low-
ability workers, so completing education signals high ability. Separating
equilibrium: different types choose different education levels. Nobel Prize 2001.")

(defnode *screening-model* human-capital-concept
  :name "Screening model"
  :description "Employers use education and other credentials to screen workers when
they cannot directly observe productivity. Stiglitz (1975). Similar to signaling
but initiative comes from the uninformed party (employer). Explains credential
inflation. Insurance markets: screening through contract design.")

;;; ===========================================================================
;;; Labor markets
;;; ===========================================================================

(defnode *labor-supply* labor-market-concept
  :name "Labor supply"
  :description "Workers' decisions about whether and how much to work. Income effect:
higher wage increases leisure demand. Substitution effect: higher wage increases
opportunity cost of leisure. Backward-bending supply curve at high wages.
Labor force participation rate. Extensive (work or not) vs. intensive (hours)
margin.")

(defnode *labor-demand* labor-market-concept
  :name "Labor demand"
  :description "Firms' demand for workers as derived demand: depends on output demand
and production technology. Short-run: diminishing marginal product. Long-run:
substitution between labor and capital. Wage elasticity of labor demand: typically
-0.15 to -0.75. Hicks-Marshall laws of derived demand.")

(defnode *frictional-unemployment* labor-market-concept
  :name "Frictional unemployment"
  :description "Unemployment from the time needed to match workers with jobs. Job search,
geographic relocation, career transitions. Always positive in a dynamic economy.
Part of the natural rate of unemployment. Reduced by better information and
matching technology.")

(defnode *structural-unemployment* labor-market-concept
  :name "Structural unemployment"
  :description "Unemployment from mismatch between workers' skills and job requirements.
Causes: technological change, globalization, industry decline. Long duration.
Retraining programs and education investment as remedies. Coal miners, manufacturing
workers displaced by automation. Geographic immobility worsens it.")

(defnode *cyclical-unemployment* labor-market-concept
  :name "Cyclical unemployment"
  :description "Unemployment caused by insufficient aggregate demand during recessions.
Falls during expansions, rises during contractions. Okun's law: 1% above natural
rate costs ~2% GDP. Keynesian: demand management can reduce it. Monetarist:
temporary deviation from natural rate.")

(defnode *natural-rate-unemployment* labor-market-concept
  :name "Natural rate of unemployment"
  :description "The unemployment rate consistent with stable inflation (NAIRU). Sum of
frictional and structural unemployment. Friedman (1968), Phelps (1968). Estimated
~4-5% in US. Not a physical constant: changes with labor market institutions,
demographics, and technology. Monetary policy cannot sustainably reduce
unemployment below it.")

;;; ===========================================================================
;;; Labor market institutions
;;; ===========================================================================

(defnode *labor-union* labor-concept
  :name "Labor union"
  :description "Organization of workers bargaining collectively with employers over wages,
benefits, and working conditions. Union wage premium: ~10-20%. Monopoly face:
raise wages above competitive level. Collective voice face: reduce turnover,
improve working conditions. Declining membership in most developed countries.")

(defnode *collective-bargaining* labor-concept
  :name "Collective bargaining"
  :description "Negotiation between union and employer over employment terms. Centralized
(sector-wide or national) vs. decentralized (firm-level). Bargaining models:
Nash bargaining, right-to-manage, efficient bargaining. Hump-shaped hypothesis:
intermediate centralization worst for unemployment.")

(defnode *monopsony-labor* labor-market-concept
  :name "Labor market monopsony"
  :description "Employer with market power in hiring: pays below marginal revenue product.
Classic: company towns. Modern: concentration in local labor markets, job
differentiation, search frictions, non-compete clauses. Manning (2003): imperfect
competition pervasive in labor markets. Explains minimum wage employment effects.")

(defnode *dual-labor-market* labor-market-concept
  :name "Dual labor market theory"
  :description "Economy divided into primary sector (good jobs: high wages, benefits,
stability, promotion) and secondary sector (bad jobs: low wages, no benefits,
high turnover). Doeringer and Piore (1971). Limited mobility between sectors.
Segmentation by race, gender, education. Challenges neoclassical unified market
view.")

(defnode *insider-outsider-model* labor-market-concept
  :name "Insider-outsider model"
  :description "Insiders (employed workers) have bargaining power from turnover costs
and can set wages above market-clearing. Outsiders (unemployed) cannot undercut.
Lindbeck and Snower (1986). Explains wage rigidity and persistent unemployment.
Turnover costs: hiring, firing, and training costs protect insiders.")
