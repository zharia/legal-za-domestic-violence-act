# Regulation 35 — Legal Aid applicant age/disability identity audit

**Date:** 27 December 2026  
**Imported rule:** Legal Aid Regulation 13(2), substituted by GN R.680, GG 44936 (6 August 2021).  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## Source rule

As substituted by GN R.680/2021, Regulation 13(2) permits legal representation at a court hearing in a maintenance, domestic-violence or harassment matter where the claim/defence has good prospects and either the opposing party is represented/is a legal practitioner, or the applicant is over 60 years of age or disabled.

Primary source: [GN R.680, GG 44936 (6 August 2021), official Legal Aid SA Gazette PDF](https://legal-aid.co.za/wp-content/uploads/2021/08/gg44936_6August2021.pdf), regulation 4(b). The substituted text is also reproduced at [Acts Online, Regulation 13](https://www.acts.co.za/legal-aid-south-africa-act-2014/r745_13__maintenance__domestic).

## Identified gap

The application record carried `applicantOver60` and `applicantDisabled`, and the hearing gateway used them as alternatives to the represented-opposing-party route. However, those attributes were not joined to the same applicant identity in the Regulation 35 case scope. A record could therefore assert age or disability for an applicant whose person record did not carry that status.

## Refinement

Added `personOver60` to `Regulation35PersonScope` as a distinct attribute and joined it to `Regulation35LegalAidApplication.applicantOver60`. The disability attribute is likewise joined to the same person's `isPersonWithDisability` classification. The identity checks apply only to the court-hearing representation route, where the over-60/disability alternatives are operative. They are one-way evidential constraints: an application that asserts the over-60 or disability gateway must match the same person's case-scope fact. They do not force an applicant to declare those attributes when relying on the represented-opposing-party alternative, and they do not impose hearing-specific checks on an initial-consultation application.

The over-60 attribute remains distinct from the DVA "older person" class. A person may satisfy Legal Aid Regulation 13's age threshold without being assigned the DVA older-person class; the model does not collapse those legal definitions.

## Regressions

The positive over-60 case uses a case-scope person with `personOver60 = True` and `isOlderPerson = False), preserving the distinction. The disability route uses the same identity as the case-scope person with disability. Negative regressions reject:
- an over-60 assertion when the applicant's person record does not carry the age attribute; and
- a disability assertion for an applicant identity whose person record is not classified as a person with disability.

Existing good-prospects and alternative-representation regressions remain.

## Verification

Semantics commits: `aec9ace75da2615fb5e4a5814f0b2866d3c6237d`, `5aa1646559c66fe6fbc4d9a192109ea329e479de`, and `78a359c86e9d7dea7529e54612d14f6873c24bbe`.  
Fixture commit: `20f1d4628a5fb1cd9f4657b2640245eb57ed694d`.  
Regression commits: `0cdcf6118f6c96ff9e79b2add1af322d39e4227d` and `53ee07a075e34d4cf1c15d116bf5815f8313deee`.

Exact-head full CI is pending. Acceptance requires patch checks, proof-hole checks, pinned Lean build and executable model inventory.
