# Program Increment — Batch 6 (AR-051–AR-060)

**Status:** Active  
**Date:** 1 January 2027  
**Repository:** `zharia/legal-za-domestic-violence-act`  
**Predecessor:** Batch 5 AR-041–AR-050 accepted at exact-head full CI `ffe3859e213b823b08725728320383af0891ca01`.

## Objective

Complete the next ten current-Act rule rows with nested-unit source/version reconciliation, semantic proof and regression coverage, active-core composition, reverse traceability and exact-head full CI. Resolve discovered model gaps rather than merely recording them.

## Scope

| AR row | Current Act scope | Principal model areas |
|---|---|---|
| AR-051 | s 7(1)(c), (3)–(4) | Shared residence, rent/mortgage relief and emergency monetary relief |
| AR-052 | s 7(4A) | Substance-abuse enquiry, appearance/warrant/report/record routes |
| AR-053 | s 7(5)–(6) | Protected address, safety direction and child-contact safeguards |
| AR-054 | s 7(7) | Other remedies and limited-period order duty |
| AR-055 | s 8(1)–(2) | Warrant authorisation, status and termination |
| AR-056 | s 8(3) | Further warrant and affidavit identity |
| AR-057 | s 8(4) | SAPS member breach-response, arrest/notice, forwarding and handover |
| AR-058 | s 8(5)–(6) | Harm assessment, notice and complainant charge-right explanation |
| AR-059 | s 9(1) | Mandatory weapon-seizure order and statutory grounds |
| AR-060 | s 9(2)–(3) | Retention, referral, marking, custody, return and forfeiture |

**Nested-source denominator:** 49 rows in the source-unit register: 13 s 7(3)–(7) units, 22 s 8 rows including the s 8 component heading, and 14 s 9(1)–(3) units. The s 7 component heading and s 9(4) are outside this batch; do not include them in the denominator.

## Work packages

1. **Source/version reconciliation**
   - Reconcile every included canonical source-unit ID to the consolidated current Act and permitted primary Gazette sources.
   - Retain the s 7(4) original-Act text-version anchor; Act 14/2021 s 13 did not substitute it.
   - Preserve s 7(4A) and s 8/s 9 amendment operations and effective intervals.
   - Keep unresolved section 1 court/weapon definition intervals explicit; do not silently select an operative definition.
2. **Semantic review**
   - s 7(3): both parties' financial needs must be considered; distinguish rent and mortgage relief and bind payment to the proper recipient/property.
   - s 7(4): bind emergency monetary relief to a DVA-qualified court, the same order and court, and enacted application/evidence predicates.
   - s 7(4A): preserve appearance order, warrant, report, contextual report use and hearing-record production as distinct branches.
   - s 7(5)–(6): distinguish protected-person identity, address omission, safety direction, child address and child-contact safeguards; retain the best-interests boundary.
   - s 7(7): distinguish the prohibited refusal ground from the mandatory limited-period duty when its opinion trigger is met.
   - s 8: bind all warrant lifecycle, service, arrest/notice, harm assessment, forwarding and charge-rights events to the same warrant, protection order, member, complainant and clerk as applicable.
   - s 9(1)–(3): distinguish weapon classes, statutory grounds, threat targets, best-interests subjects, affidavit facts, retention/referral, custody, return conditions and forfeiture; bind all actions to the same weapon, order and qualifying court.
3. **Model/test completion**
   - For every semantic gap, add positive, negative and boundary regressions; reject identity substitutions, omitted mandatory steps and invalid alternative routes.
   - Test each separately enumerated factor/ground/recipient and each termination/return route, not only one representative happy path.
   - Keep discretionary powers distinct from mandatory duties.
4. **Reverse traceability and core integration**
   - Map every source unit to active module, predicate, theorem/regression and back.
   - Confirm every module is reachable from `DomesticViolenceActCore.lean`.
5. **Verification and acceptance**
   - Run exact-head full CI: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, complete formalisation build and executable model inventory.
   - Update this PI, nested-unit review, 93-row crosswalk, aggregate plan, unresolved issues, completion progress and checklist.

## Known boundaries / no false closure

- The s 7(4) text is from the original Act; do not attribute it to the 2021 substitution.
- Section 1 definition intervals for court, weapon and related terms remain subject to source/commencement holds.
- No legal outcome is inferred from a model predicate; the project is a formalisation, not legal advice or a substitute for judicial/legal interpretation.
- Whole-Act 720-row semantic/reverse-traceability acceptance and independent South African legal review remain separate gates.

## Acceptance checklist

- [ ] 49/49 nested source rows reconciled and mapped.
- [ ] Every row linked to active-core predicate and proof/regression evidence.
- [ ] All identified semantic gaps resolved or explicitly held with source-backed disposition.
- [ ] Positive, negative and boundary regressions pass.
- [ ] Reverse traceability and active-core import reachability complete.
- [ ] Exact-head full CI passes, including executable model inventory.
- [ ] All project status documents and remaining-work matrix updated.
