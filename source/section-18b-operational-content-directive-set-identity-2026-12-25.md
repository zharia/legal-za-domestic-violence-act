# Section 18B — operational content bound to the joint directive set

**Date:** 25 December 2026  
**Provision:** DVA s 18B(1)–(4), inserted by Act 14 of 2021 s 24, GG 45824, printed folios 58–60; commenced 14 April 2023 under Proclamation R.117, GG 48419.

## Formalisation gap

The integrated predicate already required the five departmental issuers and consultation records to share one joint directive-set identity and one lifecycle-evidence record. The operational-content record, however, had no directive-set identity. A complete content record could therefore be supplied independently of the directive set whose issuers and consultations were being verified.

## Change

`Section18BOperationalContent` now records `directiveSetIdentity`. `Section18BFullDirectiveCompliant` requires that identity to equal `Section18BJointIssuanceIdentityLink.jointDirectiveSetIdentity`, in addition to the existing issuer, consultation, lifecycle and content-completeness requirements.

A projection theorem exposes the content-to-issuer-set identity equality. A negative regression supplies otherwise complete operational content with a different directive-set identity and rejects integrated compliance.

## Boundaries

The numeric identity remains a correlation token, not authentication. This refinement prevents cross-set evidence substitution inside the formal model; it does not establish that the actual five departments issued a final instrument, that its content is legally adequate, or that publication and parliamentary submission occurred. U-003 remains open.

## Verification

**Status:** Accepted; exact-head full CI passed in [run 51695444869](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51695444869) for code head `ec5482e694d2f740cd22dc6dcd47c6f295cc9b74`.