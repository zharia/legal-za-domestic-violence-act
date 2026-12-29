# DVA section 1 unauthorised entry — operative consumer audit

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “domestic violence”, paragraph (i), as substituted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed pp. 6–8. Effective 14 April 2023 under Proclamation R.117 of 2023. Source-first definition note: `source/dva-section1-unauthorised-entry-2026-12-27.md`.

## Source-first semantic check

Paragraph (i) has two premises-specific alternatives:

- entry into the complainant's permanent or temporary residence, without consent, where the parties do not share that residence; or
- entry into the complainant's workplace or place of study, without consent, where the parties do not share that workplace or place of study.

The model keeps the premises type distinct and applies the matching non-sharing condition. It also requires actual entry and absence of the complainant's consent. It does not add a remaining-at-premises, property-damage or separate harm condition. The domestic-violence definition's concluding harm/reasonable-belief clause belongs to residual paragraph (j), not paragraph (i).

Actor attribution remains the DVA's own respondent/third-party actor model; no external enactment is imported.

## Act-only operative consumer

Direct symbol search identifies the section 1 domestic-violence umbrella as the direct typed consumer. The umbrella maps the unauthorised-entry constructor to the statutory form, binds the complainant identity and delegates to the typed predicate. Generic statutory consumers are complainant/respondent qualification, s 4 application qualification and ss 5–6 protection-order evidence.

Added a positive s 5(2) regression for entry into a non-shared permanent residence without consent, and a negative regression where complainant consent is present.

## Boundary

The four premises classes and their corresponding non-sharing rules remain separate. No paragraph (j) harm condition is added to paragraph (i).

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`, commit `26c4b9f86b737eddc620e896e86a2d03d7818780`. Exact-head full CI pending; this increment is not yet accepted.
