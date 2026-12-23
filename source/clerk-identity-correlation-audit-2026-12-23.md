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

## Implementation sequence

1. Section 6: convert the three remaining links (ss 6(6)(a), 6(2A)(a), 6(2B)(b)) to explicit correlation tokens. Keep trigger predicates and non-trigger negative-space regressions intact.
2. Section 8(3): bind the replacement-warrant issuer token to the qualified clerk record.
3. Section 9(2) and 9(4)(a): bind referral and notification actor tokens, preserving the distinct weapon-class and final-order triggers.
4. For each conversion, add positive projection and deliberate token-mismatch rejection regressions; retain appointed-assistant-clerk qualification coverage.
5. Run the full Lean build, proof-hole scan, whitespace check and executable model inventory on the exact resulting code head. Update traceability and completion records only after CI evidence is available.

## Explicit limitations and exclusions

- No code change is claimed by this audit entry.
- No proposition-valued same-clerk assertion is reclassified as closed.
- Correlation tokens do not authenticate a natural person's identity, appointment, or authority in the real world.
- The six identified links are the complete set found by the bounded search for same-clerk fields typed as `Prop` in the audited `WholeAct.lean`; this is not proof that no other identity/evidence gap exists elsewhere in the repository or delegated instruments.
- A1 primary-source reconciliation, A5 full definition-use reconciliation, delegated-instrument review, A3 commencement evidence and independent legal review remain separate open work.
