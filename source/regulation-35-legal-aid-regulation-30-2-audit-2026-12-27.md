# Regulation 35 — Legal Aid Regulation 30(2) exceptional means-test route

**Date:** 27 December 2026  
**DVA incorporation:** Regulation 35, GN R.3289, GG 48428 (14 April 2023).  
**Imported source:** GN R.745, GG 41005 (26 July 2017), Regulation 30(2), printed p. 19.  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## Source rule

Legal Aid Regulation 30(2) is a separate route from the numerical excess discretion in Regulation 30(1). It permits Legal Aid South Africa to consider an application by a person who does not qualify under the means test provisions identified in Regulations 27(1) and (2), but who is subjectively judged to be indigent and deserving of sympathetic consideration on grounds of exceptional or other circumstances, provided the application otherwise qualifies under Regulations 3(1) and 10(1).

Primary source: [GN R.745, GG 41005 (26 July 2017), official Gazette PDF](https://www.gov.za/sites/default/files/gcis_document/201707/41005rg10743gon745.pdf), Regulation 30(2), printed p. 19. The Gazette's surrounding structure identifies Regulation 3(1) as a criminal-matters provision and Regulation 10(1) as a civil constitutional-rights provision.

## Identified omission

The previous Regulation 35 model represented Regulation 30(1)'s R3,000 gross-income and R100,000 net-assets discretionary route, but did not represent Regulation 30(2). That omission collapsed the imported discretionary gateway into the narrow numerical-excess route and failed to capture the separate exceptional/other-circumstances pathway.

## Formal model

Added `Regulation35ExceptionalMeansTestDiscretion` and its linked predicate. The model records:
- non-qualification under the referenced Regulation 27(1) and (2) means-test provisions;
- a recorded subjective indigence assessment and its outcome;
- deserving sympathetic consideration;
- exceptional circumstances OR other circumstances;
- a recorded interpretation of the Regulation 3(1)/10(1) cross-reference and whether the application otherwise qualifies under those referenced provisions;
- whether the application was considered; and
- whether legal aid was granted.

The record is joined to the same Regulation 35 case scope, DVA application, applicant and case identity. The imported-source evidence now separately records reconciliation of Regulation 30(2) and its source locator; the existing R.745/R.498/R.680 source chain remains intact.

## Interpretive boundary

The statutory text's cross-reference to Regulations 3(1) and 10(1) is preserved as an assessed legal qualification rather than silently converted into an invented general test. The relationship between those provisions in a particular DVA matter, including whether the reference is conjunctive or operates by applicable matter type, remains an explicit legal-interpretation question. The model requires that interpretation to be recorded and the referenced qualification to be assessed; it does not decide the question.

The words "subjectively judged", "indigent", "deserves sympathetic consideration", and "exceptional or other circumstances" are not reduced to numerical scores or automated findings. The model records the assessment, not its independent truth. A considered application may still be refused; a grant cannot occur without consideration and satisfaction of the represented gateway.

## Regressions

Positive coverage:
- the exceptional-circumstances route is accepted with a recorded subjective assessment and referenced qualification;
- the "other circumstances" alternative is accepted without requiring exceptional circumstances; and
- a considered application may be refused.

Negative coverage rejects:
- a source packet that does not reconcile Regulation 30(2);
- an applicant who qualifies under the referenced means-test provisions;
- absence of the subjective-indigence finding;
- absence of both exceptional and other circumstances;
- failure to record the interpretation of the referenced qualification; failure of the referenced qualification assessment; failure to record the source locator; failure to find that the applicant deserves sympathetic consideration; and
- a grant without the application having been considered.

## Verification

Semantics commit: `31ec193952a6bc89f3269c61982ad3cac9f97e9b`.  
Source-fixture commit: `ba3675edef8b7cb63c4fa5b61054e71fc84a238f`.  
Regression commit: `14aa84e7c0f22720ba9c3414ba88793720cea3d2`.

Exact-head full CI, including pinned Lean build, proof-hole checks and executable model inventory, is pending. No acceptance is claimed until it passes.


## Verification history

The first semantics-only commit `31ec193952a6bc89f3269c61982ad3cac9f97e9b` failed the verification build because the existing imported-source fixture had not yet been extended with the new Regulation 30(2) source fields (Actions run `52145035270`). The fixture was updated in `ba3675edef8b7cb63c4fa5b61054e71fc84a238f`; exact-head full CI then passed, including executable model inventory, in [run 52145061062](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145061062).

The initial exceptional-route regressions passed exact-head full CI at `14aa84e7c0f22720ba9c3414ba88793720cea3d2`, [run 52145101998](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145101998). The subsequent source-audit/README/crosswalk documentation head passed in [run 52145122512](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145122512).

A final regression extension adds explicit rejection of an absent source locator, missing recorded interpretation, and failure to deserve sympathetic consideration. The complete increment passed exact-head full CI at code head `5178d162fd4045552ced7c9fd02cb995e324f928`, Actions run [52145397018](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52145397018), including patch checks, proof-hole scan, pinned Lean build and executable model inventory. The Regulation 30(2) model and its source/interpretation boundaries are accepted as a formalisation increment; the referenced legal interpretation itself remains open for independent review.
