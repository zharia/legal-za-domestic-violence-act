# DVA section 1 elder abuse — operative consumer audit

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “elder abuse”, inserted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed p. 8. Effective 14 April 2023 under Proclamation R.117 of 2023. Source-first definition note: `source/dva-section1-elder-abuse-2026-12-27.md`.

## Source-first semantic check

The DVA definition requires abuse of an older person as contemplated in s 30(2) of the Older Persons Act 13 of 2006, occurring within a domestic relationship. These are distinct requirements. The external s 30(2) qualification remains opaque; no age threshold, conduct category or other substantive Older Persons Act content is imported. The DVA domestic-relationship condition is separately proved using the DVA's own section 1 relationship definition.

The Act-only typed predicate binds:
- the actor to the respondent;
- the older person to the complainant;
- the domestic-relationship evidence to the same complainant/respondent identities; and
- the external s 30(2) qualification to abuse of that same complainant as an older person.

## Act-only operative consumer

Direct symbol search for `DVASection1ElderAbuseQualifies` identifies the section 1 domestic-violence umbrella as its direct consumer. The umbrella maps the elder-abuse constructor to the statutory form, binds the same complainant identity and delegates to the typed predicate. Generic statutory consumers are complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence. No separate elder-abuse-specific provision predicate was identified.

Added a positive s 5(2) regression carrying a qualifying elder-abuse form through the umbrella and respondent link into the interim-order prima-facie evidence gateway. A negative regression rejects substitution of a different older-person identity for the complainant.

## Boundary

The Older Persons Act s 30(2) qualification remains uninterpreted. The DVA's own domestic-relationship condition is not omitted or replaced with an external test.

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`, commit `6a330fa6c938d22f8aa9764a8012b4418f36ed38`. Exact-head full CI [52413570128](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52413570128) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `6a330fa6c938d22f8aa9764a8012b4418f36ed38`. Accepted.
