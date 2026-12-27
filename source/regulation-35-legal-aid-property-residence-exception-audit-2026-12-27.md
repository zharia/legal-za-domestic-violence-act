# Regulation 35 — Regulation 27(6) property-residence exception provenance audit

**Date:** 27 December 2026  
**Imported rule:** Legal Aid Regulation 27(6), as substituted by GN R.498, GG 42338 (29 March 2019).  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## Source rule

For an applicant/household owning immovable property, Regulation 27(6) applies the combined net immovable and movable asset limit, provided the applicant or household member physically resides in at least one owned property, unless Legal Aid South Africa decides to the contrary.

Primary source: [Legal Aid Regulations, GN R.745/2017 as amended by GN R.498/2019](https://source.acts.co.za/legal-aid-south-africa-act-2014/r745_27__qualifying_for_legal_.php), Regulation 27(6). The current 2026 asset limit is separately recorded in the means-test schedule source audit and fixture.

## Identified gap

The prior assessment carried a Boolean `legalAidSAResidenceException`. That allowed a non-resident property owner to bypass the residence condition without identifying an actual Legal Aid South Africa decision or its record.

## Refinement

The assessment now requires a positive decision identity, a recorded decision, confirmation that the decision was made by Legal Aid South Africa, a non-empty source locator, recorded source origin and an authenticity assessment whenever the residence exception is invoked.

The ordinary route remains unchanged: a property-owning applicant who resides in at least one owned property does not need to invoke the exception. A non-property-owning applicant is unaffected.

## Regressions

Positive coverage accepts a property-owning applicant who does not reside in the property where the contrary decision is identified and source-recorded. Negative regressions reject:
- an exception with no decision identity;
- an exception not made by Legal Aid South Africa; and
- an exception with no source locator.

## Verification

Semantics commit: `fc95c4cad73c91ae66f1cc18ff65af61bbb266ec`.  
Fixture commit: `4d47f45e5279c59ea808ef922af58ea41652c0d2`.  
Regression commit: `1342ba2516d7e6a9f5f0c5184aaedf485046692d`.

Exact-head full CI is pending. Acceptance requires patch checks, proof-hole scan, pinned Lean build and executable model inventory.
