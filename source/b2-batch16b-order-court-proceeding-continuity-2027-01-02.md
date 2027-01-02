# Batch 16B — order, court and proceeding continuity audit

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded technical lifecycle-identity package  
**Package accounting:** 2/6 accepted (33.33%); Batch 16C–16F remain open.  
**Verification baseline:** `a38450628ebb5b87d53c54f7f6c5254933491b82`, exact-head full CI [53346817749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53346817749) passed, including the 408-target Lean build and executable model inventory.

## 1. Acceptance scope

Batch 16B audits application, interim/final protection order, order term, variation, warrant, seizure order, service, costs, appeal/review, offence and court identity across ss 4–17. The test is whether facts from one order, court, proceeding, service event or document can incorrectly satisfy a predicate belonging to another. This audit accepts only DVA wording and DVA-only identity joins; external procedures and qualifications remain opaque.

## 2. Lifecycle inventory — 12/12 families reviewed

| Lifecycle family | Accepted evidence | Continuity invariant |
|---|---|---|
| Application and capture (s 4) | U-158/U-159, U-161, U-181/U-182, U-185/U-200 | Captured application, applicant, clerk information and submitted document remain bound to the same application and event. |
| Interim protection order (s 5) | U-185, U-194, U-209, U-213–U-218 | Interim-order identity, respondent, court and order terms are preserved when later warrant/proceeding predicates refer to that order. |
| Final protection order (s 6) | U-187, U-189–U-197, U-202/U-203 | Issuing court, order, parties, service record, forwarding clerk and downstream decisions remain bound to the same final order. |
| Order variation (s 10) | U-196/U-197, U-239 | Variation application and court decision resolve to the same DVA proceeding and current final-order lifecycle. |
| Warrant lifecycle (s 8) | U-183, U-193/U-194, U-213–U-218 | Initial/further warrant, affidavit, issuing court, source order and parties are correlated; a further warrant cannot be substituted from another lifecycle. |
| Seizure order (s 9) | U-219, U-222 | Section 9(1) is a standalone seizure-order route with no s 5/s 6 prerequisite; s 9(2) clerk/court terminology follows the s 9(1) seizure-order court. |
| Notification and service (ss 4A, 10, 13) | U-181–U-184, U-186, U-198/U-199, U-201/U-202, U-208, U-231–U-246 | Notice, service event, recipient, document and source order remain identity-bound; shared-residence and prescribed-service alternatives are not conflated. |
| Costs (s 15) | U-204–U-206 and Section15Section6LifecycleJoin.lean | Costs are attached to the actual DVA proceeding/order lifecycle; discretionary and mandatory routes remain distinct. U-076 cross-reference interpretation remains open. |
| Appeal/review (s 16) | Section16AppealReviewCrossReference.lean; act_only_core_s16_current_appeal_review_cross_references_apply | Appeal/review cross-references activate only for DVA proceedings and the appeal/review proceeding identity equals the DVA proceeding identity. |
| Offence and penalty (s 17) | U-163; Section17ECSP.lean; s 17(1)(a) current s 7 order-term breach projection | Offence routes map to the correct DVA source condition and order term; s 17(3) ECSP failures map injectively to s 5B(11)(a)–(d). |
| Professional/court jurisdiction (s 5(1A)) | U-249/U-250 | Social-worker qualification is same-person bound; Family Advocate qualification, area and application court are joined. |
| Reporting/order context (ss 2A, 2B, 7) | U-198–U-211 | Report subject, actual report, protection-order context, emergency relief and downstream procedure remain tied to the correct person/event/order. |

## 3. High-risk cross-order distinctions preserved

1. **s 9(1) versus s 9(4):** the seizure order does not require a pre-existing s 5 interim or s 6 final protection order. The separate s 9(4)(a) notification route remains conditional on a s 6 final order. The latter is not back-projected into the former.
2. **s 9(2) court identity:** the clerk refers the record to the court that made the s 9(1) seizure order, not a protection-order court.
3. **s 8 further warrant:** the further warrant and affidavit must resolve to the existing warrant/order lifecycle, not merely to a matching respondent or court in another proceeding.
4. **s 10 variation:** both the application and court decision are joined to the same s 6 final-order lifecycle.
5. **s 13 service:** the service event and document are bound to the relevant s 5/s 6 source route, recipient and shared-residence/prescribed-service alternative.
6. **s 15 costs:** costs attach to the actual DVA proceeding; U-076's s 15(2)(c)–(d) cross-reference anomaly remains a legal hold, not an inferred correction.
7. **s 16 appeal/review:** only the current amended DVA cross-references (Magistrates' Courts Act 1944 and Superior Courts Act 2013) are represented as opaque referents. The same DVA proceeding identity is required. External appeal/review grounds, procedures and jurisdiction are not imported.

## 4. Section 16 current-only correction

The active module DVAActOnly/Section16AppealReviewCrossReference.lean is current-only. It records the two current referents, requires the appeal/review proceeding identity to equal the DVA proceeding identity when proceedings are under the Act, and includes positive, non-DVA, wrong-proceeding and missing-referent regressions. Superseded Supreme Court Act 1959 wording is not a selectable model target. The commencement interval for the substituted s 16 text remains unresolved under the permitted source boundary.

## 5. Verification and remaining interpretation boundaries

- U-219 s 9(1) standalone seizure-order metadata correction and U-222 s 9(2) clerk/court terminology correction are accepted with positive/negative regressions.
- U-212 s 4A(11) expiry-report prescribed-information/manner projection is accepted by exact-head full CI [53346817749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53346817749), although its older source note had not been updated from “CI pending”.
- U-249/U-250 and U-239–U-246 service/notice joins are accepted bounded sub-gates.
- U-076 (s 15(2)(c)–(d)) remains an explicit legal interpretation hold. U-055 commencement/effective-interval boundaries remain unresolved where the permitted enacted text does not supply a date.
- No external court procedure, professional qualification or delegated instrument content is imported.

## 6. Acceptance

- [x] Application, interim/final order, variation, warrant, seizure order, service, costs, appeal/review, offence and court identity families reviewed.
- [x] Wrong-order, wrong-court, wrong-proceeding, wrong-service-event and wrong-document paths have positive/negative regressions in the cited focused sub-gates.
- [x] s 9(1) standalone seizure and s 9(4) conditional notification remain distinct.
- [x] s 16 current-only same-proceeding identity and two opaque cross-references are exposed through the active core.
- [x] U-076 and commencement holds remain explicit.
- [x] Exact-head full CI passes at the accepted code baseline.

**Disposition: BATCH 16B ACCEPTED.** This closes the bounded order/court/proceeding identity review. It does not settle U-076, U-055, external appeal/review procedures, Batch 16C–16F, global semantic non-vacuity or independent legal review. Overall Batch 16 progress is **2/6 accepted (33.33%)**.

