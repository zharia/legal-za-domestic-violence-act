# Section 1 “physical abuse” — parent, four paragraph routes and nested substance classes

**Issue:** U-261  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L460:physical-abuse`  
**Top-level children:** `DVA:s-1:L462:a`, `DVA:s-1:L464:b`, `DVA:s-1:L466:c`, `DVA:s-1:L480:d`  
**Nested paragraph-(c) children:** `DVA:s-1:L468:i`, `DVA:s-1:L470:ii`, `DVA:s-1:L475:iii`  
**Implementation:** `DVAActOnly/PhysicalAbuseSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

| Source unit | Existing mechanism/class group |
|---|---|
| (a) | physical violence OR threat of physical violence |
| (b) | deprivation of liberty OR threat of deprivation |
| (c) | administration OR attempted administration OR threatened administration of a qualifying substance |
| (d) | withholding medication OR threat to withhold medication |
| (c)(i) | drug as defined by referenced drug legislation (opaque) |
| (c)(ii) | scheduled substance with the DVA's judgement/decision-making or health/wellbeing qualifier |
| (c)(iii) | chemical or other substance harmful to health/wellbeing |

The four paragraph units map to the nine enumerated mechanisms. The three nested units map to the three existing substance-class constructors. The open-ended `otherIncluded` mechanism remains outside the nine enumerated mechanisms and is not invented as a fifth paragraph.

## Formalisation and evidence

Added four top-level source-unit constructors and three nested substance source-unit constructors, canonical ID projections, exact-image proofs for the nine mechanisms and three substance classes, active-core projections and executable inventory output.

No constituent predicate was changed. The paragraph-(c) non-consent condition remains specific to substance administration, attempt or threat. The paragraph-(d) medication-withholding route does not inherit that condition. Existing complainant-direction, substance qualification, same-target and positive/negative regression evidence remains unchanged.

## Source/version boundary

Act 14/2021 s 2 substitutes section 1. Its effective date is not established by the permitted Act/amending-Act text because s 28(1) makes commencement proclamation-dependent. Proclamations are excluded from the permitted substantive source corpus; no commencement date is imported. The external statutory definitions of drug and scheduled substance remain opaque.

## Acceptance

- [x] Parent and four paragraph units mapped to nine mechanisms.
- [x] Three nested substance units mapped to three substance classes.
- [x] Open-ended “includes” route remains separate from enumerated mechanisms.
- [x] Exact-image proofs, active-core projections and executable inventory.
- [x] Exact-head full CI [53271888949](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53271888949) passed at implementation head `4081aba88a977797b639634c6347b6b0e773a17e`, including executable model inventory.
- [x] Documentation-synchronised exact-head CI [53272079545](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53272079545) passed. U-261 accepted.
