# Stage 1 section 1 semantic tranche — related person abuse (5 source units) — U-315

**Date:** 2 January 2027  
**Status:** source/model/test reconciliation complete; documentation-synchronised CI pending  
**Parent:** `DVA:s1-def:L490:related-person-abuse`  
**Source hierarchy:** `source/stage1-section1-related-person-abuse-source-units-2027-01-02.md`  
**Semantic model:** `DVAActOnly/RelatedPersonAbuse.lean`  
**Consumer audit:** `source/dva-section1-related-person-act-only-consumer-audit-2026-12-29.md`

## Denominator and unit disposition

Five source units: one unnumbered definition parent and four statutory paragraphs (a)–(d). The four routes remain distinct; physical violence and property damage are alternatives within each route and are not inflated into additional source-unit children.

| Source unit | Enacted route | Semantic model and regression disposition |
|---|---|---|
| Definition parent | Related person abuse, with the shared complainant-harm capability condition. | `DVASection1RelatedPersonAbuseQualifies`; DVA related-person establishment, actor/respondent identity and complainant/related-person identity links. |
| (a) | Threaten complainant with violence to or damage of related person's property. | Threat made to complainant; violence/property threat targets related person or their property. |
| (b) | Threaten related person with violence or damage to their property. | Threat made to related person; target identity and property/violence alternatives preserved. |
| (c) | Threaten related person with violence to or damage of complainant's property. | Threat made to related person; complainant property target kept distinct from related-person identity. |
| (d) | Completed act against related person: physical violence OR property damage. | Completed act remains distinct from the three threat routes; no threat condition is imposed on this paragraph. |

## Semantic and consumer controls

Every route binds the actor to the respondent and the related person to the same complainant. The DVA definition of “related person” remains family membership OR household membership OR court-assessed close relationship. The shared “actions can in the circumstances be regarded as causing harm to the complainant” condition remains cumulative. The three threat routes retain their distinct recipient/target/property relationships; paragraph (d) remains a completed-act route. Positive and negative regressions cover route alternatives, actor mismatch, complainant/related-person identity mismatch, unqualified related person and missing harm capability.

The consumer audit identifies section 1 harassment and sexual-harassment related-person subject routes, the related-person-abuse umbrella, s 7 address/child safeguards, s 8 risk/prior-harm factors, s 9 weapon-seizure grounds and s 18 aggravating features. It records separate subject identities where the Act does not require one identical related person across factors; no artificial same-target condition is introduced.

## Boundary

U-083's interpretive question about the close-relationship criteria remains open. The court assessment is represented as evidence; this tranche does not decide the legal criteria. No external enactment or delegated instrument is imported.

## Verification

U-263 source-unit mapping is integrated into the active core and executable inventory. The current whole-repository code head `c534b48efbb14d326c8d583cdf1bbb9c27b4ea41` passed exact-head full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454), including full Lean build and executable model inventory. Existing related-person consumer tests passed full CI [52420449603](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52420449603). Documentation-synchronised full CI for U-315 remains pending.

## Quantification

U-315 adds five detailed semantic source units. Together with the pending U-307–U-312 tranche batch (35 units), the seven increments would add 40 nodes to the accepted 83/184 baseline, yielding 123/184 and 61 remaining once all pass documentation-synchronised full CI.
