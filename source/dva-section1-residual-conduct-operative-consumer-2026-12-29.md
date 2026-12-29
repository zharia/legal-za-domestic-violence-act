# DVA section 1 residual domestic-violence conduct — operative consumer audit

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “domestic violence”, paragraph (j), as substituted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed pp. 14–16. Effective 14 April 2023 under Proclamation R.117 of 2023. Source-first umbrella record: `source/dva-section1-domestic-violence-umbrella-2026-12-28.md`; exact inserted definition is in the section 1 Gazette collations.

## Source-first semantic check

Paragraph (j) is residual: the behaviour must be intimidating, threatening, abusive, degrading, offensive or humiliating; be directed towards the complainant; be other than forms (a)–(i); and either cause actual harm to the complainant or inspire the reasonable belief that harm may be caused. The actual-harm and reasonable-belief alternatives are disjunctive.

The paragraph (j) harm/reasonable-belief condition is confined to the residual route. It is not imposed globally on forms (a)–(i). Respondent/third-party attribution remains under the DVA's section 1 attribution rules.

## Act-only operative consumer

Direct symbol search identifies the section 1 domestic-violence umbrella as the direct typed consumer. The umbrella maps the residual constructor to paragraph (j), binds the same complainant identity and delegates to `DVASection1ResidualDomesticViolenceQualifies`. Generic statutory consumers are complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence.

Added a positive s 5(2) regression using the actual-harm alternative, and a negative regression rejecting residual behaviour where neither actual harm nor reasonable belief is present. The model also continues to require behaviour towards the complainant and that the behaviour is other than forms (a)–(i).

## Boundary

No new harm test is invented, and paragraph (j)'s condition is not imposed on the other fifteen forms. The source's six behaviour-nature labels and the two disjunctive harm routes remain separate.

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`, commit `4f9f8f1ee80ebe79b5b7b988a0971d367ac37aac`. Exact-head full CI pending; this increment is not yet accepted.
