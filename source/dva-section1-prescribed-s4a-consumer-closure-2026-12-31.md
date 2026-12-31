# Section 1 “prescribed” — section 4A consumer closure

**Date:** 31 December 2026  
**Status:** ACCEPTED — ten section 4A use-sites joined to operational consumers.  
**Code head:** `ae89957b6f93bd894867ba69f371191128dbc8a9`.  
**Exact-head full CI:** [53025403626](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53025403626) — passed the DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Source-derived use-sites and operational joins

| Canonical site | Current Act provision | Operational consumer / binding |
|---|---|---|
| `section4AApplicationForm` | s 4A(1)(b) | `DVASection4AApplicationPrescribedLinked`; same monitoring-application identity, only while an interim/final order is in force |
| `section4AApplicationManner` | s 4A(1)(b) | Same; route-conditional |
| `section4ANoticeForm` | s 4A(6)(b) | `DVASection4AIssuedNoticePrescribedLinked`; same issued notice identity |
| `section4ANoticeServiceManner` | s 4A(8) | `DVASection4ANoticeServicePrescribedLinked`; distinct service events for station commander and respondent, same notice matter |
| `section4AClerkNotificationForm` | s 4A(9)(a) | `DVASection4AClerkNotificationPrescribedLinked`; separate outcome, service/return and certified-copy-forward events |
| `section4AClerkNotificationManner` | s 4A(9)(a) | Same; each triggered notification/forwarding event has its own evidence identity |
| `section4AOtherPrescribedInformation` | s 4A(9)(b) | `DVASection4AOtherPrescribedInformationLinked`; evidence lists align exactly with the capture lifecycle's other-information document identities |
| `section4AExecutionManner` | s 4A(10) | `DVASection4AExecutionPrescribedLinked`; conditional on actual execution and bound to the execution event and notice |
| `section4AExpiryReportInformation` | s 4A(11) | `DVASection4AExpiryReportPrescribedLinked`; same report identity |
| `section4AExpiryReportManner` | s 4A(11) | Same; same report identity |

## Preserved statutory boundaries

- The application form/manner requirements are confined to s 4A(1)(b), where an interim or final order is in force. The simultaneous s 4A(1)(a) route and the pre-final-order route do not acquire an invented prescribed-form condition.
- The s 4A(6)(b) notice-form condition is activated only if the court issues the notice; satisfying the issuance gateway does not compel issuance.
- The s 4A(8) service-manner evidence is separately bound to the station-commander and respondent service events. The Annexure non-disclosure boundary remains in the service predicate.
- Section 4A(9)(a) outcome notification, service/return notification and certified-copy forwarding retain distinct event identities and their statutory triggers.
- Section 4A(9)(b) other prescribed information is joined to the actual repository capture inventory; empty inventories do not manufacture evidence.
- Section 4A(10) execution manner applies only when a subsection (7)(b) or (c) action is executed; electronic-contact-only directions are not brought within that execution rule.
- Section 4A(11) report information and filing manner are bound to the same report identity and the existing notice-expiry, clerk and submitter conditions.

## Source and scope boundary

The exact current wording is collated in `source/section-4a-exact-gazette-collation.md`. The model consumes only the DVA's section 1 definition of “prescribed” (a matter provided for by a regulation made under s 19). Prescribed form contents, report schemas, service procedures and external instruments remain opaque and are not imported.

## Master inventory status

The master `DVASection1PrescribedConsumerUse` inventory contains 41 sites across ss 2, 2A, 2B, 3, 4, 4A and 5B. All 41 were operationally joined at this code head, with exact-length, no-duplicates and constructor-completeness proofs. The next source-first prescribed-use batches are s 5, s 5A, s 6, s 8, s 9, s 10, s 13 and s 19; the 65 literal occurrences outside the s 1 definition sentence must still be grouped into statutory use-sites or expressly dispositioned.
