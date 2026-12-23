# Section 18(3) — national instruction issuance, publication and member continuity

**Date:** 23 December 2026  
**Provision:** DVA s 18(3).  
**Primary source:** DVA 116/1998 s 18(3), as amended by Act 14/2021 s 23(a), effective 14 April 2023. The s 18(3) duty is to issue national instructions necessary for carrying out the Act's functions and publish those instructions in the Gazette; SAPS members must comply with applicable instructions in execution of their functions under the Act.

## Semantic refinement

The earlier model represented issuance, necessity, Gazette publication and member compliance with separate propositions. It did not prove that the instruction issued was the same instruction published and the same instruction applied to the member. Nor did the member compliance record itself establish that the individual was a SAPS member.

`Section18NationalInstructionIdentityLink` now binds:
- the issuing officer's identity to the National Commissioner identity;
- the issued instruction identity to the Gazette-published instruction identity;
- the same instruction identity to the instruction applied to the member;
- the member identity on the application/compliance record; and
- that member identity to a `SAPSMemberQualification` satisfying `IsDvaSAPSMember`.

The qualification and same-instruction checks are conditional on an instruction actually applying to that member. The National Commissioner's duty to issue necessary instructions and publish them remains independently mandatory.

## Regression coverage

- Positive: same National Commissioner, instruction, Gazette publication, applied instruction and qualified SAPS member.
- Negative: substituted applied instruction.
- Negative: substituted issuing Commissioner.
- Negative: unqualified member.
- Boundary: where no instruction applies to the individual, the member qualification link is dormant, but the issuance/publication duty remains.

## Verification

Exact-head full CI passed [run 51448795951](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51448795951) against code head `419145be4233532564f57ada8ff14fe32dddeb9f`, including the positive same-instruction case, wrong-instruction/issuer/member rejections, no-application boundary, full Lean build and executable model inventory.

## Limits

This does not model the contents of National Instruction 7/1999 or any later revision. That instrument remains a separate A1/B1/B2 workstream. The model does not infer that a particular instruction exists merely because the statutory duty exists.
