# Whole-Act semantic review — AR-021 to AR-030

**Date:** 31 December 2026  
**Batch:** 3 of the 93-rule semantic review.  
**Status:** ACCEPTED — 66/66 source-unit occurrences mapped with reverse traceability; seven s 4A units overlap Batch 2 and s 17(2) overlaps Batch 8; exact-head full CI [53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352) passed.  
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

## Historical remaining-work list (superseded by the acceptance record below)

- Finish exact-head CI and correct every failing stage, including dependent consumers of s 5(2).
- Review all s 4A(7)–(12) nested units, including conditional triggers, common-event identity boundaries, expiry and delegate attribution.
- Review all s 5(1)–(9) nested units and ensure prescribed form, court identity, service, return-date and repository capture remain joined end-to-end.
- Review s 5A(1)–(3) against the source and s 17(2) interface; ensure the four failure routes are not conflated.
- Complete reverse traceability for all changed rows and preserve explicit source/commencement/interpretation holds.
- **Batch 4:** AR-031–040 (s 5B directions, provider duties, removal orders and related court/host/disclosure links), then continue in ten-rule groups through AR-093.



## Batch 3 nested-unit acceptance matrix — 66 source-unit occurrences

| Canonical source-unit ID | Statutory unit | Active DVA-only module(s) | Predicate/theorem/regression evidence |
|---|---|---|---|
| `DVA:s-4a:L846:7` | s 4A(7) | `DVAActOnly.Section4A7MonitoringDirections`, `DVAActOnly.Section4A10Execution` | Monitoring action alternatives; same notice/member/parties/residence; s 4A(10) execution only when a visit/entry direction is executed; positive execution-event identity (U-133) |
| `DVA:s-4a:L851:a` | s 4A(7)(a) | `DVAActOnly.Section4A7MonitoringDirections`, `DVAActOnly.Section4A10Execution` | Monitoring action alternatives; same notice/member/parties/residence; s 4A(10) execution only when a visit/entry direction is executed; positive execution-event identity (U-133) |
| `DVA:s-4a:L855:b` | s 4A(7)(b) | `DVAActOnly.Section4A7MonitoringDirections`, `DVAActOnly.Section4A10Execution` | Monitoring action alternatives; same notice/member/parties/residence; s 4A(10) execution only when a visit/entry direction is executed; positive execution-event identity (U-133) |
| `DVA:s-4a:L858:c` | s 4A(7)(c) | `DVAActOnly.Section4A7MonitoringDirections`, `DVAActOnly.Section4A10Execution` | Monitoring action alternatives; same notice/member/parties/residence; s 4A(10) execution only when a visit/entry direction is executed; positive execution-event identity (U-133) |
| `DVA:s-4a:L860:i` | s 4A(7)(c)(i) | `DVAActOnly.Section4A7MonitoringDirections`, `DVAActOnly.Section4A10Execution` | Monitoring action alternatives; same notice/member/parties/residence; s 4A(10) execution only when a visit/entry direction is executed; positive execution-event identity (U-133) |
| `DVA:s-4a:L863:ii` | s 4A(7)(c)(ii) | `DVAActOnly.Section4A7MonitoringDirections`, `DVAActOnly.Section4A10Execution` | Monitoring action alternatives; same notice/member/parties/residence; s 4A(10) execution only when a visit/entry direction is executed; positive execution-event identity (U-133) |
| `DVA:s-4a:L867:8` | s 4A(8) | `DVAActOnly.Section4A8NoticeService` | Both recipients and Annexure confidentiality; no distinct-event requirement |
| `DVA:s-4a:L871:9` | s 4A(9) | `DVAActOnly.Section4APrescribedLink`, `DVAActOnly.Section4CaptureLifecycle` | Notification/forwarding events and captured application/notice/service returns; same clerk/repository; event identities may coincide (U-131) |
| `DVA:s-4a:L873:a` | s 4A(9)(a) | `DVAActOnly.Section4APrescribedLink`, `DVAActOnly.Section4CaptureLifecycle` | Notification/forwarding events and captured application/notice/service returns; same clerk/repository; event identities may coincide (U-131) |
| `DVA:s-4a:L875:i` | s 4A(9)(a)(i) | `DVAActOnly.Section4APrescribedLink`, `DVAActOnly.Section4CaptureLifecycle` | Notification/forwarding events and captured application/notice/service returns; same clerk/repository; event identities may coincide (U-131) |
| `DVA:s-4a:L877:ii` | s 4A(9)(a)(ii) | `DVAActOnly.Section4APrescribedLink`, `DVAActOnly.Section4CaptureLifecycle` | Notification/forwarding events and captured application/notice/service returns; same clerk/repository; event identities may coincide (U-131) |
| `DVA:s-4a:L881:iii` | s 4A(9)(a)(iii) | `DVAActOnly.Section4APrescribedLink`, `DVAActOnly.Section4CaptureLifecycle` | Notification/forwarding events and captured application/notice/service returns; same clerk/repository; event identities may coincide (U-131) |
| `DVA:s-4a:L883:b` | s 4A(9)(b) | `DVAActOnly.Section4APrescribedLink`, `DVAActOnly.Section4CaptureLifecycle` | Notification/forwarding events and captured application/notice/service returns; same clerk/repository; event identities may coincide (U-131) |
| `DVA:s-4a:L889:10` | s 4A(10) | `DVAActOnly.Section4A10Execution` | Visit/entry execution scope; prescribed manner and positive event identity conditional on execution |
| `DVA:s-4a:L892:11` | s 4A(11) | `DVAActOnly.Section4A11ExpiryReport`, `DVAActOnly.Section4CaptureLifecycle` | Expiry report, prescribed information/manner, clerk, station commander/delegate/report identity (U-132) |
| `DVA:s-4a:L896:12` | s 4A(12) | `DVAActOnly.Section4A12NationalInstructions`, `DVAActOnly.Section18SAPSAndReporting` | Necessity-conditioned national instructions, consultation with DVA-defined Director-General and s 18(3) issuance link |
| `DVA:component:s-5` | s 5 | `DVAActOnly.Section5And6ProtectionOrders`, `DVAActOnly.Section5CourtDefinitionLink` | Structural s 5 component |
| `DVA:s-5:L903:1` | s 5(1) | `DVAActOnly.Section5And6ProtectionOrders`, `DVAActOnly.Section5ChildInvestigation`, `DVAActOnly.Section5CourtDefinitionLink` | Prompt court consideration; discretionary Family Advocate/designated-social-worker child investigation; same DVA child and qualifying court (U-134) |
| `DVA:s-5:L908:1A` | s 5(1A) | `DVAActOnly.Section5And6ProtectionOrders`, `DVAActOnly.Section5ChildInvestigation`, `DVAActOnly.Section5CourtDefinitionLink` | Prompt court consideration; discretionary Family Advocate/designated-social-worker child investigation; same DVA child and qualifying court (U-134) |
| `DVA:s-5:L911:a` | s 5(1A)(a) | `DVAActOnly.Section5And6ProtectionOrders`, `DVAActOnly.Section5ChildInvestigation`, `DVAActOnly.Section5CourtDefinitionLink` | Prompt court consideration; discretionary Family Advocate/designated-social-worker child investigation; same DVA child and qualifying court (U-134) |
| `DVA:s-5:L916:b` | s 5(1A)(b) | `DVAActOnly.Section5And6ProtectionOrders`, `DVAActOnly.Section5ChildInvestigation`, `DVAActOnly.Section5CourtDefinitionLink` | Prompt court consideration; discretionary Family Advocate/designated-social-worker child investigation; same DVA child and qualifying court (U-134) |
| `DVA:s-5:L921:2` | s 5(2) | `DVAActOnly.Section5And6ProtectionOrders`, `DVAActOnly.Section5CourtDefinitionLink` | Cumulative prima facie DVA/harm/immediate-necessity thresholds; DVA court; prescribed-form issued interim order and positive identity (U-135) |
| `DVA:s-5:L923:a` | s 5(2)(a) | `DVAActOnly.Section5And6ProtectionOrders`, `DVAActOnly.Section5CourtDefinitionLink` | Cumulative prima facie DVA/harm/immediate-necessity thresholds; DVA court; prescribed-form issued interim order and positive identity (U-135) |
| `DVA:s-5:L925:i` | s 5(2)(a)(i) | `DVAActOnly.Section5And6ProtectionOrders`, `DVAActOnly.Section5CourtDefinitionLink` | Cumulative prima facie DVA/harm/immediate-necessity thresholds; DVA court; prescribed-form issued interim order and positive identity (U-135) |
| `DVA:s-5:L927:ii` | s 5(2)(a)(ii) | `DVAActOnly.Section5And6ProtectionOrders`, `DVAActOnly.Section5CourtDefinitionLink` | Cumulative prima facie DVA/harm/immediate-necessity thresholds; DVA court; prescribed-form issued interim order and positive identity (U-135) |
| `DVA:s-5:L930:b` | s 5(2)(b) | `DVAActOnly.Section5And6ProtectionOrders`, `DVAActOnly.Section5CourtDefinitionLink` | Cumulative prima facie DVA/harm/immediate-necessity thresholds; DVA court; prescribed-form issued interim order and positive identity (U-135) |
| `DVA:s-5:L937:3` | s 5(3) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L938:a` | s 5(3)(a) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L940:i` | s 5(3)(a)(i) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L943:ii` | s 5(3)(a)(ii) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L945:iii` | s 5(3)(a)(iii) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L950:b` | s 5(3)(b) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L953:c` | s 5(3)(c) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L955:i` | s 5(3)(c)(i) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L957:ii` | s 5(3)(c)(ii) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L959:4` | s 5(4) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L960:a` | s 5(4)(a) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L966:b` | s 5(4)(b) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L969:c` | s 5(4)(c) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L973:5` | s 5(5) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L974:a` | s 5(5)(a) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L980:b` | s 5(5)(b) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L982:6` | s 5(6) | `DVAActOnly.Section5And6ProtectionOrders` | Interim-order effect and duration/set-aside conditions; same served order identity |
| `DVA:s-5:L985:7` | s 5(7) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L988:a` | s 5(7)(a) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L990:b` | s 5(7)(b) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L992:c` | s 5(7)(c) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L994:i` | s 5(7)(c)(i) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L996:ii` | s 5(7)(c)(ii) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L1000:8` | s 5(8) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L1003:a` | s 5(8)(a) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L1005:b` | s 5(8)(b) | `DVAActOnly.Section5CaptureLifecycle`, `DVAActOnly.Section5And6ProtectionOrders` | Notification, capture, return notice, service returns, forwarding and repository lifecycle; same interim order; return-date boundaries |
| `DVA:s-5:L1009:9` | s 5(9) | `DVAActOnly.Section5And6ProtectionOrders` | Interim-order effect and duration/set-aside conditions; same served order identity |
| `DVA:component:s-5a` | s 5A | `DVAActOnly.Section5AWitness` | Structural s 5A component |
| `DVA:s-5a:L1016:1` | s 5A(1) | `DVAActOnly.Section5AWitness`, `DVAActOnly.Section5APrescribedLink`, `DVAActOnly.Court` | Subpoena gateway; DVA court/proceeding, essential person/material, prescribed manner and same event/person/court identities (U-130) |
| `DVA:s-5a:L1021:2` | s 5A(2) | `DVAActOnly.Section5AWitness` | Actual warning, same court/proceeding/person/warning event, attendance and non-subpoenaed-witness route |
| `DVA:s-5a:L1022:a` | s 5A(2)(a) | `DVAActOnly.Section5AWitness` | Actual warning, same court/proceeding/person/warning event, attendance and non-subpoenaed-witness route |
| `DVA:s-5a:L1025:b` | s 5A(2)(b) | `DVAActOnly.Section5AWitness` | Actual warning, same court/proceeding/person/warning event, attendance and non-subpoenaed-witness route |
| `DVA:s-5a:L1027:i` | s 5A(2)(b)(i) | `DVAActOnly.Section5AWitness` | Actual warning, same court/proceeding/person/warning event, attendance and non-subpoenaed-witness route |
| `DVA:s-5a:L1030:ii` | s 5A(2)(b)(ii) | `DVAActOnly.Section5AWitness` | Actual warning, same court/proceeding/person/warning event, attendance and non-subpoenaed-witness route |
| `DVA:s-5a:L1033:3` | s 5A(3) | `DVAActOnly.Section5AWitness`, `DVAActOnly.Offences` | Four distinct failure routes; production failure requires subpoena and same specified-material identity; s 17(2) interface |
| `DVA:s-5a:L1036:a` | s 5A(3)(a) | `DVAActOnly.Section5AWitness`, `DVAActOnly.Offences` | Four distinct failure routes; production failure requires subpoena and same specified-material identity; s 17(2) interface |
| `DVA:s-5a:L1038:b` | s 5A(3)(b) | `DVAActOnly.Section5AWitness`, `DVAActOnly.Offences` | Four distinct failure routes; production failure requires subpoena and same specified-material identity; s 17(2) interface |
| `DVA:s-5a:L1041:c` | s 5A(3)(c) | `DVAActOnly.Section5AWitness`, `DVAActOnly.Offences` | Four distinct failure routes; production failure requires subpoena and same specified-material identity; s 17(2) interface |
| `DVA:s-5a:L1043:d` | s 5A(3)(d) | `DVAActOnly.Section5AWitness`, `DVAActOnly.Offences` | Four distinct failure routes; production failure requires subpoena and same specified-material identity; s 17(2) interface |
| `DVA:s-17:L1908:2` |  | `DVAActOnly.Offences`, `DVAActOnly.Section5AWitness` | s 17(2) offence consumes exact s 5A(3) witness-offence facts; same person/process event and penalty |

### Reverse module-to-source map

- `DVAActOnly.Section4A7MonitoringDirections` / `Section4A10Execution`: s 4A(7), (10); at least one action class, identity-bound direction and conditional visit/entry execution.
- `DVAActOnly.Section4A8NoticeService`: s 4A(8); both recipients, unconditional Annexure confidentiality and no distinct-event requirement.
- `DVAActOnly.Section4APrescribedLink` / `Section4CaptureLifecycle`: s 4A(9); notifications, forwarding, application/notice/service-return capture and same clerk/repository.
- `DVAActOnly.Section4A11ExpiryReport`: s 4A(11); expired notice, prescribed information/manner, clerk and delegate/report identity.
- `DVAActOnly.Section4A12NationalInstructions` / `Section18SAPSAndReporting`: s 4A(12); necessity-conditioned consultation and s 18(3) instruction issuance.
- `DVAActOnly.Section5And6ProtectionOrders`, `Section5ChildInvestigation`, `Section5CourtDefinitionLink`, `Section5CaptureLifecycle`: s 5(1)–(9); court, child, interim-order threshold, notification/capture, return dates, service and duration.
- `DVAActOnly.Section5AWitness`, `Section5APrescribedLink`, `Section5BDirectionAndInformationPrescribedLink`, `Court`: s 5A(1)–(3); subpoena/warning, prescribed manner, person/material/process identity and four failure routes.
- `DVAActOnly.Offences`: s 17(2) interface; exact s 5A(3) witness-offence facts and penalty.

### Overlap and source/version boundaries

Seven s 4A(7)–(8) IDs overlap Batch 2; s 17(2) also appears in Batch 8. These are shared edges in the AR-to-source graph and do not inflate the 693 unique nested-unit denominator. Act 14/2021 s 28(1) commencement holds, delegated forms and external court-process content remain explicit.

**66/66 source-unit occurrences are mapped** to active DVA-only modules and predicate/test evidence; all modules are imported by the active core. **Batch 3 AR-021–AR-030 is accepted** for nested-unit source/model/test mapping and reverse traceability. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)). U-076 remains held.


## Final acceptance — Batch 3 (1 January 2027)

Batch 3 AR-021–AR-030 is accepted for 66 source-unit occurrences: 16 s 4A(7)–(12), 37 s 5, 12 s 5A and one s 17(2) unit. Seven s 4A(7)–(8) units overlap Batch 2; s 17(2) overlaps Batch 8. These are shared AR-to-source graph edges, not duplicate rows in the 693-unit register. Every unit is mapped to active DVA-only modules and predicate/test evidence; the reverse map is recorded above. All mapped modules are reachable from the active core. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([53110222352](https://github.com/zharia/legal-za-domestic-violence-act)).

Global A5, 720-row/693-unit reverse traceability, A1 source-currency/visual review, interpretation/commencement holds and independent South African legal review remain open.