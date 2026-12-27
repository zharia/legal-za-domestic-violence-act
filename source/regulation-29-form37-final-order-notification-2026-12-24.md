# Regulation 29 — Form 37 final-protection-order notifications

**Instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Primary source:** [Official Gazette PDF](https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf), printed pp. 282–283 (Regulation 29) and pp. 354–355 (Form 37).  
**Act dependency:** DVA s 9(4)(a).  
**Lean:** `DomesticViolence/RegulationSemantics.lean`; regressions in `DomesticViolence/Verification.lean`.  
**Verified code head:** `b4a0d2a5a6dd9372f36282ea8f5e0268f6f67d51`; exact-head full CI [51605267944](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51605267944) passed, including executable model inventory.

## Regulation 29(1): recipient, territorial connection and time

The clerk must inform both:
- the station commander of the police station servicing the area where the respondent resides, studies, carries on business or is employed; and
- the National Commissioner of SAPS.

The notification must be on a form corresponding substantially with Form 37, as soon as reasonably possible and no later than 24 hours after issue of the final protection order. The model represents the four alternative area bases as a closed inductive type, requires a selected station to serve the selected respondent area, and separates the qualitative "as soon as reasonably possible" requirement from the hard 24-hour ceiling. The time predicate also excludes notification before issue.

## Form 37 content

The typed Form 37 content requires the court district and sitting place, application/case number, complainant and respondent, station commander and police station, National Commissioner, statement that the final protection order was granted, issue date and court, reference to DVA s 9(4), and completion/signature by the clerk.

## Regulation 29(2): service under Regulation 32

The clerk must serve both recipients in the Regulation 32 manner. The model has separate station-commander and National Commissioner service records. For hand service, a certified copy is required; electronic service is a separate permitted mode. Each service must have a compliant Regulation 32 return, including filing, date/time and destination particulars, with the additional hand-service particulars where applicable.

## Regulation 29(3): post-service ICMS capture

The model requires both services to have been completed before the clerk captures Form 37 and both returns on ICMS. This preserves the express sequence in subregulation (3).

## Identity continuity

`Regulation29IdentityLink` binds the case, complainant, respondent, final protection order, station commander, police station, selected respondent-area basis, National Commissioner, clerk and Form 37 across the notice and recipient-service records. A negative regression rejects a final-order respondent identity substituted in the Form 37 chain.

## Regression coverage

Positive tests exercise hand service to the station commander and electronic service to the National Commissioner, including a notification exactly 24 hours after order issue. Negative tests reject a 25-hour notification, a station outside the selected respondent area, absent clerk service to the National Commissioner, capture before both services, incomplete Form 37 order particulars and a substituted respondent identity.

Exact-head full CI [51605267944](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51605267944) passed against `b4a0d2a5a6dd9372f36282ea8f5e0268f6f67d51`, including Lean build, proof-hole scan and executable model inventory. An earlier CI run [51604410476](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51604410476) exposed a forward-reference error because Regulation 29 used Regulation 32 definitions declared later; the model was moved after Regulation 32, and the exact-head run then passed. The correction is recorded rather than hidden.

## Limitations

The formal model does not prove that a particular station in fact services the respondent's area, or that a given notification was reasonably prompt; those are evidence-dependent factual/legal assessments represented as explicit predicates. The model does not establish that recipients actually read or acted on the notice. Independent source and legal review remain necessary.

**Next:** Regulations 30–31 — Form 38 application and Form 39 notice, including applicant/other-party identity, filing route and separate forwarding to complainant and respondent. Then complete source-unit and B2 crosswalk reconciliation for Regulations 1–37.


### Regulation 29 deadline precision — 26 December 2026

Regulation 29(1) requires the clerk to notify the area-relevant station commander and National Commissioner as soon as reasonably possible, but no later than 24 hours after issue of the final protection order. The deadline model has been upgraded from whole-hour timestamps to minute-resolution timestamps. The 24-hour bound is now 1,440 minutes; the independent "as soon as reasonably possible" requirement remains a separate compliance predicate. The positive fixture tests the exact 1,440-minute boundary, while negative regressions reject a notification one minute late and a timestamp before order issue. Documentary provenance now carries minute-resolution issue, notification, service and ICMS-capture times, retaining the requirement that service precedes capture. Statutory source: Government Gazette 48428, 14 April 2023, Regulation 29(1)–(3), pp. 15–16. Exact-head CI pending.


### Regulation 29 temporal provenance chain — 26 December 2026

Extended the source-evidence predicate to require a coherent event sequence: final-order issue ≤ Form 37 notification ≤ station-commander service and National Commissioner service ≤ ICMS capture. The source timestamps are joined to the notification event's issue/notification timestamps, and both service events must precede the shared capture. Negative regressions reject service before notification and capture before completed service. This temporal ordering complements (and does not replace) the 1,440-minute outer deadline and the independent "as soon as reasonably possible" requirement. Exact-head CI pending.


### Distinct recipient-notification artifacts — 26 December 2026

Added an explicit distinctness invariant for the Form 37 notification artifact served on the area-relevant station commander and the separate notification artifact served on the National Commissioner. Each artifact remains independently joined to its respective service packet; a single artifact cannot be relabelled as both notifications. Added a negative regression that substitutes the station notification artifact as the Commissioner's notification. Exact-head CI pending.


### Isolated recipient-artifact distinctness regression — 26 December 2026

Refined the negative test so it changes both the Commissioner's notification artifact identity and its service-packet identity to the station notification's artifact. The only violated condition is now the explicit distinct-artifact invariant, rather than a mismatch between an artifact and its own packet reference. Exact-head CI pending.


### Minute-resolution Regulation 29 verification accepted — 26 December 2026

The minute-resolution Regulation 29 deadline, exact 1,440-minute boundary, one-minute-late rejection, pre-issue rejection, and issue → notification → both recipient services → ICMS capture ordering passed the pinned Lean build, proof-hole checks and executable model inventory at code head `8e1acc0aaa7af40ada84fadcbb307be5924a2124` in [CI run 52014752963](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52014752963). The subsequent isolated distinct-recipient-artifact regression is a later change and remains under exact-head verification.


### Regulation 29 notification/return authenticity assessments — 27 December 2026

The provenance predicate previously required source-origin assertions for the two recipient-specific notification artifacts and their two distinct service returns, but did not require separate authenticity assessments for those four records. Added four explicit authenticity-assessment propositions: station-commander notification, National Commissioner notification, station return and National Commissioner return. Each is independently required by `Regulation29NotificationSourceEvidenceLinked`. Four negative regressions reject omission of each assessment. This is a documentary-review requirement; it does not itself authenticate external records or prove that either recipient was actually served.
