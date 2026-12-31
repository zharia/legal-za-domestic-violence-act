> **OUT OF SCOPE — LEGACY VERSIONED IMPLEMENTATION (31 December 2026):** This note documents the superseded `DomesticViolence/Offences.lean` model, not the active current-Act formalisation. Its proclamation/date gate and declaration/application/declarant identity-link requirements are not part of the active DVA-only predicate. The current target is `DVAActOnly/Offences.lean`: `DVASection17ParagraphDCurrentTextSatisfied` requires either the s 8(4)(a) affidavit route or a declaration relating to an application contemplated in the Act, together with material falsity and wilfulness. It does not add an identity-continuity element absent from the current statutory wording. See `source/section-17-act-only-text-model-2026-12-27.md`. This note is retained solely as historical development provenance and is not completion evidence.

# Section 17(1)(d) — declaration relating to an application under the Act

**Date:** 25 December 2026  
**DVA anchor:** s 17(1)(d), as substituted by Act 15 of 2023 s 19.  
**Commencement:** 3 April 2024.

## Gap

The versioned s 17(1)(d) predicate correctly admits the declaration alternative only from 3 April 2024, but it represented the declaration/application relationship as a Boolean. It did not correlate the declaration with a particular application under the Act or identify the declarant across the declaration and offence records.

## Implementation

Added `Section17ApplicationDeclarationEvidence`, `Section17ApplicationDeclarationFalseStatementLink` and `Section17ApplicationDeclarationLinkedOffenceCommitted` in `DomesticViolence/Offences.lean`.

The composed predicate requires the versioned s 17(1)(d) offence, the declaration alternative, the Act 15 commencement gate, evidence that the application is under the DVA and that the declaration relates to it, and matching declaration, application and declarant identities. The existing cumulative material-falsity and wilfulness requirements are inherited from `Section17FalseStatementVersionedOffenceCommitted`.

This is an evidence interface for the broad phrase “any application contemplated in this Act”; it does not enumerate or redefine every DVA application procedure. It does not authenticate a real document or declarant, or prove falsity.

## Regressions

Positive post-commencement declaration/application/declarant case. Negative cases reject mismatched declaration, application and declarant identities; an application not under the Act; and a declaration before 3 April 2024.

## Verification

Code head: `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17`. Exact-head CI pending. This closes the bounded declaration/application identity interface only; criminal proof, source-unit reconciliation and independent legal review remain open.


## Exact-head verification — accepted bounded increment

Combined code head `19eb7bb8a33a1ce57a6f5c084d6a3408ed080c17` passed exact-head full CI [51688352232](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51688352232), including executable model inventory. This accepts only the typed declaration/application/declarant identity interface and commencement gate.
