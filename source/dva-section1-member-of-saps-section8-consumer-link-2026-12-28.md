# DVA section 1 "member of SAPS" — section 8 breach-response actor link — 28 December 2026

## Statutory consumer

The DVA section 1 definition of "member of the South African Police Service" is used by s 8(4)(a), where the complainant hands the warrant and prescribed-form breach affidavit to a member. The same member identity is carried into the s 8(5) harm assessment, conditional notice route, and s 8(6) explanation of the complainant's simultaneous-charge rights.

## Act-only implementation

Added `DVASection8BreachResponseMemberDefinitionLinkFacts` and `DVASection8BreachResponseMemberDefinitionLinked` in `DVAActOnly/Section8BreachResponse.lean`, importing the existing `DVAActOnly.MemberOfSAPS` definition.

When the warrant is handed over, the wrapper requires:
- the member evidence identity to equal the s 8 handover member identity;
- the DVA section 1 member qualification; and
- the existing handover boolean to agree with that qualification.

The existing s 8 response model already carries the same member through the harm assessment, any insufficient-grounds notice and the complainant charge-rights explanation. The new theorem exposes that identity continuity. The qualification remains an opaque input to the referenced Police Service Act definition; no external membership rules are imported.

The qualification is conditional on an actual warrant handover. The no-handover boundary does not impose a member-qualification condition.

## Regression coverage

- Positive: qualified member with same identity through the s 8 response.
- Negative: substituted member identity.
- Negative: unqualified member on an actual handover.
- Positive boundary: no handover does not require a member qualification.

## Verification

Code commit `2e6b069bf1f0827c656758f92b9c4c86d1f2920a`. Exact-head full CI pending; acceptance requires whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
