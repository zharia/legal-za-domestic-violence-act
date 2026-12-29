# DVA sections 3A–5 active formalisation — 29 December 2026

## Active build and traceability

The active core imports the DVA-only modules below. B2 rows AR-011–AR-028 now point to these active modules rather than legacy `DomesticViolence` modules. Exact-head full CI [52490058852](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52490058852) passed at code head `f4ae533cb3178d1aaeb4960ef7de4e8a0a1f3208`, including the full Lean build and executable model inventory.

## Section 3A — private-residence evidence entry

`DVAActOnly.Section3APrivateResidenceEntry` separates:
- s 3A(1) gateway: qualifying SAPS member, report of an offence involving physical violence, reasonable suspicion that an information-holder is at a private residence, and the DVA-defined residence link;
- s 3A(2) execution: audible demand for admission, statement of purpose, refusal/resistance and force limited to reasonable necessity.

## Section 4 — application and clerk duties

`DVAActOnly.Section4Applications` covers:
- direct ex parte applications, prescribed form/manner, electronic and urgent lodgement, jurisdiction and identity links;
- clerk information duties to unrepresented applicants, including the distinct criminal-complaint right;
- representative applications, material-interest/functionary routes, written consent and statutory child/inability exceptions;
- a child's independent application without parental consent;
- urgent consideration outside ordinary court hours;
- supporting affidavits and their application linkage.

`DVAActOnly.Section4CaptureLifecycle` separately models capture of the application and affidavits, immediate clerk submission, same-clerk/repository continuity and the distinct service/notification/capture events.

## Section 4A — safety-monitoring notice lifecycle

The active modules are `Section4AApplicationWindow`, `Section4AResidenceDefinitionLink`, `Section4ASupportingAffidavits`, `Section4AConsideration`, `Section4AIssuanceLifecycle`, `Section4A7MonitoringDirections`, `Section4A8NoticeService`, `Section4A10Execution`, `Section4A11ExpiryReport`, `Section4A12NationalInstructions` and `Section4CaptureLifecycle`.

They distinguish the three application windows; joint-residence and same-party identity; optional affidavits; prompt consideration and optional further evidence; the issuance threshold; the three monitoring-action classes; recipient-specific service; execution conditions; expiry report and filing routes; and national instructions after consultation. Entry/force and actual instruction existence are not inferred beyond the statutory conditions.

## Section 5 — interim orders and child investigation

- `DVAActOnly.Section5And6ProtectionOrders` models prompt consideration, the cumulative interim-order threshold, effect on service of existence and content, and duration until competent setting aside.
- `DVAActOnly.Section5ChildInvestigation` models the Family Advocate and designated-social-worker investigation routes, linked to the same child and court.
- `DVAActOnly.Section5CaptureLifecycle` models interim-order notification/capture, no-order return notice, ordinary and anticipated return-date notices, service returns, forwarding and repository capture.

The s 5A witness and s 5C existing-order/reciprocal-application models are documented separately in `source/sections-5a-5c-active-formalisation-2026-12-29.md`.

## Remaining acceptance

Active module mapping is not B2 legal acceptance. Each row still requires exact source-unit/canonical-ID traceability, element-by-element semantic review, positive/negative/boundary proof evidence, reverse traceability and independent legal review.
