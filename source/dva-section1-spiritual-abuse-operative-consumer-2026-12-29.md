# DVA section 1 spiritual abuse — operative consumer audit

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “spiritual abuse”, inserted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed p. 16. Effective 14 April 2023 under Proclamation R.117 of 2023. Source-first definition note: `source/dva-section1-spiritual-abuse-2026-12-27.md`.

## Source-first semantic check

The definition has three alternative routes:

1. advocating hatred against the complainant because of the complainant's religious or spiritual beliefs, where that advocacy constitutes incitement to cause harm to the complainant;
2. preventing the complainant from exercising the constitutional right to freedom of conscience, religion, thought, belief and opinion, including external manifestation of religious or spiritual convictions and beliefs; or
3. manipulating the complainant's religious or spiritual convictions and beliefs to justify or rationalise abusing the complainant.

The first route's belief nexus and incitement-to-harm condition are cumulative. The second requires prevention and at least one identified freedom interest. The third does not acquire an additional actual-abuse-event requirement. The Act-only typed predicate also binds the actor to the respondent identity. No external constitutional, religious, policy or case-law test is imported.

## Act-only operative consumer

Direct symbol search for `DVASection1SpiritualAbuseQualifies` identifies the section 1 domestic-violence umbrella as its direct consumer. The umbrella maps the spiritual-abuse constructor to the statutory form, binds the complainant identity and delegates to the typed predicate. Generic statutory consumers are complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence. No separate spiritual-abuse-specific provision predicate was identified; none is invented.

Added a positive s 5(2) regression using the constitutional-freedom prevention route and the conscience interest. It carries the typed evidence through the umbrella and respondent link into the interim-order prima-facie evidence gateway. A negative regression rejects actor/respondent identity substitution.

## Boundary

The constitutional-right wording is retained as the DVA's own category. No external constitutional jurisprudence, religious definition, policy test or case-law test is imported.

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`, commit `73ccb963c2a05ca074384a27d3604e303f4ff181`. Exact-head full CI [52413345269](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413345269) passed at code head `73ccb963c2a05ca074384a27d3604e303f4ff181`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
