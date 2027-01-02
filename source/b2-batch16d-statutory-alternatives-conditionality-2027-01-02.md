# Batch 16D — statutory alternatives and conditionality audit

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded alternatives/conditionality package  
**Package accounting:** 4/6 accepted (66.67%); Batch 16E and 16F remain open.  
**Code verification baseline:** `f046bad90c23f055bca9ddd16ab64c666557f7f0`; exact-head workflow [53348754987](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53348754987) passed the configured full DVA-only workflow.

## 1. Method and acceptance boundary

Reviewed the active predicates, their conditional antecedents, route constructors, projection theorems and positive/negative regressions for the high-risk alternative/discretionary/mandatory paths. The test is whether each statutory trigger activates only its own consequences, whether all mandatory consequences follow when the trigger is true, and whether a sibling route or absent event can improperly satisfy or activate that consequence.

This is a bounded technical review of the currently modelled DVA provisions, not a declaration that legal interpretation questions have been resolved. External statutes and delegated instruments remain opaque. A5/U-157 global definition-consumer traceability and Batch 16E semantic non-vacuity are separate gates.

## 2. Route and conditionality matrix — 11/11 families reviewed

| DVA provision / family | Active model and evidence | Accepted conditionality / alternative invariant |
|---|---|---|
| s 4 application routes | `Section4Applications.lean`; direct, representative and child-related application predicates; application/lodgement/jurisdiction identity theorems and negative regressions | Applicant role and authority remain route-specific. The represented-recipient branch does not inherit the unrepresented-recipient positive-token and prescribed-manner evidence requirement. Outside-hours and ordinary routes remain distinct. |
| s 5(1A) child investigation | `Section5ChildInvestigation.lean`; Family Advocate and designated-social-worker route constructors; positive and wrong-person/wrong-court/qualification regressions | “Where circumstances permit” and “may cause” remain discretionary. The two investigators are alternatives; each route carries its own DVA qualification and same-child/court identity joins. |
| s 7(2) additional order terms | `Section7AdditionalConditions.lean`; U-108 source disposition; term-specific positive/negative regressions | The paragraph (a) subparagraph (i) and (ii) components are cumulative under the enacted conjunction when that paragraph (a) order is imposed. Paragraph (b) police-station recommendation remains a separate sibling route. The general additional-condition gateway remains discretionary and requires reasonable necessity. |
| s 7(7) other remedies | `Section7OtherRemedies.lean`; `dva_s7_7_a_prohibits_refusal_merely_because_other_remedies_exist`; `dva_s7_7_b_opinion_triggers_mandatory_limited_period_order` | Other remedies alone cannot justify refusal. The limited-period continuation duty is conditional on both statutory opinion elements; once both hold, the order, same-provision/order identity, period and opportunity to seek relief are mandatory. |
| s 8 warrant/breach response | `Section8WarrantLifecycle.lean`, `Section8BreachResponse.lean`; trigger, arrest, notice and charge-rights projection theorems | No handover means the handover-dependent assessment/response duties do not activate. On handover, reasonable grounds and insufficient grounds are represented as complementary branches: immediate arrest for the former; immediate notice for the latter. The four s 8(5) harm factors remain required to be considered. |
| s 9 weapon seizure | `Section9WeaponSeizure.lean`; threat / not-in-best-interests constructors; mandatory-trigger, ground and standalone-order regressions | Either of the two enacted grounds may satisfy the ground limb. The s 9(1) order is mandatory when the complete statutory trigger holds, but has no s 5/s 6 protection-order prerequisite. The s 9(4)(a) final-order notification is a separate conditional route. |
| s 10 variation/set-aside | `Section10Variation.lean`; complainant/respondent applicant routes; opposition window and order/notice projections | Either party may apply. Opposition requirements activate only where the other party opposes and the 10-day window is measured from service. The court's variation/set-aside power remains discretionary; s 10(3) clerk notice activates only if an order is issued. |
| s 11 attendance/publication | `Section11AttendancePublication.lean`; attendance caps, permission/exclusion and publication regressions | Support-person limits and court permission/exclusion are distinct. Identity non-disclosure applies independently of a court direction; a non-publication direction requires the DVA court and interests-of-justice finding. The bona fide law-report exception remains separately qualified. No direction does not create a direction-based prohibition. |
| s 13 service alternatives | `Section13AlternativeService.lean`, `Section13AlternativeServiceExecution.lean`, ordinary/shared-residence and s 5/s 6 lifecycle joins | Ordinary service, shared-residence personal service and court-authorised alternative service are distinct routes. Alternative service requires the court's satisfaction that prescribed service cannot be effected and an order specifying the alternative. Execution is separate from the order; document, affected person, recipient and event identity remain joined. No prescribed-regulation content is imported. |
| s 15 costs | `Section15Costs.lean`, `Section15Section6LifecycleJoin.lean`; distinct s 15(1)/(2) predicates and category regressions | Discretionary s 15(1) costs require DVA proceedings, the stated conduct satisfaction and relevant regard. Mandatory s 15(2) costs are independently triggered by a s 6 final order and enumerate four categories. The mandatory duty is not made contingent on the s 15(1) conduct finding. U-076 remains a legal interpretation hold concerning the s 15(2)(c)–(d) cross-reference. |
| s 18 protected prosecution | `Section18Prosecution.lean`; broad and narrow authorisation readings, identity-linked authority and continuing-prosecution regressions | The two candidate readings of the trailing authorisation proviso remain explicit. U-096 is unresolved; neither reading is promoted to a settled legal conclusion. The model preserves identity-linked DPP/senior-member authorisation and the continuing-prosecution alternative. |

## 3. Cross-cutting outcomes

- **Conditional triggers:** absent handover, absent variation outcome, absent alternative-service order, absent report, absent publication and absent service events do not acquire the obligations that the Act attaches only after those events.
- **Mandatory duties:** where the enacted trigger is present, the model exposes extraction theorems for the mandatory consequence rather than merely storing a boolean fixture.
- **Discretionary powers:** “may”, “where circumstances permit”, judicial satisfaction and interests-of-justice gates are not converted into unconditional duties.
- **Alternatives:** route constructors remain distinct where the Act provides alternatives; no branch may borrow a different branch's qualification, evidence or identity.
- **Exceptions:** law-report, other-remedies, no-action and no-trigger branches are represented separately and have negative regressions.
- **Identity/chronology:** order, court, proceeding, actor, document, recipient and event joins remain route-specific.

## 4. Explicit unresolved interpretations

- **U-096 / s 18(1):** broad versus narrow reach of the trailing authorisation proviso remains open for qualified South African legal interpretation.
- **U-076 / s 15(2)(c)–(d):** the cross-reference anomaly remains open; the formalisation does not silently repair the enacted text.
- **U-078/U-083:** section 1 harassment belief-scope and close-relationship criteria remain open, with both alternatives represented.
- **U-177/U-299:** s 6(5) actor arrangement and s 6(3)(b) witness scope remain open.
- **U-055 and other commencement intervals:** remain unresolved where the permitted Act/amending-Act corpus supplies no date.

## 5. Acceptance

- [x] Eleven high-risk statutory route families reviewed against active predicates and projection/regression evidence.
- [x] Discretionary powers, mandatory consequences and conditional duties distinguished.
- [x] Sibling alternatives and exceptions remain separately represented.
- [x] Negative/no-action branches reviewed; no absent-trigger duty was intentionally introduced.
- [x] U-076/U-096/U-078/U-083/U-177/U-299 and commencement boundaries remain explicit.
- [x] Exact-head full DVA-only CI passed at the reviewed code baseline.

**Disposition: BATCH 16D ACCEPTED.** Batch 16D closes the bounded statutory-alternatives and conditionality review. It does not close Batch 16E semantic-vacuity/unused-fact review, Batch 16F final correction/reverse-traceability reconciliation, U-157 per-occurrence semantic consumer closure, the legal interpretation/commencement holds or independent qualified South African legal review. Batch 16 progress is **4/6 accepted (66.67%)**.

