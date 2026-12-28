# DVA section 1 “complainant” — section 4(3) identity link — 28 December 2026

## Statutory consumer

Section 4(3) authorises an application on behalf of a complainant. “Complainant” is the defined class in DVA section 1(1), including a qualifying person who is or has been subjected or allegedly subjected to domestic violence and any child in that person's care. The child-in-care extension does not require separate domestic-relationship or domestic-violence evidence for the child; the primary complainant must qualify and the child must be under 18 and in that person's care.

## Act-only implementation

`DVAActOnly/Complainant.lean` now exposes `DVASection1ComplainantPersonIdentity`. For a direct complainant it returns the direct person's identity. For the child-in-care extension it returns the child's identity, not the primary complainant's identity. The primary complainant projection remains separately defined in `DVAActOnly/RespondentComplainantLink.lean`, where it is used to bind the respondent definition to the primary relationship.

`DVAActOnly/Section4Applications.lean` adds `DVASection4OnBehalfComplainantDefinitionLinkFacts` and `DVASection4OnBehalfComplainantDefinitionLinked`. The link composes the existing section 4(3) on-behalf applicant and consent conditions with the DVA section 1 complainant predicate and requires the actual complainant identity to match the application record. For a child-in-care complainant, the application record is bound to the child identity; the qualifying primary complainant remains the supporting subject of the definition.

## Regression coverage

- Positive: a qualifying child-in-care complainant is linked to the same identity named in the section 4(3) application.
- Negative: the application record names a different complainant identity.
- Existing section 1 tests retain direct complainant and child-in-care qualification, under-18 boundary, and no invented separate child domestic-violence evidence.

No external child-care, custody, guardianship, or other enactment is imported. No regulation or prescribed-form content is formalised.

## Verification

Code commit: `085c3c1588e3a527db8d924cd252c17978df3dd7`. Exact-head full CI [52338145063](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52338145063) has passed whitespace validation, proof-hole scan, Lake resolution and full Lean build; executable model inventory was still running at the time of this note. Acceptance is pending the complete exact-head run.