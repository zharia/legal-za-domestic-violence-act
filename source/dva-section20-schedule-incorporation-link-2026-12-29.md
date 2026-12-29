# DVA section 20 — Schedule incorporation link (29 December 2026)

**Stage:** 1 — whole-Act provision audit  
**Provision:** DVA s 20, as substituted by Act 14 of 2021 s 27  
**Permitted source boundary:** Act 116 of 1998 and Act 14 of 2021 only insofar as s 27 substitutes DVA s 20 and inserts its Schedule. No external target-Act text is imported.  
**Source collation:** `source/section-20-schedule-exact-gazette-collation.md`; `source/act14-2021-s20-schedule-audit.md`; `source/b1-primary-source-reconciliation-section-20-and-schedule-2026-12-24.md`.  
**Status:** DVA-side incorporation predicate implemented and exact-head full CI passed at `78941de9b3067cd609891f77740602bec4adf654` in [run 52541958671](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52541958671). Not whole-Stage 1 acceptance.

## 1. Source proposition

Current DVA s 20 is the one-sentence operative connector directing that the laws specified in the Schedule are amended to the extent indicated in the third column. Act 14/2021 s 27 substitutes s 20 in full and inserts the Schedule. The source audit records the current s 20 sentence at printed folio 64 of GG 45824 and the Schedule at printed folio 66. The Schedule contains four enactment groupings and five provision-level amendment operations, because the Protection from Harassment Act grouping contains two distinct operations.

The source audit preserves the original s 20 as a distinct historical version: the original provision directly amended CPA s 40(1), whereas the current substituted s 20 operates through the inserted Schedule. No proclamation-derived effective interval is assigned; Act 14/2021 s 28(1) is proclamation-dependent and the proclamation is excluded by the binding source mandate.

## 2. Active DVA-only model

`DVAActOnly/Schedule.lean` already records the four Schedule rows as literal `DVAScheduleEntry` values, including each third-column instruction. It separately exposes the five provision-level targets and five DVA-only interfaces:

- CPA s 40(1)(q): reasonable suspicion, same suspected person and act, DVA s 1 act, and offence-under-law evidence;
- FCA Schedule 2 item 7(e): DVA/PHA offence class only;
- PHA s 1(2): same-person alternative-application non-exclusion;
- PHA s 10(5)(a): the disjunctive proviso and both refusal outcomes, with the competence qualifier confined to the condition/other-order limb; and
- SCA s 47(1): the DVA summons/notice exception and role-specific subpoena consent.

The new `DVASection20ScheduleEntryIncorporated` predicate binds a Schedule entry to its exact literal third-column instruction and requires a non-empty instruction. It does not execute, interpret or assert the resulting law of the external target enactments. Positive and negative regressions cover a listed CPA entry, an instruction-text mismatch, and a non-listed target entry.

`DomesticViolenceActCore.lean` now imports `DVAActOnly.Schedule` and exposes `act_only_core_s20_schedule_entry_uses_exact_third_column_instruction`, preserving the DVA-side Schedule membership and exact-instruction join in the active core.

## 3. Boundaries retained

- The four Schedule rows are not treated as four provision-level operations; the five targets remain distinct.
- The CPA, FCA, PHA and SCA are not formalised generally.
- The FCA's external conviction/enquiry requirements and the PHA/SCA external procedural regimes remain opaque unless their exact contribution is contained in the DVA Schedule text.
- The DVA Schedule's third-column instructions are represented as literal DVA text; no external statute's later amendment history or operation is inferred.
- Commencement of substituted s 20 and the Schedule remains unresolved under the permitted source corpus.

## 4. Verification and remaining acceptance

The new Schedule module and core integration passed the exact-head full workflow, including executable model inventory, at `78941de9b3067cd609891f77740602bec4adf654` in run [52541958671](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52541958671). The B2 AR-091 semantic row and active-module alignment audit have been synchronised to that result.

Even after this bounded increment is accepted, the full AR-091 row and all nested s 20/Schedule source units remain subject to element-by-element B2 review, per-unit proof/test coverage, bidirectional traceability and independent legal review. This note closes none of those aggregate gates.
