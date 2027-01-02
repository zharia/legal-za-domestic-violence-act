# DVA section 1 “clerk of the court” — in-scope consumer audit — 28 December 2026

## Scope and source rule

This audit classifies literal “clerk” references in the repository's current DVA text transcription. The transcription is a navigation aid, not a substitute for the enacted Act/amending-Act sources. The section 1 definition covers a clerk appointed under s 13 of the Magistrates' Courts Act and includes an assistant clerk so appointed; that appointment condition is an opaque external cross-reference.

Only Act 116 of 1998 and provisions of amending Acts that amend it are formalised. Prescribed forms/manner and external appointment rules remain opaque. No external service procedure, regulation, directive, disciplinary rule, Legal Aid material or other instrument is imported.

## In-scope DVA consumer map

| DVA provision | Clerk use | Act-only representation |
|---|---|---|
| s 4(1)(b)(i)(aa)–(bb) | Application may be lodged with clerk or electronically; urgent direct-to-court route under s 4(1)(b)(ii) remains separate | `DVASection4ApplicationLodgementQualifies` in `DVAActOnly/ClerkConsumers.lean`; clerk route binds same qualified clerk; urgent route retains urgency, time/day and compliance with any court direction. |
| s 4(2) | If complainant or s 4(3) applicant is unrepresented, clerk informs them of DVA relief and, if respondent committed an offence, right to lay criminal complaint | `DVASection4ClerkInformationDutySatisfied`; same clerk, recipient role/identity, unrepresented trigger, offence-conditional notice and opaque prescribed manner. |
| s 4(7)(a)–(b) | Clerk captures application/affidavits/other prescribed information and immediately submits application and supporting affidavits to court | Capture kinds are linked in `DVAActOnly/CaptureConsumers.lean`; submission is `DVASection4ClerkSubmissionDutySatisfied` in `ClerkConsumers.lean`. |
| s 4A(2), (4), (9)(a)–(b) | Clerk/electronic application lodgement; clerk submits application as soon as reasonably possible; clerk notifies outcome/service and forwards certified notice; captures notice/application/returns | `DVASection4AMonitoringApplicationLodgementQualifies`, `DVASection4AClerkSubmissionDutySatisfied`, `DVASection4AClerkNotificationDutiesSatisfied`; capture in `DVASection1CaptureConsumerLinked`. |
| s 5(3)(a), (c) | Clerk is one service-agent alternative; on interim-order issue clerk immediately notifies complainant; captures order | `DVASection5And6DirectedServiceCompliant`, `DVASection5ClerkInterimOrderNotificationSatisfied`; capture in `DVASection1CaptureConsumerLinked`. |
| s 5(4)(a)–(c) | Court may direct clerk to cause respondent service; clerk notifies complainant if no interim order; captures return | `DVASection5ClerkCauseRespondentServiceSatisfied`, `DVASection5ClerkNoInterimOrderNotificationSatisfied`; capture in `DVASection1CaptureConsumerLinked`. |
| s 5(5)(b) | Clerk captures written notice | `DVASection1CaptureConsumerLinked`. |
| s 5(7)(a)–(c), (8)(a)–(b) | Clerk captures return, notifies complainant after respondent service, causes service on complainant, captures return and forwards certified copies to chosen police station | `DVASection5ClerkPostRespondentServiceSatisfied`, `DVASection5ClerkForwardCopiesSatisfied`; capture in `DVASection1CaptureConsumerLinked`. |
| s 6(2A)(a), (2B)(b) | Clerk notifies complainant or both parties of extended/new return date under the distinct non-appearance routes | `DVASection6_2AClerkReturnDateNotificationSatisfied`, `DVASection6_2BClerkNewReturnDateNotificationSatisfied`. |
| s 6(5), (6)(a)–(b) | Clerk is one service-agent alternative; clerk immediately forwards certified final order and warrant to chosen police station; captures final order, warrant and returns | `DVASection5And6DirectedServiceCompliant`, `DVASection6ClerkForwardCopiesSatisfied`; capture in `DVASection1CaptureConsumerLinked`. |
| s 7(4A)(e) | Clerk may certify a true copy of the s 6 hearing record; if electronically recorded, transcriber may certify | `DVASection7_4ARecordCertificationQualifies`; separate clerk/transcriber routes and identity match. |
| s 8(3) | Clerk issues second/further warrant on complainant's qualifying affidavit and existing-warrant status | `DVASection8FurtherWarrantDutySatisfied`. |
| s 8(4)(d) | Clerk is recipient of duplicate original notice forwarded by SAPS member | `DVASection8DuplicateOriginalRecipientQualifies`; recipient link only, no invented clerk duty. |
| s 9(2) | Court directs clerk to refer record copy to station commander; another copy is submitted to National Commissioner | `DVASection9ClerkRecordReferralSatisfied`; external Firearms Control Act consideration remains opaque. |
| s 9(4)(a) | Clerk informs station commander and National Commissioner after final order, as soon as reasonably possible | `DVASection9ClerkFinalOrderNotificationSatisfied`. |
| s 10(3) | Clerk forwards notice to complainant and respondent if order varied or set aside | `DVASection10ClerkNoticeForwardingSatisfied`. |
| s 13(1)(a)–(b) | Clerk is one service-agent alternative; immediate service at listed locations; shared-residence documents must be served by hand on the correct party personally | `DVASection13ServiceCompliant`, `DVASection13SharedResidencePersonalServiceCompliant`; clerk route requires same DVA-qualified clerk. |
| s 18A(1), (3) | Directives must require clerks to comply in performing DVA functions; directives must ensure adequate disciplinary steps against a clerk who fails to comply | `DVASection18ADirectives.lean` consumes `DVASection1ClerkOfCourtQualifies` for the clerk class and binds disciplinary coverage to every DVA-defined clerk. This models the DVA's statutory command only; actual directive text and disciplinary rules remain excluded. |

## Excluded literal use

- **Actual s 18A directives and disciplinary rules:** excluded. The DVA's own s 18A(1), (3) statutory requirements are in scope and are modelled abstractly: the directives must require DVA-defined clerks to comply in performing Act functions, and must ensure adequate disciplinary steps against a clerk who fails to comply. No directive text, disciplinary procedure or external employment rule is imported. s 18A(2) submission and s 18A(4) amendment/withdrawal remain DVA statutory duties.

No external appointment-law content, prescribed form, service regulation, directive, disciplinary rule or other instrument is imported.

## Audit conclusion and remaining acceptance work

The literal clerk references in the current DVA transcription have been classified. All identified operative in-scope consumers in ss 4, 4A, 5, 6, 7(4A), 8, 9, 10, 13 and 18A now have Act-only models or consumer bridges. Actual section 18A directives and disciplinary rules are excluded; the DVA's statutory clerk-compliance and disciplinary safeguards are modelled. This closes the current **consumer-link inventory** for the section 1 clerk definition, subject to independent source/version reconciliation and semantic review.

The A5 term status remains **Partial** until the enacted source hierarchy, amendment operation/effective intervals and exact operative versions are reconciled from permitted Act/amending-Act sources, and the consumer joins receive independent review. Where commencement depends on an external proclamation, the effective date remains unresolved under the scope rule.

## Verification

The latest code increment is `5e3f8d04a9ee7a7f098676aa5dc2092840138ea3`, correcting a negative s 8(3) regression: without the statutory affidavit/warrant-status trigger, no further-warrant duty is activated. Exact-head full CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Current source-unit and verification disposition — 2 January 2027

Canonical source unit: `DVA:s1-def:L117:clerk-of-the-court`. The active DVA-only model and consumer modules bind clerk qualification evidence to the same clerk/actor identity across the identified operative provisions. The detailed predicate/proof/test map is in `source/stage1-section1-caregiver-child-clerk-close-relationship-semantic-tranche-2027-01-02.md`. The Magistrates' Courts Act appointment test remains opaque. Both historical and Act 14/2021 effective intervals remain unresolved because proclamation-derived dates are outside the permitted source corpus. Exact-head full CI [53250587463](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53250587463) passed the full Lean build and executable model inventory; the A5 term remains Partial pending source/version reconciliation and independent review.
