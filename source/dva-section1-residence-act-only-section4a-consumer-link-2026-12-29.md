# DVA section 1 residence — section 4A(1), (5)–(6) consumer link — 29 December 2026

## Source boundary

Section 4A was inserted by Domestic Violence Amendment Act 14 of 2021, section 8, effective 14 April 2023. Its complete text collation is `source/section-4a-exact-gazette-collation.md`. This tranche formalises the joint-residence definition consumer in the application and notice-issuance threshold. It is not a complete formalisation of the section 4A lifecycle.

## Act-only implementation

Added `DVAActOnly/Section4AResidenceDefinitionLink.lean` and integrated it into `DomesticViolenceActCore.lean`.

- `DVASection4AJointResidenceApplicationLinked` requires a qualifying DVA complainant, same complainant/respondent identity in the residence relation, a qualifying DVA section 1 residence, same residence identity, actual shared-residence evidence, and the application/window inputs.
- `DVASection4AJointResidenceNoticeThresholdLinked` composes that application link with a DVA-defined court and the conjunctive section 4A(6) evidential requirements: information on oath or affirmation, additional evidence considered, reasonable grounds for believing the parties share a joint residence, and reasonable grounds to suspect a threat to the complainant's personal safety. Notice issuance remains discretionary; the threshold conditions are conditional on issuance.

The child-in-care complainant route is supported through the DVA complainant predicate and its actual complainant identity. Prescribed forms, notice content, service and monitoring instructions are not formalised.

## Regression coverage

- Positive DVA complainant and same-party shared residence application.
- Positive notice threshold with both reasonable-grounds conditions.
- Negative respondent identity mismatch.
- Negative non-residential place.
- Negative absence of the personal-safety threat reasonable-grounds condition.

## Verification

Module commit: `c3e70f071351d0901cbdc2aefe34e31d52279cf6`. Core integration commit: `e7200c392a70f6792e27c4b82d6535a619ec1b04`. Exact-head full CI [52402835079](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52402835079) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. **Accepted.**
