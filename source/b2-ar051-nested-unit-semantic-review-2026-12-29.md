# B2 nested-unit semantic review — AR-051 (section 7(1)(c), (3) and (4)

**Review date:** 29 December 2026  
**Status:** focused semantic review advanced; full AR-051 acceptance remains open.  
**Scope:** only DVA Act 116 of 1998 and amendments to that Act. No external property, housing, maintenance, court-procedure or other statutory material is imported.

## 1. Nested-unit join

| Nested-register ID | Enacted locator | Source/version disposition | Active declaration(s) | Current semantic disposition |
|---|---|---|---|---|
| `DVA:s-7:L1478:c` | s 7(1)(c), including its unnumbered proviso | Substituted by Act 14 of 2021, s 13(a), GG 45824, printed pp. 44–48. The proviso is part of paragraph (c), not an independent paragraph. Act 14/2021 s 28(1) is proclamation-dependent; the effective interval remains unassigned under the permitted source boundary. | `DVASection7_1_CSharedResidenceProhibitionPermitted`; `DVASection7_1_CComplainantRespondentIdentityLinked`; `DVASection7_1_CResidenceDefinitionLinked`; core projection `act_only_core_s7_1_c_shared_residence_prohibition_requires_best_interests`. | The predicate preserves the section 5/6 protection-order source type, DVA-qualified court and same court identity, complainant identity, direct-evidence respondent identity, shared-residence fact, best-interests proviso and discretionary non-imposition boundary. The section 1 residence consumer binds the defined residence and the same complainant/respondent relation. Positive and negative regressions cover the s 6 route, complainant mismatch, direct-evidence respondent mismatch, best-interests failure and no-prohibition branch. The child-in-care complainant extension is retained without inventing a respondent field. |
| `DVA:s-7:L1514:3` | s 7(3) | Retained original Act 116 of 1998, GG 19537, printed folio 12; not substituted by Act 14/2021 s 13. The trigger is specifically a prohibition under s 7(1)(c), not a general financial-relief power. | `DVASection7_3HousingPaymentPermitted`; `dva_s7_3_housing_payment_requires_shared_residence_prohibition_and_both_party_finances`; core projection `act_only_core_s7_3_housing_payment_requires_linked_shared_residence_order`. | The predicate binds the same protection order, complainant, respondent and shared residence; requires the respondent to bear the obligation; requires the s 7(1)(c) prohibition to have been imposed and permitted; limits payment kinds to the DVA enum (rent/mortgage); and requires regard to both parties' financial needs/resources. Regressions reject respondent mismatch, empty payment-kind list, omission of respondent financial consideration and omission of complainant financial consideration. The no-obligation branch remains available. |
| `DVA:s-7:L1518:4` | s 7(4) | Retained original Act 116 of 1998, GG 19537, printed folio 10; not substituted by Act 14/2021 s 13. Its defined term “emergency monetary relief” is substituted by Act 14/2021 s 2; that amendment's effective interval remains unresolved because commencement is proclamation-dependent and proclamations are excluded. | `DVASection7EmergencyMonetaryReliefOrderMayBeMade`; `DVASection7EmergencyMonetaryReliefOrderIssued`; `DVASection7EmergencyMonetaryReliefOrderHasEffect`; `DVASection7EmergencyMonetaryReliefNoOrderWithoutReliefEvidence`; `dva_s7_4_order_requires_DVA_qualified_court`. | The order predicate binds the order court identity to section 1 court facts and requires the DVA court predicate; it composes a qualifying section 1 compensation or maintenance relief item, the same complainant, the maintenance respondent where that limb supplies one, same-party financial-needs identities and regard to both parties' needs/resources. The discretionary order decision is separate from eligibility; only an issued order receives the stated civil-judgment effect. Regressions cover positive compensation/maintenance routes, party and beneficiary identity mismatches, financial-needs identity mismatch, lack of financial consideration, court-identity mismatch, non-qualifying family-court-only facts, no-order/no-evidence and no-issued-order boundaries. |

## 2. Accepted bounded verification

- The s 7(4) DVA court-qualification refinement passed exact-head full CI [52613079252](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52613079252) at code head `d6df3c43fe918b73086f22a052ebc1ad35a86110`.
- The s 7(1)(c) direct-evidence respondent link, section 1 residence-consumer proof updates, and distinct s 7(3) complainant-finances negative regression passed exact-head full CI [52614025299](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52614025299) at code head `c871a49401d189f894ce812c7c60cb072a26794d`.
- Both runs passed DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
- The active-module routing discrepancy in the AR-051 row is corrected in the B2 crosswalk and active-build audit.

## 3. Remaining AR-051 acceptance work

1. Complete source/version and semantic comparison for every operative phrase and condition in the three nested units, retaining the amendment/retention split above and leaving proclamation-dependent intervals unresolved.
2. Positive branch coverage now includes a section 5 protection-order source alongside the section 6 route, and separate s 7(3) rent-only, mortgage-only and combined payment-kind cases. Negative and boundary regressions cover the conditions listed above. Remaining per-unit coverage must still be checked against every nested statutory phrase and reverse-traced.
3. Verify reverse traceability from each active declaration and core projection back to the exact nested source-unit ID and version record, and confirm no active consumer is detached.
4. Complete the independent legal review gate and record any genuinely unresolved construction rather than silently choosing a reading.

**Acceptance boundary:** this document records a focused audit and two accepted bounded code increments. It does not mark AR-051 complete, does not accept all three nested units, and does not close the 693-unit Stage 1 semantic/source/version/reverse-traceability audit. The s 7(2)(a)(i)–(ii) conjunction question remains a separate AR-050 issue.

## 4. Permitted-source references

- `source/b1-primary-source-reconciliation-section-7-2026-12-24.md`
- `source/section-7-exact-gazette-collation.md`
- `source/dva-section7-shared-residence-housing-payments-2026-12-28.md`
- `source/dva-section7-4-emergency-monetary-relief-2026-12-28.md`
- `source/dva-section1-emergency-monetary-relief-2026-12-28.md`
- `source/b1-b2-row-level-attachment-manifest-2026-12-29.md`
- `source/b2-active-module-alignment-audit-2026-12-29.md`


## Additional source/payment branch coverage — 29 December 2026

Added a positive s 7(1)(c) regression for the section 5 protection-order source, complementing the existing section 6 positive case. Added separate positive s 7(3) regressions for rent-only and mortgage-only obligations, in addition to the existing both-kinds case. These examples establish that the two named payment kinds are alternatives and that either may be imposed without requiring the other. Code commit `00e2e70a0338d2e584b285a103fc09aed54cbc5a`; exact-head full CI [52614915186](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52614915186) is queued. Do not accept this test increment until all gates, including executable inventory, pass.


## Acceptance — source/payment branch tests

The section 5 s 7(1)(c) positive route and separate s 7(3) rent-only/mortgage-only positive routes were added in code commit `00e2e70a0338d2e584b285a103fc09aed54cbc5a`. Exact-head full CI [52614915186](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52614915186) passed all gates, including executable model inventory. The regression coverage for the two payment kinds as alternatives is accepted. This still does not complete AR-051: full nested-unit source/version semantic review, reverse traceability and independent legal review remain open.
