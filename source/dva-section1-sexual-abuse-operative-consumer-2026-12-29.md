# DVA section 1 sexual abuse — Act-only operative consumer audit

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “sexual abuse”, as amended by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed pp. 14–16. Effective 14 April 2023 under Proclamation R.117 of 2023. Primary definition note: `source/dva-section1-sexual-abuse-2026-12-27.md`.

## Source-first semantic check

The definition has four alternative effects: conduct that abuses, humiliates, degrades or otherwise violates the complainant's sexual integrity. The definition expressly applies irrespective of whether the conduct constitutes a sexual offence under the externally referenced Criminal Law (Sexual Offences and Related Matters) Amendment Act, 2007.

The typed Act-only predicate in `DVAActOnly/SexualAbuse.lean` preserves the four-way disjunction. The external offence-classification field is deliberately not a qualification gate. The pre-existing regressions cover each effect route, reject absence of all four effects even where the external classification is true, and prove that toggling that classification does not alter qualification.

## Act-only operative consumer

The direct consumer search for `DVASection1SexualAbuseQualifies` identifies the section 1 domestic-violence umbrella as its operative composition point. The umbrella maps the sexual-abuse constructor to the sexual-abuse form, extracts the same complainant identity and delegates to the typed predicate. Generic statutory consumers are DVA complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence. No separate provision-specific sexual-abuse predicate was identified in the Act-only symbol search; no additional statutory consumer is inferred.

Added a positive s 5(2) regression in `DVAActOnly/Section5And6ProtectionOrders.lean`: one statutory effect route reaches the interim-order prima-facie evidence gateway through the umbrella and respondent link. A negative regression rejects a mismatch between the typed sexual-abuse complainant and the application complainant.

## Boundary

No sexual-offence element, threshold, classification rule or other provision from the external Act is imported. The DVA's independence clause remains operative: sexual abuse qualification does not depend on whether the conduct is a sexual offence under that Act.

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`, commit `7a87b41c451bd46ed56dafbe9c879ed34a9b77f6`. Exact-head full CI [52413037723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413037723) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `7a87b41c451bd46ed56dafbe9c879ed34a9b77f6`. Accepted.
