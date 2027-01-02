# DVA section 1 protected-person definitions — 27 December 2026

## Scope

This module formalises only definitions printed in section 1 of the Domestic Violence Act. The DVA's express reference to the Older Persons Act is retained as an uninterpreted qualification input; no part of that external Act is imported.

## Formalised definitions

### Child

DVASection1Child(ageInYears) is age strictly less than 18. Positive and boundary theorems establish that 17 qualifies and 18 does not.

### Disability

The DVA definition's impairment categories are represented as six constructors: physical, sensory, communication, intellectual, mental and psychological. Severity is restricted to the two textual categories, moderate and severe. Qualification additionally requires a limitation of function or performance of daily activities. The impairment category and severity are not imported from another enactment.

### Older person

DVASection1ProtectedPersonEvidence.olderPerson carries an opaque proposition representing qualification under the definition expressly referenced by the DVA. This is the permitted treatment of an external cross-reference; no external definition, age threshold or evidentiary test is invented.

## Section 2B composition

DVAActOnly.Reporting now stores DVASection1ProtectedPersonEvidence rather than an unstructured protected-person Boolean. The s 2B(4) offence requires the evidence to qualify under the corresponding DVA section 1 definition. The evidence constructor also fixes which protected-person class is involved, preventing a class label from being paired with unrelated qualification evidence.

## Verification

The first build after adding the section 1 module found that the decide tactic did not unfold the child predicate automatically. The two child boundary proofs now unfold DVASection1Child explicitly. The linked s 2B model's exact-head verification is pending after this correction. No external Act or regulation is imported.

## U-248 identity-bound protected-person consumer correction — 2 January 2027

The base DVASection1ProtectedPersonEvidence remains the status-class evidence (child, person with a disability, older person). Added DVASection1ProtectedPersonFacts to bind that status evidence to a person identity. This prevents the protected-person qualification from being paired with an unrelated subject in consumers.

- Sections 2A(2) and 2B(1): each reporting facts record now carries a protectedPersonIdentity and requires the identity-bound evidence to match it.
- Care-recipient facts: status-evidence identity must equal the care recipient's personIdentity.
- Section 7(4)(b): nested beneficiary evidence identity must equal beneficiaryEvidenceIdentity, which must equal beneficiaryIdentity.
- Section 4 on-behalf care-recipient fixture uses the identity-bound record.

Positive class tests remain for child, disability and older person. Negative mismatched-identity regressions and extraction theorems are in the active DVA-only modules. The Older Persons Act qualification remains opaque. Full details: source/dva-section1-protected-person-identity-bound-consumer-2027-01-02.md. Implementation head 9274c502efa62326b3782819a19da4910c47fb9c passed exact-head full CI 53247920356; documentation-synchronised head 1d57b13c0255c7d6097052d728a92e008b290a9f passed exact-head full CI 53248355700, including executable model inventory. U-248 is accepted.
