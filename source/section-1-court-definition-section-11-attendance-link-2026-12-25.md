# Section 1 “court” definition → section 11(1)(a) attendance decisions

**Date:** 25 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “court”; s 11(1)(a) opening attendee class and unnumbered interests-of-justice proviso.  
**Primary source:** DVA 116 of 1998, GG 19537, printed p. 16; s 11(1) remains in the original Act text. Act 14 of 2021 s 17 substitutes s 11(2), not s 11(1). Source collation: `source/section-11-exact-gazette-collation.md`.

## Gap

The attendance model already distinguished enumerated attendees, party-specific support-person caps, court-permitted additional attendees and interests-of-justice exclusion. It did not link the two discretionary court decisions to the section 1 DVA-court class.

## Implementation

`Section11AttendanceCourtDefinitionLink` in `DomesticViolence/ProceedingsAndCosts.lean` composes with the existing attendance predicate:
- `Section11AttendanceCourtLinkedPermitted` requires a qualified DVA court only when the court permits an otherwise unlisted attendee;
- `Section11AttendanceCourtLinkedExclusion` requires a qualified DVA court when the interests-of-justice exclusion power is exercised.

Enumerated statutory attendee classes do not acquire an artificial court-permission requirement. The separate s 11(1)(b) non-derogation clause preserves other in-camera/exclusion powers; it does not create their source or conditions and is not recast as a new s 1 qualification gate.

## Regressions

- qualified court permitting an additional attendee;
- rejection of additional-attendee permission by a non-Magistrates' Court;
- qualified court exercising the interests-of-justice exclusion;
- rejection of exclusion by a non-Magistrates' Court; and
- enumerated statutory attendee remains permitted without a discretionary court event.

## Verification

Code head: `29790f84a120e7b3559e5b6e865f0d195e92a121`. Exact-head CI pending. This closes only the discretionary s 11(1)(a) court-definition uses; s 11(2), other court powers and the full s 11 subunit audit remain separate.


## Exact-head verification — 25 December 2026

The combined code head `29790f84a120e7b3559e5b6e865f0d195e92a121` passed full exact-head CI [51684514577](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51684514577), including the executable model inventory. This verifies the s 11 attendance link together with the preceding s 3A and s 5C–10 increments. It accepts only the bounded s 11(1)(a) consumer; the remaining s 11 publication and source/legal-review work remains separate.
