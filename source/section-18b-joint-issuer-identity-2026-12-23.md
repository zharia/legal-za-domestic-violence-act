# Section 18B — joint departmental issuer identity and directive-set continuity

**Date:** 23 December 2026  
**Provision:** DVA s 18B(1)–(2), inserted by Act 14 of 2021 s 24, effective 14 April 2023.

## Statutory structure

Section 18B requires the Directors-General of five named departments—Health; Social Development; Basic Education; Higher Education and Training; and Communications and Digital Technologies—to jointly issue directives. The Act separately requires consultation, Gazette publication, prior parliamentary submission and the effective-date/lifecycle conditions.

The earlier model required five issuance propositions and checked the overall instrument lifecycle. It did not prove that each issuer was the Director-General for the corresponding department, that the recorded issuer identity was the same person as the qualified Director-General, or that all five issuances belonged to the same joint directive set.

## Lean refinement

`Section18BDepartmentalIssuerRecord` records each department, the Director-General identity, the issuing-person identity, department-specific qualification evidence and the shared joint-directive-set identity.

`Section18BJointIssuanceIdentityLink` composes the existing `Section18BInstrumentLifecycleEstablished` evidence with an exact permutation of the five statutory departments. For every issuer record, the model requires:
- the matching department-specific issuance evidence;
- qualification as Director-General for that department;
- equality of the Director-General and issuing-person identities;
- membership in the same joint directive set; and
- evidence that the issuance forms part of that joint set.

The model retains Gazette publication and parliamentary-submission evidence separately. It does not require a single combined Gazette notice; publication mechanics remain an evidence question.

## Regression coverage

- Positive: all five named departments represented exactly once, with qualified same-identity issuers and one shared directive-set identity.
- Negative: omission of a department.
- Negative: substitution of the issuing person for the qualified Director-General.
- Negative: one department's issuance assigned to a different joint directive set.

## Verification

Exact-head full CI for the new issuer identity link and regressions is pending. Record the successful code SHA and workflow run before treating this increment as verified.

## Limits

The actual five Director-General identities, their department-specific appointment evidence, Cabinet consultations, final directive text, Gazette publication record and prior parliamentary submission remain external evidence inputs. U-003 remains open. This is an Act-level issuer-identity refinement, not proof that the directives were actually issued.
