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

Code head: `7a04203c82cfdd08350a0ca40e49d426addf2f39`. Exact-head CI pending. This closes the bounded declaration/application identity interface only; criminal proof, source-unit reconciliation and independent legal review remain open.
