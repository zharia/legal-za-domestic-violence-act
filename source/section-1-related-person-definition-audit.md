# Section 1 — “related person” definition audit

**Primary source:** Domestic Violence Act 116 of 1998, s 1(1), definition of “related person”, read with the separate definition of “close relationship”. The repository's consolidated Act text is at `source/domestic-violence-act-116-of-1998.md`, s 1.

## Statutory routes

A person is a related person if the person is:

1. a member of the complainant's family;
2. a member of the complainant's household; or
3. a person in a close relationship with the complainant, assessed by the court with regard to the statutory close-relationship criteria (trust; dependence/commitment; duration; frequency of contact; intimacy).

The close-relationship route for “related person” does **not** import the additional shared-or-former-shared-residence requirement found in the separate domestic-relationship route in s 1(1)(f). The two definitions must not be collapsed.

## Formal model

`DomesticViolence/Definitions.lean` now defines `RelatedPersonDefinitionEvidence` and `IsRelatedPersonByStatutoryDefinition`. Family membership and household membership are independent alternatives. The close-relationship route requires a `CloseRelationshipJudicialAssessment.Valid` record, which captures court consideration of the five criteria and the court's conclusion. No shared-residence field is included in this related-person structure.

`DomesticViolence/Model.lean`'s `ProceedingRoles.relatedPersons` remains a case-role registry. The new predicate supplies the statutory qualification test that should govern entry into that registry; mere presence in the list is not itself evidence that the definition is satisfied.

Regression coverage includes positive family and household routes, a positive court-assessed close relationship without a shared-residence condition, and negative cases where no route exists or the court has not considered all required criteria.

## Remaining boundary

The model does not automate the court's factual evaluation, determine family/household membership, or infer close relationship from a numeric score. Those are evidence and adjudication questions. The relationship between this definition and each operational use of “related person” in ss 1, 3, 7, 11, 17 and 18 remains part of the cross-section traceability audit.
