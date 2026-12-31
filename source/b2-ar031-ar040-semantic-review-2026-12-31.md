# Whole-Act semantic review — AR-031 to AR-040

**Date:** 31 December 2026  
**Batch:** 4 of the 93-rule semantic review.  
**Status:** Batch 4 AR-031–AR-040 ACCEPTED; U-136–U-140 implementation and exact-head executable verification complete. Batch 5 AR-041–AR-050 is active.  
**Primary source:** current consolidated transcription, `source/domestic-violence-act-116-of-1998.md`, ss 5B(1)–(11), 5B(12) and 5C(1)–(2).  
**Active implementation boundary:** `DVAActOnly/` and `DomesticViolenceActCore.lean`.

## Review method

Review each current-Act rule for actors, triggers, mandatory/discretionary wording, timing, recipient/provider/communication/order identities, conditional availability, cross-section definitions, source/version provenance, positive/negative/boundary regressions and reverse traceability. A module or helper existing in isolation is not enough: the core composition must consume the relevant constraint.

## Rule-by-rule disposition

| Rule | Current Act provision | Review disposition |
|---|---|---|
| AR-031 | s 5B(1)(a)–(b) | The court direction gateway and six categories of particulars remain distinct. The direction and furnished information are bound to the same communication, respondent provider/service and proceeding. The host/disclosure route uses the DVA s 5B(12) host definition and allows the hosting provider to differ from the disclosure provider. U-136 makes availability flags equivalent to the existence of non-empty information and rejects blank-only host clues. U-136 exact-head CI [53040324169](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53040324169) passed; nested-unit source/version and reverse-traceability review remains open. |
| AR-032 | s 5B(2)–(5) | Prescribed service and alternative service remain distinct; alternative service must be court-authorised and effected as specified. Provider response is within five ordinary court days after service; a further five ordinary court days is conditional on inability to comply in the initial period, an affidavit and a granted extension. Cancellation grounds remain the statutory alternatives, with the provider's own service/communication identity linked. Court decision and notice remain bound to the same application. Section 5B(5) affidavit information is linked to the same application, respondent, adjourned proceeding and court; consideration remains discretionary. Recheck every temporal boundary and the exact service-to-response event joins. |
| AR-033 | s 5B(6)(a), s 5B(12) | U-137: the removal target now requires positive protection/removal-order identities, binds the removal order to the same protection order and same qualifying DVA court, and requires an explicit immediate-removal/disablement instruction. The end-to-end provider/service/communication composition now consumes the prescribed-form/manner wrapper and binds it to the same removal order and issuing court. Verify that the challenge route and every core consumer use this strengthened target. |
| AR-034 | s 5B(6)(b)–(d) | The provider's challenge window remains 14 days after service of the removal order; consideration is as soon as reasonably possible, further evidence is discretionary and affidavit-based, and variation/setting aside is conditional on good cause. Notice of a variation/set-aside decision must be served on the provider in prescribed form and manner. Review whether the challenge decision and notification are bound to the same removal order and same court, including the no-challenge and late-challenge boundaries. |
| AR-035 | s 5B(7) | Respondent notification is due within 48 hours after the provider furnishes the directed information. The notification binds the provider, respondent, communication, direction reference number and issuing-court address to the same furnished information record. Recheck exact 48-hour boundary, identity mismatch and provider continuity in the end-to-end composition. |
| AR-036 | s 5B(8)–(9) | The provider register is assigned to the distinct DVA s 5B(8) Director-General office, includes every provider meeting the statutory ability predicate, and binds each entry to the provider identity. Tariff prescription retains the three statutory categories and DVA Minister/Gazette requirements. Recheck register completeness and tariff effective-date/source provenance. |
| AR-037 | s 5B(10) | U-138: a held ability-to-pay inquiry now requires a qualifying current DVA court and same-court identity. A State-refund direction now consumes the qualifying s 5B(10)(c) payment-order facts, binds positive payment-order identity to the refund reference, and binds the refund court to the inquiry court. Verify complainant liability, the full enumerated tariff-cost set, inquiry discretion, section 15/resource constraints and no-refund boundaries. |
| AR-038 | s 5B(11); s 17(3) | The four provider/employee failure routes remain distinct and map to the four s 17(3) consequences. Verify actor identity, offence trigger, same communication/order, and penalty route independently for service provider and employee; no penalty should be inferred from a different subsection's offence. |
| AR-039 | s 5C(1) | The court must establish whether relevant existing orders exist before interim/final order consideration. No-existing-order and existing-order branches must remain distinct; relevant orders are recorded on the court file. Same-court identity is required. |
| AR-040 | s 5C(2) | Pending applications involving the same parties must be handled jointly; role reversal must be recognised without conflating complainant/respondent identities. The model preserves the adjournment for a s 6 hearing and service/notice directions. U-140 makes validation of the other complainant/application conditional on an actual pending application; the no-pending branch no longer requires phantom second-application facts. Different-party cases remain outside the joint-handling trigger. |

## Corrections registered in this batch

- **U-136 — s 5B(1)(b)(iv)–(v):** availability flags now agree with the actual non-empty identifying information; blank-only host clues no longer satisfy the information requirement. Exact-head CI [53040324169](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53040324169) passed.
- **U-137 — s 5B(6)(a):** removal order now binds to the same protection order, requires positive order identities and explicitly directs immediate removal/disablement. End-to-end flow consumes prescribed form and manner, not merely a target predicate.
- **U-138 — s 5B(10)(b)–(d):** held cost inquiries require the current DVA court and same-court identity; State refund is bound to the same qualifying payment-order identity and inquiry court.
- **U-140 — s 5C(2):** second-application complainant/respondent qualification is conditional on an actual pending other application; the current application remains validated even when the other-application record is absent or invalid.
- **U-139 — s 5B(10)(a):** partially implemented with direction, complainant, directed-provider and communication identity continuity plus an actual-cost condition. Corrected the issue register's earlier unsupported claim that paragraph (a) contains a court-otherwise exception; paragraph (c)'s discretionary payment order is separate. Category-specific provider/event continuity for s 5B(7) and s 5B(6)(a), and exact-head CI, remain open.

## Verification and acceptance

U-136 passed exact-head full CI [53040324169](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53040324169). U-137 and U-138 passed exact-head full CI [53043008108](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53043008108) at `9dd67b7f4809280dd1221c6c94066c91f6fd9031`, including executable model inventory. U-139 remains open; do not treat AR-037 as accepted until category-specific cost-provider/event links are resolved and exact-head CI passes. U-140 is implemented and awaits exact-head full CI. The complete nested-unit review remains open.

Batch 4 acceptance requires one exact-head workflow run with all gates successful: DVA-only import boundary, whitespace validation, prohibited-proof scan, pinned Lean/Lake resolution, full formalisation build and executable model inventory. Then complete nested-unit source/semantic review and reverse crosswalk checks for AR-031–040.

## Remaining work after this batch

- Complete U-139 and any dependent AR-037 consumer corrections; then run exact-head full CI.
- Resolve U-139 by modelling incurred costs against the same complainant, direction, provider and communication lifecycle, without inventing a paragraph (a) exception.
- Verify U-140's conditional no-pending path and the s 5C combined consumer.
- Verify s 5B(6)(a) prescribed form/manner, immediate action, same protection order, same communication/provider and all challenge/variation consumers.
- Verify s 5B(10) complainant liability, tariff cost enumeration, ability inquiry, State payment order, section 15/resource conditions and same-order refund route.
- Complete the source/version and nested-unit audit for all of s 5B(1)–(11) and s 5C(1)–(2).
- Complete reverse traceability for each changed row and retain delegated-prescription/source/commencement limits.
- **Batch 5:** AR-041–050, beginning with s 5C(3) existing-order recording/non-contradiction/urgent override, then s 6 and s 6A continuation. Continue in ten-rule groups through AR-093.

## Verification addendum — 31 December 2026

The exact-head run at the supplied starting head, [53044215978](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53044215978), failed at executable model inventory. The full Lean build passed; the inventory failure was six unsolved fixture proofs in `Section5BProviderRegisterAndCosts.lean`, all arising from failure to simplify the cost fixture's shared direction-gateway projection. Commit `ccbdb9e2362049c279fc5c2ad9cd603753dcd702` adds a dedicated simp theorem for that fixture projection. Verification run [53044538631](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53044538631) is the exact-head run for the repair; its final conclusion must be successful before recording U-139/U-140 as verified.

This proof repair does not close U-139's substantive question. The s 5B(10)(a) cost categories must be traced separately to the triggering statutory event and actual incurring provider. In particular, do not assume that s 5B(7) respondent-notification costs or s 5B(6)(a) removal costs are necessarily incurred by the s 5B(1) directed provider or on the same communication event. If the source supports separate providers/events, represent them as separate typed identities and retain complainant/direction linkage where the Act supports it. No paragraph (a) court-otherwise exception is to be introduced.

**Batch 4 status remains IN PROGRESS.** U-136, U-137 and U-138 retain their previously recorded exact-head CI acceptance. U-139 remains partially implemented and semantically open; U-140 remains implemented but verification-pending. Nested-unit source/version, semantic and reverse-traceability review for AR-031–040 remains incomplete.

## U-139 category-specific source interpretation — 31 December 2026

The current s 5B(9)–(10) text resolves part of the provider question. The furnishing-information cost category under s 5B(9)(a) belongs to the provider directed under s 5B(1)(b). The respondent-notification category under s 5B(9)(b) belongs to the provider that furnished those particulars, because s 5B(7) imposes the notification duty on that provider after it provides the s 5B(1)(b) information; notification nevertheless has its own event identity. The removal/disablement category under s 5B(9)(c) belongs to the provider subject to the s 5B(6)(a) order. That provider may be a hosting provider distinct from the disclosure provider, so the removal-cost provider cannot be presumed identical to the s 5B(1)(b) directed provider.

The current single-provider/single-communication cost fixture is therefore insufficient for the complete category set. The model must record category-specific incurred-cost events; link furnishing and notification costs to the directed provider while preserving separate event identities; link removal costs to the provider, removal-order identity and communication actually targeted by the s 5B(6)(a) order; and avoid requiring all tariff categories to have been incurred in every case. U-139 remains open until those distinctions are implemented and tested.


## Verification addendum — 31 December 2026

The whole-core s 5C(2) theorem was corrected to carry the pending-second-application premise. This avoids deriving second-application respondent/complainant links when the statutory second application does not exist. Exact-head full CI [53045018152](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53045018152) passed.

U-139 has now been structurally refactored into category-specific incurred-cost events. The notification event consumes the s 5B(7) typed notification facts and provider identity; the removal event consumes the s 5B(6)(a) typed order target and its provider/order/communication identity. Category presence is now required to match actual incurrence, rather than requiring all three tariff categories universally. The current code head's workflow [53045931519](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53045931519) remains pending at the time of this note. The model still requires category-specific positive/negative tests and resolution of the removal-only direction and complainant/protection-order identity conditions. U-139 and Batch 4 remain open.


## U-139 verification addendum — 31 December 2026

The cost model now has category-specific positive/negative regressions, including a removal-only case using a host provider distinct from the s 5B(1)(b) directed provider. Removal-only costs do not require the s 5B(1)(b) direction gateway; they bind to the complainant identity attached to the protection order, the removal order, its provider and communication. Furnishing and respondent-notification costs remain linked to the directed provider but have distinct event identities. The finite tariff category set must match the categories actually incurred.

Exact-head full CI for this expanded model is queued at [53047132390](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047132390), head `bf5a7136f95cc6ed08b51aacedbd93262c0122dd`. U-139 remains open pending full CI and source/nested-unit/reverse-traceability acceptance. No legal-completeness claim is made.


## 31 December 2026 — latest U-139 proof-integration checkpoint

The current implementation factors the s 5B(1)(b)/s 5B(7) direction context into a separate predicate so it is required only when those cost categories are incurred. The s 5B(6)(a) removal-only branch instead binds the complainant identity carried by the protection-order target, the removal order, provider and communication. Positive/negative regressions cover furnishing-only, notification-only, removal-only with a distinct hosting provider, combined furnishing/notification with separate event identities, duplicate event identity, category exactness, and mismatched provider/direction/complainant/order/communication.

Latest code head: `64cf91cf60b0aee615b0849e524b8179b1965d6b`. Exact-head workflow [53047435029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047435029) is still in progress at the time of this update; do not treat the model as verified until the full inventory completes successfully. The next acceptance gate is full CI, followed by the outstanding source/semantic review, nested-unit reconciliation and reverse traceability. Batch 4 AR-031–040 remains open; Batch 5 AR-041–050 remains unstarted.


## 31 December 2026 — latest U-139 verification state

The category-specific cost implementation now uses a factored direction-context predicate. The s 5B(1)(b) direction gateway applies conditionally to furnishing and respondent-notification costs; removal-only costs are tied instead to the s 5B(6)(a) target and its protection-order complainant, removal-order, provider and communication identities. Separate incurred flags and event identities remain in force, and the tariff-category list must match the events actually incurred. Regressions cover the three individual categories, combined furnishing/notification, duplicate event identity, category exactness and provider/direction/complainant/order/communication mismatches.

Latest code head: `6f8e389c203053b78d67155487f6f8e270f46725`. Exact-head full CI [53047953665](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53047953665) has completed the Lean build and is still executing the model inventory at the time of this note. U-139 is not verification-accepted until the inventory and full workflow pass. Batch 4 AR-031–040 remains open; Batch 5 AR-041–050 remains unstarted. Source/nested-unit/reverse-traceability review remains an acceptance gate.


## U-139 — category-event implementation and exact-head verification CLOSED (1 January 2027)

The s 5B(10)(a) predicate now models the three s 5B(9) cost categories as separate incurred-cost events. Furnishing and respondent notification attach to the s 5B(1)(b) directed provider/direction but retain distinct event identities. Removal/disablement attaches to the provider actually named in the s 5B(6)(a) order, the protection-order complainant identity, the order identity and the targeted communication; the provider may be a hosting provider distinct from the disclosure provider. Removal-only costs do not require a s 5B(1)(b) direction. The finite tariff-category set is exact against the categories actually incurred.

Positive/negative regressions cover each category, the combined furnishing/notification path, a distinct hosting provider, duplicate event identity, no-cost and phantom-category cases, and provider/direction/complainant/order/communication mismatches. Exact-head full CI [53053096003] passed at `b252b8082901753f5733cf41b9065a567cf21f23`, including all gates and executable model inventory. **U-139 is closed for implementation and executable verification.** AR-037 still requires nested-unit source/version and reverse-traceability acceptance. Batch 4 remains open until that full review is complete; Batch 5 AR-041–050 remains gated.

## Remaining Batch 4 and whole-Act acceptance work

- Finish source/version reconciliation and rule-by-rule semantic review for every nested unit in ss 5B–5C(2), including actors, triggers, conditional branches, timing, provider/order/communication identities, cross-section consumers and delegated-prescription boundaries.
- Complete reverse traceability from each source row to model, theorem and regression, and back; Batch 4 is not accepted until the review is complete.
- Batch 5 AR-041–050 starts at s 5C(3) (existing-order recording, non-contradiction and urgent override), then s 6 and s 6A. Continue in ten-rule batches through AR-093.
- Whole-Act gates remain: 693 nested-unit reconciliation; 720-row source reverse traceability; 52-term section 1 definition-consumer audit; semantic-vacuity and cross-section integrity; commencement/interpretation holds; independent South African legal review.


## Batch 4 nested-unit acceptance (1 January 2027)

The complete 69-unit source-to-model/test matrix and reverse module-to-source map is recorded in `source/b2-ar031-ar040-nested-unit-review-2027-01-01.md`. It covers 64 s 5B register rows and s 5C(1)–(2), with s 5C(3) explicitly reserved for Batch 5. The core import graph was checked; the only transitive model module in the list is `Section5BDirectedParticulars`, reached through `Section5BProviderDuties`. Exact-head full CI passed on code head `b252b8082901753f5733cf41b9065a567cf21f23` and documentation head `c036bb6d11e954c744ece65f844a246ff81abf78`.

**Batch 4 is accepted.** Batch 5 AR-041–AR-050 is active and begins with s 5C(3), then s 6 and s 6A continuation. Whole-Act semantic/reverse-traceability acceptance for all 720 source rows and remaining nested units, the 52-term definition-consumer audit, semantic-vacuity/cross-section integrity, commencement/interpretation holds, independent South African legal review and AR-051–AR-093 remain open.
