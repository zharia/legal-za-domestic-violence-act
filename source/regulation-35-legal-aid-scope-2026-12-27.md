# Regulation 35 — granting of legal aid and case-level subject scope

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, RG 11572, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), Regulation 35, printed p. 22.  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## Enacted rule

Regulation 35 applies the regulations promulgated under GN R.745 of July 2017, insofar as they may be applicable to domestic-violence cases under the Act and the application for a protection order, to the listed persons: complainant, respondent, person with a disability, older person and child contemplated in the Act and the Domestic Violence Regulations.

The rule is an applicability/scope rule. It does not itself establish that a particular person satisfies every substantive eligibility criterion in the 2017 legal-aid regulations, that legal aid has been applied for, or that aid has been granted.

## Model

The existing `Regulation35LegalAidScope` remains the instrument-level coverage statement. A new `Regulation35PersonScope` represents one actual person by a positive identity key and the statutory category or categories that bring that person within Regulation 35. A person may simultaneously occupy more than one category; the identity key, not the category, is the unit of person uniqueness.

`Regulation35CaseScope` represents the finite set of relevant persons in one case. Its compliance predicate requires:
- a positive case identity and a non-empty subject set;
- every listed person to have a positive identity;
- every listed person to occupy at least one of the Regulation 35 classes;
- the 2017 legal-aid regulations to apply to each listed person; and
- no person identity to be duplicated in the case scope.

The model intentionally does not infer a legal-aid award, merits test, financial eligibility, representation, or the complete content of GN R.745/2017. Those remain separate legal and administrative rules.

## Verification

Positive fixture: a complainant and a child who is also a person with a disability are both included and covered.

Negative regressions reject:
- a listed child/disability subject for whom applicability is omitted;
- an unclassified person included as a Regulation 35 subject; and
- duplication of one natural-person identity as two separate persons.

Exact-head pinned Lean CI, including executable model inventory, is pending. This bounded scope refinement does not close A1 source-authority reconciliation, the complete B1 nested-unit audit, or independent legal review.
