# Regulations 4–5 — protected-person scope of reporting triggers

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), Regulations 4(1) and 5(1), printed p. 270 (PDF p. 5).  
**Related Act provisions:** DVA ss 2A(2)(a) and 2B(2)(a).

## Source-unit reconciliation

Both reporting provisions are limited to the same three protected-person classes:

1. a child;
2. a person with a disability; or
3. an older person.

Regulation 4(1) concerns a functionary who believes or suspects on reasonable grounds that one of those persons may be a complainant. Regulation 5(1) concerns an adult who knows, believes or suspects on reasonable grounds that an act of domestic violence has been committed against one of those persons.

## Refinement made

The former Regulation 4 and 5 records represented the actor and epistemic trigger but did not encode the class of person to whom the suspected/known domestic violence related. That omission allowed the model to represent a trigger about a person outside the express scope of Regulations 4(1) and 5(1).

Added the closed `RegulationProtectedPersonClass` enumeration (`child`, `personWithDisability`, `olderPerson`). Regulation 4 now requires a protected-person class when its functionary trigger applies. Regulation 5's trigger now requires an identified protected-person class as well as an adult reporter and the knowledge or reporter-attributed reasonable-grounds route. The separate epistemic standards are preserved: Regulation 5 knowledge remains an independent alternative to belief/suspicion on reasonable grounds.

## Regression coverage

- Positive Form 2 and Form 3 fixtures identify a protected-person class.
- Negative Regulation 4 compliance test omits the protected-person class despite a functionary trigger.
- Negative Regulation 5 trigger test omits the protected-person class despite adult status and knowledge.
- Existing tests continue to distinguish the functionary's assessment from the adult reporter's own assessment and preserve knowledge as a separate route.

## Boundaries

This classification records the statutory class asserted for the report; it does not prove age, disability status, victimisation or the truth of the underlying allegation. The substantive definitions and evidence standards remain sourced from the Act and related instruments. No new reporting category or broader trigger has been inferred.
