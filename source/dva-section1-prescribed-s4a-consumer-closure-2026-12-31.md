# Section 1 “prescribed” — section 4A consumer closure

**Date:** 31 December 2026  
**Status:** ACCEPTED — ten section 4A use-sites joined to operational consumers.  
**Code head:** `74a753c9516ed52c60f145fd9c8753e0cc7cd681`.  
**Exact-head full CI:** [53026803279](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53026803279) — passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Source-derived use-sites

| Canonical use-site | Source provision | Operational consumer and identity binding |
|---|---|---|
| `section4AApplicationForm` | s 4A(1)(b) | `DVASection4AApplicationPrescribedLinked`; same monitoring-application identity, only while an interim/final order is in force |
| `section4AApplicationManner` | s 4A(1)(b) | Same; route-conditional |
| `section4ANoticeForm` | s 4A(6)(b) | `DVASection4AIssuedNoticePrescribedLinked`; same application and notice identity across issuance threshold and s 4A(7) direction facts |
| `section4ANoticeServiceManner` | s 4A(8) | `DVASection4ANoticeServicePrescribedLinked`; recipient-specific service evidence for both recipients, same notice matter; event identities may be equal |
| `section4AClerkNotificationForm` | s 4A(9)(a) | `DVASection4AClerkNotificationPrescribedLinked`; outcome, service/return and certified-copy-forward duties each have prescribed-use evidence; their event identities may coincide |
| `section4AClerkNotificationManner` | s 4A(9)(a) | Same; each triggered duty has its own evidence record, without a statutory requirement for a distinct event identity |
| `section4AOtherPrescribedInformation` | s 4A(9)(b) | `DVASection4AOtherPrescribedInformationLinked`; evidence lists align exactly with the capture lifecycle's other-information document identities |
| `section4AExecutionManner` | s 4A(10) | `DVASection4AExecutionPrescribedLinked`; conditional on actual execution and bound to the executed monitoring-action identity and notice |
| `section4AExpiryReportInformation` | s 4A(11) | `DVASection4AExpiryReportPrescribedLinked`; same report identity |
| `section4AExpiryReportManner` | s 4A(11) | Same; same report identity |

## Statutory trigger and continuity treatment

- The application form/manner requirements are confined to s 4A(1)(b), where an interim or final order is in force. The simultaneous s 4A(1)(a) route and the pre-final-order route do not acquire an invented prescribed-form condition.
- The s 4A(6)(b) notice-form condition is activated only when the court issues the notice. The issuance threshold and s 4A(7) direction facts must identify the same application and same notice; the notice-issued propositions are equivalent.
- The s 4A(8) service records identify both recipients and the same notice matter. The Act does not require separate service events; recipient-specific prescribed-use evidence may bind to a common event identity.
- The s 4A(9)(a) form/manner clause is applied to each triggered clerk event: application-outcome notification, service/return notification and certified-copy forwarding. Service notification cannot occur without an issued notice. When duties are performed together, their evidence records may share an event identity; no distinct-event condition is imposed.
- The s 4A(9)(b) evidence list must align exactly with the captured other-prescribed-information document identities. An empty statutory list requires no evidence list.
- The s 4A(10) execution event identity equals the identity of the actual executed monitoring action. No execution means no prescribed-manner evidence is demanded.
- The s 4A(11) report information and filing manner are both tied to the same report identity.
- Prescribed forms, notice/report contents, delegated instruments and external procedure remain opaque. No external procedural rules or instrument contents are imported.

## Regression coverage

The active module includes positive qualification projections; wrong event, matter and canonical-use-site rejection; route/no-notice/no-execution/no-notification boundaries; service-without-notice rejection; common-event notification acceptance; and capture-list event/matter/use-site alignment. The master inventory's exact-length, duplicate-free and constructor-completeness proofs cover all ten tags.

## Master inventory status

The master `DVASection1PrescribedConsumerUse` inventory now contains 42 sites across ss 2, 2A, 2B, 3, 4, 4A, 5, 5A, 5B and 6. All 42 are operationally joined at this code head. The next source-first prescribed-use batches are s 5, s 6, s 8, s 9, s 10, s 13 and s 19; the 65 literal occurrences outside the s 1 definition sentence must still be grouped into statutory use-sites or expressly dispositioned.
