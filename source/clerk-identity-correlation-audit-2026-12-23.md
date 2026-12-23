# Clerk identity-correlation audit — 23 December 2026

## Scope

A bounded review of proposition-valued same-clerk assertions in `DomesticViolence/WholeAct.lean`. The audit focused on actor identity across the operation that performs a statutory duty and the qualification record used to establish the section 1 definition of “clerk of the court”.

The six audited routes were:

1. Section 6(6)(a) — immediate forwarding of the final order and original warrant.
2. Section 6(2A)(a) — notice of the extended interim-order return date.
3. Section 6(2B)(b) — notice of a new return date for oral evidence.
4. Section 8(3) — issue of a second or further warrant.
5. Section 9(2) — firearm/arm evidence referral to the station commander.
6. Section 9(4)(a) — post-final-order notification to the station commander and National Commissioner.

## Implementation

The former proposition-valued “same clerk” assertions have been replaced by explicit equality between a qualification-record token and an action-side token stored in the underlying operation record:

| Statutory route | Operation-record token |
|---|---|
| s 6(6)(a) forwarding | `Section6FinalOrderAdministration.forwardingClerkIdentity` |
| s 6(2A)(a) extension notice | `Section6MandatoryExtensionNoticeFacts.notificationClerkIdentity` |
| s 6(2B)(b) new-date notice | `Section6DiscretionaryNewDateNoticeFacts.notificationClerkIdentity` |
| s 8(3) further warrant | `Section8ReplacementWarrantFacts.issuerClerkIdentity` |
| s 9(2) firearm/arm referral | `Section9CustodyFacts.referralClerkIdentity` |
| s 9(4)(a) final-order notice | `Section9FinalOrderFirearmReview.notifierClerkIdentity` |

The Whole-Act links retain the qualification token and compare it against the corresponding operation-record token. The existing activation conditions were preserved:

- s 6(6)(a): only after a final order issues;
- s 6(2A)(a): only where the complainant did not appear;
- s 6(2B)(b): only on the new-return-date disposition, not discharge;
- s 8(3): only after the affidavit, protective-need and warrant-status prerequisites;
- s 9(2): only for the firearm/arm route; the other-weapon route remains distinct;
- s 9(4)(a): only after a final protection order issues.

Verification fixtures were migrated. The appointed-assistant-clerk alternative remains covered. Six mismatch-rejection regressions establish that unequal operation and qualification tokens cannot satisfy the active links.

## CI evidence

The final code head is `86753974b412d0dbde7e3027f8e3cfc9396b421d`. Exact-head workflow [51269416339](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51269416339) completed successfully. Whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory all passed.

Several earlier CI runs during the record-field migration failed because some Verification structure fixtures were incomplete or misindented. Those defects were corrected before the final exact-head run. The earlier failures are retained in CI history and are not represented as successful attempts.

## Limits

- The tokens are model-level correlation identifiers. They establish explicit equality within the model; they do not authenticate a natural person's identity, appointment or authority in the real world.
- This is a bounded review of the six identified routes, not proof that no other identity/evidence gap exists in the Act or delegated instruments.
- The tokens are present on operation records but are still model inputs. Real-world authentication and documentary evidence provenance remain separate concerns.
- A1 primary-source reconciliation, A5 full definition-use reconciliation, delegated-instrument review, A3 commencement evidence and independent legal review remain open.

## Next work

1. Continue the Whole-Act semantic-vacuity audit, checking that trigger antecedents and linked records genuinely correspond to the legal event being modelled.
2. Continue delegated-instrument reconciliation and source-to-model coverage review.
3. Keep the independent legal-review and source-currentness gates distinct from Lean/CI correctness.
