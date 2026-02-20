;;;; economic-history.lisp — Schools of thought, major economists,
;;;;                        economic systems, historical events
;;;;
;;;; The history of economic ideas, systems, and transformative events
;;;; that shaped the discipline and the world economy.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Schools of economic thought
;;; ===========================================================================

(defnode *classical-economics* economic-school
  :name "Classical economics"
  :description "School originating with Adam Smith (1776) through John Stuart Mill (1848).
Key ideas: labor theory of value, invisible hand, free markets, comparative
advantage, Say's Law. Major figures: Smith, Ricardo, Malthus, Mill. Emphasized
long-run growth and distribution. Supplanted by neoclassical marginalist
revolution.")

(defnode *neoclassical-economics* economic-school
  :name "Neoclassical economics"
  :description "Dominant school from 1870s marginal revolution. Marginal utility replaces
labor theory of value. General equilibrium (Walras), partial equilibrium
(Marshall), Pareto optimality. Rational agents maximize utility/profit.
Mathematical formalization. Jevons, Menger, Walras initiated. Still the
mainstream paradigm's foundation.")

(defnode *Keynesian-economics* economic-school
  :name "Keynesian economics"
  :description "School based on Keynes's General Theory (1936). Key ideas: aggregate
demand drives output and employment, animal spirits cause fluctuations, wage/price
rigidity, liquidity trap, fiscal policy effectiveness. Demand deficiency causes
involuntary unemployment. Dominated macro policy 1940s-1970s. Hicks's IS-LM
formalization.")

(defnode *monetarism* economic-school
  :name "Monetarism"
  :description "School emphasizing money supply as primary determinant of nominal GDP and
inflation. Friedman (1963): Monetary History of the United States. Inflation is
always a monetary phenomenon. Natural rate hypothesis. Rules vs. discretion:
k-percent rule. Influenced Volcker disinflation (1979-1982). Nobel Prize 1976.")

(defnode *Austrian-school* economic-school
  :name "Austrian school of economics"
  :description "School emphasizing subjective value, methodological individualism, and
market processes. Menger, Bohm-Bawerk, Mises, Hayek. Austrian Business Cycle
Theory: credit expansion causes malinvestment. Skeptical of mathematical
formalization and government intervention. Hayek Nobel Prize 1974. Knowledge
problem argument against central planning.")

(defnode *institutional-economics* economic-school
  :name "Institutional economics"
  :description "School emphasizing role of institutions (rules, norms, organizations) in
shaping economic behavior. Old institutionalism: Veblen, Commons, Mitchell.
New institutionalism: Coase, Williamson, North. Transaction costs, property
rights, path dependence. Nobel Prizes: Coase (1991), North (1993), Williamson
(2009).")

(defnode *new-classical-economics* economic-school
  :name "New classical economics"
  :description "School combining rational expectations with continuous market clearing.
Lucas (1972): rational expectations revolution. Policy ineffectiveness proposition:
only unanticipated policy affects output. Lucas critique: policy changes alter
behavioral relationships. Real business cycle theory. Nobel Prize 1995 (Lucas).")

(defnode *new-Keynesian-economics* economic-school
  :name "New Keynesian economics"
  :description "Modern Keynesian school incorporating rational expectations with price/wage
rigidity. Micro-foundations for Keynesian conclusions: menu costs, staggered
contracts, efficiency wages, credit rationing. DSGE models. Mankiw, Blanchard,
Stiglitz, Akerlof. Dominant macro framework post-2008. Taylor rule.")

(defnode *supply-side-economics* economic-school
  :name "Supply-side economics"
  :description "Emphasis on increasing aggregate supply through lower marginal tax rates,
deregulation, and free trade. Laffer curve argument: tax cuts can increase
revenue. Reaganomics (1981). Criticized: trickle-down effects limited, deficits
increased. Distinct from monetarism and new classical economics.")

(defnode *post-Keynesian-economics* economic-school
  :name "Post-Keynesian economics"
  :description "Heterodox school extending Keynes beyond neoclassical synthesis. Fundamental
uncertainty (not just risk), endogenous money, effective demand in long run.
Robinson, Kalecki, Minsky, Davidson. Minsky's financial instability hypothesis
gained prominence after 2008 crisis. Rejects ergodic axiom.")

;;; ===========================================================================
;;; Economic systems
;;; ===========================================================================

(defnode *capitalism-system* economic-system
  :name "Capitalism"
  :description "Economic system based on private ownership of means of production and
operation for profit. Key features: private property, voluntary exchange, price
mechanism, competition, wage labor. Varieties: liberal market (US/UK), coordinated
market (Germany/Japan), state capitalism (China). Smith, Marx, Weber, Schumpeter
analyzed its dynamics.")

(defnode *socialism-system* economic-system
  :name "Socialism"
  :description "Economic system with social ownership of means of production. Range:
state socialism (central planning), market socialism (worker cooperatives),
democratic socialism (mixed economy with strong welfare state). Marx and Engels:
historical materialism. Soviet experiment (1917-1991). Nordic model as social
democratic variant.")

(defnode *mixed-economy* economic-system
  :name "Mixed economy"
  :description "Economic system combining private and public sectors, markets and
government intervention. Most modern economies are mixed. Government provides
public goods, regulates markets, redistributes income. Degree of mixing varies:
US (more market), France (more state). Post-WWII consensus in Western democracies.")

(defnode *command-economy* economic-system
  :name "Command economy"
  :description "Central planning authority makes major economic decisions: what to produce,
how to produce, for whom. Soviet-style Gosplan. Advantages: mobilize resources,
address externalities. Disadvantages: information problems (Hayek), incentive
problems, innovation stifled. Socialist calculation debate: Mises vs. Lange.")

(defnode *market-economy* economic-system
  :name "Market economy"
  :description "Economic system where prices, production, and distribution determined by
supply and demand. Price mechanism coordinates decentralized decisions. Adam
Smith's invisible hand. Advantages: efficiency, innovation, responsiveness.
Limitations: externalities, inequality, public goods underprovision, instability.")

;;; ===========================================================================
;;; Historical events and eras
;;; ===========================================================================

(defnode *mercantilism* economic-event
  :name "Mercantilism"
  :description "Economic doctrine dominant in Europe 16th-18th centuries. Wealth measured
by gold/silver stocks. Export maximization, import minimization. Trade as zero-sum.
State intervention to promote exports. Critiqued by Smith and Ricardo. Colonial
trade monopolies. Bullionism. Proto-industrialization.")

(defnode *physiocracy* economic-event
  :name "Physiocracy"
  :description "French 18th-century school: agriculture is sole source of net wealth.
Quesnay's Tableau Economique (1758): first model of circular flow. Laissez-faire
coined here. Land tax as single tax. Influenced Smith. First school of economic
thought. Natural order of economy. Contrast with mercantilism.")

(defnode *industrial-revolution-econ* economic-event
  :name "Industrial Revolution (economics)"
  :description "Transformation from agrarian to industrial economy, originating in Britain
~1760-1840. Steam power, factory system, urbanization. GDP per capita growth
accelerated from ~0% to ~1-2% annually. Unprecedented and sustained. First in
Britain, then spread globally. Changed everything: living standards, population,
inequality, environment.")

(defnode *great-depression-event* economic-event
  :name "Great Depression"
  :description "Severe worldwide economic downturn 1929-1939. US GDP fell ~30%, unemployment
reached ~25%. Stock market crash (1929), bank failures, Smoot-Hawley tariff.
Friedman-Schwartz: Fed's monetary contraction. Keynes: demand deficiency.
Bernanke: financial accelerator. Transformed economic policy: New Deal, Keynesian
revolution, deposit insurance.")

(defnode *bretton-woods-system* economic-event
  :name "Bretton Woods system"
  :description "International monetary system established 1944. US dollar pegged to gold
($35/oz), other currencies pegged to dollar. IMF and World Bank created. Provided
exchange rate stability for postwar recovery. Collapsed 1971 (Nixon shock) when
US suspended gold convertibility. Triffin dilemma: reserve currency contradiction.")

(defnode *stagflation-era* economic-event
  :name "Stagflation"
  :description "Simultaneous stagnation (high unemployment) and inflation. 1970s: oil
shocks, expansionary policy, inflationary expectations. Challenged Keynesian
orthodoxy: Phillips curve trade-off broke down. Friedman and Phelps vindicated:
expectations-augmented Phillips curve. Led to monetarism and new classical
economics.")

(defnode *great-recession-event* economic-event
  :name "Great Recession (2008-2009)"
  :description "Severe global recession triggered by US subprime mortgage crisis and
financial system collapse. Lehman Brothers bankruptcy (Sept 2008). US GDP fell
~4.3%, unemployment peaked at ~10%. Government response: bank bailouts, fiscal
stimulus, quantitative easing. Revealed financial system fragility. Minsky moment.
Dodd-Frank Act.")

(defnode *Washington-consensus* economic-event
  :name "Washington Consensus"
  :description "Set of 10 policy prescriptions for developing countries. Williamson (1990):
fiscal discipline, tax reform, trade liberalization, privatization, deregulation,
secure property rights, competitive exchange rates. Influenced IMF/World Bank
conditionality. Criticized as one-size-fits-all neoliberalism. Post-Washington
Consensus emphasizes institutions and governance.")

;;; ===========================================================================
;;; Key figures as concept nodes
;;; ===========================================================================

(defnode *Smithian-economics* economic-school
  :name "Smithian economics"
  :description "Economic ideas of Adam Smith (1723-1790). Wealth of Nations (1776):
division of labor, invisible hand, free trade, limited government. Theory of
Moral Sentiments (1759): sympathy, impartial spectator. Market self-regulation
through self-interest channeled by competition. Father of modern economics.
Laissez-faire with important exceptions.")

(defnode *Ricardian-economics* economic-school
  :name "Ricardian economics"
  :description "Economic ideas of David Ricardo (1772-1823). Comparative advantage
(1817): foundation of trade theory. Labor theory of value. Ricardian equivalence:
government borrowing equivalent to taxation (Barro's modern version). Iron law
of wages. Diminishing returns to land. Rent theory. Corn Laws debate.")

(defnode *Marxian-economics* economic-school
  :name "Marxian economics"
  :description "Economic analysis of Karl Marx (1818-1883). Das Kapital (1867): labor
theory of value, surplus value extraction, tendency of rate of profit to fall,
alienation, commodity fetishism. Historical materialism: economic base determines
superstructure. Influenced socialism, development economics, heterodox economics.
Critique of capitalism's internal contradictions.")
