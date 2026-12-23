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


## Targeted consumer-link status (23 December 2026)

The earlier cross-section list is a search/audit scope, not a claim that every listed section necessarily contains an operative "related person" route. The targeted, source-backed consumer links now verified are:

| Consumer | Definition connection | Verification |
|---|---|---|
| s 1(1), harassment | Related-person target is permitted for following/loitering; other harassment mechanisms remain complainant-only | [51386327020](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51386327020), code head `f7d7e6af14a99ac5efe661036111ffb515c9550a` |
| s 1(1), related person abuse | Four enacted routes each carry typed related-person evidence and the complainant-harm capability condition | [51386327020](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51386327020), same head |
| s 7(5)(a)–(c) | Address-protection subject correlated to complainant/related-person branch and child identity | [51381773487](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51381773487), code head `c44ec080f12dcfc21c2a6bcf2ee4ea6a97c3b1f9` |
| s 8(5)(a), (d) | Separate typed related-person risk and prior-harm assessment targets | [51384355264](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51384355264), code head `a83c616cb154d3ae1ca37b556475b00e094f8ef1` |
| s 9(1)(a), (b) | Separate typed related-person threat and best-interests targets | [51382450022](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51382450022), code head `1a46510fc3649ffbe533904eeb97f596ba039a4f` |
| s 18(1) | Three aggravating related-person target routes | [51349118350](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51349118350), code head `3a6fd479f63ed3a0e0b5566ed4023c9e831bbf14` |

All close-relationship routes above deliberately avoid importing the separate domestic-relationship shared-residence condition. Family/household facts and court assessment remain evidence inputs; the model does not adjudicate them.

The remaining audit is not closed: reconcile all 52 defined terms and their literal operative uses, verify any residual s 3/s 11/s 17 references against the primary instruments (including whether a hit is genuinely a "related person" use), and complete external-definition version intervals, historical definition versions and A1/A2/A3 source gates.
