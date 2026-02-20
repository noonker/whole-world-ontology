;;;; international-economics.lisp — Trade theory, exchange rates,
;;;;                              balance of payments, trade policy
;;;;
;;;; The study of economic interactions between nations: why countries
;;;; trade, how exchange rates are determined, and the effects of
;;;; trade policies.

(in-package #:whole-world.economics)

;;; ===========================================================================
;;; Trade theory
;;; ===========================================================================

(defnode *comparative-advantage* trade-theory
  :name "Comparative advantage"
  :description "A country gains from trade by specializing in goods where it has the
lowest opportunity cost, even if it has absolute advantage in all goods.
Ricardo (1817): differences in labor productivity. Foundation of trade theory.
Extends to individuals and firms. One of the most powerful ideas in economics.")

(defnode *absolute-advantage* trade-theory
  :name "Absolute advantage"
  :description "A country can produce a good using fewer resources than another country.
Adam Smith (1776): basis for trade. Necessary for gain from trade in Smith's
framework but not in Ricardo's. A country can lack absolute advantage in all
goods yet still gain from trade through comparative advantage.")

(defnode *Heckscher-Ohlin* trade-theory
  :name "Heckscher-Ohlin model"
  :description "Countries export goods that use their abundant factors intensively.
Labor-abundant countries export labor-intensive goods; capital-abundant export
capital-intensive. Heckscher (1919), Ohlin (1933). Factor price equalization
theorem. Leontief paradox challenged predictions. Nobel Prize 1977 (Ohlin).")

(defnode *new-trade-theory* trade-theory
  :name "New trade theory"
  :description "Trade driven by economies of scale and product differentiation, not just
comparative advantage. Krugman (1979): monopolistic competition and trade.
Explains intra-industry trade between similar countries. Home market effect.
First-mover advantage. Nobel Prize 2008 (Krugman).")

(defnode *gravity-model-trade* trade-theory
  :name "Gravity model of trade"
  :description "Bilateral trade flows proportional to economic sizes and inversely
proportional to distance: T_ij = A * (GDP_i * GDP_j) / D_ij. Empirically
successful. Anderson and van Wincoop (2003) provide theoretical foundations.
Distance captures transport costs, cultural barriers, information frictions.")

(defnode *Stolper-Samuelson* trade-theory
  :name "Stolper-Samuelson theorem"
  :description "In a Heckscher-Ohlin model, trade liberalization raises the real return
to the abundant factor and lowers the return to the scarce factor. Explains why
trade creates winners and losers. Capital owners in capital-rich countries gain;
workers in capital-rich countries may lose. Basis for trade adjustment policies.")

(defnode *Rybczynski-theorem* trade-theory
  :name "Rybczynski theorem"
  :description "At constant prices, an increase in one factor's endowment increases
output of the good using that factor intensively and decreases output of the
other good. Rybczynski (1955). Explains structural change from factor
accumulation. Immigration increases labor-intensive output.")

;;; ===========================================================================
;;; Exchange rates
;;; ===========================================================================

(defnode *exchange-rate-regime* exchange-rate-concept
  :name "Exchange rate regime"
  :description "The system by which a country manages its currency relative to others.
Spectrum from fixed to floating. Managed float: intervene to reduce volatility.
Currency board: strict fix. Dollarization: adopt foreign currency. Choice involves
trade-offs between stability, autonomy, and credibility.")

(defnode *fixed-exchange-rate* exchange-rate-concept
  :name "Fixed exchange rate"
  :description "Government pegs currency at a set rate, intervening to maintain it.
Requires sufficient foreign reserves. Benefits: price stability, trade
certainty. Costs: loss of monetary policy autonomy, speculative attacks.
Bretton Woods system (1944-1971). ERM crises (1992).")

(defnode *floating-exchange-rate* exchange-rate-concept
  :name "Floating exchange rate"
  :description "Exchange rate determined by supply and demand in foreign exchange markets.
Most major currencies float since 1973. Benefits: monetary policy autonomy,
automatic adjustment to shocks. Costs: volatility, uncertainty. Dirty float:
central bank occasionally intervenes.")

(defnode *purchasing-power-parity* exchange-rate-concept
  :name "Purchasing power parity (PPP)"
  :description "Exchange rates should adjust so that identical goods cost the same in
different countries. Absolute PPP: P = e * P*. Relative PPP: exchange rate
changes equal inflation differentials. Big Mac Index as informal test. Holds
roughly in the long run but large short-run deviations.")

(defnode *interest-rate-parity* exchange-rate-concept
  :name "Interest rate parity"
  :description "The relationship between interest rates and exchange rates. Covered
interest rate parity: forward premium equals interest rate differential (no
arbitrage). Uncovered: expected depreciation equals interest rate differential.
CIP holds well; UIP often violated. Carry trade exploits UIP failures.")

(defnode *impossible-trinity* exchange-rate-concept
  :name "Impossible trinity (trilemma)"
  :description "A country cannot simultaneously maintain a fixed exchange rate, free
capital movement, and independent monetary policy. Must choose two of three.
Mundell-Fleming insight. US: floating rate, free capital, independent policy.
China: managed rate, capital controls, independent policy. Eurozone: fixed
rates (euro), free capital, shared policy.")

;;; ===========================================================================
;;; Balance of payments
;;; ===========================================================================

(defnode *current-account* international-econ-concept
  :name "Current account"
  :description "Record of a country's international trade in goods and services, net
income, and transfer payments. Current account = trade balance + net income +
net transfers. Deficit means country imports more than exports (net borrower).
US persistent deficit; China persistent surplus. Necessarily mirrors capital
account.")

(defnode *capital-account* international-econ-concept
  :name "Capital account"
  :description "Record of international financial transactions: foreign direct investment,
portfolio investment, bank loans, reserves. Capital account surplus means net
capital inflows (country is net borrower). Current account + capital account = 0
(with statistical discrepancy). Sudden stops: rapid capital outflows.")

(defnode *trade-deficit* international-econ-concept
  :name "Trade deficit"
  :description "Value of imports exceeds value of exports. Not necessarily harmful:
reflects investment opportunities, consumer preferences, or temporary shocks.
Persistent deficits may indicate structural competitiveness issues. Twin deficit
hypothesis: fiscal deficit causes trade deficit. US trade deficit: ~$800B annually.")

(defnode *balance-of-payments-crisis* international-econ-concept
  :name "Balance of payments crisis"
  :description "A country cannot maintain its exchange rate or meet international
obligations. Triggers: loss of reserves, speculative attacks, sudden capital
outflows. Krugman (1979) first-generation model: inconsistent fiscal policy.
Obstfeld (1994) second-generation: self-fulfilling crises. Asian crisis (1997),
Argentine crisis (2001).")

;;; ===========================================================================
;;; Trade policy
;;; ===========================================================================

(defnode *tariff-concept* trade-policy-concept
  :name "Tariff"
  :description "Tax on imported goods. Ad valorem: percentage of value. Specific: fixed
amount per unit. Effects: raises domestic price, reduces imports, generates
government revenue, creates deadweight loss. Optimal tariff for large country:
exploits terms of trade. Smoot-Hawley (1930) worsened Depression.")

(defnode *quota-concept* trade-policy-concept
  :name "Import quota"
  :description "Quantitative restriction on imports. Similar price effects to a tariff
but quota rent goes to import license holders, not government. Voluntary export
restraints (VERs): exporting country limits exports. Generally less efficient
than tariffs. WTO discourages quantitative restrictions.")

(defnode *trade-agreement* trade-policy-concept
  :name "Trade agreement"
  :description "International treaty to reduce trade barriers. Bilateral or multilateral.
GATT (1947) established rules-based trading system. WTO (1995) successor.
Regional: EU, NAFTA/USMCA, RCEP. Most-favored-nation principle: treat all
partners equally. Dispute settlement mechanism.")

(defnode *WTO-concept* trade-policy-concept
  :name "World Trade Organization (WTO)"
  :description "International organization governing trade rules among 164 member nations.
Successor to GATT (1995). Principles: non-discrimination (MFN, national
treatment), reciprocity, transparency. Dispute Settlement Body adjudicates trade
conflicts. Doha Round (2001) stalled. Challenges: digital trade, SOEs.")

(defnode *customs-union* trade-policy-concept
  :name "Customs union"
  :description "Group of countries eliminating internal tariffs and adopting common
external tariff. Deeper integration than free trade area. Trade creation vs.
trade diversion (Viner 1950). EU customs union most prominent example.
Mercosur, SACU. Step toward economic union.")

(defnode *free-trade-area* trade-policy-concept
  :name "Free trade area"
  :description "Agreement eliminating tariffs among members while each maintains
independent external tariffs. Requires rules of origin to prevent transshipment.
NAFTA/USMCA, EFTA, ASEAN FTA. Less deep integration than customs union but
preserves policy autonomy.")
