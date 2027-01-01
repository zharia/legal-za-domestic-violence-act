# Program Increment — Batch 6 (AR-051–AR-060)

**Status:** Active  
**Date:** 1 January 2027  
**Repository:** `zharia/legal-za-domestic-violence-act`  
**Predecessor:** Batch 5 AR-041–AR-050 accepted.

## Objective

Complete source/version, semantic, nested-unit and reverse-traceability acceptance for the next ten AR rows, adding or correcting typed predicates and positive/negative/boundary regressions where the source review finds gaps. Exact-head full CI is mandatory.

## Scope

| AR rows | Current Act scope | Principal model areas |
|---|---|---|
| AR-051 | s 7(1)(c), s 7(3)–(4) | Shared-residence prohibition, housing/rent/mortgage payments, emergency monetary relief |
| AR-052 | s 7(4A) | Substance-abuse assessment, appearance order, warrant, report and hearing record |
| AR-053 | s 7(5)–(6) | Address omission/protection, safety direction, child-address non-disclosure and child contact |
| AR-054 | s 7(7) | Other-remedies refusal prohibition and limited-period order duty |
| AR-055 | s 8(1)–(2) | Warrant authorisation, status and termination lifecycle |
| AR-056 | s 8(3) | Further warrant trigger, identity and affidavit route |
| AR-057 | s 8(4) | Breach response, arrest/notice alternatives, grounds and immediate forwarding |
| AR-058 | s 8(5)–(6) | Harm-factor assessment, notice and charge-rights explanation |
| AR-059 | s 9(1) | Mandatory weapon-seizure order, grounds, targets and best interests |
| AR-060 | s 9(2)–(3) | Retention/referral, marking/custody, return, conditions and forfeiture |

**Nested-unit denominator:** 55 source units (s 7(1)(c), s 7(3)–(7), s 8(1)–(6), s 9(1)–(3)).

## Work packages

1. **Source/version reconciliation**
   - Reconcile all 55 canonical IDs against the current consolidated Act and permitted Gazette sources.
   - Preserve original-source anchors where later amendments did not substitute text (including s 7(4)).
   - Preserve source/version holds for the s 1 court definition and any other provision whose effective interval remains unresolved.
2. **Semantic review**
   - s 7(1)(c)/(3): same parties/shared residence; financial-needs consideration for both parties; distinguish rent from mortgage payments.
   - s 7(4): DVA-qualified court and same-order/court identity; do not substitute family-court-only qualification.
   - s 7(4A): appearance, warrant place/time, prosecutor report, contextual application and hearing-record obligations remain distinct.
   - s 7(5)–(6): address omission default/necessity exception, safety-direction identity, child-address non-disclosure and child-contact best interests.
   - s 7(7): other remedies do not justify refusal; limited-period order follows the statutory opinion trigger.
   - s 8: warrant authorisation/suspension, further warrant, arrest/notice alternative, all four harm factors, notice and conditional charge-rights explanation.
   - s 9: qualifying weapon, threat-target classes, best-interests subject classes, risk grounds, attribution/affidavit/employment override, same-order/court retention/return/forfeiture.
3. **Model/test completion**
   - Add any missing positive, negative and boundary tests identified by the source review.
   - Preserve all actor, order, court, weapon, police member, complainant/respondent, recipient and document identities.
   - Verify every conjunctive statutory requirement and every alternative statutory route independently.
4. **Reverse traceability and core integration**
   - Map each source unit to its active DVA-only module, predicate, theorem/regression and back.
   - Confirm every module is reachable in `DomesticViolenceActCore.lean`.
5. **Verification and acceptance**
   - Run full CI at the exact final code head, including DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory.
   - Update the aggregate plan, unresolved issues, checklist and source review.

## Known boundaries / no false closure

- The s 7(4) source anchor is the original Act text; Act 14/2021 s 13 did not substitute it. The s 1 court-definition text-version interval remains unresolved under the permitted source boundary.
- s 7(4A) external statute and substance-abuse assessment evidence are represented only to the DVA-defined extent; do not invent clinical or external-law requirements.
- s 8 and s 9 external actor/statutory references remain opaque where the project scope excludes their substantive law.
- s 9 firearm and weapon definitions remain linked through the DVA s 1 definition and dedicated weapon model; do not substitute a generic weapon category.
- Whole-Act 720-row semantic/reverse-traceability acceptance, the 52-term definition-consumer audit, semantic-vacuity/cross-section integrity, commencement/interpretation holds and independent South African legal review remain separate gates.

## Acceptance checklist

- [ ] 55/55 nested units source-verified and mapped.
- [ ] Every unit linked to an active-core predicate and regression evidence.
- [ ] Source/version and commencement intervals recorded without inference.
- [x] All identified semantic gaps resolved or explicitly held with source-backed disposition.
- [ ] Positive/negative/boundary regressions pass.
- [ ] Reverse traceability completed for all Batch 6 units.
- [ ] Exact-head full CI passes all gates.
- [ ] Documentation and remaining-work matrix updated.


## Nested-unit mapping checkpoint — 1 January 2027

The 55-unit Batch 6 source-to-model mapping is now recorded in `source/b2-ar051-ar060-nested-unit-review-2027-01-01.md`. It covers s 7(1)(c), s 7(3)–(7), s 8(1)–(6) and s 9(1)–(3). The mapping is assigned 55/55 units; source/version verification, predicate/test audit, reverse traceability and exact-head full CI remain open. This is a progress checkpoint, not batch acceptance.


## Source-unit inventory correction — 1 January 2027

The first denominator correction added the s 9 component heading but still omitted inserted s 7(4A) and its five child units. That intermediate count of 50 is superseded; the final reconciled denominator is 56, as detailed below.


## U-143 — s 9(1) relationship identity correction

The section 1 definition makes the domestic relationship one between complainant and respondent. The s 9(1)(a) threat-target and s 9(1)(b) best-interests subject branches previously accepted an opaque boolean for "person in the domestic relationship", permitting an unrelated identity. The model now binds each to the complainant identity and includes positive/negative identity regressions. Code commit `b69ddcca64507598df7409255f1b02159cb3a0e4`; CI pending. Batch 6 remains in progress.


## U-143 verification — closed

The s 9(1)(a) threat-target and s 9(1)(b) best-interests subject categories now bind the "person in the domestic relationship" to the complainant identity. Positive and negative identity regressions pass exact-head full CI at `0c8fab25f2a73052eeecb82feaf00c6e41fbf165` ([53056942230](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53056942230)). U-143 is closed for implementation and executable verification. Batch 6 remains active for full source/semantic/reverse-traceability acceptance of all 56 rows.


## U-144 — s 9(3) return/forfeiture state correction

A new semantic gap was found in the weapon lifecycle: the model allowed a weapon already returned to be forfeited to the State in the same state. Forfeiture now requires `¬ weaponReturned`; three positive forfeiture fixtures were corrected and a negative conflicting-state regression added. Code commit `e6029f08987ee5509ae728d74ef838c542167b9f`; exact-head full CI pending. AR-060 remains open pending verification.


## U-144 closure — exact-head CI passed

The s 9(3) weapon lifecycle now rejects simultaneous returned and forfeited state. The three positive forfeiture fixtures explicitly model a weapon not yet returned; the new negative conflict regression passes. Exact-head full CI passed at `e6029f08987ee5509ae728d74ef838c542167b9f` ([53057417927](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53057417927)). U-144 is closed for implementation/executable verification. Batch 6 remains in progress pending the complete 56-row semantic and reverse-traceability acceptance.


## Scope denominator correction — 1 January 2027

The earlier 50-row count omitted inserted s 7(4A) and its five child units, although AR-052 explicitly includes that subsection. The correct Batch 6 denominator is **56 rows**: s 7(3)–(7), including s 7(4A), 20 rows; s 8 component plus (1)–(6), 22 rows; s 9 component plus (1)–(3), 14 rows. The nested-unit review has been rebuilt with all 56 IDs and explicit s 7(4A) mapping.


## Batch 6 final acceptance — 1 January 2027

Batch 6 AR-051–AR-060 is **ACCEPTED**. The final source-unit denominator is 56, including s 7(4A) and all five child units. U-142, U-143 and U-144 are closed. Exact-head full CI passed at `65ea40cbb9c324a7a7bb36af7b6fe43a0b62a1f5` ([53058619786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53058619786)). Batch 7 AR-061–AR-070 is released; U-145 tracks the source-register/locator crosswalk/B1–B2 join reconciliation.


## U-191 — s 8(1) section 6 final-order route — CLOSED

The earlier s 8(1) use-context exclusion was an overconstraint: Act 14/2021 s 14(a) expressly covers s 5(2) and s 6 protection orders. The active model now positively covers a section 6 final order in section 6 use-context and retains the s 5 interim route. Exact-head full CI [53195627093](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53195627093) passed at 341666ad568b3103953b86c10ae26501db194156. See U-191 and DEC-044.
