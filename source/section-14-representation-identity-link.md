# Section 14 — representation entitlement and source boundary

**Date:** 23 December 2026  
**Provision:** DVA s 14.  
**Primary source:** Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, printed p. 18 (official Gazette PDF: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf, PDF page 9).  
**B1 units:** `DVA:component:s-14` (component heading) and `DVA:s-14:L1849:entitlement` (sole unnumbered operative sentence). Both are attached to AR-071 in the current B1–B2 output relation.  
**B2:** AR-071.

## Source and legal effect

The enacted text is: “Any party to proceedings in terms of this Act may be represented by a legal representative.” It is a permissive entitlement for any party to DVA proceedings, not a compulsory representation requirement. The section is unnumbered; the heading and operative entitlement are separate B1 source units.

The A1 instrument manifest identifies no amendment operation to s 14 in the amending instruments currently mapped for this Act. The current consolidated text retains the original one-sentence provision. No amendment operation to s 14 is identified in the permitted amending-Act corpus. The principal Act's commencement is proclamation-dependent under s 22; because proclamations are excluded by the binding source mandate, the effective interval is not assigned here.

## Lean model

`DVAActOnly/Section14LegalRepresentation.lean` contains `DVASection14LegalRepresentationFacts` and `DVASection14LegalRepresentationPermitted`: where representation occurs, the person must be a party to DVA proceedings, the representative must satisfy the explicit legal-representative qualification input, and the representative must act for that same party identity. Positive, non-party negative and identity-mismatch regressions are compiled through the active core.

The qualification predicate remains an explicit input. Section 14 itself does not define “legal representative”. This model does not invent a closed class of eligible representatives or formalise the whole Legal Practice Act/professional-regulation regime. The external qualification boundary remains an identified interface requiring authoritative legal interpretation if a closed classification is required.

## B1/B2 disposition

The B1 component heading `DVA:component:s-14` and sole operative unit `DVA:s-14:L1849:entitlement` are both attached to AR-071. The source text is the original Act, printed p. 18, with an unnumbered-section legal-effect classification (permissive entitlement). AR-071 remains partial pending full nested-unit semantic/proof acceptance and legal review of the external qualification boundary.

## Verification

The active DVA-only model is included in exact-head full CI [run 52494207544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52494207544) at code head `599b407501fd341bd7aa9cd1fd3dec265b59041e`; the full Lean build and executable model inventory passed. An earlier run 51423202048 failed at an unrelated Verification proof location and is not counted as s 14 verification.
