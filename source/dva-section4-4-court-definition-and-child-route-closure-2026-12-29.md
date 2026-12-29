> **Permitted-source commencement correction — 29 December 2026:** The relevant DVA text version is established by its enacted amendment operation. Act 14 of 2021 s 28(1) makes commencement dependent on a presidential proclamation; the binding DVA scope mandate excludes proclamations and other non-amending instruments. The effective date/interval is therefore **unresolved**. Any historical date or proclamation reference retained below is provenance only, not admitted commencement evidence. See `source/dva-provision-version-interval-register.md`.

# DVA section 4(4) — child application route and defined-court closure

**Date:** 29 December 2026  
**Plan:** Stage 1 whole-Act provision audit; Stage 3 section 4 closure  
**Source:** Act 116/1998 s 4(4), as substituted by Act 14/2021 s 7, GG 45824, printed pp. 22–24. The controlling enacted wording and source collation are in `source/section-4-exact-gazette-collation.md`.

## Audit finding

The previous independent s 4(4) predicate already preserved the two applicant routes, the under-18 threshold, the child's identity, and the absence of any parent/guardian/other-person consent or assistance precondition. It also correctly avoided importing the s 4(3) functionary/material-interest and written-consent conditions.

The audit found one omitted operative element: s 4(4) authorises an application **to the court**, but the independent child-route fact record did not identify or qualify the destination court. The general s 4(1)(b) filing model was not an adequate substitute because s 4(4) is an independent route and its destination must be represented in its own facts.

## Correction

`DVASection4ChildIndependentApplicationFacts` now carries:
- the DVA section 1 court facts;
- the court identity to which the application is made;
- the child identity and age;
- the applicant identity and personal/representative route; and
- the child identity on whose behalf a representative application is made.

`DVASection4ChildIndependentApplicationPermitted` now requires the current DVA-defined court class and equality between the court's identity and the application destination. It does **not** impose s 12 territorial jurisdiction, s 4(3) eligibility/consent, or parental consent/assistance as additional s 4(4) conditions.

The active core projection now exposes the court qualification and same-court identity alongside the two child routes and under-18 threshold.

## Regression coverage

- Existing positive personal-child route retained.
- Existing positive person-on-behalf route retained.
- Existing age-18 rejection retained.
- Existing personal-applicant/child identity mismatch rejected.
- Existing representative/child-reference mismatch rejected.
- New negative regression rejects a destination that does not qualify as a current DVA court.
- New negative regression rejects a mismatch between the qualifying court identity and the application destination identity.
- Theorem projections expose the DVA court qualification and same-court identity.

## Verification

Code commits: `589a38dea6ea4189c57a18750293814c868b2f8b` (initial module), `564cd76e72696a33601a421aa52b5a0152d5ff6f` (active core projection), `0c95248609f46f05b1db81d6035180100c5cf5c1` and `a1db98ba37f41a369bf3143b6698b87d8b6290be` (route-proof and fixture corrections), and `1a79ac844a7fb1ee2dea2b1fd041202956bb0bc9` (s 2 fixture correction in the same exact-head run). Earlier runs exposed executable-inventory fixture/projection errors; these were corrected rather than weakening the model. Latest exact code head containing the s 4(4) correction: `b54bea35ab0d757fdc0c357d15c3d42d77324847`. Exact-head full CI [52507473410](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52507473410) completed successfully; whitespace validation, proof-hole rejection, Lake resolution, full Lean build and executable model inventory all passed. The s 4(4) court-identity correction is accepted at that exact head. Subsequent s 3 complainant-link code is a later increment and has its own verification gate. Do not mark this correction accepted until the exact final code head passes whitespace validation, proof-hole rejection, Lake resolution, full Lean build and executable model inventory.

## Remaining section 4 closure

This correction closes the identified s 4(4) destination-court omission only. The full s 4 closure still requires the provision-by-provision source/version and semantic audit across s 4(1)(a)–(b), (2), (3)(a)–(b), (4), (5), (6), and (7)(a)–(b), plus all party/court/clerk/record/service/submission joins and exact-head CI.


## Commencement-source correction — 29 December 2026

Act 14/2021 s 28(1) requires a proclamation to establish the effective date of the relevant amendment. The proclamation is excluded by the binding DVA scope mandate. The text-version sequence remains established by the amending Act, but its effective interval is unresolved. No commencement date is asserted by this source note.
