# Section 13(1)(b) — shared-residence hand-service definition link

**Date:** 23 December 2026  
**Source:** DVA s 1(1) definition of “residence”; s 13(1)(b), substituted by Domestic Violence Amendment Act 14 of 2021 s 19, Government Gazette 45824, printed folio 54; effective 14 April 2023 under Proclamation R.117 of 2023, Government Gazette 48419. Exact source collation: `source/section-13-exact-gazette-collation.md`.  
**Lean:** `ProceedingsAndCosts.lean` — `Section13SharedResidenceDefinitionLink`, `Section13SharedResidenceDefinitionLinkedCompliant`; `Verification.lean` — positive, wrong-party and no-shared-residence regressions.  
**Status:** implementation committed; exact-head CI pending.

## 1. Existing statutory branches

Section 13(1)(b) applies where complainant and respondent share the same residence. It requires personal hand service:
- on the respondent for the specified respondent-document set (ss 5(3)(a), 5(4) and 6(5)(a)); and
- on the complainant for the specified complainant-document set (ss 5(7)(c) and 6(5)(b)).

The two branches are distinct. The special rule does not apply merely because one of the document sets exists; the shared-residence condition is required.

## 2. Definition and identity join

The previous `Section13SharedResidenceService` represented shared residence as an uncorrelated proposition. The new `Section13SharedResidenceDefinitionLink` binds the service facts to:
1. a `Residence` satisfying `IsDvaResidence` (natural-person residential use);
2. a `ResidenceRelation` for that exact residence ID;
3. the same complainant and respondent identities recorded for the service proceeding; and
4. the shared-residence fact.

The existing respondent and complainant personal-hand-service requirements remain independently enforced. The definition link does not make hand service mandatory where the parties do not share a residence.

## 3. Regressions

- Positive: both specified document branches are hand-served personally, and the shared residence is a qualifying residence for the same complainant/respondent pair.
- Negative: a relation naming a different respondent cannot support the service proceeding's shared-residence flag.
- Boundary: where the parties do not share a residence, no residence evidence is manufactured as a precondition and the special hand-service branches do not activate.

## 4. Limits

This does not create a complete document packet schema or prove that an actual service event occurred. It closes the typed s 1 residence/party correlation for s 13(1)(b). The prescribed service regulations, proof-of-service records, document identity and full A5 definition-use audit remain separate tasks.
