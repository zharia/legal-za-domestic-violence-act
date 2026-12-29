# DVA sections 5A and 5C active formalisation — 29 December 2026

## Active build

The active core explicitly imports:

- `DVAActOnly.Section5AWitness` for s 5A(1)–(3), including the s 17(2) witness-offence link.
- `DVAActOnly.Section5CExistingAndReciprocalOrders` for s 5C(1)–(3), with the DVA-defined court link from `DVAActOnly.Court`.

The legacy `DomesticViolence/InterimOrders.lean` and `DomesticViolence/ElectronicCommunications.lean` references are not active-build proof evidence.

## Section 5A — witness subpoena, warning and offence

The active witness module distinguishes:
- the court's discretionary power to subpoena a witness or require production where the evidence appears essential to a just decision and the prescribed manner is followed;
- the attendance/remain duty for a subpoenaed person and the remain duty for a person attending who is warned by the court;
- the offence route, which requires subpoena or warning and one of the enumerated failures (attendance/remain, adjourned attendance/remain, or production of specified material).

The s 17(2) offence and penalty link is active in `DVAActOnly.Offences`. Mere non-attendance outside the statutory subpoena/warning conditions is not treated as the s 5A offence.

## Section 5C — existing orders and reciprocal applications

The new active module models all three subsections:

1. **s 5C(1):** before an interim or final protection order, the court must establish whether relevant prior orders exist. The combined record links the inquiry result and identified order-set identity to the later existing-order record.
2. **s 5C(2):** where another s 5(1) application is pending between the same parties, the court must order joint handling, adjourn for a s 6 hearing and give directions for party notification and document service. “Same parties” is represented as the same two identities, including reversed complainant/respondent roles; this role-reversal interpretation remains subject to independent legal review.
3. **s 5C(3):** existing relevant orders must be recorded. A new protection order or s 7 order must not contradict them unless the court uses the urgent-relief route; that route requires urgent relief, a limited period and an opportunity for the complainant to seek amendment, variation or setting aside of the existing order.

The combined s 5C predicate links the inquiry, pending-application coordination and existing-order management to the same DVA-defined court. It also links the inquiry result to the same existing-order set that is recorded and considered.

## Verification and traceability

Exact-head full CI [52490058852](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52490058852) passed at code head `f4ae533cb3178d1aaeb4960ef7de4e8a0a1f3208`, including full Lean build and executable model inventory. B2 rows AR-029–AR-030 and AR-039–AR-041 now point to the active modules. Source/version, element-level legal review and independent review remain open.
