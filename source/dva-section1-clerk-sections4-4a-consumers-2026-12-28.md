# DVA section 1 “clerk of the court” — sections 4 and 4A consumer tranche — 28 December 2026

## Source and boundary

Section 1 defines “clerk of the court” as a clerk appointed under s 13 of the Magistrates' Courts Act, 1944, and includes an assistant clerk so appointed. The external appointment provision is retained only as an opaque qualification. No Magistrates' Courts Act appointment rule is imported.

This tranche covers the DVA's own clerk roles in ss 4 and 4A. Prescribed form/manner references remain opaque; no forms, regulations, directives or procedures are modelled.

## Section 4

- **s 4(1)(b)(i)(aa)–(bb):** application lodgement routes are with the clerk or electronically. The urgent s 4(1)(b)(ii) alternative permits direct submission to court for an urgent application outside ordinary court hours or on a non-ordinary court day, subject to any court direction. `DVASection4ApplicationLodgementQualifies` models the three routes; the clerk route binds the same section 1-qualified clerk. The urgent route does not require a court direction to exist; it requires consistency with any direction that does exist.
- **s 4(2):** where the complainant or a s 4(3) applicant is unrepresented, the clerk must inform that person of the relief available under the DVA and, if the respondent committed a criminal offence, the right to lay a criminal complaint. `DVASection4ClerkInformationDutySatisfied` binds the recipient role/identity, same qualified clerk, unrepresented trigger, conditional criminal-complaint information and opaque prescribed manner.
- **s 4(7)(b):** the clerk must immediately submit the s 4(1)(b)(i) application and supporting affidavits to the court. `DVASection4ClerkSubmissionDutySatisfied` binds the same qualified clerk, immediate application submission and inclusion of every listed supporting affidavit in the submitted set.
- **s 4(7)(a):** capture duties for the application, supporting affidavit and other prescribed information are already linked through `DVASection1CaptureConsumerLinked` in `DVAActOnly/CaptureConsumers.lean`; the new module does not duplicate that bridge.

## Section 4A

- **s 4A(2):** the monitoring-notice application may be lodged with the clerk or electronically. `DVASection4AMonitoringApplicationLodgementQualifies` represents both routes and binds the same qualified clerk on the clerk route.
- **s 4A(4):** the clerk must submit the s 4A(2) application to the court as soon as is reasonably possible. `DVASection4AClerkSubmissionDutySatisfied` binds the same qualified clerk and preserves the timing standard.
- **s 4A(9)(a)(i)–(iii):** the clerk must notify the complainant of the application outcome; where a notice is issued, notify the complainant upon service or receipt of a return of service on the respondent; and forward a certified copy of the notice to the complainant. `DVASection4AClerkNotificationDutiesSatisfied` preserves these triggers and the opaque prescribed form/manner condition.
- **s 4A(9)(b):** capture of the application, notice, returns and other prescribed information is already covered by the capture-consumer bridge.

## Implementation

Added `DVAActOnly/ClerkConsumers.lean`, imported by `DomesticViolenceActCore.lean`. Core projections expose the s 4(2), s 4(7)(b), s 4A(4) and s 4A(9)(a) same-clerk qualifications and the two lodgement-route inventories.

Positive and negative regressions cover clerk/electronic/urgent-direct lodgement, the urgent timing and court-direction boundary, unrepresented-person information and the offence-conditional criminal-complaint notice, immediate submission including supporting affidavits, s 4A reasonably-possible submission, and outcome/notice notifications.

## Excluded uses and remaining audit

- **s 18A(1), (3)–(4):** directives governing clerk functions and their disciplinary content are excluded. The DVA's own duty on the Director-General to issue directives and the Minister's submission duty are not converted into directive-content rules.
- Other literal clerk uses in ss 5, 6, 7(4A)(e), 8, 9, 10 and 13 remain for the next source-first tranche. The section 1 clerk consumer audit is **Partial**; this increment does not close it.

No external appointment rules, prescribed forms, directives, regulations, or other instruments are imported.

## Verification

Initial core integration CI [52226139857](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226139857) failed on nested implication projections in the s 4A notification theorem; those projections were corrected. A later CI [52226252517](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226252517) exposed stale field names in three fixtures after the urgent-route field rename; all four remaining references were updated. Corrected code head `e8b112f053eb79199923664e916e6d96ec69babc`; exact-head full CI [52226456032](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52226456032) passed, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.