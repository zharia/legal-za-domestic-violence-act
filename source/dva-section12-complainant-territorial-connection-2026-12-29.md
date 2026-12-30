# A5 / Stage 1 — section 12 party-definition and territorial-connection links

**Date:** 29 December 2026  
**Scope:** DVA Act 116/1998 s 1(1) definitions of “complainant” and “respondent”; s 12(1)–(3), including the s 12(1)(a)–(b) substitutions in Act 14/2021 s 18; permitted DVA source corpus only.  
**Status:** bounded s 12 semantic/model increments accepted. Exact-head full CI passed for s 12(1)(a) [52548170329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548170329), s 12(1)(b) [52548726304](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548726304), s 12(1)(c) [52548666676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548666676), and s 12(2) [52548895220](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548895220). The s 12(3) implication and positive/negative tests are also included in the passing s 12(2) exact-head build. The substituted s 12 text's effective interval remains unresolved under the permitted source boundary.

## Source proposition

Section 12(1)(a) identifies the complainant's permanent or temporary residence, place of study, place of business or place of employment within the court area as alternative territorial connections. The defined term “complainant” is the DVA s 1(1) class. The selected geographic connection must belong to the same person who qualifies as the complainant; a free-standing label or a location attributed to another person is insufficient.

The s 12(1)(b) respondent connections and s 12(1)(c) cause-of-action connection are separate statutory alternatives. The complainant bridge does not impose complainant qualification on those other routes; the respondent bridge independently binds the DVA-defined respondent and its underlying complainant/relationship link, while the cause-of-action route is a separate location alternative.

## Active Lean implementation

- Module: `DVAActOnly/Section12ComplainantLink.lean`
- Integrated by: `DomesticViolenceActCore.lean`
- Existing territorial basis/version logic: `DVAActOnly/Section12Jurisdiction.lean`
- DVA complainant predicate and identity projection: `DVAActOnly/Complainant.lean`

The new typed `DVASection12ComplainantConnectionFacts` binds:
1. the DVA-defined complainant evidence;
2. the complainant identity;
3. one of the five complainant territorial-connection alternatives;
4. the selected original/substituted text-version permission;
5. the same selected connection's match to the court area; and
6. the DVA-defined court qualification.

The proof surface includes projections for the DVA complainant qualification, same-person identity and matching court-area connection. Regressions include a valid direct-complainant temporary-residence route, a valid child-in-care route, rejection of an adult child at age 18, a mismatched complainant identity, and a connection that does not match the court area. No excluded commencement date is inferred; the existing explicit text-version parameter remains.

## Scope limits

This bridge does not formalise external court-area boundaries, external residence/employment/study evidence law, or the respondent/cause-of-action alternatives. It does not determine whether the substituted s 12 text was in force on a particular date; the effective interval remains unresolved under the permitted source boundary.

## Acceptance and remaining limits

The s 12(1)(a)–(c) territorial alternatives, s 12(1) jurisdictional conclusion, s 12(2) version-specific no-minimum-period rule and s 12(3) Republic-wide enforceability have DVA-only semantic predicates and proof/regression anchors. The two party-based connections are identity-bound to the DVA s 1 definitions. Exact-head CI has passed for the recorded increments above. The text-version/effective interval for substituted s 12 remains unresolved because Act 14/2021 s 28(1) requires an excluded proclamation; no commencement date is assigned. Independent legal review remains part of Stage 10. This record does not close Stage 1 as a whole.


## s 12(1)(b) respondent connection — paired continuation

The five substituted respondent connections and the three original respondent connections (residence, business and employment) are now represented in `DVAActOnly/Section12RespondentLink.lean`, imported by the active core. The bridge composes the DVA s 1 respondent/complainant definition link, binds the same respondent identity, applies the selected s 12 text-version permission, and requires the same selected respondent connection to match the court area. The original residence, business and employment routes are distinguished from the substituted permanent/temporary residence, study, business and employment alternatives.

Positive substituted respondent temporary-residence and original respondent-residence regressions are included, together with negative respondent-identity/court-area and original-version/substituted-temporary-residence boundary regressions. The respondent bridge does not change the separate complainant bridge above. **Accepted:** exact-head full CI [52548726304](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548726304) passed at code head `674b78c0e3917c4ea907de3f6851354c82341da4`, including DVA-only import boundary, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## s 12(1)(c) cause-of-action territorial connection

The existing general jurisdiction predicate also has an explicit positive and negative regression for the independent cause-of-action location route in `DVAActOnly/Section12Jurisdiction.lean`. This route is not forced through either party's residence/study/business/employment evidence. The s 12(1) unnumbered conclusion remains represented by the requirement for a DVA-defined court and at least one permitted territorial basis. Subsection (2)'s version-specific no-minimum-period rule has all four original/substituted × complainant/respondent combinations explicitly tested; the original rule applies only to the complainant connection, while the substituted rule applies to both party connections. Subsection (3)'s Republic-wide enforceability retains its separate implication proof and positive/negative examples in the same module.

**Accepted:** exact-head full CI [52548666676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548666676) passed at code head `58637d15cfaeb74e920c7293ccb60ce7de64a7c6`, including executable model inventory.


## Full party-connection route coverage — 30 December 2026

The versioned s 12(1)(a) complainant bridge now has separate positive regressions for all five complainant connections: permanent residence, temporary residence, study, business and employment under the substituted text; the four original-text connections (permanent/temporary residence, business and employment) are also separately exercised. A negative regression rejects complainant study under the original text. The respondent bridge now separately exercises all three original respondent connections (residence, business and employment) and all five substituted connections (permanent/temporary residence, study, business and employment), with a negative original-version study boundary. These tests use the same DVA s 1 complainant/respondent evidence and exact same-person identity links; the selected connection is bound to the court-area match and version permission. The cause-of-action route remains separately modelled and is not forced through either party definition. Exact-head full CI for the combined party-connection test tranche is pending; do not accept until executable model inventory passes.


The original s 12(1)(b) wording is not limited to residence: it includes the respondent's residence, place of business and place of employment. The amended text substitutes permanent/temporary residence, study, business and employment. The active versioned basis predicate and respondent bridge preserve all three original alternatives; the previous shorthand description of an original “single respondent-residence connection” is withdrawn as incomplete.


**Regression acceptance:** the complete complainant/respondent territorial-connection tranche passed exact-head full CI [52650612999](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52650612999) at documentation head `7ea71734eaec3c7065422526274740280d22f65f`. Full Lean build and executable model inventory passed. The initial generic complainant identity proof needed to unfold its connection fixture; this was corrected and the exact corrective head passed. The tranche does not close AR-068, A5 or Stage 1.
