# Program Increment — Batch 8 (AR-071–AR-080)

**Status:** Accepted (1 January 2027)  
**Date:** 1 January 2027  
**Repository:** `zharia/legal-za-domestic-violence-act`  
**Predecessor:** Batch 7 AR-061–AR-070 accepted; exact-head full CI passed at `e490629da79882bdfac6d668d0650d6b7c83ae5c`.

## Objective

Complete source/version, nested-unit, semantic, executable-proof/test and reverse-traceability acceptance for AR-071–AR-080. Resolve identified model defects without changing the enacted statutory text or importing excluded external law. Every changed module must remain in the active DVA-only core and pass exact-head full CI.

## Scope and nested-source denominator

**29 nested source units**, including component/connector rows:

| AR | Statutory scope | Principal model areas |
|---|---|---|
| AR-071 | s 14 | Legal representation entitlement; any party and DVA proceedings context. |
| AR-072 | s 15(1) | Discretionary costs orders; conduct grounds, satisfaction and version-specific wording. |
| AR-073 | s 15(2)(a)–(d) | Mandatory costs order after final s 6 order; respondent and four cost categories. |
| AR-074 | s 16 | Appeal/review incorporation; original/current statutory references and proceeding identity. |
| AR-075 | s 17(1)(a) | Contravention of s 7 order/prohibition; shared offence and penalty connectors. |
| AR-076 | s 17(1)(b) | Contravention of s 11(2)(a) identity-publication prohibition. |
| AR-077 | s 17(1)(c) | Failure to comply with valid s 11(2)(b) publication direction. |
| AR-078 | s 17(1)(d) | False material statement, wilfulness and affidavit/declaration alternatives under Act 15/2023. |
| AR-079 | s 17(2) | Witness offence linked to s 5A(3) and its penalty. |
| AR-080 | s 17(3) | ECSP/employee offence and actor-specific penalty branches. |

The 29 units comprise s 14 (2), s 15 (7), s 16 (2), and s 17(1)–(3) (18). The s 17(4) unit belongs to AR-081 and is excluded from this denominator.

## Work packages

1. **Source/version reconciliation**
   - Verify all 29 canonical source IDs against the consolidated Act and permitted amending instruments.
   - Preserve Act 14/2021 s 28(1) commencement holds and Act 15/2023 s 19 source/version interval.
   - Keep s 15(2)(c)–(d)'s enacted cross-reference anomaly literal under U-076; do not silently repair the statutory text.
2. **Semantic review**
   - s 14: distinguish permission to be represented from any duty to appoint counsel or State-funded legal aid.
   - s 15(1): retain the court's discretion and the three alternative conduct grounds; bind the order to the relevant party and court.
   - s 15(2): require the final s 6 order trigger, same respondent and all four enacted cost heads; preserve the literal s 5B cross-references.
   - s 16: distinguish original/current appeal and review cross-references; preserve the DVA proceeding link and unresolved citation variance.
   - s 17(1)(a)–(d): distinguish the four offence acts, applicable source text and penalty branches; preserve the shared offence-consequence connector and current-only model.
   - s 17(2): bind the witness offence to s 5A(3), the same witness/event and penalty.
   - s 17(3): bind the ECSP/provider and employee routes to the same actor and separate penalty maxima.
3. **Model/test completion**
   - Audit each active predicate against its exact nested source unit.
   - Add positive, negative and boundary regressions for mandatory, permissive, conditional, alternative and discretionary requirements.
   - Check identity continuity across party, court, order, event, witness, provider and employee facts.
4. **Reverse traceability and core integration**
   - Complete the source-unit-to-module/predicate/test matrix and reverse module-to-source map.
   - Verify all modules are reachable from `DomesticViolenceActCore.lean`.
5. **Verification and acceptance**
   - Run exact-head full CI: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake, full build and executable model inventory.
   - Update aggregate status, unresolved issues, completion checklist and progress record.

## Separate programme gates (not Batch 8 blockers)

- The 676-row B1–B2 historical input membership is independently verified against the exact historical 686-row snapshot; original generator executable is absent, so no binary-execution claim is made.
- Whole-Act 720-row semantic/reverse-traceability acceptance, the 52-term section 1 definition-consumer audit, semantic-vacuity/cross-section integrity, A1 source-currency/visual verification, commencement/interpretation holds and independent South African legal review remain separate gates.
- AR-081–AR-093 are subsequent batches.

## Acceptance checklist

- [x] 29/29 nested units source-verified and mapped.
- [x] Every unit linked to an active-core predicate and regression evidence.
- [x] Source/version and commencement intervals recorded without inference.
- [x] All identified semantic gaps resolved or explicitly held with source-backed disposition.
- [x] Positive/negative/boundary regressions pass.
- [x] Reverse traceability completed for all Batch 8 units.
- [x] Exact-head full CI passes all gates.
- [x] Documentation and remaining-work matrix updated.


## U-147/U-148/U-149 — Batch 8 implementation corrections

- **U-147:** s 15(2) now binds the mandatory costs order to the same final s 6 order and court, in addition to the same respondent and all four cost categories.
- **U-148:** s 17(1)(a) now requires an issued s 7 order, a term imposed in that order and currently operative, and an actual breach bound to the same order, term kind, term and respondent.
- **U-149:** s 17(1)(d) now requires the statement to belong to the same qualifying affidavit or Act-application declaration and the same declarant; declarations are bound to the same Act application. Material falsity and wilfulness remain cumulative.

All three corrections have positive/negative regression evidence and active-core projection. Exact-head CI pending.


## Batch 8 acceptance record

**Accepted:** 29/29 nested units across s 14, s 15(1)–(2), s 16 and s 17(1)–(3). U-147/U-148/U-149 are closed. Exact-head full CI passed at `18f37e9f8b9835324a815ba667d73be8e3d69380` ([workflow 53104451043](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53104451043)). U-076 remains open by design; s 15(2)(c)–(d) literal cross-references are preserved.
