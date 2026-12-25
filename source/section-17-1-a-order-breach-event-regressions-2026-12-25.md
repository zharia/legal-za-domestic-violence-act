# Section 17(1)(a) — section 7 order and breach-event regression extension

**Date:** 25 December 2026  
**Code commit:** `a39f3ab9f60f690b592b49c4ef4674d3051ec87a`

## Formalised relationship

The linked offence predicate requires more than a generic assertion that an order was contravened. It correlates:
- an issued protection order;
- a typed order-term record marked as included in that issued order;
- the same protection-order identity on the order term and breach event;
- the identified breach event;
- the same term identity on the order term and breach event;
- the same respondent identity; and
- the generic section 17(1)(a) contravention proposition with the actual-conduct finding recorded on the breach event.

## Regression extension

Added negative fixtures to reject:
1. an order-term record not included in the issued protection order;
2. disagreement between the generic offence flag and the breach event's actual-conduct finding; and
3. an order-term respondent that differs from the respondent attached to the breach event.

The existing regression set already rejects a non-issued order, mismatched breach-event identity, mismatched protection-order identity, mismatched term identity, mismatched respondent on the event, an order-term class outside the statutory section 7 scope, and an offence record assigned to the wrong offence paragraph.

## Legal boundary

The model correlates records and propositions; it does not decide evidential admissibility, credibility, burden or standard of proof, nor does it infer that a breach occurred from a mere allegation. The record's `actualConductContravenesTerm` remains an input requiring legally adequate evidence and adjudication.

## Verification

Exact-head workflow [51756903424](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51756903424) was queued when this note was written. Acceptance is pending its complete Lean build and executable inventory. Earlier adjacent code head `be3d7c7384cb5e38738417b6562f5547d1b03cc1` passed exact-head CI [51756729329](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51756729329).
