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
