# U-299 — section 6(3)(b) witness and “domestic relationship” definition scope

**Status:** OPEN — statutory interpretation / qualified legal review required  
**Date recorded:** 2 January 2027

## Question

Section 1 defines “domestic relationship” as a relationship between a complainant and a respondent. Section 6(3)(b) permits the court, on request by the complainant or “a witness who is in a domestic relationship with the respondent”, to make the specified examination-order arrangement where it is in the interests of justice.

The text does not expressly say whether the witness must be the complainant in the DVA proceeding, may be another person who independently satisfies the DVA-defined complainant/respondent relationship roles, or is described in an ordinary relational sense that is not identical to the section 1 defined term.

## Current formalisation — U-371

`DVAActOnly/Section5And6ProtectionOrders.lean` now represents two candidate readings in `DVASection6DomesticRelationshipWitnessInterpretation`:

- `section1DefinedTerm`: uses `DVASection1DomesticRelationshipEvidence`, binds the requesting-party identity to that evidence's complainant identity, binds the evidence's respondent identity to the proceeding respondent, and requires `DVASection1DomesticRelationshipEstablished`.
- `ordinaryRelationalMeaning`: uses `DVASection6OrdinaryDomesticRelationshipWitnessEvidence`, with distinct witness and respondent identities plus an opaque `relationshipEstablished` proposition. The request must identify that same witness and the evidence must identify the same respondent as the proceeding. The witness need not be the proceeding complainant.

The section 1 defined-term construction remains the provisional compatibility default. The ordinary proposition is deliberately opaque: no external relational definition or test is imported. Both alternatives are exposed through active-core theorems and Main inventory output. Positive/negative regressions cover witness, respondent and relationship identity/qualification boundaries. Exact-head full CI [53342301075](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53342301075) passed at `4d76ebea67c5bc45f10c687f9040456a27f1bfb1`.

This remains a bounded formalisation of the alternatives, not an authoritative legal determination.

## Required disposition

Obtain a qualified South African legal interpretation of the defined-term scope in s 6(3)(b), considering the surrounding s 6 examination provisions and the section 1 complainant/respondent definitions. If the witness can be a distinct person, revise the formalisation to represent the permitted relation without falsely assigning complainant status. If the defined term applies only through a complainant/respondent pair, record that reasoning and retain the current same-party join.

## Guardrails

- Do not broaden or narrow the six section 1 relationship routes by inference.
- Do not silently equate “witness” with “related person”; those are distinct statutory expressions.
- Do not mark this hold closed because the current Lean predicate compiles.
- U-083's separate close-relationship criterion interpretation remains open.

**Acceptance evidence:** written legal determination with the adopted construction, source citations, scope limitations and corresponding model/test disposition.