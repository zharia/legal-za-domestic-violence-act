# Section 1 “clerk of the court” — unnumbered parent and included roles

**Issue:** U-275  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L117:clerk-of-the-court`  
**Implementation:** `DVAActOnly/ClerkOfCourtSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The definition is one unnumbered source unit. It has no enacted paragraph children. The DVA expressly includes two role descriptions: clerk of the court and assistant clerk of the court. Both remain subject to the same appointment condition under the referenced Magistrates' Courts Act s 13.

## Formalisation and evidence

Added a one-entry source-unit inventory, canonical source ID, exact mapping to both existing role constructors, and an exact-image theorem. A projection theorem preserves the existing appointment qualification without importing or interpreting the external Magistrates' Courts Act appointment procedure. The active core imports the mapping and the executable Main inventory prints the parent ID, source-unit inventory and mapped roles.

Existing clerk consumer bridges remain unchanged. The already identified ss 4, 4A, 5, 6, 7(4A)(e), 8, 9, 10, 13 and 18A consumers continue to use their existing identity-bound clerk evidence. This increment maps the definition source unit; it does not reopen or certify the entire per-use A5 audit.

## Acceptance

- [x] Single unnumbered parent identified; no enacted paragraph children invented.
- [x] Both clerk and assistant-clerk role descriptions mapped.
- [x] Same s 13 appointment qualification preserved for both roles.
- [x] Exact-image theorem and active-core/Main inventory added.
- [x] All 374 Lean build targets passed at implementation head `eda35e34ddd049f3425b853f5e12e9ea9a203b77`; executable inventory failed because Main interpolated a role list without `ToString`.
- [x] Repair commit `9ec396ce75fa4bb92847e92a74f63406031f5227` replaces that interpolation with the two explicit role labels.
- [x] Corrected exact-head full CI [53277430545](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277430545) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53277483370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277483370) passed.

## Boundaries

The Magistrates' Courts Act appointment test remains opaque. The effective interval for the current substituted definition under Act 14 of 2021 s 2 remains unresolved under the permitted source boundary; no proclamation-derived commencement date is imported. The historical original-Act clerk wording's effective interval also remains unresolved. U-083, global A5/U-157, whole-Act Stage 1, Batch 16A–16F and independent qualified South African legal review remain separate open gates.
