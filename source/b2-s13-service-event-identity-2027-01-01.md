# Section 13 service-event identity integrity (U-186)

**Date:** 1 January 2027  
**Verified code head:** `78bcf249a2c0bf46d55fd5f1642a596f3d511964`  
**Exact-head full CI:** [workflow 53190523987](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53190523987) — passed all gates, including executable model inventory; no Lean warnings reported.

## Defect and correction

The s 13 ordinary service and shared-residence personal-service fact structures carried `serviceEventIdentity` with a zero default, but the triggered service predicates did not reject the zero sentinel. The ordinary prescribed-use link joined its evidence to the service event identity, and the shared-residence end-to-end composition joined the ordinary and personal-service event identities; a zero token could therefore pass through those event joins.

The following trigger-sensitive integrity requirements are now enforced:

- **s 13(1)(a), ordinary service:** `DVASection13ServiceCompliant` and `DVASection13AffectedRecipientCompliant` require `0 < serviceEventIdentity`. The prescribed-use link therefore inherits the positive event identity and still joins the evidence to the same service event.
- **s 13(1)(b), shared-residence personal service:** when complainant and respondent share the same residence, the personal hand-service branch requires `0 < serviceEventIdentity`. When they do not share a residence, the conditional branch does not impose this identity requirement.
- **Shared-residence end-to-end:** ordinary service and shared-residence personal service use the same positive service-event token.

## Regression coverage

- Positive service fixtures now carry nonzero internal event tokens.
- Zero-token ordinary service is rejected.
- Zero-token shared-residence personal service is rejected when the shared-residence trigger applies.
- The non-shared-residence branch continues to accept a zero token because s 13(1)(b)'s special personal-service route is not triggered.
- The existing alternative-service route retains its own positive event-identity guard.

## Implementation

- `DVAActOnly/ClerkConsumersSections7To13.lean`: ordinary and shared-residence service predicates, extraction/rejection theorems and trigger-sensitive regressions.
- `DVAActOnly/Section13ServiceAndFees.lean`: affected-recipient/prescribed-service identity and fixtures.
- `DVAActOnly/Section13ResidenceDefinitionLink.lean` and `DVAActOnly/Section13SharedResidenceEndToEnd.lean`: residence and end-to-end fixtures.
- `DomesticViolenceActCore.lean`: active-core positive-identity projections.

**Disposition:** U-186 closed for this bounded s 13 service-event integrity increment. This adds an internal correlation-token requirement, not a statutory numeric-ID or distinct-event requirement.
