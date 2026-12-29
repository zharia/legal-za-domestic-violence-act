# Section 1 intimidation — paragraph (d) electronic communication link

**Date:** 28 December 2026  
**Scope:** Domestic Violence Act 116 of 1998, section 1(1), definitions of “intimidation” and “electronic communication”, read with the DVA's own “disclose by means of an electronic communications service” definition. The relevant section 1 definitions were substituted by Act 14 of 2021, section 2.

## Statutory consumer

Intimidation paragraph (d) covers conveying a threat, or causing a complainant to receive a threat, which induces fear of physical violence or damage to property belonging to a complainant or any other person through electronic communication. The electronic-communication term is itself conditioned on disclosure by means of a DVA electronic communications service.

The electronic mode distinction remains local to paragraph (d); the physical violence, property damage, non-electronic threats and liberty routes do not inherit an electronic-service requirement.

## Lean integration

`DVAActOnly/Intimidation.lean` now imports `DVAActOnly.ElectronicCommunication`. Its facts carry optional typed section 1 electronic-communication evidence. The qualifying predicate requires that evidence for either paragraph (d) electronic threat route and checks the complete electronic-communication predicate, including one of the three section 1 disclosure alternatives and the qualifying DVA service.

The two statutory modes remain distinct:
- conveying a threat requires the typed electronic communication;
- causing the complainant to receive a threat additionally requires the separate fact that the complainant received it.

The existing electronic-conveyance and fear conditions remain in the route predicate. The section-wide intention to compel the complainant to do or abstain from a lawful act remains a separate condition.

## Regression coverage

The existing positive and negative paragraph (d) fixtures now carry typed electronic-communication evidence. The positive “causing the complainant to receive” fixtures additionally carry the receipt fact. The helper rejects electronic routes without typed evidence; non-electronic routes remain unaffected.

## Boundary

No external communications legislation is imported. The model does not authenticate delivery, prove a threat was made, or decide whether the separate fear and compulsion conditions are factually established.

**Verification:** exact-head CI is pending for the implementation and projection theorem.

**Verification:** the typed intimidation evidence predicate, paragraph (d) fixtures and projection theorem passed exact-head full CI [run 52277751662](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277751662) at code head `4a42590f11d6509b31164849e26e0b846f7ba97c`, including the full Lean build and executable model inventory. The subsequent core-level projection theorem in `c49dc3a` is included in the later exact-head full CI pass [run 52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723) at code head `bb90ecd9e38f8d732d7359100ef5c97feb1be212`; the full Lean build and executable model inventory passed.


## Remaining A5 consumer composition — accepted 29 December 2026

The section 1 textual-use inventory confirms no operative textual hit for “intimidation” outside s 1. The typed intimidation predicate (including the distinct electronic-conveyance and complainant-receipt alternatives) flows through `DomesticViolenceFormEvidence.intimidation`, the `DomesticViolenceDefinitionQualifies` / DVA section 1 domestic-violence umbrella, and the operative application/order consumers: s 4 complainant qualification, s 5(2) respondent domestic-violence prima-facie evidence, and s 6 final-order respondent domestic-violence evidence. The s 5/s 6 predicates bind the same complainant and respondent identities. Electronic-route exact-head CI [52277988723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52277988723) passed; the current downstream section 4 and s 5/s 6 consumer build passed in [52434356685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52434356685). **Accepted bounded A5 consumer composition.** No additional direct statutory textual use outside s 1 was identified in the source-use inventory.
