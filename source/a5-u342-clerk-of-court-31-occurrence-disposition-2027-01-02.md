# U-342 — clerk of the court 31-occurrence disposition and role inventory

**Date:** 2 January 2027  
**Status:** A5 ACT-ONLY OCCURRENCE / CONSUMER CLOSURE ACCEPTED UNDER U-368  
**DVA anchor:** s 1(1), definition of “clerk of the court”; operative uses in ss 4, 4A, 5, 6, 7, 8, 9, 10, 13 and 18A.

## 1. Occurrence inventory

The secondary consolidated-text index records 31 literal occurrences, grouped by section:

| Context | Hits | Transcription line locators | Classification |
|---|---:|---|---|
| s 1 definition | 3 | 125, 126 | Defined-person/status rule; clerk and expressly included assistant clerk share the same appointment condition. |
| s 4 | 4 | 761, 772, 806, 810 | Lodgement, clerk information/submission duties and capture actor; distinguish office, responsible clerk and captured-document actor. |
| s 4A | 4 | 828, 836, 879, 901 | Monitoring application, submission/notification and capture duties; each statutory trigger remains separate. |
| s 5 | 8 | 955, 961, 969, 974, 978, 988, 994, 1009 | Service-agent alternative, notification, court-directed service, capture and forwarding; no clerk duty is inferred where the subsection assigns a different actor. |
| s 6 | 4 | 1358, 1390, 1393, 1397 | Return-date notification, service, forwarding and capture in the final-order lifecycle. |
| s 7 | 1 | 1556 | True-copy certification route; electronic transcriber is a distinct alternative. |
| s 8 | 2 | 1615, 1649 | Further-warrant issuer and duplicate-original recipient; the latter is a recipient link, not a new duty imposed on the clerk. |
| s 9 | 2 | 1697, 1726 | Record referral and final-order notification; station commander and National Commissioner remain distinct recipients. |
| s 10 | 1 | 1767 | Forwarding notice of variation/set-aside outcome to the parties. |
| s 13 | 1 | 1835 | Service-agent alternative; the clerk is not conflated with the sheriff or peace officer. |
| s 18A | 1 | 2012 | DVA-defined clerk class to which the DVA requires directives to apply; actual directive content and disciplinary procedure remain excluded. |

The transcription line numbers are locators only. The source-first consumer audit in `source/dva-section1-clerk-in-scope-consumer-audit-2026-12-28.md` contains the provision-by-provision role map; the section B1 collations are listed below.

## 2. Definition and role inventory

The DVA definition is one unnumbered source parent, `DVA:s1-def:L117:clerk-of-the-court`. It covers a clerk appointed under s 13 of the Magistrates' Courts Act, 1944, and expressly includes an assistant clerk so appointed. The external appointment qualification remains an opaque cross-reference. No appointment procedure, eligibility test or content from the Magistrates' Courts Act is imported.

The active DVA-only model is `DVASection1ClerkOfCourtQualifies` in `DVAActOnly/ClerkOfCourt.lean`. The role type has two constructors: `.clerk` and `.assistantClerk`. This increment strengthens the previous length-only inventory with:
- `dva_s1_clerk_of_court_roles_are_nodup`: the two-entry role list contains no duplicates;
- `dva_s1_clerk_of_court_role_is_in_inventory`: every constructor belongs to the list;
- corresponding active-core projections; and
- an executable Main inventory line reporting the two unique and exhaustive roles.

The proof establishes the completeness of the DVA role enumeration, not the real-world appointment status of any person.

## 3. Consumer and identity map

- **s 4 and s 4A:** `DVAActOnly/ClerkConsumers.lean` models lodgement, information, submission and notification roles. `DVAActOnly/CaptureConsumers.lean` separately binds each capture document to the same qualified clerk.
- **s 5 and s 6:** `DVAActOnly/ClerkConsumersSections5And6.lean` models service-agent, notification and forwarding routes; `DVAActOnly/Section5CaptureLifecycle.lean` and `Section6CaptureLifecycle.lean` compose capture with the relevant order/service events.
- **s 7(4A)(e):** `DVAActOnly/ClerkConsumersSections7To13.lean` preserves the clerk certification and electronic-transcriber alternatives.
- **s 8:** the same module distinguishes further-warrant issuance from receipt of a duplicate original; the recipient route does not invent a clerk duty.
- **s 9:** `DVAActOnly/Section9WeaponSeizure.lean` consumes the qualified clerk in the referral and final-order notification paths.
- **s 10:** `DVAActOnly/Section10Variation.lean` binds the clerk forwarding notice to the variation/set-aside outcome.
- **s 13:** `DVAActOnly/Section13ServiceAndFees.lean` and its shared-residence lifecycle joins retain the clerk as one service-agent alternative and bind the relevant service actor.
- **s 18A:** `DVAActOnly/Section18ADirectives.lean` applies the DVA's statutory clerk class to directive-coverage and adequate-disciplinary-steps requirements; no directive or disciplinary procedure is reconstructed.

The identity tokens are model correlation values, not authentication of a real-world clerk or event.

## 4. Primary-source reconciliation

- Definition: `source/b1-primary-source-reconciliation-section-1-clerk-of-the-court-2026-12-25.md`.
- s 4 and s 4A: `source/b1-primary-source-reconciliation-sections-4-and-4a-2026-12-24.md`.
- s 5: `source/b1-primary-source-reconciliation-sections-5-and-5a-2026-12-24.md`.
- s 6: `source/b1-primary-source-reconciliation-section-6-2026-12-24.md`.
- s 7: `source/b1-primary-source-reconciliation-section-7-2026-12-24.md`.
- s 8: `source/b1-primary-source-reconciliation-section-8-2026-12-24.md`.
- s 9: `source/b1-primary-source-reconciliation-section-9-2026-12-24.md`.
- s 10: `source/b1-primary-source-reconciliation-section-10-2026-12-24.md`.
- s 13: `source/b1-primary-source-reconciliation-section-13-2026-12-24.md`.
- s 18A: `source/b1-primary-source-reconciliation-section-18a-2026-12-24.md`.

The DVA-only source restriction leaves both the original Act and Act 14/2021 s 2 effective intervals unresolved where commencement depends on excluded proclamations. This is an explicit source/commencement hold, not a defect to be patched by importing proclamation content.

## 5. Acceptance and remaining work

- [x] All 31 located occurrences assigned to their DVA section/context.
- [x] Definition parent and the two included role constructors identified.
- [x] All identified operative consumer families mapped to active DVA-only modules.
- [x] Clerk office, individual actor, recipient, service-agent, capture-actor and statutory class roles distinguished.
- [x] Role inventory strengthened from length-only to duplicate-free and exhaustive constructor coverage.
- [x] Active-core projections and executable Main inventory output added.
- [x] Exact-head full CI including executable model inventory: code head `0eadc9bcf530c9fc1e272ed8ada1635cca6a4cc7`, run [53317295972](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53317295972); documentation-synchronised head `09737d226bd952c107bd9d67c209805871ee5e02`, run [53317615158](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53317615158).
- [x] Complete source paragraph reconciliation and consumer-by-consumer reverse traceability under U-365/U-368; the commencement interval remains separately unresolved.
- [x] Keep the external Magistrates' Courts Act s 13 appointment qualification opaque; no external content imported.
- [ ] Independent qualified South African legal review remains a whole-project release gate.

**Accounting:** U-342/U-365/U-368 close the A5 “clerk of the court” term within the Act-only corpus. The external appointment rule and Act 14/2021 s 2 commencement interval remain separately unresolved; neither is filled by external evidence. A5 advances to 50/52.

## 6. Resume point

After exact-head CI passes, reconcile the source/version status against the current Act baseline without using proclamation contents. Keep the appointment qualification opaque. Do not mistake the role-list proof for verification that any actual person is appointed under the external provision.


## U-365 — paragraph and role reconciliation — 2 January 2027

U-365 maps all 31 U-342 occurrences to exact DVA subsection/paragraph families and distinguishes office definition, actor, recipient, service-agent alternative and directive-subject roles. It reuses the existing B1 source collations; it does not resolve the external Magistrates' Courts Act s 13 appointment qualification or the Act 14/2021 s 2 effective interval. A5 remains **47/52 accepted; 5/52 open**.
