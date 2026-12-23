# Section 14 — representation entitlement and source boundary

**Date:** 23 December 2026  
**Provision:** DVA s 14.  
**Primary source:** Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, printed p. 18 (official Gazette PDF: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf, PDF page 9).  
**B1 candidate:** DVA:component:s-14 (the provision is an unnumbered section body in the current source-unit hierarchy).  
**B2:** AR-071.

## Source and legal effect

The enacted text is: “Any party to proceedings in terms of this Act may be represented by a legal representative.” It is a permissive entitlement for any party to DVA proceedings, not a compulsory representation requirement. The section is unnumbered and therefore appears as a component-level B1 source unit rather than a subsection/paragraph candidate.

The A1 instrument manifest identifies no amendment operation to s 14 in the amending instruments currently mapped for this Act. The current consolidated text retains the original one-sentence provision. The effective interval is therefore the principal Act's commencement on 15 December 1999, continuing through the reviewed current text, subject to any future authoritative amendment evidence.

## Lean model

DomesticViolence/ProceedingsAndCosts.lean contains:
- Section14RepresentationFacts / Section14RepresentationEntitlement: any party to DVA proceedings has the permissive entitlement;
- Section14RepresentationIdentityLink / Section14RepresentationIdentityLinkedPermitted: the represented-party identity must be the party to the proceeding, and the representative must satisfy the explicit legal-representative qualification predicate;
- a projection theorem and Verification regressions rejecting a substituted party and an unqualified representative.

The qualification predicate remains an explicit input. Section 14 itself does not define “legal representative”. This model does not invent a closed class of eligible representatives or formalise the whole Legal Practice Act/professional-regulation regime. The external qualification boundary remains an identified interface requiring authoritative legal interpretation if a closed classification is required.

## B1/B2 disposition

B1 candidate DVA:component:s-14 is mapped to the original Act, printed p. 18, with an unnumbered-section legal-effect classification (permissive entitlement). AR-071 remains partial pending completion of the external qualification boundary and full B1/A1 source reconciliation.

## Verification

Verified code head: 61acc0186521cf6ff40fbd6fa0b7c892c19b89e6. Exact-head full CI [run 51440747392](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51440747392) passed, including the s 14 identity/qualification regressions and the executable model inventory. An earlier run 51423202048 failed at an unrelated Verification proof location and is not counted as s 14 verification.
