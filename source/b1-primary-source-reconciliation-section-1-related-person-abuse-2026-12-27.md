# B1 primary-source reconciliation — DVA section 1 "related person abuse"

**DVA anchor:** s 1(1), definition of "related person abuse"  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 14  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023  
**Status:** Gazette wording and current DVA transcription compared in the exact collation record; Act-only semantic model and exact-head CI in progress.

## Source hierarchy

The definition is one unnumbered term beneath s 1(1), with four top-level paragraph children (a)–(d). The concluding "where such actions can in the circumstances be regarded to cause harm to the complainant" clause applies to the four listed routes collectively.

## Semantic structure

- (a) threat to complainant; threatened physical violence to OR property damage of a related person.
- (b) threat to related person; physical violence to OR property damage of that related person.
- (c) threat to related person; physical violence to OR property damage of complainant.
- (d) completed physical violence against OR property damage to related person.

Threat is required for (a)–(c), not for the completed-act alternative in (d). The violence/property-damage alternatives remain disjunctive. The common complainant-harm condition is cumulative across all four routes.

The related person must satisfy the DVA's own section 1 definition relative to the same complainant. The model binds the actor to the respondent identity and the related-person evidence to the same complainant and related person identities.

## Act-only boundary

No other enactment is imported. The model does not import criminal-law definitions of violence, property damage, threat or harm. Any evidential assessment of whether actions can in the circumstances be regarded as causing harm remains an explicit factual proposition.

## Code and tests

See `DVAActOnly/RelatedPersonAbuse.lean` and `source/dva-section1-related-person-abuse-2026-12-27.md`. Positive/negative regressions cover all four routes, each OR alternative, the shared harm condition, same-complainant/same-related-person linkage and actor/respondent identity.
