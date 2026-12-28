# DVA section 1 "residence" — Act-only section 13(1)(a)–(b) consumer link — 29 December 2026

## Source reconciliation

Section 13(1)(a) identifies residence as one of four service locations: residence, business, employment and study. The section 1 definition qualifies a place where it is used as a place of residence by a natural person. Section 13(1)(b) separately applies when the complainant and respondent share a residence. This link does not treat the other three s 13(1)(a) locations as residences, nor does it infer sharedness from one party's residential use.

## Act-only implementation

Added `DVAActOnly/Section13ResidenceDefinitionLink.lean` and integrated it into `DomesticViolenceActCore.lean`.

- `DVASection13ResidenceServiceDefinitionLinked` composes the existing s 13(1)(a) service predicate with a qualifying DVA section 1 residence only when the selected service location is residence. It binds the residence evidence to the identified service-location residence.
- `DVASection13SharedResidenceDefinitionLinked` composes the s 13(1)(b) personal-service predicate with a qualifying DVA section 1 residence and a same-residence, same-complainant, same-respondent shared-residence relation. The residence evidence is conditional on the statutory shared-residence trigger.

Prescribed service manner and external actor qualifications remain opaque. No regulations or external statutory content is imported.

## Regression coverage

- Positive residence-location service using a boat used as a natural person's residence, with other-person occupancy retained as irrelevant.
- Negative residence-location service without residence evidence.
- Positive study-location service without residence evidence.
- Positive s 13(1)(b) shared-residence service with same-party and same-place evidence.
- Negative shared-residence relation with a substituted respondent identity.

## Verification

Module correction commit: `798491a93c4ba7eac25d64af111d04c553dd63de`; core integration commit: `d86f7226dc30a30a32d9cd4b809f5e29d1b59f6f`. Exact-head full CI [52401657254](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52401657254) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
