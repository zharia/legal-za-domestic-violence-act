# DVA section 1 residence — domestic-relationship close/shared-residence route — 29 December 2026

## Statutory distinction

The DVA section 1 domestic-relationship definition contains six alternative routes. Only the sixth route combines a court-assessed close relationship with a shared or formerly shared residence. This consumer link does not impose a residence condition on the other five routes. It also does not import the shared-residence condition into the separate related-person definition.

## Act-only implementation

Added `DVAActOnly/Section1DomesticRelationshipResidenceLink.lean` and integrated it into `DomesticViolenceActCore.lean`.

`DVASection1DomesticRelationshipResidenceDefinitionLinked` composes the existing domestic-relationship predicate with the section 1 residence definition only for the `.closeRelationshipAndSharedResidence` route. It binds the qualifying residence identity to a relationship record naming the same complainant and respondent, and preserves the shared-or-formerly-shared condition.

The model does not require current co-occupancy: the DVA's express "formerly shared" alternative is preserved. The section 1 residence test remains natural-person residential use; occupancy by other persons is not a qualification condition.

## Regression coverage

- Positive close-relationship route with court assessment and same-party shared residence.
- Negative substituted respondent identity in the residence relation.
- Negative place not used as a natural person's residence.
- Positive marriage route without any residence evidence, confirming that the other five routes do not inherit the sixth route's residence condition.

## Verification

Module commit: `84353848b90d6a6706a8436f3935896f68134ce8`. Core integration commit: `2658b9dc02505836a399df903e39d3cfa84a7658`. Exact-head full CI for the module [52402274795](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402274795) and core integration [52402300853](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402300853) passed all gates, including executable model inventory. **Accepted.**
