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

Positive coverage accepts both the ordinary route (the applicant resides in an owned property, with no exception invoked) and a non-resident property owner with a source-recorded contrary decision. Negative regressions reject:
- an exception with no decision identity;
- an exception not made by Legal Aid South Africa; and
- an exception with no source locator; and
- a non-resident property owner who has no exception decision.

## Verification

Semantics commit: `fc95c4cad73c91ae66f1cc18ff65af61bbb266ec`.  
Fixture commits: `4d47f45e5279c59ea808ef922af58ea41652c0d2` and `06e072735900c0ffcb2cd8a94eef3d3cd102794c`.  
Regression commits: `1342ba2516d7e6a9f5f0c5184aaedf485046692d` and `9273ae4c5d869382b27da43da8e23f161363f7be`.

The first semantics-only iteration failed because the existing means-test fixture lacked the new residence-exception decision fields (Actions run `52147451962`). The fixture was updated in `4d47f45e5279c59ea808ef922af58ea41652c0d2`; exact-head full CI then passed in [run 52147497452](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147497452). The initial positive/negative exception regressions passed in [run 52147544423](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147544423).

The ordinary-residence positive and non-resident/no-exception negative regressions were added in `06e072735900c0ffcb2cd8a94eef3d3cd102794c` and `9273ae4c5d869382b27da43da8e23f161363f7be`. The complete increment passed exact-head full CI at crosswalk head `2967269211357a81d3ce6a1a55c1313178e42a36`, Actions run [52147875043](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52147875043). Patch checks, proof-hole scan, pinned Lean build and executable model inventory all passed. The Regulation 27(6) residence-exception provenance increment is accepted.
