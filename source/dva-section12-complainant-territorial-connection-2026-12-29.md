# A5 / Stage 1 — section 12 party-definition and territorial-connection links

**Date:** 29 December 2026  
**Scope:** DVA Act 116/1998 s 1(1) definition of “complainant”; s 12(1)(a) as substituted by Act 14/2021 s 18; permitted DVA source corpus only.  
**Status:** accepted — exact-head full CI [52548170329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548170329) passed at code head `7fb8e186975aff7360906b8a77387008627a131d`, including DVA-only import boundary, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Source proposition

Section 12(1)(a) identifies the complainant's permanent or temporary residence, place of study, place of business or place of employment within the court area as alternative territorial connections. The defined term “complainant” is the DVA s 1(1) class. The selected geographic connection must belong to the same person who qualifies as the complainant; a free-standing label or a location attributed to another person is insufficient.

The s 12(1)(b) respondent connections and s 12(1)(c) cause-of-action connection are separate statutory alternatives. This bridge does not impose complainant qualification on those other routes. It formalises only the five complainant-based connections.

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

## Acceptance

The code is not accepted until exact-head full CI passes, including Lake build and executable model inventory. This increment closes only the s 12(1)(a) complainant-definition link; the remaining s 12 nested-unit and respondent consumer review remains open.


## s 12(1)(b) respondent connection — paired continuation

The five substituted respondent connections and the original single respondent-residence connection are now represented in `DVAActOnly/Section12RespondentLink.lean`, imported by the active core. The bridge composes the DVA s 1 respondent/complainant definition link, binds the same respondent identity, applies the selected s 12 text-version permission, and requires the same selected respondent connection to match the court area. The original respondent-residence version is distinguished from the substituted permanent/temporary residence, study, business and employment alternatives.

Positive substituted respondent temporary-residence and original respondent-residence regressions are included, together with negative respondent-identity/court-area and original-version/substituted-temporary-residence boundary regressions. The respondent bridge does not change the separate complainant bridge above. **Accepted:** exact-head full CI [52548726304](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548726304) passed at code head `674b78c0e3917c4ea907de3f6851354c82341da4`, including DVA-only import boundary, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


## s 12(1)(c) cause-of-action territorial connection

The existing general jurisdiction predicate also has an explicit positive and negative regression for the independent cause-of-action location route in `DVAActOnly/Section12Jurisdiction.lean`. This route is not forced through either party's residence/study/business/employment evidence. The s 12(1) unnumbered conclusion remains represented by the requirement for a DVA-defined court and at least one permitted territorial basis. Subsection (2)'s version-specific no-minimum-period rule has all four original/substituted × complainant/respondent combinations explicitly tested; the original rule applies only to the complainant connection, while the substituted rule applies to both party connections. Subsection (3)'s Republic-wide enforceability retains its separate implication proof and positive/negative examples in the same module.

**Accepted:** exact-head full CI [52548666676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52548666676) passed at code head `58637d15cfaeb74e920c7293ccb60ce7de64a7c6`, including executable model inventory.
