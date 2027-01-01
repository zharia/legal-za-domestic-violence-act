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

Initial CI exposed a reversed identity-equality composition in the downstream member-continuity theorem. Corrected in code head `566be0b4fc9f3c4b9ff7666cbefdd85b75d95b64`. Exact-head full CI [52390481418](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52390481418) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**


## Active-core projection — U-172 (1 January 2027)

The existing typed member-of-SAPS link and its regression suite are now explicitly projected by the active core through `act_only_core_s8_4_a_handover_member_is_DVA_defined_member` and `act_only_core_s8_5_6_same_member_identity_flows_through_response`. Exact-head full CI passed at `05800494dc59203712d3d77ab4cfcb0561e2d792` [53140933259](https://github.com/zharia/legal-za-domestic-violence-act). The external membership definition remains opaque, and no-handover remains outside the qualification trigger.


## U-172/U-174/U-175 active-core projection update — 1 January 2027

The section 8 member link, s 4A(7) direction member/commander identity link and s 18B(2)(d) SAPS-member/peace-officer alternatives are now exposed through `DomesticViolenceActCore.lean`. Exact-head full CI for the s 4A(7) and s 18B projections passed at `f2a822623b9b4cbda22a4004a12ce63306589c51` [53141973495](https://github.com/zharia/legal-za-domestic-violence-act).
