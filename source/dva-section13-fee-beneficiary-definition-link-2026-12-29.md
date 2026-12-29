# Stage 1 / A5 — DVA section 13(2) fee-beneficiary definition link

**Date:** 29 December 2026  
**Source:** DVA Act 116/1998 s 13(2), retained by Act 14/2021 s 19; permitted DVA source corpus only.  
**Status:** implementation committed; exact-head CI pending.

## Source proposition

Section 13(2) requires the regulations under s 19 to provide for State financial assistance with service fees for a complainant or respondent who lacks means to pay fees for a service under the Act. Both beneficiary terms are DVA-defined terms in s 1(1). The DVA text does not supply an external means test, prescribed threshold or individual payment procedure; those matters remain outside scope.

## Existing coverage and identified gap

The existing `DVASection13ServiceFeeAssistanceCompliant` predicate already consumes the DVA s 1 complainant predicate and binds the complainant beneficiary to the same complainant identity. Its respondent branch bound the beneficiary identity to a supplied respondent identity but did not require the DVA s 1 respondent definition.

The new `DVAActOnly/Section13FeeBeneficiaryDefinitionLink.lean` adds `DVASection13FeeBeneficiaryDefinitionLinkedCompliant`. For the respondent branch it requires a qualifying `DVASection1RespondentComplainantDefinitionLinkFacts`, including the DVA-defined respondent, linked complainant, same respondent identity and same complainant identity. The complainant branch continues to use the existing DVA complainant definition and same-person link.

The module is imported by `DomesticViolenceActCore.lean`.

## Regression evidence

- Positive respondent fee beneficiary with a qualifying DVA respondent/complainant link.
- Negative beneficiary-identity mismatch.
- Negative missing respondent-definition link.

The existing scheme-level duty continues to cover both complainant and respondent beneficiary classes. No external means test, regulation or administrative payment process is modelled.

## Acceptance

Not accepted until exact-head full CI passes, including the DVA-only import boundary, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
