# U-368 — clerk-of-the-court paragraph-to-consumer reverse traceability acceptance

**Date:** 2 January 2027  
**Status:** ACT-ONLY OCCURRENCE / CONSUMER TRACEABILITY ACCEPTED; EXTERNAL APPOINTMENT AND COMMENCEMENT BOUNDARIES SEPARATE  
**DVA anchor:** s 1(1), definition of “clerk of the court”; operative uses in ss 4, 4A, 5, 6, 7, 8, 9, 10, 13 and 18A  
**Related work:** U-342, U-365  
**Base exact-head full CI:** [53336516520](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53336516520) passed at `0dcd3b4d3fb7027d150517447f43d662c9042a79`. This U-368 increment is documentation-only; its synchronised head must pass CI.

## 1. Reconciled source universe

U-342 classifies all 31 literal locators. U-365 assigns every locator group to its exact DVA subsection/paragraph family and distinguishes office definition, individual actor, recipient, service-agent alternative and directive-subject roles. The source references are the B1 enacted-Act/amending-Act collations listed in U-342 and U-365.

| DVA source group | Exact paragraph family | Active Act-only consumer / reverse-traceability anchor |
|---|---|---|
| s 1 definition (3 locators) | Clerk appointed under referenced s 13, expressly including assistant clerk so appointed | `ClerkOfCourt.lean`; two-role constructor inventory; `DVASection1ClerkOfCourtQualifies`; `dva_s1_clerk_of_court_requires_section13_appointment`; positive clerk/assistant and negative unqualified examples. |
| s 4 (4) | ss 4(1)(b)(i)(aa), 4(2), 4(7)(a), 4(7)(b) | `ClerkConsumers.lean`; filing route, clerk information duty and immediate submission duty; `dva_s4_2_clerk_information_requires_DVA_defined_clerk`, same-clerk/party joins, `dva_s4_7_b_clerk_submission_requires_same_qualified_clerk`, immediate application/affidavit theorem and negative route regressions. |
| s 4A (4) | ss 4A(2)(a), 4A(4), 4A(9)(a), 4A(9)(b) | `ClerkConsumers.lean`; monitoring application filing, court submission, outcome/notice and certified-copy duties; `dva_s4a_4_clerk_submission_requires_same_qualified_clerk`, `dva_s4a_9_a_notifications_require_same_qualified_clerk`, trigger/notification proofs and positive/negative examples. |
| s 5 (8) | ss 5(3)(a), (c); 5(4)(a)–(c); 5(5)(b); 5(7)–(8) lifecycle | `ClerkConsumersSections5And6.lean`, `Section5CaptureLifecycle.lean`; service-agent alternative, interim/no-order notification, service, capture and forwarding. Theorems bind the same qualified clerk, require positive event/order/notice identities and reject zero identities. |
| s 6 (4) | ss 6(2)(b), 6(5), 6(6)(a)–(b) | `ClerkConsumersSections5And6.lean`, `Section6CaptureLifecycle.lean`; return-date notifications, service-agent alternative and order/warrant forwarding; `dva_s6_2a_*`, `dva_s6_2b_*` and `dva_s6_6a_*` positive-identity and zero-identity regressions. |
| s 7 (1) | s 7(4A)(e) | `ClerkConsumersSections7To13.lean`; `DVASection7_4ARecordCertificationQualifies`; qualified-clerk certification and electronic-transcriber alternatives remain distinct. |
| s 8 (2) | ss 8(3), 8(4)(d) | `ClerkConsumersSections7To13.lean`; `DVASection8FurtherWarrantDutySatisfied` and `DVASection8DuplicateOriginalRecipientQualifies`; issuer and recipient roles remain distinct; receipt is not turned into a clerk duty. |
| s 9 (2) | ss 9(2), 9(4)(a) | `ClerkConsumersSections7To13.lean`, `Section9WeaponSeizure.lean`; record referral and final-order notification, separate station-commander/National-Commissioner recipients; `dva_s9_4_a_triggered_notification_requires_positive_event_identity` and zero-event rejection. |
| s 10 (1) | s 10(3) | `ClerkConsumersSections7To13.lean`, `Section10Variation.lean`; variation/set-aside notice forwarding to both parties; `dva_s10_3_triggered_notice_requires_positive_identity` and zero-identity rejection. |
| s 13 (1) | s 13(1)(a) | `ClerkConsumersSections7To13.lean`, `Section13ServiceAndFees.lean`; clerk/sheriff/peace-officer alternatives, non-exclusive route and location rules; positive and negative service-actor regressions. |
| s 18A (1) | s 18A(3) | `Section18ADirectives.lean`; `DVASection18ADirectiveEventCompliant`; `dva_s18a_disciplinary_steps_cover_every_DVA_defined_clerk`; the Act's class-level requirement is represented without importing directive content or disciplinary procedure. |

The source-group counts sum to the 31 U-342 locators. Composite s 5/s 6 lifecycle references remain grouped by statutory paragraph and are not reinterpreted as 31 independent duties.

## 2. Definition and external boundary

The DVA definition contains two included roles: clerk and assistant clerk. Both carry the same opaque qualification that the person is appointed under the referenced Magistrates' Courts Act s 13. The Act-only model preserves that exact cross-reference as a proposition. It does not import the Magistrates' Courts Act's appointment procedure, eligibility test or any other content; it does not assert that a real person satisfies the qualification.

The Act 14/2021 s 2 effective interval is unresolved under the permitted source corpus because its own commencement clause is proclamation-dependent. This remains a separate statutory status boundary, not a missing source/consumer map. No proclamation or external evidence is imported.

## 3. Acceptance decision

U-342's 31-hit classification, U-365's exact paragraph/role map, the 11 source-group consumer matrix above, the existing module predicates and proof/test anchors collectively close the A5 “clerk of the court” term within the Act-only corpus.

- [x] All 31 locators assigned to exact DVA provision/paragraph families.
- [x] Office, individual actor, recipient, service-agent alternative and directive-subject roles distinguished.
- [x] All 11 section/definition groups linked to active Act-only consumers.
- [x] Key qualified-clerk, event, order, document and recipient identity proofs identified.
- [x] Positive/negative regression evidence identified for material routes.
- [x] External appointment test retained as an opaque cross-reference.
- [x] Act 14/2021 s 2 commencement interval recorded as unresolved; no date inferred.
- [ ] Independent qualified South African legal review remains a whole-project release gate, not a per-term acceptance dependency.
- [ ] Exact-head full CI for this documentation-synchronised U-368 commit.

**A5 effect:** clerk of the court is accepted as the 50th of 52 bounded per-occurrence term dispositions. The remaining queue is close relationship and harassment: **50/52 accepted; 2/52 open**. This is term-disposition accounting, not a whole-project legal-completeness percentage.
