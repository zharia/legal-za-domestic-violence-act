# Section 7(1)(gA) — specified electronic communication order term

**Review date:** 30 December 2026  
**Current statutory unit:** `DVA:s-7:L1492:gA` (AR-050)  
**Scope:** current amended Domestic Violence Act 116 of 1998, section 7(1)(gA), read with the DVA section 1 definition of “electronic communication”. Amendment provenance is retained only to establish the present wording; historical versions are not modelled.

## Statutory alternatives

The term is available only within the section 7(1) protection-order framework: a court must act by means of a protection order under section 5 or 6. The DVA-defined court and the same respondent/order identities must be carried into the term model.

Paragraph (gA) distinguishes:
1. disclosing any electronic communication; and
2. making available any communication,

in each case as may be specified in the protection order.

The first branch uses the DVA-defined “electronic communication”, including its section 1 requirement that the electronic representation be disclosed by means of an electronic communications service. The second branch is kept as an opaque communication identity. This module does not import the section 1 “communication” definition, which is expressly framed in relation to harassment, into section 7.

## Lean integration

`DVAActOnly/Section7ElectronicCommunicationOrderTerm.lean` models the two alternatives separately. The term record now carries a qualifying `DVASection7_1ProhibitionContextFacts`, binding the DVA-defined court, complainant, respondent and a section 5 or section 6 protection order. It also binds the protection-order identity, respondent identity, specified communication identity and the fact that the term is specified in that protection order. This closes the preamble/context gap in the former term-only record.

For the electronic branch, the record must carry a typed `DVASection1ElectronicCommunicationFacts`, with identity equality to the communication specified in the order and the full section 1 electronic-communication/disclosure predicate. For the “make available any communication” branch, only the opaque communication identity is bound; no electronic-service condition is imposed.

## Regression coverage

Positive examples cover both communication alternatives. Negative examples reject a term associated with a different protection order, a different respondent, a communication whose identity differs from the term, an electronic representation whose service facts fail the DVA section 1 service definition, and a term not specified in the protection order. The new context helper supplies a qualifying section 6 order and direct complainant evidence. The electronic branch's typed service/disclosure qualification is evaluated through the section 1 model.

## Boundary

No external communications legislation, provider instrument, regulation, prescribed form or harassment-only communication test is imported. This formalises the identity and typed-definition joins in the order term; it does not decide the factual merits of issuing the protection order or prove an actual future breach.

**Verification:** exact-head full CI [52686106639](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52686106639) passed all gates at code head `c0754c9ed0c03df5f7b2488411167d8654a4a5a5`, including executable model inventory. The section 5 and section 6 protection-order alternatives are both covered by positive examples. The term now requires the qualifying section 7 preamble context and matching order/respondent identities.
