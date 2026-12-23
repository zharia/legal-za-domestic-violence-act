# Section 18B(1) — consultation identity and complete portfolio coverage

**Date:** 23 December 2026  
**Provision:** DVA s 18B(1), inserted by Act 14 of 2021 s 24, GG 45824, printed folios 58–60; effective 14 April 2023 under Proclamation R.117.

## Statutory consultation classes

The five issuing Directors-General must consult:
- the Cabinet members responsible for Health, Social Development, Basic Education, Higher Education and Training, Science and Innovation, Police, and Communications and Digital Technologies; and
- the Director-General, National Director of Public Prosecutions, and National Commissioner of SAPS.

The earlier model recorded the consultation requirements as booleans. Those propositions could be asserted without identifying the required portfolios or the officeholders actually consulted.

## Lean model

`Section18BCabinetPortfolio` enumerates the seven portfolios expressly named in s 18B(1). `Section18BCabinetConsultationRecord` records the portfolio, responsible Cabinet-member identity, consulted-person identity, role-qualification evidence and occurrence of consultation. The coverage predicate requires the exact seven portfolios and same-identity consultation for each.

`Section18BAdditionalConsultedOffice` enumerates the three further offices: Justice Director-General, NDPP and National Commissioner of SAPS. `Section18BAdditionalOfficeConsultationRecord` records the required officeholder identity, consulted identity, qualification evidence and consultation occurrence. The coverage predicate requires all three offices and identity continuity.

`Section18BConsultationIdentityLink` composes both sets with the existing instrument lifecycle evidence. It does not invent officeholder names or import the complete appointment/qualification frameworks for each external office.

## Regression coverage

- Positive: all seven Cabinet portfolios and all three additional offices are represented, qualified and identity-matched.
- Negative: one Cabinet portfolio omitted.
- Negative: a Cabinet consultation is attributed to a different person.
- Negative: one additional office omitted.

## Verification

Exact-head full CI for the new consultation identity and coverage predicates is pending. Record the successful code SHA and workflow run before treating this increment as verified.

## Limits

The model identifies statutory consultation classes and identity continuity, not the actual current officeholders or whether the departments in fact consulted them. The complete source-backed officeholder/qualification evidence, actual consultation records and final directives remain outstanding under U-003. It does not determine the meaning of “consultation” beyond the statutory requirement.
