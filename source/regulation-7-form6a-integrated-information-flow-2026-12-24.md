# Regulation 7(1A) — integrated Form 6A information-flow formalisation

**Date:** 24 December 2026  
**Primary instrument:** Government Notice R.5966, GG 52228, Regulation Gazette 11803, 7 March 2025, regulation 7(1A) and substituted Form 6 / inserted Form 6A, printed pp. 31–34.  
**Official source:** https://justice.gov.za/legislation/notices/2025/20250307-gg52228rg11803gon5966-DVregulationsForm6.pdf  
**Related Act-level rule:** DVA s 4 application procedure; Form 6A is the office-use-only personal-information component and must not be served on the respondent.

## Gap being closed

Before this increment, the repository had two independent propositions:
1. `Regulation7VersionedApplicationCompliant` required the Form 6A application identity to match the application and required the form to be retained for office use and not served on the respondent after R.5966; and
2. `Form6AInformationBundle.Compliant` prohibited Form 6A fields in any respondent-service bundle.

Those were useful but did not establish that the actual office-use record and actual respondent-service bundle belonged to the same application as the Regulation 7 application. A compliant empty bundle could be supplied without a typed join to the application identity. The missing join was an end-to-end information-flow defect, not a new statutory privacy restriction.

## Lean change

`DomesticViolence/RegulationSemantics.lean` adds:
- `Regulation7Form6AInformationFlow`, carrying the versioned application, office-use application identity, respondent-service application identity, office-use record and respondent-service bundle;
- `Regulation7Form6AInformationFlowCompliant`, which applies the R.5966 flow conditions from 7 March 2025, ties both records to the same application identity, requires the correct destination classes and composes the existing bundle-compliance predicates;
- `regulation7_form6a_flow_uses_same_application_identity`;
- `regulation7_form6a_flow_excludes_fields_from_respondent_service`;
- `regulation7_form6a_flow_requires_office_use_destination`;
- negative theorems rejecting a substituted respondent-service application identity and any non-empty respondent-service Form 6A field list.

The existing Regulation 7 version predicate remains the legal source of the effective-date condition. The new structure links the modelled information records; it does not claim that the production ICMS/service-bundle implementation has been audited or tested.

## Regression coverage

`DomesticViolence/Verification.lean` adds:
- a concrete post-R.5966 positive flow with one application identity across the application, office-use record and respondent bundle;
- an office-use record containing prescribed Form 6A field kinds and an empty respondent-service bundle;
- a negative substituted-application identity regression;
- a negative non-empty respondent-service bundle regression;
- a projection showing that every compliant post-R.5966 flow has an empty respondent bundle and both records retain the application identity.

The model deliberately does not impose the Form 6A non-service rule retrospectively before 7 March 2025.

## Verification and repair history

The first implementation exposed incorrect Lean conjunction projections in the proof layer. CI failures were inspected and the projections repaired; no failed build was treated as success. The exact-head full CI run for the final code head is pending and must be recorded below before this increment is considered verified.

- Verified code head: `03344c1420eef205dd5e69aebd0214f53758d00a`
- Exact-head full CI: [run 51479331611](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51479331611) — **success**.
- Checks passed: pinned Lean toolchain, patch whitespace, admitted-proof/proof-hole scan, Lake workspace resolution, full aggregate Lean build and executable model inventory.
- The failed intermediate runs are retained in Actions history: initial proof-projection errors and then a missing `norm_num` tactic/unsynthesised `Decidable` in the concrete regression. The final proof explicitly unfolds the predicates with `simp`; the successful run is exact-head and supersedes those failures.

## Remaining Form 6A work

This increment closes the missing typed same-application flow join only. It does not close the wider Form 6A/D4 work:
- exact required/optional and conditional-field semantics remain to be established from the instrument without guessing;
- the 53-field inventory's data types and source-page locators need complete field-level validation;
- the actual capture/storage/ICMS and respondent service-bundle assembly path still needs integration testing;
- the underlying official source and current implementation must be reconciled at the actual field level;
- independent South African legal review remains outstanding.

Do not mark R.5966 or AR-089 fully complete on the strength of this model alone.