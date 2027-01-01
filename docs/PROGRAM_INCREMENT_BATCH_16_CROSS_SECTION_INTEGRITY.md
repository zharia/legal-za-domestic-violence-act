# Program Increment — Batch 16: Cross-section semantic integrity and vacuity review

**Status:** Active  
**Date:** 1 January 2027  
**Predecessor:** Batch 15 section 1 source hierarchy accepted at `2930621000a5ae708a8dfe12ed1b10a6c4043e5e` ([53112271359](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53112271359)).  
**Target:** Current DVA-only core and accepted source-unit mappings.

## Objective

Test whether the individually accepted provision models compose correctly across the Act. Find missing identity joins, vacuous or bypassable predicates, disconnected facts, stale duplicate definitions, temporal inconsistencies and active-core reachability gaps. Fix demonstrable defects with positive, negative and boundary regressions.

## Work packages

### 16A — actor and protected-person continuity
Audit complainant, respondent, child, related person, third-party actor, functionary, police member, clerk, sheriff and designated-person identities across the definitions and their operative consumers. Verify that evidence refers to the same person and same statutory role at each hand-off.

### 16B — order, court and proceeding continuity
Audit application, interim/final protection order, order term, variation, warrant, seizure order, appeal/review and court identity across ss 4–17. Ensure order-specific requirements cannot be satisfied by facts from a different order or court.

### 16C — incident, communication and evidence continuity
Audit incident, report, suspicion, communication, electronic channel, disclosure, provider, affidavit, hearing record, service event, notification and repository identities across ss 2–8 and s 17. Verify temporal order and event/document correlation.

### 16D — statutory alternatives and conditionality
Review all alternative routes, discretionary powers, conditional duties, mandatory duties, exceptions, no-action branches and negative conditions. Reject both over-constraining and under-constraining the enacted text.

### 16E — semantic-vacuity and unused facts
Identify propositions that are tautological, unused facts, fixture-only gateways, predicates that omit named statutory conjuncts, unused modules, disconnected core imports and duplicate local definitions. Treat external qualifications as opaque only where the Act actually incorporates external law or evidence.

### 16F — correction and acceptance
For every confirmed defect, update the model, active-core projection, regression suite, source matrix and unresolved-issue disposition. Run exact-head full CI after each bounded code batch.

## Known interpretive boundaries

- U-083 (s 1 close relationship) remains a legal interpretation issue: whether all five criteria, a relevant subset or alternative considerations are required. Do not change the provisional non-empty-subset predicate without independent legal interpretation.
- U-096 (s 18(1) trailing authorisation proviso) remains a legal interpretation issue. Preserve the broader provisional model and source placement; do not change it without independent legal interpretation.
- Commencement dates not established by the permitted Act texts remain unresolved. This batch does not add proclamation-derived dates.
- A1 source currency/effective-interval reconciliation is a separate but linked programme gate.

## Acceptance checklist

- [ ] Actor/protected-person identity continuity reviewed across all mapped consumers.
- [ ] Order/court/proceeding identity continuity reviewed across cross-section compositions.
- [ ] Incident/communication/document/service/notification identity and chronology reviewed.
- [ ] Alternatives, conditions, exceptions and discretion reviewed for under/over-constraint.
- [ ] Semantic-vacuity, unused facts, duplicate definitions and active-core reachability reviewed.
- [ ] Every confirmed defect corrected with source-backed tests and active-core exposure.
- [ ] Exact-head full CI passes.
- [ ] U-083/U-096 and commencement/source holds remain explicit unless independently resolved.


## Execution record — Batch 16B focused s 8 warrant lifecycle join (1 January 2027)

**Finding:** `DVASection8WarrantLifecycleCompliant` already expressed the intended s 8(1) authorisation / s 8(2) duration join, but had no positive or negative regression and no active-core projection. The component predicates were tested independently; the cross-subsection composition itself was therefore not verified.

**Correction:** Added `dva_s8_1_2_lifecycle_binds_order_and_warrant`, a positive lifecycle fixture, and negative regressions for (i) a different protection-order identity and (ii) a different warrant identity. The active `DomesticViolenceActCore.lean` now exposes `act_only_core_s8_1_2_warrant_lifecycle_uses_same_order_and_warrant`.

**Exact-head verification:** pending at code head `048e2539364019e5c95a075045ef044a963b42e3`; do not mark this work accepted until the complete workflow, including the full Lean build and executable model inventory, succeeds.

**Batch 16 status:** focused s 8(1)–(2) order/warrant continuity correction implemented; 16A actor continuity, the remainder of 16B, 16C chronology/evidence, 16D statutory alternatives, 16E semantic-vacuity/unused-fact review and 16F global correction/acceptance remain open. U-083 and U-096 remain interpretation holds.


## U-158 verification — CLOSED (1 January 2027)

Exact-head full CI passed at `048e2539364019e5c95a075045ef044a963b42e3`: [workflow 53115353201](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53115353201). The DVA-only import boundary, pinned Lean build, proof-hole scan, whitespace checks, complete Lean build and executable model inventory all succeeded. The s 8(1)–(2) same-order/same-warrant composition sub-gate is accepted. Batch 16 remains active for all other cross-section audits.
