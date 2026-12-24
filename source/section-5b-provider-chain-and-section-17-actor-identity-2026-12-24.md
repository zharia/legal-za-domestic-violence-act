# Section 5B(6) provider-chain composition and section 17(3) actor identity — 24 December 2026

**Scope:** Domestic Violence Act 116 of 1998, ss 5B(6) and 17(3), as inserted by Act 14 of 2021 s 10 and effective 14 April 2023. This increment is limited to the Act-level identity joins. It does not formalise prescribed forms, tariffs, operational systems or external-law regimes.

## Task 1 — compose the section 5B(6) provider chain

The model already contained two valid but separate links:

- Section5BRemovalOrderProviderIdentityLink connected the service hosting/disclosing the communication to the provider named in the removal/disable-access order.
- Section5BRemovalChallengeProviderIdentityLink connected the order recipient to the provider served, the provider applying to vary/set aside, and (only where the court varies/sets aside) the provider notified of the outcome.

Those links could be satisfied independently without a theorem proving that they described the same removal-order recipient. Added Section5BRemovalChallengeContinuityLink and Section5BRemovalChallengeContinuityLinked to compose the two links and require their order-recipient identities to agree. The projection theorem proves that, when a challenge is actually made, the challenge applicant is the same provider whose service hosted/disclosed the communication.

Positive and negative regressions cover a continuous provider chain and a challenge directed to a different provider. The existing no-challenge conditionality is retained; dormant challenge identity fields remain inactive.

## Task 2 — distinguish employee identity from employer identity under section 17(3)

The former Section17ECSPActorIdentityLink checked that an employee's employer matched the relevant service provider, but did not require actorIdentity to identify the employee. Consequently, an arbitrary actor token could satisfy the employee branch while the employer-provider relation was correct.

The link now has a separate relevantEmployeeIdentity. Its employee branch requires both (1) the offence actor identity to equal the employee identity, and (2) the employing service provider identity to equal the relevant service provider identity. The service-provider branch continues to identify the provider as the actor. Added Section17ECSPOffenceActorRouteLink to bind the actor class in the s 17(3) offence facts to the actor class in the identity link, so the offence route and the identity/penalty actor cannot diverge. Regressions reject both (a) an employee offence route paired with a service-provider identity record and (b) a correct employer-provider link paired with the wrong employee identity.

This does not establish real-world identity, employment status, culpability or proof of an offence. Those remain facts/evidence for the appropriate process.

## Task 3 — keep challenge affidavit identity conditional on an actual challenge

A further review found that the s 5B(6)(c) evidence link activated whenever an additional affidavit was marked as received, even if the provider had not applied to vary or set aside the removal order. The predicate now requires both an actual challenge application and receipt of the additional affidavit before imposing same-item record identity. A regression accepts an unrelated received affidavit with intentionally different identity tokens when the challenge route is dormant. This preserves the conditionality of the s 5B(6) procedure and does not make the court's request for further affidavit evidence mandatory.

## Files changed

- DomesticViolence/ElectronicCommunications.lean — composed s 5B(6) provider chain and projection theorem.
- DomesticViolence/Offences.lean — employee-specific identity and offence/actor-class composition.
- DomesticViolence/Verification.lean — positive and negative regression fixtures.

The employee-specific negative fixture is in DomesticViolence/Offences.lean alongside the identity predicate.

## Verification

The preceding exact-head baseline 2c089476abfb868cd177e0cfe78b7ce732e0bde2 passed workflow [51673705126](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51673705126), including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory.

The present code increment is newer than that accepted baseline. The combined code head after the employee-identity and provider-chain regressions was 7d693359f3ae6601e748a32a3d5149399f2495eb (workflow 51674314172 was queued when checked). The subsequent challenge-evidence conditionality refinement and regression are at code head c0b70b9c3bf4ec370339ee71091ae2eccd91e25b; no exact-head run has yet been returned for that latest head. Acceptance is withheld until the latest code head completes all stages, including executable inventory.

## Remaining boundaries

- Section 5B(6) is not thereby fully source/semantically closed; the wider s 5B(1)–(11) audit remains open.
- Section 17(3) actor identity correlation is not real-world identity verification or an employment-law finding.
- The wider U-087 evidence lifecycle, U-082 capture/source completeness, U-083 close-relationship interpretation, A1 source authority, A3 s 6A commencement and independent legal review remain open.
