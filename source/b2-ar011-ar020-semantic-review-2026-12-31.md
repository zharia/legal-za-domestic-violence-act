# Whole-Act semantic review — AR-011 to AR-020

**Date:** 31 December 2026  
**Batch:** 2 of the 93-rule semantic review.  
**Status:** IMPLEMENTED WITH CORRECTIONS — exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114) passed; full AR-011–020 nested-unit semantic acceptance remains open.  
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

The earlier s 3A identity batch passed exact-head full CI [53033913564](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53033913564). The s 4A action-selection and service-event corrections passed full CI at the earlier integrated checkpoint [53034230538](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53034230538). The subsequent U-124–U-129 changes, including the final recipient regressions, unconditional Annexure confidentiality, commander identity and optional-evidence threshold, are included in exact-head full CI [53039656114](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53039656114), which passed all stages including executable model inventory. This verifies the correction increment, not the entire AR-011–020 nested-unit semantic review or 720-row reverse-traceability obligation.

## Remaining batches

- Complete any remaining AR-011–020 nested-unit source/semantic and reverse-traceability checks; this note does not close all 720-unit review obligations.
- **Batch 3:** AR-021–030, covering the remaining s 4A execution/capture lifecycle and s 5 order/child-investigation provisions.
- Continue in ten-rule groups through AR-093. Each batch must include source reconciliation, actor/trigger/identity review, positive/negative/boundary regressions, reverse traceability and exact-head CI.
