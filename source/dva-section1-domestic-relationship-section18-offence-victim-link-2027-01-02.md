# DVA section 1 domestic relationship — section 18(1)(b) offence-victim identity binding

**Issue:** U-298  
**Date:** 2 January 2027  
**Definition source unit:** `DVA:s1-def:L186:domestic-relationship`

## Defect found

Section 18(1)(b) protects prosecutorial decisions concerning an offence against a person in a domestic relationship. `DVASection18ProtectedProsecutionFacts` previously represented this as the proposition `offenceAgainstPersonInDomesticRelationship` without an identity for the person against whom the offence was committed. The DVA complainant was qualified through typed relationship evidence, but the offence-victim proposition could not be checked against either party to that relationship.

## Correction

U-298 adds `offenceVictimIdentity` and `DVASection18OffenceVictimIdentityLinked`. For the other-offence class, the victim identity must be either party to the DVA-defined relationship carried by the complainant evidence. For direct complainant evidence, those parties are the direct complainant and respondent. For the child-in-care complainant extension, the relationship parties are taken from the primary complainant facts, not from the child identity. The separate offence-scope proposition remains required.

Positive regressions cover complainant-victim, respondent-victim and child-in-care complainant evidence with the primary complainant as offence victim. A negative regression rejects an unrelated third-party victim identity. The s 17(1)(a) contravention class remains separate and does not acquire the other-offence victim field as a qualification condition.

## Boundary

The model does not decide whether the s 18(1)(b) trailing authorisation proviso applies broadly or only to the weapon-threat branch; U-096 remains open. It does not determine external criminal-law offence elements or the evidential proof of the offence event. It only binds the statutory “person in a domestic relationship” target to one of the parties in the DVA relationship already established by the complainant qualification.

## Verification

U-298 remains unaccepted until exact-head full CI passes the DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain/Lake resolution, full Lean build and executable model inventory.

## Exact-head acceptance

U-298 is accepted. Exact-head full CI [53297161329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53297161329) passed all gates, including the full Lean build and executable model inventory, at implementation head `986b753a1e04d613acb9e2982d159c94348b8126`.
