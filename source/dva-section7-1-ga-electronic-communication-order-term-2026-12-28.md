# Section 7(1)(gA) — specified electronic communication order term

**Date:** 28 December 2026  
**Scope:** Domestic Violence Act 116 of 1998, section 7(1)(gA), read with the DVA section 1 definition of “electronic communication”. Section 7(1) paragraph (gA) was substituted by Act 14 of 2021, section 13(a), with effect from 14 April 2023.

## Statutory alternatives

Paragraph (gA) distinguishes:
1. disclosing any electronic communication; and
2. making available any communication,

in each case as may be specified in the protection order.

The first branch uses the DVA-defined “electronic communication”, including its section 1 requirement that the electronic representation be disclosed by means of an electronic communications service. The second branch is kept as an opaque communication identity. This module does not import the section 1 “communication” definition, which is expressly framed in relation to harassment, into section 7.

## Lean integration

`DVAActOnly/Section7ElectronicCommunicationOrderTerm.lean` models the two alternatives separately. The term record binds the protection-order identity, respondent identity, specified communication identity and the fact that the term is specified in that protection order.

For the electronic branch, the record must carry a typed `DVASection1ElectronicCommunicationFacts`, with identity equality to the communication specified in the order and the full section 1 electronic-communication/disclosure predicate. For the “make available any communication” branch, only the opaque communication identity is bound; no electronic-service condition is imposed.

## Regression coverage

Positive examples cover both alternatives. Negative examples reject a term associated with a different protection order, an electronic communication whose identity differs from the communication specified in the order, and an electronic representation whose service facts fail the DVA section 1 service definition. The electronic branch's typed service/disclosure qualification is evaluated through the section 1 model.

## Boundary

No external communications legislation, provider instrument, regulation, prescribed form or harassment-only communication test is imported. This formalises the identity and typed-definition joins in the order term; it does not decide the factual merits of issuing the protection order or prove an actual future breach.

**Verification:** the module and core integration passed exact-head full CI [run 52279084204](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52279084204) at code head `5ee7b82f7ac7c283703b9ffe54314ec523719017`, including the executable model inventory. A later negative regression for a non-qualifying electronic communications service was added after this pass and is awaiting its own exact-head CI.
