# Batch 10 source, semantic and reverse-traceability review

**Date:** 1 January 2027  
**Batch:** AR-091–AR-093  
**Source inventories:** `source/b1-nested-source-unit-register-2026-12-23.md`; `source/b1-preamble-and-schedule-source-units-2026-12-23.md`; `source/b2-actrule-93-row-crosswalk-2026-12-23.md`.  
**Primary source anchors:** original Act 116/1998, GG 19537, printed folios 20–21; Act 14/2021 s 27 and Schedule, GG 45824, printed folios 64 and 66.

## Denominator and inventory reconciliation

Batch 10 contains **22 combined source units**:
- 13 IDs from the 693-row nested-source register (s 20, Schedule, s 21 and s 22);
- nine supplemental Schedule parent/operation IDs from the separate Preamble/Schedule register (four parent enactment rows and five operative amendments).

These are complementary inventories. The combined worklist is not a replacement denominator for either the 693-row nested register or 720-row locator ledger. The four Schedule parent groups are structural; the five amendment targets are operative DVA Schedule instructions.

## Unit-by-unit source-to-model/test matrix

| Canonical source-unit ID | Statutory unit | AR | Active DVA-only module | Semantic proof/test evidence |
|---|---|---|---|---|
| `DVA:component:s-20` | s 20 | AR-091 | `DVAActOnly.Schedule` | Structural section container. |
| `DVA:s-20:operative-sentence:L2133` | s 20 operative sentence | AR-091 | `DVAActOnly.Schedule` | `DVASection20ScheduleEntryIncorporated`; each listed entry must use its exact non-empty third-column instruction; substituted entry/instruction negatives. |
| `DVA:component:schedule` | Schedule | AR-091 | `DVAActOnly.Schedule` | Structural Schedule container; four enactment rows and five amendment targets separately enumerated. |
| `DVA:schedule:L2181:a` | Schedule (a), PHA s 1(2) | AR-091 | `DVAActOnly.Schedule` | `DVAActOnlySchedulePHAS1NoExclusion`; same-applicant positive and substituted-applicant negative. |
| `DVA:schedule:L2191:b` | Schedule (b), PHA s 10(5)(a) | AR-091 | `DVAActOnly.Schedule` | `DVAActOnlySchedulePHARefusalProhibited`; disjunctive proviso, same-complainant continuity and competence boundary. |
| `DVA:schedule:L2202:i` | Schedule (b)(i) | AR-091 | `DVAActOnly.Schedule` | Protection-order outcome positive; no extra competence gate. |
| `DVA:schedule:L2203:ii` | Schedule (b)(ii) | AR-091 | `DVAActOnly.Schedule` | Condition/order outcome; competence-qualified outcome. |
| `DVA:schedule:group:CPA:L2159` | Schedule row 1 — CPA | AR-091 | `DVAActOnly.Schedule` | Four-row Schedule inventory; CPA parent grouping for s 40(1)(q). |
| `DVA:schedule:group:FCA:L2170` | Schedule row 2 — FCA | AR-091 | `DVAActOnly.Schedule` | Four-row Schedule inventory; FCA parent grouping for Schedule 2 item 7(e). |
| `DVA:schedule:group:PHA:L2179` | Schedule row 3 — PHA | AR-091 | `DVAActOnly.Schedule` | Four-row Schedule inventory; PHA parent groups two sibling amendments. |
| `DVA:schedule:group:SCA:L2209` | Schedule row 4 — SCA | AR-091 | `DVAActOnly.Schedule` | Four-row Schedule inventory; SCA parent grouping for s 47(1). |
| `DVA:schedule:CPA:s40(1)(q):L2159` | CPA s 40(1)(q) | AR-091 | `DVAActOnly.Schedule` | Same suspected person/act, DVA s 1 act and offence-under-any-law; mismatch/non-offence negatives. |
| `DVA:schedule:FCA:Sch2:item7(e):L2170` | FCA Schedule 2 item 7(e) | AR-091 | `DVAActOnly.Schedule` | DVA/PHA offence classes only; other-offence and non-crime negatives. |
| `DVA:schedule:PHA:s1(2):L2179` | PHA s 1(2) | AR-091 | `DVAActOnly.Schedule` | Same-applicant identity and non-exclusion interface. |
| `DVA:schedule:PHA:s10(5)(a):L2191` | PHA s 10(5)(a) | AR-091 | `DVAActOnly.Schedule` | Proviso, same complainant, both alternative DVA-order routes and competence qualifier. |
| `DVA:schedule:SCA:s47(1):L2209` | SCA s 47(1) | AR-091 | `DVAActOnly.Schedule` | DVA summons/notice-of-motion exception distinct from role-specific civil subpoena consent. |
| `DVA:component:s-21` | s 21 | AR-092 | `DVAActOnly.ClosingProvisions` | Structural section container. |
| `DVA:s-21:L2139:1` | s 21(1) | AR-092 | `DVAActOnly.ClosingProvisions` | Exact PFVA repeal list [1,2,3,6,7]; positive membership proofs and negatives for sections 4 and 5. |
| `DVA:s-21:L2142:2` | s 21(2) | AR-092 | `DVAActOnly.ClosingProvisions` | Typed application/proceeding/interdict routes; predecessor Act origin, matching statutory verb, preserved matter kind/identity; other-origin, other-kind and verb-mismatch negatives; no pending-at-commencement condition. |
| `DVA:component:s-22` | s 22 | AR-093 | `DVAActOnly.ClosingProvisions` | Structural section container. |
| `DVA:s-22:short-title:L2147` | s 22 short title | AR-093 | `DVAActOnly.ClosingProvisions` | `DVASection22ShortTitle` and exact-title theorem. |
| `DVA:s-22:commencement-clause:L2147` | s 22 commencement mechanism | AR-093 | `DVAActOnly.ClosingProvisions` | Presidential proclamation, Gazette publication and recorded-date conjuncts; missing-proclamation/publication/date negatives. |

## Reverse traceability: active module to source units

| Active module | Source-unit group | Reverse mapping |
|---|---|---|
| `DVAActOnly.Schedule` | s 20, Schedule component/children, four Schedule parent groups, five amendment targets | Four-row/five-target inventories; each s 20 incorporation record binds a listed entry to its exact non-empty third-column instruction. CPA/FCA/PHA/SCA interfaces model only the DVA-created amendment contribution. |
| `DVAActOnly.ClosingProvisions` | s 21(1)–(2), s 22 | Exact PFVA repeal set; typed savings/deeming routes preserving matter class/identity; exact short title and proclamation/Gazette commencement mechanism. |

## Source/version and legal-effect boundaries

1. **s 20 and Schedule:** Act 14/2021 s 27 substitutes s 20 and inserts the Schedule. Act 14 s 28(1) makes commencement proclamation-dependent. Under the admitted source boundary no proclamation is imported, so no effective date is assigned.
2. **s 21:** original Act 116/1998 text, printed folio 20. The bounded five-instrument corpus identifies no amendment to s 21. Subsection (1) repeals only PFVA ss 1, 2, 3, 6 and 7. Subsection (2) deems the specified predecessor-Act applications, proceedings and interdicts to be DVA matters of their corresponding kind. The enacted text does not impose a “pending at commencement” condition; the active model correctly does not add one.
3. **s 22:** original Act short title and commencement mechanism. It specifies a date fixed by the President by proclamation in the Gazette; the model records the mechanism and does not assert that a proclamation or effective date is known.
4. **Schedule:** only the DVA's exact third-column amendment instructions are modelled. The full external CPA, FCA, PHA and SCA regimes remain outside the DVA-only formalisation.
5. **Visual evidence:** the existing Gazette folio 66 image check is reused for the CPA paragraph (q) target; no new image inspection is claimed.

## Semantic findings and test coverage

- s 20 has an exact four-entry inventory and five provision-level targets. The incorporation predicate requires a listed entry and its own non-empty, exact third-column instruction; negative regressions reject substituted instructions and entry identities.
- CPA s 40(1)(q) binds suspected person and act identities, requires a DVA s 1 act and offence-under-any-law evidence; reasonable suspicion remains an evidential input.
- FCA Schedule 2 item 7(e) recognises only DVA and PHA offence classes; FCA conviction/licensing consequences remain external.
- PHA s 1(2) preserves the ability to seek PHA relief without excluding the DVA applicant; s 10(5)(a) retains its proviso, both distinct refusal outcomes, same-complainant continuity and the condition/order competence qualifier.
- SCA s 47(1) distinguishes the DVA summons/notice-of-motion exception from the continuing judge-capacity-specific consent rule for civil subpoenas.
- s 21(1) uses the exact five-section repeal list with positive and negative membership proofs.
- s 21(2) distinguishes applications, proceedings and interdicts, requires the corresponding enacted verb and predecessor-Act origin, and preserves matter identity and kind. It does not invent a pending-at-commencement qualifier.
- s 22 requires presidential fixing, Gazette publication and a recorded date; absent proclamation or publication, commencement is not satisfied.

## Acceptance boundary

The existing active DVA-only code and core imports provide declaration-level and executable-model coverage for the listed source units. This matrix establishes source-to-model/test and reverse module mapping for Batch 10. Final acceptance still requires exact-head full CI and a final review of source/identity joins. No claim is made that the proclamation-dependent commencement date is known or that the full external Acts are formalised.

**Batch 10 status: ACCEPTED.** All 22/22 combined source units are mapped to active DVA-only modules, semantic proof/test evidence and reverse traceability. The current code head `c534b48efbb14d326c8d583cdf1bbb9c27b4ea41` passed exact-head full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454), including DVA-only import boundary, whitespace, proof-hole scan, pinned toolchain, complete Lean build and executable model inventory. The documentation-synchronised head is subject to its own exact-head CI.


## U-154 — s 22 same-proclamation identity — CLOSED

The prior commencement facts allowed the presidential date-fixing proposition and Gazette-publication proposition to be satisfied by different proclamation events. The active `DVASection22CommencementFacts` now carries `proclamationIdentity` and `publishedProclamationIdentity`; `DVASection22CommencementSatisfied` requires equality plus presidential fixing, Gazette publication and a recorded date. `DVASection22CommencementDate` returns `none` when the identities differ. Added a negative split-proclamation regression and a same-proclamation positive fixture.

Exact-head full CI passed at `141114191423a48bf79f04cd795aa38609fac90c` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53108655703)). The effective date remains unknown under the source mandate; this correction strengthens the commencement mechanism without asserting an actual proclamation.
