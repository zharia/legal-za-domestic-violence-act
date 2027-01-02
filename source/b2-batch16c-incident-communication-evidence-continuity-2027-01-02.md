# Batch 16C — incident, communication and evidence continuity audit

**Date:** 2 January 2027  
**Status:** ACCEPTED — bounded event/document chronology package  
**Package accounting:** 3/6 accepted (50%); Batch 16D–16F remain open.  
**Verification baseline:** `a38450628ebb5b87d53c54f7f6c5254933491b82`, exact-head full CI [53346817749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53346817749) passed, including the 408-target Lean build and executable model inventory.

## 1. Acceptance scope

Batch 16C reviews incident, report, suspicion, communication, electronic channel, disclosure, provider, affidavit, hearing record, service event, notification and repository identities across ss 2–8 and s 17. The audit checks both identity and chronology: an event or document from one person, report, order, proceeding or service lifecycle must not satisfy another lifecycle's predicate.

## 2. Event and evidence inventory — 12/12 families reviewed

| Event/evidence family | Accepted evidence | Continuity and chronology invariant |
|---|---|---|
| Incident and suspicion | U-155/U-156 and section 1 incident/harassment/abuse consumer records | Incident identity, suspected conduct and statutory subject remain distinct from a report, allegation, communication or later proceeding. |
| Report and reporter (ss 2A/2B) | U-198, U-210, U-211 | A report must actually have been made; report identity and reporter identity are preserved through the procedure and protection records. Wrong-report and wrong-reporter joins are rejected. |
| Application capture (s 4) | U-158/U-159, U-161, U-181/U-182, U-185/U-200 | Captured application, applicant, clerk information, document and capture event remain joined; a detached document or event cannot satisfy the application route. |
| Communication and disclosure | A5 52-term inventory, 50/52 accepted term dispositions, 72/72 prescribed-use sites operationally joined | Communication/disclosure use-sites are linked to the DVA consumer and prescribed-use context. U-078/U-083 interpretations remain held; the U-157 unique consumer-edge/reverse-declaration audit remains separate. |
| Interim/final order evidence | U-185, U-187, U-202/U-203 | Order, party, issuing court, captured document and downstream service record refer to the same order lifecycle. |
| Affidavit and supporting evidence | U-193/U-194, U-213–U-218 | Affidavit/evidence facts are tied to the same s 5/s 6 order and warrant lifecycle; wrong-order and wrong-warrant evidence is rejected. |
| Hearing/proceeding record | U-185, U-193/U-194, U-209 | Hearing and proceeding facts remain bound to the application/order context; an unrelated proceeding cannot supply a missing condition. |
| Section 7 protection context | U-209 | Section 7 protection-order context and emergency-relief facts are joined to the same s 5/s 6 order, party and proceeding. |
| Warrant and seizure chronology | U-213–U-219, U-222, U-227 | Warrant issue/further-warrant, affidavit, seizure order and final-order notification remain distinct events with their own statutory triggers. |
| Variation and outcome notice | U-198/U-199, U-225/U-226 | Variation application, court decision, clerk notice, recipients and source final order remain bound to the same s 6 lifecycle. |
| Service event and document | U-199/U-201, U-207/U-208, U-228–U-234, U-239–U-246 | The service event, document, recipient, actor and source order are joined. Ordinary, shared-residence, alternative and complainant-side service routes remain distinct. |
| Expiry report, repository and provider | U-212; U-288/U-328 capture source-unit links; U-163/Section17ECSP.lean | Expiry-report prescribed information/manner uses the same report identity; capture manner/format and repository remain bound to the captured document; s 17(3) ECSP failure routes map to the same provider and s 5B(11)(a)–(d) source conditions. |

## 3. High-risk chronology distinctions preserved

1. **Report versus report-made status:** a report subject, reporter, actual report and later protection/procedure record are separate typed identities. A report that was not made cannot be substituted by a procedure or protection record.
2. **Capture versus service:** the captured application/document identity is not treated as a later service event. Service must have its own source document, recipient and event identity.
3. **Order versus affidavit:** affidavit facts must refer to the same s 5/s 6 order lifecycle used by the warrant predicate; matching party names alone are insufficient.
4. **Warrant versus seizure order:** the s 8 warrant lifecycle and s 9 seizure-order lifecycle are distinct. Section 9(1) is standalone; s 9(4)(a) notification remains conditional on a s 6 final order.
5. **Variation versus outcome notice:** the s 10 decision and s 10(3) clerk notice are joined to the same s 6 final order and proceeding.
6. **Service versus document:** ordinary service, shared-residence service, court-ordered alternative service and complainant-side copy/warrant service retain separate statutory triggers and exact document identities.
7. **Expiry report versus ordinary notice:** s 4A(11) expiry-report prescribed information/manner is joined to the same report identity and does not become a generic notice.
8. **Provider versus offence:** the s 17(3) ECSP failure alternatives remain tied to the same service provider and the four s 5B(11) source conditions.

## 4. Verification and unresolved boundaries

- U-198–U-212 report, notice, protection and expiry-report sub-gates are accepted; U-212 exact-head full CI [53346817749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53346817749) passed.
- U-213–U-218 warrant/affidavit/order lifecycle sub-gates are accepted; the earlier U-215 repair note is superseded by exact-head full CI [53206570859](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53206570859), which passed the executable model inventory.
- U-219/U-222 seizure-order distinctions, U-225/U-226 variation/outcome-notice joins, U-227 final-order notification, U-228–U-234 alternative/ordinary service and U-239–U-246 service joins are accepted bounded sub-gates.
- The 72/72 prescribed-use inventory and operational joins are accepted. U-157's unique use-site/consumer-edge denominator and reverse-declaration completeness remain a separate global audit.
- U-078/U-083, U-076, U-177, U-299 and the s 6A commencement interval remain explicit interpretation/source holds. No external instrument or procedure is imported.

## 5. Acceptance

- [x] Incident, report, suspicion and reporter identities reviewed.
- [x] Application capture, communication/disclosure, affidavit and hearing evidence identities reviewed.
- [x] Interim/final order, warrant, seizure, variation, notification and service event chronology reviewed.
- [x] Provider identity and s 17(3) failure routes joined to their DVA source conditions.
- [x] Positive/negative identity and chronology regressions are recorded in the accepted focused sub-gates.
- [x] U-078/U-083/U-076/U-177/U-299 and commencement holds remain explicit.
- [x] Exact-head full CI passes at the accepted code baseline.

**Disposition: BATCH 16C ACCEPTED.** This closes the bounded incident/communication/evidence chronology review. It does not close U-157's unique consumer-edge/reverse-declaration audit, Batch 16D–16F, unresolved legal interpretation/commencement holds or independent legal review. Overall Batch 16 progress is **3/6 accepted (50%)**.

