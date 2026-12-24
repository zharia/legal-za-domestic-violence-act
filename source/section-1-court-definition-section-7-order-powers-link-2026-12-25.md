# Section 1 “court” definition → section 7 protection-order powers

**Date:** 25 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “court”; s 7(1)–(2)(a)(i)–(ii).  
**Primary source:** Act 14 of 2021 s 13, GG 45824, printed pp. 44–48; commencement 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Existing source collation: `source/section-7-exact-gazette-collation.md`.

## Gap

The s 7 prohibition, additional-condition, weapon-seizure and peace-officer-accompaniment predicates existed, and selected conditions already consumed their own defined-term evidence. They did not bind the court imposing the order/condition to the section 1 DVA-court class.

## Implementation

`Section7CourtDefinitionLink` in `DomesticViolence/ProtectionOrders.lean` binds the court conducting the proceeding, the order decision-maker and the qualification record to one identity satisfying `IsDvaCourt`.

It is composed with:
- s 7(1) prohibition terms;
- s 7(2) discretionary additional conditions, with court qualification activated only when a condition is imposed;
- s 7(2)(a)(i) weapon-seizure condition, preserving the existing necessity, possession/control, same-respondent, same-weapon and weapon-definition gates; and
- s 7(2)(a)(ii) peace-officer accompaniment, preserving the existing necessity, specified-place, collection-purpose, actor-qualification and same-officer gates.

The link does not make discretionary conditions mandatory and does not alter the underlying order conditions.

## Regressions

Positive cases cover a qualified court for a prohibition, additional condition, weapon condition and peace-officer accompaniment. Negative cases reject a non-Magistrates' Court for a prohibition, an imposed additional condition, a weapon condition and an accompaniment condition. A no-exercise regression confirms that an unexercised additional-condition power does not fabricate a court-qualification event.

Identity values are model correlation tokens, not authentication of a real court, territorial jurisdiction or appointment.

## Verification

Code head: `0763c8b5c4ca4ec6a96f2896965df8c8259a5149`. Exact-head CI pending. This closes only the identified s 7(1)–(2) court-definition uses; the remaining s 7 judicial routes and wider A5 audit remain open.


## Combined exact-head verification — 25 December 2026

The latest combined code head `fdb3d62d27d9795148f1541ac836620563b8da0c` passed the complete Lean formalisation workflow, including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory: [CI run 51683788876](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51683788876). This verifies the code in this note as part of the combined repository head. The note's bounded scope and stated external/legal-review limitations remain unchanged.
