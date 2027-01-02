# Section 1 “care giver” — single unnumbered parent and two alternative routes

**Issue:** U-274  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L111:care-giver`  
**Implementation:** `DVAActOnly/CareGiverSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The unnumbered definition has no enacted paragraph children. It provides two alternative routes:

1. taking responsibility for meeting the protected person's daily needs; OR
2. being in substantial contact with that person.

Both routes share the requirement that the care giver be older than 18. The recipient must fall within the DVA's protected-person class and the status evidence must belong to the same care-recipient identity.

## Formalisation and evidence

Added a one-entry source-unit inventory, canonical ID, two-route typed inventory and exact-image theorem. The active core exposes the source-unit mapping. A projection theorem preserves the age-over-18 and same-recipient identity requirements; Main prints the parent and route inventories.

No external child-law, disability or older-person definitions were imported. The existing opaque older-person qualification remains opaque; disability continues to use the DVA's impairment/severity/functional-limitation conditions; the child branch remains the DVA under-18 predicate.

## Acceptance

- [x] Single unnumbered parent identified; no enacted child units invented.
- [x] Daily-needs and substantial-contact alternatives preserved.
- [x] Age-over-18 requirement preserved.
- [x] DVA protected-person recipient class and same-recipient identity preserved.
- [x] Exact-image theorem, active-core projection and executable inventory.
- [x] Exact-head full CI [53275372955](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53275372955) passed at repaired head `9b65cef3ad6b583ce2b5ee046b474453c9becda6`, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53277483370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53277483370) passed.
