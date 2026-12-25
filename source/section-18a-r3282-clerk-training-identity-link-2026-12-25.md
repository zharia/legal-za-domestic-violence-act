# Section 18A / R.3282 directive 2 — individual clerk training identity link

**Date:** 25 December 2026  
**DVA anchors:** s 1(1), definition of “clerk of the court”; s 18A(1)–(2).  
**Delegated instrument:** Government Notice R.3282, GG 48419, Regulation Gazette 11571, 14 April 2023, directive 2(2).  
**Primary source record:** `source/section-18a-r3282-clerk-directives.md`; official Justice-hosted Gazette PDF linked there.

## Gap

`R3282TrainingAndCompliance` represented the directive's aggregate requirement that clerks comply and attend annual training. The aggregate propositions did not bind a particular training-register entry to the same person who satisfies the DVA's defined clerk-of-court qualification. A training record could therefore be attached to an unrelated identity while the aggregate clerk-training proposition remained true.

## Implementation

`R3282ClerkTrainingParticipantLink` now carries the directive 2 training facts, a `ClerkQualification`, the clerk identity, the training-register clerk identity and an explicit attendance-record proposition. `R3282ClerkTrainingParticipantLinkedCompliant` requires:

1. the directive's clerk-compliance and all-role annual-training requirements;
2. equality of the clerk identity and training-register identity;
3. qualification under the DVA s 1 definition (`IsDvaClerkOfCourt`), preserving the appointed clerk OR appointed assistant-clerk routes; and
4. an individual attendance record.

This is a narrow individual-participant join. It does not replace the aggregate directive model or qualify court managers, office managers or supervisors as clerks.

## Regressions

Positive appointed-clerk case; positive appointed-assistant-clerk case; negative register identity mismatch; negative absence of either statutory appointment route; negative missing individual attendance record.

## Boundaries

Identity equality is an in-model correlation token, not real-world authentication. The model does not infer that a training record is genuine, that the training content was adequate, or that R.3282 has taken effect. The separate DVA s 18A(2) prior parliamentary-submission evidence remains unverified. This increment does not formalise all directive 2 content or all R.3282 duties.

## Verification

The first build exposed an incorrect theorem projection for the attendance-record conjunct; the projection was corrected without changing the predicate. **Accepted:** exact-head full CI [run 51824841247](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51824841247) passed for code head `fd17c9a9f0f42aecfba18b4fc21f063a64341cbe`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
