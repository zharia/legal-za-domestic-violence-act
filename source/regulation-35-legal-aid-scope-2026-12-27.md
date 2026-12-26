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


### Regulation 34 CI acceptance and regression-fixture correction — 27 December 2026

The Regulation 34 conditional order-identity and source-artifact separation changes passed pinned Lean build, proof-hole scan and executable model inventory at code head `0fa4fd4ca7342bf67d9af604982ab9422d381815` in [CI run 52017189343](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52017189343). The first verification attempt placed the no-order negative examples before their fixture declarations; the examples have been moved immediately after the no-order fixtures. Failed run 52016787166 remains in Actions history and is not counted as acceptance.


### Regulation 35 CI correction — 27 December 2026

The first person-level model revision used an invalid Lean field identifier beginning with a numeral. It has been renamed to `legalAidRegulations2017Apply`; the corrected code's pinned Lean build has passed and executable model inventory is in progress at run 52017607189. The initial failed run 52017538879 remains in Actions history. Exact-head acceptance is not yet claimed.


### Regulation 35 exact-head CI acceptance — 27 December 2026

The person-level case-scope model and its positive/negative regressions passed the pinned Lean build, proof-hole scan and executable model inventory at code head `f13b88972f8bf2c4bf6e8b1010f2c82e3a07a751` in [CI run 52017607189](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52017607189). This verifies the model implementation, not legal-aid eligibility or the grant of assistance.


### Exact-head CI acceptance — Regulation 36 and 37 source evidence — 27 December 2026

The combined Regulation 36 correspondence-source model and Regulation 37 commencement-source model passed the pinned Lean build, proof-hole scan and executable model inventory at code head `6127936b289085fe16ea17dddb7118f58f286e9e` in [CI run 52023346250](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52023346250). The failed intermediate inventory runs are retained and documented above. This acceptance verifies the Lean implementation and regression inventory, not the external authenticity of source artifacts or the legal correctness of a supplied Regulation 36 correspondence classification.
