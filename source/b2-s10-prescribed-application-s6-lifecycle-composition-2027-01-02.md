# Batch 16B/16C/16E — Section 10 prescribed application evidence joined to the s 6 lifecycle

**Date:** 2 January 2027  
**Provision:** DVA s 10(1)(a), with downstream s 10(2) decision and s 10(3) clerk-notice routes  
**Modules:** `DVAActOnly/Section10Section6LifecycleJoin.lean`, `DVAActOnly/Section9To13PrescribedLink.lean`, `DomesticViolenceActCore.lean`

## Finding

The model already had a standalone typed prescribed-use consumer, `DVASection10ApplicationPrescribedLinked`, which binds s 10(1)(a) prescribed-manner evidence to the application-notice event and protection-order matter. Separately, the s 10/s 6 lifecycle compositions joined application, court, parties and final-order identity through the variation-application, court-decision and clerk-notice paths.

Those compositions did not require the typed prescribed-use record to contain the exact same application facts as the application joined to the s 6 lifecycle. Consequently, the source-use record could be detached from the application used by the decision and subsequent notice lifecycle.

## Correction

Added three composition wrappers:

- `DVASection10Section6VariationApplicationPrescribedLifecycleFacts`
- `DVASection10Section6CourtDecisionPrescribedLifecycleFacts`
- `DVASection10Section6ClerkNoticePrescribedLifecycleFacts`

Each requires:
1. the existing s 6/s 10 lifecycle predicate;
2. a compliant `DVASection10ApplicationPrescribedLinkFacts`; and
3. exact equality between the prescribed-link application's facts and the application facts used by the corresponding lifecycle, decision or clerk-notice record.

Added extraction theorems proving that the prescribed evidence's use-site, event identity and protection-order matter identity resolve to the same s 10 application and s 6 final-order lifecycle. Added detached-application rejection theorems. Added active-core projections for the application, decision and notice routes.

The existing lifecycle predicates and their established theorem projections remain unchanged. The wrappers do not add an application duty, alter s 10(2)'s discretion or make the s 10(3) notice duty unconditional.

## Implementation commits

- `2bb4b3d2bd3dd30afa5695904bf8e8f21be1a18a` — add prescribed-application/s 6 lifecycle wrappers.
- `1ffd997ac56afb607564e3f887a8bb78cb8164bb` — expose the new joins in the active core.
- `f9540d9a95b9c99772de9184be882c4adf7eae7e` — replace brittle substitution proofs with explicit application-identity transport.
- `9b50047b7b4d4fb328956f2b57f70f31d30d54a5` — correct nested conjunction projections for court-decision and clerk-notice order identities.

## Verification status

The first exact-head run [53214807037](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53214807037) exposed three invalid projections from the prescribed-evidence theorem's nested conjunction; the full formalisation build passed, but the executable model inventory failed. The projections were corrected in `87ab7d632111c304f2e38a7ecfd94b40915b7ec4`. Exact-head full CI then passed at `87ab7d632111c304f2e38a7ecfd94b40915b7ec4` ([workflow 53215006925](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53215006925)): DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory. **U-225 is accepted** for this bounded prescribed-application composition.

## Remaining scope

This is a bounded s 10 prescribed-evidence composition correction. It does not close global Batch 16A–16F, U-157 substantive reverse traceability, the documented statutory interpretation/commencement holds, or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
