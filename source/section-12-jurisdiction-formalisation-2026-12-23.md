# Section 12 — territorial jurisdiction and national enforceability

**Date:** 23 December 2026  
**Statutory source:** Domestic Violence Act 116 of 1998, s 12(1)–(3), as substituted by Domestic Violence Amendment Act 14 of 2021, s 18, effective 14 April 2023.  
**Working source locator:** `source/domestic-violence-act-116-of-1998.md`, heading “12. Jurisdiction”, source lines 1802–1821 in the current transcription snapshot.  
**Lean implementation:** `DomesticViolence/ProceedingsAndCosts.lean`, namespace `DomesticViolenceAct`, declarations prefixed `Section12`.  
**Verification:** `DomesticViolence/Verification.lean`, section 12 regression block.  
**Status:** substantive predicate model implemented and exact-head CI-verified at code commit `070d2243d39b24f9ab3c1dfdc4369097337e6328` (run [51407180087](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51407180087)).

## 1. Operative rules

### Section 12(1): alternative territorial gateways

A court within the area where any one of the following occurs has jurisdiction to grant a protection order:

- complainant permanently resides;
- complainant temporarily resides;
- complainant studies;
- complainant carries on business;
- complainant is employed;
- respondent permanently resides;
- respondent temporarily resides;
- respondent studies;
- respondent carries on business;
- respondent is employed; or
- the cause of action arose.

The statutory connectors are disjunctive. The model therefore does not require both parties to have a connection, multiple connections, or a connection plus the cause-of-action location. One qualifying connection to the court's area suffices.

### Section 12(2): no minimum period

No specific minimum period is required in relation to the party-connection gateways in s 12(1)(a) or (b). The model records a connection's duration for auditability but does not impose a positive duration threshold. In particular, zero elapsed days does not disqualify a connection.

### Section 12(3): national enforceability

A protection order granted under the Act is enforceable throughout the Republic. This is not a jurisdictional gateway and is not modelled as a requirement that the enforcing location be the same as the granting court's area. It is a distinct consequence of an order's grant under the Act.

## 2. Lean representation

- `Section12TerritorialBasis`: the five listed bases, with permanent and temporary residence distinct.
- `Section12ConnectedParty`: complainant or respondent.
- `Section12TerritorialConnection`: party, basis, area and recorded duration.
- `Section12JurisdictionFacts`: court area, the available territorial connections and cause-of-action area.
- `Section12HasTerritorialJurisdiction`: existential match between any connection's area and the court area, or equality between cause-of-action area and court area.
- `Section12NationalEnforceabilityDuty`: an order granted under the Act entails enforceability throughout the Republic.

The former `WholeAct.lean` sketch treated any non-empty list of abstract connection labels as sufficient. It did not bind the alleged connection to the area of the court. That duplicate was removed. The operative model now resides in `ProceedingsAndCosts.lean`, which is imported by the whole-Act module.

## 3. Proof and regression coverage

The Lean verification block covers:

1. any listed party/basis connection in the court's area suffices;
2. the cause-of-action location independently suffices;
3. a connection in a different area, with the cause of action elsewhere, does not confer jurisdiction on the court;
4. a zero-duration connection is not excluded by a minimum-period threshold;
5. an order granted under the Act carries the nationwide-enforceability consequence; and
6. a model in which an Act order is not enforceable throughout the Republic fails the duty predicate.

The parameterised connection regression ranges over both parties and all constructors of `Section12TerritorialBasis`; it therefore exercises permanent/temporary residence, study, business and employment for both complainant and respondent.

## 4. Boundaries and remaining review

- “Area” is represented by an abstract identifier. The model does not hard-code court district boundaries or decide factual questions about where a person resides, studies, works, carries on business or where a cause of action arose.
- It models the legal consequence once a territorial fact is established; it does not purport to determine that fact from evidence.
- The external law governing court structure and territorial areas is not imported into the Act model.
- The implementation is not an independent South African legal opinion. The source locator and interpretation remain subject to the project's normal legal/source review.
- Section 12's substantive model does not close the entire B2 crosswalk or the whole-Act formalisation target.

## 5. Acceptance record

The source rule, module declarations and positive/negative regression cases are now linked. Section 12 was **substantively modelled and CI-verified** at code commit `070d2243d39b24f9ab3c1dfdc4369097337e6328` (run [51407180087](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51407180087)). Later changes to unrelated reporting-identity regressions do not alter the section 12 implementation; the full repository head must still be checked after those changes. Do not count the earlier descriptive catalogue row as the semantic implementation.


## Section 1 “court” definition consumer link — 23 December 2026

Added district identity to `CourtQualification` and introduced `Section12CourtDefinitionLink`. The s 12 territorial gateway now requires a qualifying Magistrates' Court contemplated by the Magistrates' Courts Act, for the same district whose area is tested. Positive, wrong-district, non-Magistrates' Court and cause-of-action boundary regressions passed exact-head CI [51420705037](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51420705037). Detailed note: `source/section-1-court-definition-section-12-jurisdiction-link-2026-12-23.md`. This is the first operative court-definition consumer link only; the other judicial powers in the Act remain to be reconciled.
