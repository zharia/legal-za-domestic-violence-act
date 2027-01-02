# U-340 — capture nine-occurrence consumer disposition

**Date:** 2 January 2027  
**Status:** BOUNDED OCCURRENCE MAPPING ACCEPTED; A5 TERM CLOSURE REMAINS OPEN UNDER U-082  
**DVA anchor:** s 1(1), definition of “capture”; operative capture uses in ss 4, 4A, 5 and 6.

## 1. Occurrence inventory

The secondary consolidated-text locator records nine exact-string occurrences:

| Transcription line | DVA context | Classification and consumer |
|---:|---|---|
| 111 | s 1(1), definition | Definition parent; manner and format are cumulative children, with the integrated-repository/directive phrase applying to both. B1 source: `source/b1-primary-source-reconciliation-section-1-capture-2026-12-24.md`. |
| 806 | s 4(7)(a) | Operative capture of the application/affidavit/prescribed-information document set; `Section4RepositoryCaptureEvidence` and its document-specific event records. |
| 891 | s 4A | Operative capture within the s 4A notice/return lifecycle; separate document events and conditional return records are retained. |
| 965 | s 5 | Operative capture of the s 5 order/document event; event, clerk and order-document identity are joined. |
| 978 | s 5 | Operative capture route for the relevant s 5 document event; conditional trigger is preserved. |
| 988 | s 5 | Operative capture route for the relevant s 5 document event; conditional trigger is preserved. |
| 996 | s 5 | Operative capture route for the relevant s 5 document event; conditional trigger is preserved. |
| 1011 | s 5 | Operative capture route for the relevant s 5 document event; conditional trigger is preserved. |
| 1397 | s 6 | Operative capture in the final-order lifecycle; document identity and qualified clerk/event continuity are represented in the s 6 lifecycle evidence. |

The transcription line numbers are discovery locators, not independent legal authority. The controlling source reconciliation is the section-specific B1 record and the existing primary-source collations it cites. The exact locator group is independently listed in `source/a5-secondary-consolidation-literal-occurrence-index-2027-01-02.md`, row 1.

## 2. Model and consumer correspondence

The active DVA-only definition is `DVASection1CaptureQualifies` in `DVAActOnly/Capture.lean`; source hierarchy is in `DVAActOnly/CaptureSourceUnits.lean`. It requires a DVA-qualified integrated repository, equality between the stored-repository identity and the qualified repository identity, document storage, and both directive-provided manner AND format. The manner/format requirements are conjunctive. The model does not import directive content or assert s 6A commencement.

`DVASection1CaptureConsumerLinked` in `DVAActOnly/CaptureConsumers.lean` binds the capture document identity to the consumer document and the capturing clerk to DVA-defined clerk evidence. Its 17 named consumer kinds are: s 4 application, supporting affidavit and other prescribed information; s 4A monitoring application, monitoring notice, respondent return, station-commander return and other prescribed information; s 5 interim order, no-interim-order return, anticipated-return-date notice, interim-order return and complainant service return; and s 6 final order, warrant, respondent return and complainant order/warrant return. The section-specific lifecycle modules `DVAActOnly/Section4CaptureLifecycle.lean`, `Section5CaptureLifecycle.lean` and `Section6CaptureLifecycle.lean` compose these consumer links with their respective statutory triggers. The source record `source/dva-section1-capture-consumer-links-2026-12-28.md` records the identity bridge and regressions.

The 17-kind consumer inventory is now formally proved duplicate-free and exhaustive: `dva_s1_capture_consumer_kinds_are_nodup` and `dva_s1_capture_consumer_kind_is_in_inventory`, projected through the active core and printed by `Main.lean`. Exact-head full CI [53317223441](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53317223441) passed. The model's positive examples cover s 4 application, s 4A notice, s 5 interim order and s 6 final order. Negative examples reject document identity mismatch, clerk identity mismatch, unqualified clerk and repository identity mismatch. The complete named consumer inventory is 17/17, but the separate real-world document-universe assurance remains U-082.

The source-unit semantic tranche U-328 and the consumer-link tranche both have recorded full-CI acceptance. The current main head has subsequently passed the full Lean workflow, including executable model inventory: [workflow 53314133997](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53314133997), head `54b7ca35bf31a6980b8e2a65d80adec315ac442d`.

## 3. What this increment accepts — and does not accept

- [x] All nine secondary-index locators assigned to the definition or an operative DVA section.
- [x] Definition hierarchy and cumulative manner/format semantics reconciled to the B1 source record.
- [x] Operative consumers assigned to the 17 named s 4, s 4A, s 5 and s 6 document-specific model kinds.
- [x] Active DVA-only definition, source-unit and consumer modules identified: `DVAActOnly/Capture.lean`, `CaptureSourceUnits.lean`, `CaptureConsumers.lean`, `Section4CaptureLifecycle.lean`, `Section5CaptureLifecycle.lean` and `Section6CaptureLifecycle.lean`.
- [x] No universal capture duty inferred from the definition.
- [x] Conditional triggers and document/actor identity distinctions retained.
- [x] Current main full CI and executable model inventory verified.
- [ ] Complete document-universe assurance, including omission/duplication resistance and proof that every statutory capture-triggered document is represented.
- [ ] Establishment/availability evidence for the s 6A integrated repository and directives, without assuming commencement or real-world operation.
- [ ] Close U-082 and obtain the required source/evidence disposition.

**Accounting:** U-340 accepts the bounded nine-occurrence classification and consumer map. It does **not** close the A5 “capture” term or increase the 27/52 accepted-term numerator because U-082's document-universe, provenance and s 6A establishment/availability questions remain open. No legal effect, commencement date or operational fact is inferred.

## 4. Resume point

The next agent should continue U-082 from the exact residuals above: enumerate the complete statutory document universe across ss 4, 4A, 5 and 6; prove the inventory is exhaustive and non-duplicative against the current Act source units; and keep actual repository/directive establishment and commencement as separate evidence gates. Do not weaken the statutory predicate or convert an unresolved external fact into a positive assumption.


## U-366 — statutory source-use-site bijection — 2 January 2027

U-366 adds a 17-entry DVA source-use-site inventory for ss 4, 4A, 5 and 6, maps each site to the existing consumer-kind inventory, and proves duplicate-free source-site identifiers plus exact mapped-list equality. The active core and executable Main inventory expose the crosswalk. This closes the formal source-site/consumer correspondence gap, not the external s 6A establishment/availability evidence or independent source review. U-082 and the A5 “capture” term remain open; A5 stays **47/52**.
