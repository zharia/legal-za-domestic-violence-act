# Whole-Act semantic review — AR-011 to AR-020

**Date:** 31 December 2026  
**Batch:** 2 of the 93-rule semantic review.  
**Status:** ACCEPTED — 49/49 nested units source/model/test mapped with reverse traceability; exact-head full CI [53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352) passed.  
**Source:** current consolidated transcription, `source/domestic-violence-act-116-of-1998.md`, ss 3A, 4, 4A and 5.

## Review method

For each rule, compare the current Act text with the active DVA-only predicate, actors, conditions, timing, event/person/matter identities, conditional versus mandatory language, positive/negative/boundary evidence and reverse traceability. A module's existence or successful compilation is not, by itself, semantic acceptance.

## Rule-by-rule disposition

| Rule | Current Act provision | Semantic result |
|---|---|---|
| AR-011 | s 3A(1) | The entry gateway requires a SAPS member, a report of an alleged offence containing an element of physical violence during a domestic-violence incident, and reasonable suspicion that an identified information-holder is in an identified private residence. The report and alleged offence share one incident identity; suspicion is tied to the same member, information-holder and residence. Actual presence is not a precondition. Wrong-incident/member/person/residence and actual-absence regressions are present. Exact-head full CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed for the s 3A identity hardening. |
| AR-012 | s 3A(2) | The execution predicate requires audible demand for admission and notification of the entry purpose. Force is conditional on non-admission and resistance, and limited to what is reasonably necessary. The intended information-holder is bound to the gateway information-holder. The actual-presence observation does not defeat the gateway. Exact-head full CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564) passed for the s 3A identity hardening. Commencement remains unresolved within the permitted source boundary. |
| AR-013 | s 4(1) | Direct applications preserve the DVA-defined complainant, ex parte route, prescribed form/manner, court jurisdiction, clerk/electronic lodgement and the urgent direct-to-court route outside ordinary hours/non-court days. The court and jurisdiction basis are identity-linked. |
| AR-014 | s 4(2) | The clerk's information duty is represented for an unrepresented complainant or representative applicant. The two required subjects remain distinct: relief available under the Act and the right to lodge a criminal complaint where an offence has been committed. Recipient links preserve the actual complainant/representative route. |
| AR-015 | s 4(3) | The on-behalf application route preserves the functionary and material-interest alternatives, written-consent default, and the two statutory exceptions (child where the court considers the application in the child's best interests; person unable to provide required consent in the court's opinion). The actual applicant and complainant identities remain distinct and bound. |
| AR-016 | s 4(4) | A child, or a person on behalf of a child, may apply without the consent or assistance of a parent, guardian or other person. The independent child route is separate from the s 4(3) on-behalf consent mechanism and binds the same DVA-defined child and court. |
| AR-017 | s 4(5)–(6) | The outside-hours/non-court-day consideration power remains conditional on the application information supporting a reasonable belief that harm may occur if the application is not dealt with immediately. Supporting affidavits are permitted where the persons have knowledge of the matter; they are not made mandatory. |
| AR-018 | s 4(7) | Application, supporting-affidavit and other prescribed-information capture is composed with the DVA integrated-repository capture definition. The lifecycle requires the same qualified clerk and repository for the document set, complete prescribed-information inventory and disjoint document identities. The immediate submission duty for applications and supporting affidavits is modelled separately from capture. Prescribed information remains opaque. |
| AR-019 | s 4A(1)–(4) | The three application windows remain distinct: simultaneous with the s 4 application; before final order/discharge where no interim order has been issued; and while an interim or final order is in force, with prescribed form/manner on that route. Joint residence is tied to the same DVA complainant, respondent and residence. Supporting affidavits remain optional. Clerk submission and timing are modelled separately. |
| AR-020 | s 4A(5)–(8) | Prompt consideration is mandatory; additional evidence is discretionary, and any evidence actually considered must form part of the proceedings record. The s 4A(6) notice threshold requires the sworn/affirmed application information and both reasonable-grounds findings. The monitoring direction must select at least one of the three statutory action classes, while “any or all” does not require every class. The commanded member is identity-bound to the named station commander. Notice service on both station commander and respondent is required, but separate service-event identities are not imposed. The Annexure is not disclosed to the respondent, unconditionally. U-125 to U-129 track these corrections; exact-head CI for the final integrated corrections is pending. |

## Corrections discovered during this batch

- **U-125 — s 4A(7), empty action selection:** the original universal action condition was vacuously satisfied by an empty list. The direction now requires at least one selected action, without requiring all three.
- **U-126 — s 4A(8), unsupported distinct service events:** removed the condition that the station commander and respondent must be served in distinct events. Both recipients and prescribed manner remain mandatory; a same-event case is not excluded.
- **U-127 — s 4A(8), conditional confidentiality:** Annexure non-disclosure was formerly nested beneath presence of an Annexure identity. It is now unconditional; an identified Annexure must still be attached.
- **U-128 — s 4A(7), command identity:** added the commanding-officer identity and requires it to equal the station commander named in the direction.
- **U-129 — s 4A(5)–(6), optional additional evidence:** removed the requirement that additional evidence must have been considered before a notice can issue. The court may rely on the sworn application where it establishes the statutory grounds. Evidence actually considered remains subject to the s 4A(5) record requirement.

## Commencement and interpretation boundary

The models describe the current consolidated statutory text; they do not assert that inserted provisions are presently operative where commencement remains unresolved. The commencement interval for ss 3A and 4A under Act 14 of 2021 remains a separate verification hold under the repository's permitted source boundary. The model does not decide the meaning of “reasonably possible”, “reasonable grounds”, “as soon as is reasonably possible”, or the content of delegated prescribed forms/manner.

## Verification and acceptance

The earlier s 3A identity batch passed exact-head full CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564). The s 4A action-selection and service-event corrections passed full CI at the earlier integrated checkpoint [53034230538](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53034230538). The subsequent U-124–U-129 changes, including the final recipient regressions, unconditional Annexure confidentiality, commander identity and optional-evidence threshold, are included in exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114), which passed all stages including executable model inventory. That run verified the correction increment, not the entire AR-011–020 review; AR-011–AR-020 was subsequently accepted in Batches 2/3 with source/model/test mapping and reverse traceability. The remaining global Stage 1 gate is semantic/version/proof/test acceptance across 720 source units; structural source-path and reverse-ID mapping are accepted.

## Historical remaining-batch plan (superseded by the acceptance record below)

- Complete any remaining AR-011–020 nested-unit source/semantic and reverse-traceability checks; this note does not close all 720-unit review obligations.
- **Batch 3:** AR-021–030, covering the remaining s 4A execution/capture lifecycle and s 5 order/child-investigation provisions.
- Continue in ten-rule groups through AR-093. Each batch must include source reconciliation, actor/trigger/identity review, positive/negative/boundary regressions, reverse traceability and exact-head CI.



## Batch 2 nested-unit acceptance matrix — 49 units

| Canonical source-unit ID | Statutory unit | Active DVA-only module(s) | Predicate/theorem/regression evidence |
|---|---|---|---|
| `DVA:component:s-3a` | s 3A | `DVAActOnly.Section3APrivateResidenceEntry` | GatewayAvailable; EntryExecutionCompliant; report/offence/suspicion identities; U-155 same-incident typed DVA evidence link |
| `DVA:s-3a:L723:1` | s 3A(1) | `DVAActOnly.Section3APrivateResidenceEntry` | GatewayAvailable; EntryExecutionCompliant; report/offence/suspicion identities; U-155 same-incident typed DVA evidence link |
| `DVA:s-3a:L725:a` | s 3A(1)(a) | `DVAActOnly.Section3APrivateResidenceEntry` | GatewayAvailable; EntryExecutionCompliant; report/offence/suspicion identities; U-155 same-incident typed DVA evidence link |
| `DVA:s-3a:L728:b` | s 3A(1)(b) | `DVAActOnly.Section3APrivateResidenceEntry` | GatewayAvailable; EntryExecutionCompliant; report/offence/suspicion identities; U-155 same-incident typed DVA evidence link |
| `DVA:s-3a:L733:2` | s 3A(2) | `DVAActOnly.Section3APrivateResidenceEntry` | GatewayAvailable; EntryExecutionCompliant; report/offence/suspicion identities; U-155 same-incident typed DVA evidence link |
| `DVA:s-3a:L735:a` | s 3A(2)(a) | `DVAActOnly.Section3APrivateResidenceEntry` | GatewayAvailable; EntryExecutionCompliant; report/offence/suspicion identities; U-155 same-incident typed DVA evidence link |
| `DVA:s-3a:L738:b` | s 3A(2)(b) | `DVAActOnly.Section3APrivateResidenceEntry` | GatewayAvailable; EntryExecutionCompliant; report/offence/suspicion identities; U-155 same-incident typed DVA evidence link |
| `DVA:component:s-4` | s 4 | `DVAActOnly.Section4Applications` | Section component/structural source node |
| `DVA:s-4:L745:1` | s 4(1) | `DVAActOnly.Section4Applications`, `DVAActOnly.Court` | DirectApplicationPermitted; same complainant, court/jurisdiction, ex parte, prescribed form/manner and urgent direct-lodgement route |
| `DVA:s-4:L746:a` | s 4(1)(a) | `DVAActOnly.Section4Applications`, `DVAActOnly.Court` | DirectApplicationPermitted; same complainant, court/jurisdiction, ex parte, prescribed form/manner and urgent direct-lodgement route |
| `DVA:s-4:L749:b` | s 4(1)(b) | `DVAActOnly.Section4Applications`, `DVAActOnly.Court` | DirectApplicationPermitted; same complainant, court/jurisdiction, ex parte, prescribed form/manner and urgent direct-lodgement route |
| `DVA:s-4:L750:i` | s 4(1)(b)(i) | `DVAActOnly.Section4Applications`, `DVAActOnly.Court` | DirectApplicationPermitted; same complainant, court/jurisdiction, ex parte, prescribed form/manner and urgent direct-lodgement route |
| `DVA:s-4:L753:aa` | s 4(1)(b)(i)(aa) | `DVAActOnly.Section4Applications`, `DVAActOnly.Court` | DirectApplicationPermitted; same complainant, court/jurisdiction, ex parte, prescribed form/manner and urgent direct-lodgement route |
| `DVA:s-4:L755:bb` | s 4(1)(b)(i)(bb) | `DVAActOnly.Section4Applications`, `DVAActOnly.Court` | DirectApplicationPermitted; same complainant, court/jurisdiction, ex parte, prescribed form/manner and urgent direct-lodgement route |
| `DVA:s-4:L759:ii` | s 4(1)(b)(ii) | `DVAActOnly.Section4Applications`, `DVAActOnly.Court` | DirectApplicationPermitted; same complainant, court/jurisdiction, ex parte, prescribed form/manner and urgent direct-lodgement route |
| `DVA:s-4:L763:2` | s 4(2) | `DVAActOnly.Section4Applications` | ClerkInformationDuty; both Act-relief and criminal-complaint information; recipient route |
| `DVA:s-4:L767:a` | s 4(2)(a) | `DVAActOnly.Section4Applications` | ClerkInformationDuty; both Act-relief and criminal-complaint information; recipient route |
| `DVA:s-4:L769:b` | s 4(2)(b) | `DVAActOnly.Section4Applications` | ClerkInformationDuty; both Act-relief and criminal-complaint information; recipient route |
| `DVA:s-4:L772:3` | s 4(3) | `DVAActOnly.Section4Applications`, `DVAActOnly.Functionary` | OnBehalfApplicationQualifies; functionary/material-interest alternatives; consent and two exceptions; applicant/complainant identity |
| `DVA:s-4:L773:a` | s 4(3)(a) | `DVAActOnly.Section4Applications`, `DVAActOnly.Functionary` | OnBehalfApplicationQualifies; functionary/material-interest alternatives; consent and two exceptions; applicant/complainant identity |
| `DVA:s-4:L777:b` | s 4(3)(b) | `DVAActOnly.Section4Applications`, `DVAActOnly.Functionary` | OnBehalfApplicationQualifies; functionary/material-interest alternatives; consent and two exceptions; applicant/complainant identity |
| `DVA:s-4:L780:i` | s 4(3)(b)(i) | `DVAActOnly.Section4Applications`, `DVAActOnly.Functionary` | OnBehalfApplicationQualifies; functionary/material-interest alternatives; consent and two exceptions; applicant/complainant identity |
| `DVA:s-4:L783:ii` | s 4(3)(b)(ii) | `DVAActOnly.Section4Applications`, `DVAActOnly.Functionary` | OnBehalfApplicationQualifies; functionary/material-interest alternatives; consent and two exceptions; applicant/complainant identity |
| `DVA:s-4:L785:4` | s 4(4) | `DVAActOnly.Section4Applications`, `DVAActOnly.Court` | ChildIndependentApplicationPermitted; under-18 and representative routes; no parental consent/assistance requirement |
| `DVA:s-4:L789:5` | s 4(5) | `DVAActOnly.Section4Applications`, `DVAActOnly.Court` | OutsideHoursConsiderationAvailable; same application/court/complainant; immediate-harm gateway |
| `DVA:s-4:L794:6` | s 4(6) | `DVAActOnly.Section4Applications` | SupportingAffidavitMayAccompany; knowledge-of-matter condition; same-application link; optionality |
| `DVA:s-4:L797:7` | s 4(7) | `DVAActOnly.Section4Applications`, `DVAActOnly.Section4CaptureLifecycle` | Immediate clerk submission and capture of application/all supporting affidavits; same clerk/repository; document identity/disjointness |
| `DVA:s-4:L798:a` | s 4(7)(a) | `DVAActOnly.Section4Applications`, `DVAActOnly.Section4CaptureLifecycle` | Immediate clerk submission and capture of application/all supporting affidavits; same clerk/repository; document identity/disjointness |
| `DVA:s-4:L802:b` | s 4(7)(b) | `DVAActOnly.Section4Applications`, `DVAActOnly.Section4CaptureLifecycle` | Immediate clerk submission and capture of application/all supporting affidavits; same clerk/repository; document identity/disjointness |
| `DVA:component:s-4a` | s 4A | `DVAActOnly.Section4AApplicationWindow` | Section 4A structural component |
| `DVA:s-4a:L808:1` | s 4A(1) | `DVAActOnly.Section4AApplicationWindow`, `DVAActOnly.Section4AResidenceDefinitionLink`, `DVAActOnly.Section4ASupportingAffidavits`, `DVAActOnly.Section4CaptureLifecycle` | Three distinct application windows; same complainant/respondent/joint residence; optional affidavit; timely clerk submission/capture |
| `DVA:s-4a:L810:a` | s 4A(1)(a) | `DVAActOnly.Section4AApplicationWindow`, `DVAActOnly.Section4AResidenceDefinitionLink`, `DVAActOnly.Section4ASupportingAffidavits`, `DVAActOnly.Section4CaptureLifecycle` | Three distinct application windows; same complainant/respondent/joint residence; optional affidavit; timely clerk submission/capture |
| `DVA:s-4a:L814:b` | s 4A(1)(b) | `DVAActOnly.Section4AApplicationWindow`, `DVAActOnly.Section4AResidenceDefinitionLink`, `DVAActOnly.Section4ASupportingAffidavits`, `DVAActOnly.Section4CaptureLifecycle` | Three distinct application windows; same complainant/respondent/joint residence; optional affidavit; timely clerk submission/capture |
| `DVA:s-4a:L818:2` | s 4A(2) | `DVAActOnly.Section4AApplicationWindow`, `DVAActOnly.Section4AResidenceDefinitionLink`, `DVAActOnly.Section4ASupportingAffidavits`, `DVAActOnly.Section4CaptureLifecycle` | Three distinct application windows; same complainant/respondent/joint residence; optional affidavit; timely clerk submission/capture |
| `DVA:s-4a:L820:a` | s 4A(2)(a) | `DVAActOnly.Section4AApplicationWindow`, `DVAActOnly.Section4AResidenceDefinitionLink`, `DVAActOnly.Section4ASupportingAffidavits`, `DVAActOnly.Section4CaptureLifecycle` | Three distinct application windows; same complainant/respondent/joint residence; optional affidavit; timely clerk submission/capture |
| `DVA:s-4a:L822:b` | s 4A(2)(b) | `DVAActOnly.Section4AApplicationWindow`, `DVAActOnly.Section4AResidenceDefinitionLink`, `DVAActOnly.Section4ASupportingAffidavits`, `DVAActOnly.Section4CaptureLifecycle` | Three distinct application windows; same complainant/respondent/joint residence; optional affidavit; timely clerk submission/capture |
| `DVA:s-4a:L825:3` | s 4A(3) | `DVAActOnly.Section4AApplicationWindow`, `DVAActOnly.Section4AResidenceDefinitionLink`, `DVAActOnly.Section4ASupportingAffidavits`, `DVAActOnly.Section4CaptureLifecycle` | Three distinct application windows; same complainant/respondent/joint residence; optional affidavit; timely clerk submission/capture |
| `DVA:s-4a:L828:4` | s 4A(4) | `DVAActOnly.Section4AApplicationWindow`, `DVAActOnly.Section4AResidenceDefinitionLink`, `DVAActOnly.Section4ASupportingAffidavits`, `DVAActOnly.Section4CaptureLifecycle` | Three distinct application windows; same complainant/respondent/joint residence; optional affidavit; timely clerk submission/capture |
| `DVA:s-4a:L831:5` | s 4A(5) | `DVAActOnly.Section4AConsideration` | Prompt consideration; additional evidence discretionary; evidence actually considered enters record |
| `DVA:s-4a:L836:6` | s 4A(6) | `DVAActOnly.Section4AConsideration`, `DVAActOnly.Section4AIssuanceLifecycle` | Sworn/affirmed application and both reasonable-grounds findings; additional evidence not mandatory (U-129) |
| `DVA:s-4a:L839:a` | s 4A(6)(a) | `DVAActOnly.Section4AConsideration`, `DVAActOnly.Section4AIssuanceLifecycle` | Sworn/affirmed application and both reasonable-grounds findings; additional evidence not mandatory (U-129) |
| `DVA:s-4a:L842:b` | s 4A(6)(b) | `DVAActOnly.Section4AConsideration`, `DVAActOnly.Section4AIssuanceLifecycle` | Sworn/affirmed application and both reasonable-grounds findings; additional evidence not mandatory (U-129) |
| `DVA:s-4a:L846:7` | s 4A(7) | `DVAActOnly.Section4A7MonitoringDirections` | At least one of three action classes; same notice/member/parties/residence; station commander identity; conditional entry/force |
| `DVA:s-4a:L851:a` | s 4A(7)(a) | `DVAActOnly.Section4A7MonitoringDirections` | At least one of three action classes; same notice/member/parties/residence; station commander identity; conditional entry/force |
| `DVA:s-4a:L855:b` | s 4A(7)(b) | `DVAActOnly.Section4A7MonitoringDirections` | At least one of three action classes; same notice/member/parties/residence; station commander identity; conditional entry/force |
| `DVA:s-4a:L858:c` | s 4A(7)(c) | `DVAActOnly.Section4A7MonitoringDirections` | At least one of three action classes; same notice/member/parties/residence; station commander identity; conditional entry/force |
| `DVA:s-4a:L860:i` | s 4A(7)(c)(i) | `DVAActOnly.Section4A7MonitoringDirections` | At least one of three action classes; same notice/member/parties/residence; station commander identity; conditional entry/force |
| `DVA:s-4a:L863:ii` | s 4A(7)(c)(ii) | `DVAActOnly.Section4A7MonitoringDirections` | At least one of three action classes; same notice/member/parties/residence; station commander identity; conditional entry/force |
| `DVA:s-4a:L867:8` | s 4A(8) | `DVAActOnly.Section4A8NoticeService`, `DVAActOnly.Section4APrescribedLink` | Both recipients served; prescribed manner; unconditional Annexure non-disclosure; same event not excluded |

### Reverse module-to-source map

- `DVAActOnly.Section3APrivateResidenceEntry`: all seven s 3A units; report/offence/suspicion identities, typed DVA evidence, same incident, officer/information-holder/residence, entry/force conditions (including U-155).
- `DVAActOnly.Section4Applications`: all 22 s 4 units; direct, clerk-information, on-behalf, child-independent, outside-hours and optional-affidavit routes.
- `DVAActOnly.Section4CaptureLifecycle`: s 4(7)(a)–(b); immediate submission and capture, same clerk/repository, document identity/disjointness.
- `DVAActOnly.Section4AApplicationWindow`, `Section4AResidenceDefinitionLink`, `Section4ASupportingAffidavits`: s 4A(1)–(4); distinct application windows, joint-residence/party links and optional affidavits.
- `DVAActOnly.Section4AConsideration`, `Section4AIssuanceLifecycle`: s 4A(5)–(6); prompt consideration, discretionary evidence and the issuance threshold.
- `DVAActOnly.Section4A7MonitoringDirections`: s 4A(7); action classes, at least one selected, same notice/member/parties/residence and station-commander identity.
- `DVAActOnly.Section4A8NoticeService`, `Section4APrescribedLink`: s 4A(8); both recipients, prescribed manner and unconditional Annexure non-disclosure.

### Source/version and acceptance

The s 3A/s 4A Act 14/2021 s 28(1) commencement hold remains; prescribed instruments and external content remain opaque. All listed modules are imported by the active core. **49/49 units are mapped and Batch 2 is accepted** for source/model/test mapping and reverse traceability. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)).


## Final acceptance — Batch 2 (1 January 2027)

Batch 2 AR-011–AR-020 is accepted for 49/49 nested source units: seven s 3A, 22 s 4 and 20 s 4A(1)–(8). Every unit is mapped to active DVA-only modules and predicate/test evidence; the reverse module-to-source map is recorded above. All modules are reachable from the active core. U-155 adds same-incident identity for typed s 1 domestic-violence evidence in s 3A. Exact-head full CI passed at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([53110222352](https://github.com/zharia/legal-za-domestic-violence-act)).

Batch 3 AR-021–AR-030 is accepted separately in `source/b2-ar021-ar030-semantic-review-2026-12-31.md`; it includes seven shared s 4A units and the s 17(2) interface. Global A5, 720-row/693-unit reverse traceability, A1 and independent legal-review gates remain open.

## U-161 — s 4A(5)/(6) optional additional evidence proof correction

The earlier optional-evidence theorem was tautological: it accepted an empty-list assumption and returned it. It has been replaced by `dva_s4a_5_consideration_remains_compliant_without_additional_evidence`, which derives a compliant empty-evidence consideration from any otherwise compliant s 4A(5) record. All mandatory application, clerk-submission, same-court, same-application and prompt-consideration facts remain intact; evidence-record and duplicate constraints remain correctly discharged for the empty list.

The s 4A(6) `dva_s4a_6_issuance_does_not_require_additional_evidence` now composes this preservation result with the same notice threshold and proves that an issued notice remains issued and lifecycle-linked when no additional evidence is taken. Both theorems are exposed in `DomesticViolenceActCore.lean`. Exact-head full CI passed at `7e83868c90521604f21b948ffc9c334c509e4daa` ([workflow 53118109794](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53118109794)). This closes the specific proof-vacuity defect; it does not close the global Batch 16E audit.
