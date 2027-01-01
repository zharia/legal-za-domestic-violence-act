# Program Increment — Batch 9 (AR-081–AR-090)

**Status:** Accepted (1 January 2027)  
**Date:** 1 January 2027  
**Repository:** `zharia/legal-za-domestic-violence-act`  
**Predecessor:** Batch 8 AR-071–AR-080 accepted; exact-head full CI passed at `18f37e9f8b9835324a815ba667d73be8e3d69380`.

## Objective

Complete source/version, nested-unit, semantic, executable proof/test and reverse-traceability acceptance for AR-081–AR-090. This batch covers the remaining offence in s 17 and the final institutional, directive, regulation and parliamentary-reporting provisions.

## Scope and nested-source denominator

**62 nested source units**:
- s 17(4): 1;
- s 18(1)–(5): 19;
- s 18A(1)–(4): 5;
- s 18B(1)–(4): 15;
- s 19(1)–(2): 13;
- s 19A(1)–(2): 9.

| AR | Statutory scope | Principal model areas |
|---|---|---|
| AR-081 | s 17(4) | Reporting-failure offence, s 2B(4) linkage, penalty profile and actor identity. |
| AR-082 | s 18(1) | Protected prosecution scope, the two competing readings of the trailing authorisation qualifier, designated authority and same-person identity. |
| AR-083 | s 18(2) | NDPP qualification, Minister consultation, DPP set coverage, prosecution-policy determination and policy directives. |
| AR-084 | s 18(3) | National Commissioner instructions, publication, cross-reference qualification and member compliance. |
| AR-085 | s 18(4)–(5) | SAPS failure as misconduct, immediate Secretariat notice, disciplinary process and parliamentary reporting. |
| AR-086 | s 18A(1),(3) | Director-General directives, parliamentary submission before issue, publication and disciplinary provision. |
| AR-087 | s 18A(2),(4) | Submission/late submission deadlines, failure reports, reasons and validity savings. |
| AR-088 | s 18B | Responsible DG classes, Cabinet and other consultations, minimum directive topics, child-related content, issuance/publication and failure consequences. |
| AR-089 | s 19(1)–(2) | Ministerial regulations, subject classes, prior parliamentary submission, conditional Finance consultation and penalty limit. |
| AR-090 | s 19A | Twelve-month instrument submission, one-month failure report, reasons and late-submission validity saving. |

## Source/version and commencement partition

| DVA provision | Act 14 of 2021 amendment | Commencement treatment |
|---|---|---|
| s 17(4) | s 22 | s 28(1) proclamation-dependent interval remains held. |
| s 18 | s 23 | s 28(1) proclamation-dependent interval remains held. |
| s 18A | s 24 | s 28(1) proclamation-dependent interval remains held. |
| s 18B | s 25 | s 28(1) proclamation-dependent interval remains held. |
| s 19A | s 26 | s 28(2): commenced on publication, 28 January 2022. |
| s 19 | s 27 | s 28(1) proclamation-dependent interval remains held. |

s 19A's 12-month deadline is measured from assent (25 January 2022), not publication (28 January 2022): deadline 25 January 2023. The failure-report duty is before the end of February 2023. The model uses 28 February only as a date boundary and separately requires `failureReportBeforeMonthEnd`.

## Work packages

1. **Source/version reconciliation**
   - Verify all 61 canonical source IDs against the consolidated Act and permitted amending instruments.
   - Preserve Act 14/2021 s 28(1) commencement holds for s 17(4), s 18, s 18A, s 18B and s 19.
   - Do not apply the s 28(1) hold to s 19A: Act 14 s 26 inserted it and s 28(2) commenced it on publication, 28 January 2022.
   - For s 19A, measure the 12-month submission period from assent, 25 January 2022 (deadline 25 January 2023); failure reports are due before the end of February 2023, with 28 February only a date boundary marker plus a separate before-month-end condition.
   - Preserve the s 18(1) trailing authorisation-qualifier interpretation as an explicit unresolved reading; do not select broad or narrow scope without an authorised resolution.
   - Preserve the externally evidenced complete DPP set in s 18(2); do not invent a fixed DPP count or office qualification.
2. **Semantic review**
   - s 17(4): same reporting failure under s 2B(4), actor identity and 36-month penalty.
   - s 18(1): protected offence/prosecution scope, statutory authorisation exception, same designated authority and decision identity. U-151 closes the narrow-reading identity gap: both preserved readings now require identity-linked DPP or designated senior-member authorisation.
   - s 18(2): DPP qualification, Minister qualification, consultation timing/coverage, policy determination and directives.
   - s 18(3): National Commissioner as issuer, instruction publication, same instruction and member compliance.
   - s 18(4)–(5): misconduct, immediate notice, discipline, parliamentary reporting and reports at least once every six months (not exactly every six months). U-153 changes the model to a positive interval no greater than six months and adds 3/6-month positive and 0/7-month negative regressions.
   - s 18A: Director-General issuance, parliamentary submission, publication, disciplinary content, late/non-submission reporting and validity savings.
   - s 18B: five responsible DG classes, seven Cabinet portfolios, three other offices, eight minimum topics, child-related topics, issue/publication and failure.
   - s 19: Minister issuer, permitted subject classes, prior parliamentary submission, conditional Finance consultation and penalty ceiling. U-150 requires both complainant and respondent means-assistance routes under s 19(1)(b)(i), and all five legal-aid recipient classes under s 19(1)(c), with recipient-specific identity/definition links.
   - s 19A: instrument submission deadline, failure-report deadline, reasons and late-submission validity.
3. **Model/test completion**
   - Add positive, negative and boundary regressions for each mandatory, conditional, alternative and unresolved reading.
   - Verify all actor, instrument, office, consultation, publication, reporting and deadline identities.
   - Keep external qualification sets opaque where the permitted source boundary does not supply their complete membership.
4. **Reverse traceability and core integration**
   - Complete the 61-unit source-to-module/predicate/test matrix and reverse module-to-source map.
   - Verify all modules are reachable from `DomesticViolenceActCore.lean`.
5. **Verification and acceptance**
   - Run exact-head full CI: DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake, full build and executable model inventory.
   - Update aggregate status, unresolved issues, completion checklist and progress record.

## Separate programme gates (not Batch 9 blockers)

- The 676-row B1–B2 historical input membership is independently verified against the exact historical 686-row snapshot; original generator executable is absent, so no binary-execution claim is made.
- AR-091–AR-093 remain subsequent work.
- Whole-Act 720-row semantic/reverse-traceability acceptance, 52-term section 1 definition-consumer audit, semantic-vacuity/cross-section integrity, A1 source-currency/visual verification, commencement/interpretation holds and independent South African legal review remain separate gates.

## Acceptance checklist

- [x] 62/62 nested units source-verified and mapped; the matrix contains 62 unique canonical IDs.
- [x] U-150: both s 19(1)(b)(i) party classes and all five s 19(1)(c) legal-aid recipient classes are modelled and regression-tested; exact-head CI passed at `582ddd4c2592e860bfd93714a8d23f3f6e0dbf90` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act)).
- [x] U-151: both s 18(1) readings require identity-linked DPP or designated senior-member authorisation; positive/negative tests for both offices.
- [x] U-152: s 19A assent date 25 January 2022, submission deadline 25 January 2023 and before-end-of-February report condition corrected; exact-head CI passed at `08a704e2b9db985e949d18f26385493cdf276be4` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act)).
- [x] U-153: s 18(5)(c)/(d) reporting intervals corrected to any positive interval no greater than six months; 3/6-month positive and 0/7-month negative regressions; exact-head CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)).
- [x] Every unit linked to an active-core module, predicate and regression evidence.
- [x] Source/version and commencement intervals recorded without inference; s 28(1) holds retained and s 19A publication commencement treated separately.
- [x] All identified semantic gaps resolved or explicitly held with source-backed disposition; U-150/U-151/U-152/U-153 closed and U-096 preserved.
- [x] Positive/negative/boundary regressions pass for the recorded model obligations and U-150/U-151/U-152 corrections.
- [x] Reverse traceability completed for all Batch 9 units via the reverse module-to-source map.
- [x] Exact-head full CI passes all gates at `141114191423a48bf79f04cd795aa38609fac90c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)).
- [x] Documentation and remaining-work matrix updated.


## Acceptance record

Batch 9 is accepted for the repository's source/version, nested-unit, DVA-only model/test, reverse-traceability and executable-verification gates, including U-153's at-least-once-every-six-months correction. The 62-row matrix was mechanically checked for 62 unique canonical IDs and contains active module/predicate/test evidence plus a reverse map. Exact-head full CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)). This is not whole-Act legal completeness: U-096's interpretation, external qualifications and commencement intervals remain held.


## U-153 — s 18(5)(c)/(d) report interval — CLOSED

The Act requires reporting at least once every six months, not precisely every six months. The model now permits any positive reporting interval up to six months for both the Secretariat and National Commissioner. Regressions accept 3 and 6 months and reject 0 and 7 months. Exact-head full CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)).
