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
- `05be963a` — first correction of the immediate-service proof inputs; full formalisation build passed, but executable model inventory exposed tuple projection and dependent-rewrite proof defects (workflow [53238792736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53238792736)).
- `b3fc9b94` — extended the original lifecycle extraction to account for the four appended conjuncts; full build passed, but the executable inventory exposed dependent-elimination failures (workflow [53238792736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53238792736)).
- `d7f65b9f297a1139c745af464a81605ca0055cd5` — replaced dependent elimination with explicit equality rewriting for both document paths. The initial tuple-projection failure at [53238547344](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53238547344) and dependent-elimination failure at [53238792736](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53238792736) are retained as repair history. Corrected exact-head full CI [53238935125](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53238935125) passed every gate: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory. **U-242 is ACCEPTED** for this bounded s 6(5)(b)/s 13(1)(a) prescribed-evidence composition.

## Remaining scope

U-242 closes only this s 6(5)(b)/s 13(1)(a) prescribed-evidence gap. It does not close global Batch 16A–16F, A5/U-157, source/version and commencement holds, U-177's independent legal interpretation, or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
