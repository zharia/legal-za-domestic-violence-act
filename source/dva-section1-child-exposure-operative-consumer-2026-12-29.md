# A5 Act-only consumer audit — expose a child to domestic violence

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “expose a child to domestic violence”, and the “child” definition; Act 14 of 2021 s 2, GG 45824, printed pp. 6–8. Effective 14 April 2023 under Proclamation R.117 of 2023. The exact statutory phrase is represented in the DVA-only model; the child age threshold comes from the DVA's own section 1 definition.

## Source-first semantic check

The definition requires intentionally causing a child to see or hear domestic violence, or otherwise experience its effects. The three modes are alternatives. The child must meet the DVA definition of “child” (under 18). The underlying event must itself qualify as domestic violence under the DVA. The model binds the same child and underlying event identities and preserves respondent/third-party attribution; it does not require the child to be the complainant or to have a separate domestic relationship.

## Act-only model and consumer

`DVAActOnly/ChildExposure.lean` models the three exposure modes, the under-18 threshold, intentional causation, a DVA-qualified underlying event and same-child/same-event identity. The section 1 umbrella maps the evidence to the child-exposure form. The respondent/typed-evidence link applies the DVA respondent attribution rule.

Added a positive s 5(2) regression in `DVAActOnly/Section5And6ProtectionOrders.lean`: an intentionally caused child exposure, linked to a qualifying DVA event and the same respondent/complainant identities, flows through the umbrella and respondent link into the interim-order prima-facie evidence gateway.

## Boundary

No external child-protection test, custody relationship, age rule or harm threshold is imported. The model uses only the DVA's under-18 definition and the statutory exposure/underlying-event requirements.

## Verification

Code change: `DVAActOnly/Section5And6ProtectionOrders.lean`. Exact-head full CI [52412887822](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52412887822) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `7309b6770bc474caa2b38193c7900db72fe64d42`. Accepted.

## A5 literal occurrence disposition

The current repository consolidated transcription contains exactly **2/2** literal hits for the defined phrase: line 242, section 1(1)(hD) (“to expose a child to domestic violence”), and line 356, the section 1 definition head. Both are section 1 source-definition occurrences; there is no additional exact-phrase occurrence elsewhere in the DVA text. The operative consumer is the section 1 domestic-violence umbrella and the s 5(2) child-exposure regression described above. The two hits are therefore fully disposed; they are not two separate semantic nodes.
