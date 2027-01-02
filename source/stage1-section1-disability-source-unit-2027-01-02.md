# Section 1 “disability” — unnumbered definition parent source-unit mapping

**Issue:** U-280  
**Date:** 2 January 2027  
**Source unit:** `DVA:s1-def:L182:disability`  
**Implementation:** `DVAActOnly/DisabilitySourceUnit.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The DVA definition is one unnumbered parent source unit. Its six impairment domains are alternatives within the sentence, not enacted paragraph children: physical, sensory, communication, intellectual, mental and psychological.

Qualification retains three cumulative limbs: the limitation severity is moderate OR severe; the person has a limitation of function or daily activities; and the impairment causes that limitation.

## Formalisation and evidence

Added a one-entry parent source-unit inventory, canonical ID, exact parent-to-six-impairment image theorem and a projection theorem exposing all three qualification limbs from the existing predicate. The active core imports the mapping and Main prints the parent ID, parent inventory count and six-domain count.

No external disability classification is imported. Existing identity-bound protected-person evidence and downstream care/reporting/maintenance consumers are unchanged.

## Acceptance

- [x] Single unnumbered parent identified; no enacted paragraph children invented.
- [x] Six impairment domains mapped as internal alternatives.
- [x] Moderate OR severe threshold preserved.
- [x] Functional/daily-activity limitation preserved.
- [x] Impairment-causation limb preserved.
- [x] Active-core import and executable Main inventory added.
- [ ] Exact-head full CI including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53278796779](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53278796779) passed.

## Boundary

This is a parent source-unit mapping, not global A5 consumer closure or a full external disability-law classification. Source/version/effective-interval and independent legal-review gates remain open.
