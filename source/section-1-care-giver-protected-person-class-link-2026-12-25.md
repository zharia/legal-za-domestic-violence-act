# Section 1 care-giver definition — typed protected-person referent

**Date:** 25 December 2026  
**Checklist:** A5 — definition-to-definition consumer reconciliation  
**Statutory anchors:** DVA s 1(1), definitions “care giver”, “child”, “disability” and “older person”; Act 14 of 2021 s 2, GG 45824, printed pp. 4–6; commencement 14 April 2023 under Proclamation R.117 of 2023, GG 48419.

## Gap found

The earlier CareGiverQualification enforced the care-giver's strict over-18 threshold and alternative daily-needs/substantial-contact limbs, but did not type the protected-person referent. The parallel CareGiverDefinitionAssessment used a single generic proposition for “child, person with a disability or older person”. This left the disability definition (and the other two protected-person classifications) unconsumed inside the care-giver definition.

## Implementation

CareGiverProtectedPersonQualification now distinguishes three statutory alternatives:
- child age: requires the DVA under-eighteen definition;
- personWithDisability evidence: requires IsDvaDisability, including moderate-to-severe functional limitation caused by an enumerated impairment;
- olderPerson status: requires the imported Older Persons Act qualification without inventing a numeric age threshold.

CareGiverQualification now includes this typed protected-person class. IsDvaCareGiver composes it with the unchanged strict over-eighteen rule and the unchanged disjunction between daily-needs responsibility and substantial contact. The canonical FunctionaryQualification and its section 2A(2)/4(3) links consume IsDvaCareGiver, so the referent check cannot be bypassed by those functionary consumers.

## Regressions

Positive cases cover a child, a person satisfying the DVA disability definition and an Older Persons Act-qualified older person. Negative cases reject an 18-year-old child referent, a disability referent with insufficient severity and an unqualified older-person referent. Existing age and care/contact boundary tests remain.

## Boundary

This formalises the referent classes in the DVA care-giver definition. It does not authenticate a real person's age, disability, older-person status, care relationship or contact; those remain evidence inputs. The Older Persons Act qualification remains an external legal interface.


## Verification

**Accepted:** exact-head full CI [51807729837](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51807729837) passed for code head `75af0b6af3c78cdd52046173d1e257def5ad6596`, including executable model inventory.
