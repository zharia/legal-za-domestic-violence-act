# B1 primary-source reconciliation — DVA section 1 "elder abuse"

**DVA anchor:** s 1(1), definition of "elder abuse"  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 8  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023  
**Status:** exact enacted wording and transcription match; DVA-only semantic model accepted in exact-head full CI 52170995552. The Older Persons Act s 30(2) cross-reference remains opaque.

## Source hierarchy and operative structure

One unnumbered definition parent beneath s 1(1). The definition has one incorporated qualification—abuse of an older person as contemplated in Older Persons Act s 30(2)—and one express DVA condition: the abuse occurs within a domestic relationship.

## Semantic structure and scope

The external s 30(2) qualification is represented as an opaque proposition. No Older Persons Act definitions, age thresholds, conduct elements or consequences are imported. The DVA's own domestic-relationship condition is not opaque: the model requires the DVA section 1 relationship predicate between the same complainant and respondent.

The older-person identity is linked to the complainant identity, and the actor is linked to the respondent. These are DVA form-attribution and same-party constraints, not additional Older Persons Act requirements.

## Formalisation and tests

See `DVAActOnly/ElderAbuse.lean` and `source/dva-section1-elder-abuse-2026-12-27.md`. Regressions cover the external opaque predicate, complainant/older-person identity, DVA relationship party matching and establishment, and actor/respondent identity.
