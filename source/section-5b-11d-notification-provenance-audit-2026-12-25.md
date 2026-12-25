# Section 5B(11)(d) source provenance audit — 25 December 2026

## Scope

This increment audits the provenance chain for information furnished to court under a section 5B direction and the subsequent notification of the respondent under section 5B(7). It addresses the evidential source chain, not a redefinition of the offence elements.

## Existing statutory model

The offence assessment remains a separate predicate: information was furnished to court, and either notification did not occur or the notification failed the modelled statutory requirements. The actor/provider attribution and the identity of the intended respondent, furnished information and direction are represented independently.

The source model distinguishes:

1. The provider's furnishing of the information to court.
2. The later notification event to the respondent.
3. The provider-side electronic transmission attempt and its message/content/destination details.
4. The court-file copies of the relevant source-record identities.

## New source record

`Section5BInformationFurnishingRecord` records:
- source record identity;
- furnishing provider;
- direction;
- information-item identity;
- court-record identity;
- furnishing time; and
- whether the furnishing event was recorded.

`Section5BNotificationFailureIdentityLink` now carries that source record and its court-file references. The identity predicate requires the furnishing record to agree with the provider, direction and information item asserted by the notification-failure record.

The electronic-notice leg continues to use `Section5BProviderTransmissionRecord`, joined through `Section5BRespondentNotificationIdentityLink`. It records the transmission attempt, message artifact and content, provider, destination and destination owner, information item, direction and transmission time. It does not assert successful delivery, opening or reading.

`Section5BNotificationFailureSourceProvenanceLinked` now requires both the furnishing source record and the existing notice provenance. If no notification occurred, the model requires explicit absence of notification evidence; it does not manufacture a message or transmission record.

## Regression coverage

The model retains positive and negative tests for message identity, message content, destination, sender/provider and transmission record presence. Additional tests now reject:
- a court-file furnishing-record reference that points to a different source record;
- a court-file information-item reference that differs from the item furnished; and
- a furnishing record attributed to a different provider.

The no-notification branch has a positive source-provenance regression. The wrong-provider notification branch remains traceable to its actual transmission record without treating that record as proof of compliance.

## Important legal/model boundary

The statutory offence projection continues to depend on the statutory failure and identity predicate, not on the availability of source artifacts. The new source-provenance predicate is an evidential continuity layer. It does not make a missing record a statutory offence element, and it does not establish authenticity, truth, successful delivery, receipt or reading.

## Verification

Implementation commits:
- `16311d718b5ffc4aa4cac633a023904a98b36957` — source-record integration.
- `015c681e1252e70e1a0faa8fd464bfe587de51a3` — negative regression coverage.

The CI run for the first implementation commit was still executing when the regression commit was added. Exact-head CI for the final documentation and code head is therefore pending. This audit does not mark the increment accepted.


## 25 December 2026 — s 5B(11)(d) furnishing-source join verified

The furnishing-to-notice increment is now accepted. Exact-head full CI [51848916244](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51848916244) passed for code head `501d53e604a45fefeef8830d83c53a62bac2b51b`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The first two attempts exposed missing simplifier unfoldings for the new identity predicate; the corrected proof set passed. The source provenance model now checks the furnishing record, its court-file identity, provider, direction and information-item identity before evaluating the distinct respondent-notification/transmission leg. Negative regressions reject substituted furnishing-record identity, information-item identity and provider. This is documentary continuity, not source authenticity or proof of delivery/read receipt.

**Next U-028 target:** source-artifact provenance for the original removal order and the Form 27 variation instrument. The existing lifecycle binds artifact/communication/term identities across order, return and capture, but does not yet carry an explicit source-origin/authenticity evidence record. Keep identity continuity separate from an external authenticity determination.
