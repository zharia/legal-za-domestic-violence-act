# s 4 and s 4A event-correlation identity refinements

**Date:** 1 January 2027  
**Scope:** Current operative DVA 116 of 1998 only  
**Implementation:** `DVAActOnly/Section4PrescribedLink.lean`, `DVAActOnly/Section4APrescribedLink.lean`, `DVAActOnly/Section4Applications.lean`, `DVAActOnly/Section4CaptureLifecycle.lean`, and `DomesticViolenceActCore.lean`.

## Statutory anchors

- **s 4(2):** the clerk's information duty applies when the complainant or a person referred to in s 4(3) is not represented by a legal representative. Prescribed manner is conditional on that trigger.
- **s 4A(9)(a):** the clerk's notification/forwarding duties attach to the relevant application-outcome, service/return and monitoring-notice branches.

The exact current wording and amendment collation are recorded in `source/section-4-exact-gazette-collation.md`. Act 14 of 2021 s 7 substitutes s 4; its commencement interval remains unresolved under the permitted-source boundary. No proclamation-derived effective date is assigned.

## U-182 — s 4(2)

`DVASection4ClerkInformationEventIdentityPositive` requires a positive correlation token only when `recipientNotRepresentedByLegalRepresentative` holds. Prescribed-use manner evidence remains conditional on the same trigger. The represented-recipient branch does not require either a positive token or prescribed-manner evidence.

The token is an internal event-correlation value. It does not establish real-world identity, uniqueness, authentication or an additional statutory duty. Zero is rejected only on the triggered branch. The positive fixture uses token `101`.

## U-181 — s 4A(9)(a)

`DVASection4AClerkNotificationEventIdentitiesPositive` requires positive tokens only when the corresponding branch is triggered:

1. Application outcome known → positive outcome-notification identity.
2. Notice served or return received → positive service-notification identity.
3. Monitoring notice issued → positive certified-copy-forward identity.

The same positive token may satisfy more than one triggered duty. No distinct-event requirement is inferred. Untriggered branches may retain the zero sentinel.

## Verification

- U-181 exact-head full CI passed at `fb964fcdf237a7370693ded4a009a832b4747f34` ([53154532013](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53154532013)).
- U-182 exact-head full CI passed at `685c9ee2c69ec71cc08bb82625053f7669555ede` ([53171768001](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53171768001)).

Both accepted runs passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Remaining work

These changes close only the stated correlation-token integrity gaps. Batch 16's global actor, order, chronology, conditionality, vacuity and reverse-traceability reviews remain open. U-177 and the other retained legal interpretation, commencement and independent-review gates remain unresolved.