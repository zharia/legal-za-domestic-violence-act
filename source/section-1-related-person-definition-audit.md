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


## Court-assessment party identity correction — 27 December 2026

The earlier close-relationship model recorded a valid court evaluation but did not bind the assessment itself to the two people whose relationship was being evaluated. The surrounding domestic-relationship and related-person records carried party identities, but the nested judicial assessment did not. A valid assessment about different people could therefore be reused in a consumer record.

`CloseRelationshipJudicialAssessment` now carries optional correlation identities for the assessed complainant and other person. Its generic `Valid` predicate remains an assessment-quality predicate; statutory consumers additionally require `ConcernsParties` to match the relevant pair. The domestic-relationship s 1(1)(f) route binds the assessment to the same complainant/respondent and retains shared/formerly-shared residence. The related-person route binds the assessment to the same complainant/person but deliberately does not acquire a shared-residence condition.

The correction adds same-party projection theorems and updates positive close-route fixtures for s 1 domestic relationship, the respondent relationship bridge, related-person status, and s 7/s 9 consumers. Existing tests of the evaluative five-factor structure remain unchanged; this does not decide whether the statutory factors are exhaustive/cumulative or resolve U-083.

**Code commits:** Model.lean `e548ce92c2206dbc980ade9b39cb89062cbc8afa`; Definitions.lean `b8463e6741d55af1c71d6b7ea3bc7d4aeb734b0e`; Verification.lean / exact code head `1aaf9401f9552405f61864eeb10ac6abccd18017`.

**Verification:** exact-head full CI [52156748150](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52156748150) is in progress. The prior global run for s 1(2)(a)–(b) passed the full Lean build but failed executable inventory in two separate Regulation 35 Legal Aid fixtures; that unrelated issue remains recorded and is not silently treated as accepted verification.


## Act-only full consumer reconciliation — 29 December 2026

The active DVA-only implementation was searched by exact symbol and the enacted DVA transcription was searched for each literal “related person” occurrence. The complete current consumer map is recorded in `source/dva-section1-related-person-act-only-consumer-audit-2026-12-29.md`: s 1 harassment, related person abuse and sexual harassment; ss 7(5)(a)–(c), 8(5)(a), (d), 9(1)(a)–(b), and 18(1)(b)(i)–(ii). The source-text search found no additional operative related-person use in ss 3, 11 or 17. All listed DVA-only consumer links bind evidence to the same complainant and target/subject identity. Where the Act specifies separate risk/prior-harm or threat/best-interests subjects, the model does not force them to be one person. The sexual-harassment content route identifies the related person while retaining the complainant as the harassment target.

Exact-head full CI [52420449603](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52420449603) passed at code head `7c967bd9dc0d9c77f1ecdd0a24625ea548da81f7`. This closes the identified related-person consumer inventory for the current DVA text; it does not close A5 source/version reconciliation, U-083 or independent review.
