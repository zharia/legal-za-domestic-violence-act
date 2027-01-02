# U-242 — Section 13 prescribed-manner evidence for Section 6 complainant-side copy and warrant service

**Date:** 2 January 2027  
**Provisions:** DVA ss 6(5)(b), 13(1)(a)  
**Modules:** `DVAActOnly/Section13Section6LifecycleJoin.lean`, `DomesticViolenceActCore.lean`

## Finding

U-235 joined ordinary s 13(1)(a) service of the s 6(5)(b) certified final-order copy and original warrant to the correct complainant, final-order lifecycle, service event and effective actor. Its service records were only represented as `DVASection13AffectedRecipientFacts`. That predicate carries the operational `serviceInPrescribedManner` proposition, but U-235 did not join the typed s 1 prescribed-use evidence required by the existing `DVASection13OrdinaryServicePrescribedLinked` wrapper.

The omission was asymmetric: U-239/U-240 and U-241 already compose prescribed-manner evidence into their ordinary-service joins. The complainant-side s 6(5)(b) pair therefore lacked the same evidence-level assurance.

## Correction

Extended `DVASection13Section6ComplainantOrdinaryServiceLifecycleFacts` with separate prescribed-link records for the certified copy and original warrant.

The compliance predicate now requires, for each document:
- a compliant s 13(1)(a) affected-recipient service record;
- a compliant `DVASection13OrdinaryServicePrescribedLinked` record;
- exact equality between that prescribed-link record's service facts and the corresponding lifecycle service facts;
- the existing s 6(5)(b) document, complainant, event, effective-actor and actor-route continuity.

Added extraction theorems requiring the typed prescribed-use evidence, when immediate service is effected, to use `.section13OrdinaryServiceManner` and to identify the exact service event and document. Added negative theorems rejecting detached prescribed-link facts for either the certified copy or warrant.

The active DVA-only core now exposes both prescribed evidence bindings. The change does not alter U-177's unresolved interpretation of whether the same natural person must serve both respondent and complainant; it consumes the effective actor already selected by the s 6 lifecycle.

## Verification

Code commits:
- `2dce34dc` — add separate typed prescribed-link records and lifecycle bindings.
- `d190bf3c` — expose the prescribed-manner evidence extraction in the active core.
- `05be963a` — correct the immediate-service proof inputs to the prescribed-link records.

Exact-head full CI is **pending** at the time of this record. Do not treat U-242 as accepted until the DVA-only import boundary, whitespace check, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory pass on the final code head.

## Remaining scope

U-242 closes only this s 6(5)(b)/s 13(1)(a) prescribed-evidence gap. It does not close global Batch 16A–16F, A5/U-157, source/version and commencement holds, U-177's independent legal interpretation, or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
