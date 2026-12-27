# DVA section 1 elder abuse — Act-only formalisation — 27 December 2026

## Scope and exact DVA wording

The DVA defines "elder abuse" as abuse of an older person as contemplated in section 30(2) of the Older Persons Act 13 of 2006, **occurring within a domestic relationship**. The exact Gazette wording and current-transcription comparison are in `source/section-1-new-definitions-educator-through-electronic-service-provider-exact-collation.md`, Act 14 of 2021 s 2, GG 45824, printed p. 8.

The reference to Older Persons Act s 30(2) remains an opaque qualification. No definition, age threshold, conduct category, remedy or other substantive content from that Act is imported. The DVA's own domestic-relationship condition is separately formalised using the DVA section 1 relationship definition.

## Formalisation

Added `DVAActOnly/ElderAbuse.lean`. The facts record:
- the respondent and actor identities, which must match;
- the complainant and older-person identities, which must match;
- DVA section 1 domestic-relationship evidence, bound to the same complainant and respondent and required to satisfy one of the DVA's six relationship routes; and
- an opaque proposition that the abuse of this complainant as an older person satisfies the DVA's express s 30(2) cross-reference.

This keeps the external statutory qualification uninterpreted while enforcing the additional DVA words "occurring within a domestic relationship".

## Regressions

Positive/negative fixtures cover the opaque external qualification, the same older-person/complainant identity, same-party DVA domestic relationship, rejection of an unestablished relationship, and respondent/actor identity.

## Verification

The module is integrated into `DomesticViolenceActCore`; the executable reports one cross-referenced route. Exact-head full CI is pending. No acceptance claim is made until the full DVA-only build and executable inventory pass.


## Source-audit correction

The first draft of this note described only the Older Persons Act s 30(2) qualification and omitted the DVA's express concluding words "occurring within a domestic relationship". The DVA-only module was corrected before acceptance: it now requires the DVA section 1 domestic-relationship predicate for the same complainant and respondent, in addition to the opaque s 30(2) qualification. No Older Persons Act content is imported. The integration proof/fixture corrections are in commits `e1b7d128bb56bed89d1e297d41101187e8189c64` and `f4c6dfb05faca1eb5046db303f8a5f4a95e5dc31`.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable reports one cross-referenced route. Exact-head full CI [52170995552](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52170995552) passed at code head `f4c6dfb05faca1eb5046db303f8a5f4a95e5dc31`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
