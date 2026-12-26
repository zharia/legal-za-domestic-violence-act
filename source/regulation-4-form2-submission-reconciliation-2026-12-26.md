# Regulation 4 — Form 2 submission obligation reconciliation

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, GG 48428, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), regulation 4, printed p. 270 (PDF p. 5).  
**Related Act provision:** DVA s 2A(2)(a).  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.

## Source-unit reconciliation

| Unit | Enacted requirement | Model disposition |
|---|---|---|
| 4(1) | A functionary who believes or suspects on reasonable grounds that a child, person with a disability or older person may be a complainant prepares a report substantially corresponding with Form 2 | `Regulation4ReportingTrigger`, `reportPrepared`, and `reportCorrespondsSubstantiallyWithForm2`; the linked qualification record binds the reporting functionary to the statutory functionary class |
| 4(2) | The report, duly completed and signed by the functionary, must be submitted to a social worker or SAPS member by hand or electronically | `reportSignedByFunctionary`, typed recipient, permitted channel and the newly explicit `reportSubmitted` requirement |

## Refinement made

The earlier compliance predicate required preparation, substantial Form 2 correspondence, signature and a non-portal channel, but did not independently require that the report had actually been submitted. A permitted channel is not proof that submission occurred. Added `reportSubmitted` and made it a necessary condition once the Regulation 4 reporting trigger is established.

The model continues to distinguish the statutory recipient (social worker or SAPS member) from the submission channel (hand or electronic). It does not invent a fixed deadline: Regulation 4 does not state the “as soon as possible” timing expressly imposed by Regulation 5.

## Regression coverage

- Existing positive Form 2 reports now explicitly record submission.
- Negative regression: a prepared, Form 2-corresponding and signed report is non-compliant if it was not submitted.
- The qualification-linked reporting fixtures were updated to carry the submission event.

## Boundaries

The model does not prove that the report was received, investigated or acted upon by the recipient. It does not add an unexpressed time limit or require an online-portal channel. The underlying reasonable-grounds assessment and the identity/qualification of the functionary remain separately modelled.

The complete Regulations 1–37 source-to-model reconciliation remains open.


## Protected-person scope refinement

The related source audit also identified that Regulation 4(1) is limited to a child, person with a disability or older person. The shared `RegulationProtectedPersonClass` type now makes this scope explicit for Regulation 4 and Regulation 5; Regulation 4 compliance requires a class when the functionary trigger applies. The combined source mapping and regressions are recorded in [Regulations 4–5 protected-person trigger reconciliation](regulations-4-5-protected-person-trigger-reconciliation-2026-12-26.md).
