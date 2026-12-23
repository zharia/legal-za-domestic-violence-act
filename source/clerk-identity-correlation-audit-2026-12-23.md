# Clerk identity-correlation audit — 23 December 2026

## Scope and method

A bounded source-code audit of `DomesticViolence/WholeAct.lean` was performed after the Section 6(6)(a) and Section 10(3) activation-boundary corrections. The audit searched for same-clerk/same-qualified-clerk fields represented as `Prop`, then compared those links with the typed correlation pattern already used by the Section 4A notice lifecycle.

This is a formal-model audit, not a new interpretation of the Act and not a substitute for A1 source reconciliation or independent South African legal review.

## Finding

At the audited main-branch head, six clerk-identity assertions remain proposition-valued:

| DVA provision | Whole-Act link | Current representation | Required next step |
|---|---|---|---|
| s 6(6)(a) | `Section6ClerkForwardingDefinitionLink` | `sameQualifiedClerkPerformsForwarding : Prop` | Replace the free proposition with an explicit clerk correlation token tied to the forwarding actor and qualification record. Preserve activation only after final-order issuance. |
| s 6(2A)(a) | `Section6MandatoryExtensionClerkDefinitionLink` | `sameQualifiedClerkPerformsNotification : Prop` | Add an actor token to the notice-administration record and require equality at the Whole-Act link. Preserve the complainant-absence trigger and conditional respondent notice. |
| s 6(2B)(b) | `Section6DiscretionaryNewDateClerkDefinitionLink` | `sameQualifiedClerkPerformsNotification : Prop` | Add an actor token to the new-date notice record and require equality at the Whole-Act link. Keep the identity/qualification gate inactive for discharge. |
| s 8(3) | `Section8ReplacementWarrantClerkDefinitionLink` | `sameClerkAsSection8_3Issuer : Prop` | Correlate the qualified issuer with the replacement-warrant issuance record; preserve the existing statutory trigger. |
| s 9(2) | `Section9CustodyClerkDefinitionLink` | `sameClerkAsSection9_2Referral : Prop` | Correlate the qualified clerk with the firearm/arm referral record; do not activate this gate for the other-weapon route. |
| s 9(4)(a) | `Section9FinalOrderClerkDefinitionLink` | `sameClerkAsSection9_4Notifier : Prop` | Correlate the qualified clerk with the post-final-order notification record; preserve the final-order activation boundary. |

The Section 4A pattern is materially stronger: `Section4ANoticeLifecycleClerkDefinitionLink` carries a `Nat` correlation token and requires it to equal the token in the clerk-administration record, while also matching the qualification record. The Section 4A continuity link further checks the token across processing and later notice administration. That token is still only a model-level correlation identifier; it is not real-world identity authentication.

## Why this matters

A proposition-valued field can be discharged by an arbitrary proof supplied by the caller. It records the intended same-clerk assertion but does not expose two actor records or two identifiers whose equality can be tested. Consequently, the present links prove qualification of the clerk represented in the link, but their same-clerk correspondence is weaker than the explicit correlation mechanism used in Section 4A.

This is not a claim that the links are logically unsound relative to their declared assumptions. It is a limitation in the evidential structure and auditability of those assumptions.

## Implementation progress — 23 December 2026

The six proposition-valued assertions have been replaced by explicit qualification-to-operation identity equality. The action-side tokens now live in the underlying operation records; `WholeAct.lean` compares them against the qualified-clerk token:

- s 6(6)(a): `Section6FinalOrderAdministration.forwardingClerkIdentity`; compared with the qualification token only after final-order issuance.
- s 6(2A)(a): `Section6MandatoryExtensionNoticeFacts.notificationClerkIdentity`; compared only after complainant non-appearance.
- s 6(2B)(b): `Section6DiscretionaryNewDateNoticeFacts.notificationClerkIdentity`; compared only on the new-return-date disposition, not discharge.
- s 8(3): `Section8ReplacementWarrantFacts.issuerClerkIdentity`; compared after the affidavit/protective-need/warrant-status trigger.
- s 9(2): `Section9CustodyFacts.referralClerkIdentity`; compared for firearm/arm cases only; the other-weapon route remains outside this clerk gate.
- s 9(4)(a): `Section9FinalOrderFirearmReview.notifierClerkIdentity`; compared only after a final protection order.

`Verification.lean` fixtures were updated, retaining appointed-assistant-clerk coverage and inactive-branch cases. Six mismatch-rejection theorems demonstrate that unequal tokens cannot satisfy the active links. The identifiers are model-level correlation tokens only; they do not authenticate a natural person's identity, appointment, or authority.

Code commits: `7b598c743c64d416ea790bb2948378b9f38b7e52` (Whole-Act conversion), `f27e1eaba7c6c6b00108b373038d06c8f0a7d8a5` (fixture migration), and `0d9be86ad9773b05a9feed0022e8b0ed1e0eb970` (mismatch regressions). CI runs 51267750472, 51267756971 and 51267869181 failed at the Verification compilation stage. The underlying Whole-Act module compiled, but migrated structure fixtures had a one-space indentation defect, so the executable model-inventory step did not pass. The fixture indentation was corrected in commit `2426ca7a906d08b5693b13f97eeac7f43e090183`. Exact-head workflow [51268163171](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51268163171) then passed all steps: whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Remaining implementation sequence

1. Re-run the proof-hole scan, whitespace check, full Lean build and executable model inventory on the corrected exact code head; verify all steps, not merely the Lake build step.
2. Continue the Whole-Act semantic-vacuity audit, checking whether trigger antecedents and linked records are genuinely connected to the represented legal event.
3. Continue delegated-instrument reconciliation and source-to-model coverage review.

## Explicit limitations and exclusions

- No code change is claimed by this audit entry.
- No proposition-valued same-clerk assertion is reclassified as closed.
- Correlation tokens do not authenticate a natural person's identity, appointment, or authority in the real world.
- The six identified links are the complete set found by the bounded search for same-clerk fields typed as `Prop` in the audited `WholeAct.lean`; this is not proof that no other identity/evidence gap exists elsewhere in the repository or delegated instruments.
- A1 primary-source reconciliation, A5 full definition-use reconciliation, delegated-instrument review, A3 commencement evidence and independent legal review remain separate open work.
