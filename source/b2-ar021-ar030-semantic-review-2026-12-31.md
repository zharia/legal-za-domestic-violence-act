# Whole-Act semantic review — AR-021 to AR-030

**Date:** 31 December 2026  
**Batch:** 3 of the 93-rule semantic review.  
**Status:** IMPLEMENTATION CORRECTIONS VERIFIED — exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed; full batch semantic acceptance remains open.  
**Primary source:** current consolidated transcription, `source/domestic-violence-act-116-of-1998.md`, ss 4A(7)–(12), 5(1)–(9), 5A(1)–(3), and 17(2).  
**Active implementation boundary:** `DVAActOnly/` and `DomesticViolenceActCore.lean`. Legacy `DomesticViolence/` modules are not evidence that an active DVA-only predicate is complete.

## Review method

Each rule is reviewed against the current Act for actor/recipient, trigger, mandatory versus discretionary language, temporal condition, matter/person/event identity, source-defined cross-references, positive/negative/boundary regressions and reverse traceability. A compiled module is not by itself semantic acceptance. No external statute's detailed definition or procedure is imported where the DVA uses an opaque cross-reference.

## Rule-by-rule disposition

| Rule | Current Act provision | Review disposition |
|---|---|---|
| AR-021 | s 4A(7),(10) | The s 4A(7) direction preserves its three alternative action classes and requires at least one selected action (U-125); the member is bound to the station commander named in the direction (U-128). Section 4A(10) applies only to visit/entry directions, not electronic contact, and execution manner is conditional on execution. U-133 adds a positive execution-event identity when execution actually occurs. Exact-head CI for the combined correction is pending. |
| AR-022 | s 4A(8),(9),(11) | Both s 4A(8) recipients must be served in prescribed manner; distinct service events are not required (U-126). Annexure non-disclosure is unconditional, and an identified Annexure must be attached (U-127). Section 4A(9) notification/forwarding duties remain separately triggered, but the Act does not require separate event identities (U-131). The s 4A(11) expiry report requires prescribed information, clerk filing, expiry timing and prescribed manner; the delegate route is now identity-bound to the station commander named in the direction, with positive delegation and report identities (U-132). Exact-head CI pending. |
| AR-023 | s 4A(12) | The National Commissioner, in consultation with the DVA-defined Director-General, issues national instructions under the express s 18(3) cross-reference as may be necessary to give effect to s 4A by SAPS. The model keeps necessity explicit, requires consultation and issuance where necessary, and links any issued instruction to the s 18(3) issuance record. Contents remain opaque. Nested source and exact-head CI acceptance remain open. |
| AR-024 | s 5(1),(1A) | Section 5(1) prompt consideration is mandatory on receipt and is now bound to a qualifying current DVA court and the same considering-court identity. Section 5(1A) remains discretionary (“may cause”) and preserves the separate Family Advocate and designated-social-worker routes, DVA-child definition, same child and same court. Both active investigation routes now require a current s 1 DVA court. Positive and negative court qualification cases are included; exact-head CI pending. |
| AR-025 | s 5(2) | The three cumulative statutory thresholds remain: prima facie evidence of domestic violence, harm suffered or that may be suffered by the complainant as a result, and immediate necessity to protect against harm. The application court is now required to qualify under the current s 1 DVA court definition and is identity-bound. If the duty applies, compliance requires an issued interim order in prescribed form with a positive order identity (U-135). Exact-head CI pending. |
| AR-026 | s 5(3),(4),(7)–(8) | The active capture lifecycle keeps interim-order notification/capture, no-order return notice, service returns, forwarding of order/warrant copies and repository capture as distinct linked events. A changed s 5(2) compliance consequence has been propagated to this consumer; its exact-head build and executable inventory remain pending. |
| AR-027 | s 5(5) | The ordinary return date remains not less than ten days after service; the anticipated-date route remains distinct and requires at least 24 hours' written notice and capture. Verify all temporal boundary cases and exact-head CI before acceptance. |
| AR-028 | s 5(6),(9) | Interim-order effect remains tied to service of the existence and content of the same order on the respondent; duration remains until competent setting aside. Verify that the strengthened s 5(2) prescribed-form/order-identity conditions propagate through every effect and capture consumer. |
| AR-029 | s 5A(1) | The active DVA-only subpoena gateway requires a DVA-defined court, same court identity, DVA proceedings, prescribed manner, essential person/material evidence, actual issuance and positive subpoena/proceeding/person identities. Prescribed-manner evidence binds to the same subpoena event. U-130 records the active-core migration; exact-head CI pending. |
| AR-030 | s 5A(2)–(3); s 17(2) | The active warning route requires an actual judicial warning, DVA-defined court, same court/proceeding/person/warning event, presence and non-subpoenaed-witness status. The offence binds the failure to the same person and process event; all four statutory failure routes remain. Material production failure additionally requires a subpoena and same specified-material identity and cannot be established on a warning-only route. The active s 17(2) interface consumes this predicate. U-130 exact-head CI pending. |

## Corrections registered in this batch

- **U-125 — s 4A(7):** reject empty monitoring-action selections while retaining the statutory ability to select any one or more action classes.
- **U-126 — s 4A(8):** remove the unsupported requirement that service on the two recipients occur in distinct events.
- **U-127 — s 4A(8):** make Annexure non-disclosure unconditional, even if an Annexure identity is absent.
- **U-128 — s 4A(7):** bind the commanded member's commanding-officer identity to the station commander named in the direction.
- **U-129 — s 4A(5)–(6):** preserve discretionary additional evidence; do not make it a mandatory condition of s 4A(6) issuance.
- **U-130 — s 5A(1)–(3):** repair the active DVA-only subpoena/warning/process/person/material identity model; legacy U-100–U-102 implementations do not close this active scope.
- **U-131 — s 4A(9)(a):** allow notification/forwarding duties to share an event identity where the Act does not require separate events.
- **U-132 — s 4A(11):** bind the expiry-report delegate to the station commander named in the s 4A(7) direction and require positive report/delegation identities.
- **U-133 — s 4A(10):** require a positive execution-event identity when execution actually occurs.
- **U-134 — s 5(1),(1A),(2):** require the current DVA-defined court in active consideration, child-investigation and interim-order predicates.
- **U-135 — s 5(2):** require prescribed form and positive order identity for an issued interim order; the form field no longer defaults to true.

## Verification state and acceptance gate

The earlier s 4A action-selection/service-event code had successful integrated checkpoints. The subsequent U-127–U-135 corrections and current s 5 court/order changes are now included in exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114), which passed every stage including executable model inventory. Intervening failures exposed proof projection errors, missing fixture fields and unexpanded court qualification goals; these were corrected before the passing run.

Implementation/CI verification is complete. The batch may be accepted only after the full nested-unit source/semantic review and reverse traceability are complete; the exact-head workflow gate has passed all stages:
1. DVA-only import boundary;
2. whitespace/patch validation;
3. prohibited proof and proof-hole scan;
4. pinned Lean/Lake resolution;
5. full formalisation build;
6. executable model inventory.

After CI, perform the remaining nested-unit review and update the reverse crosswalk for every changed model. Do not close AR-021–030 merely because the modules compile.

## Remaining work after this batch

- Finish exact-head CI and correct every failing stage, including dependent consumers of s 5(2).
- Review all s 4A(7)–(12) nested units, including conditional triggers, common-event identity boundaries, expiry and delegate attribution.
- Review all s 5(1)–(9) nested units and ensure prescribed form, court identity, service, return-date and repository capture remain joined end-to-end.
- Review s 5A(1)–(3) against the source and s 17(2) interface; ensure the four failure routes are not conflated.
- Complete reverse traceability for all changed rows and preserve explicit source/commencement/interpretation holds.
- **Batch 4:** AR-031–040 (s 5B directions, provider duties, removal orders and related court/host/disclosure links), then continue in ten-rule groups through AR-093.
