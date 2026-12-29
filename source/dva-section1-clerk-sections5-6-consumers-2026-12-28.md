# DVA section 1 “clerk of the court” — sections 5 and 6 consumer tranche — 28 December 2026

## Source boundary

This tranche covers the DVA's own clerk uses in ss 5 and 6. The section 1 appointment condition under s 13 of the Magistrates' Courts Act remains opaque. Prescribed forms and manner are opaque references only. No external service rules, regulations, directives or forms are imported.

Capture duties in ss 5(3)(c), 5(4)(c), 5(5)(b), 5(7)(a), 5(8)(a) and 6(6)(b) are already linked through `DVASection1CaptureConsumerLinked` in `DVAActOnly/CaptureConsumers.lean`; they are not duplicated here.

## Section 5

- **s 5(3)(a):** upon issue of an interim order, the court directs service of the listed documents on the respondent by the clerk, sheriff or peace officer identified by the court. `DVASection5And6DirectedServiceCompliant` represents the service-agent alternatives; on the clerk route it requires the same section 1-qualified clerk. Sheriff is retained as a DVA-named alternative without importing external qualification; the peace-officer route retains court identification.
- **s 5(3)(c):** immediately on issue of an interim order, the clerk notifies the complainant in the prescribed form/manner. `DVASection5ClerkInterimOrderNotificationSatisfied` represents the trigger and timing; the order-copy capture is covered by the capture-consumer bridge.
- **s 5(4)(a):** where the court directs, the clerk causes certified copies of the application/supporting affidavits and the prescribed show-cause notice to be served on the respondent. `DVASection5ClerkCauseRespondentServiceSatisfied` retains the court-direction trigger and all three service items.
- **s 5(4)(b):** where no interim order is issued, the clerk notifies the complainant of non-issue and the return date in the prescribed form/manner. `DVASection5ClerkNoInterimOrderNotificationSatisfied` represents both notification contents.
- **s 5(7)(b)–(c):** after service on the respondent or receipt of the return, the clerk notifies the complainant and causes service on the complainant of the certified interim order and original warrant. `DVASection5ClerkPostRespondentServiceSatisfied` preserves the common trigger and both outputs.
- **s 5(8)(b):** after service on the complainant or receipt of the return, the clerk forwards certified copies of the interim order and warrant to the police station chosen by the complainant. `DVASection5ClerkForwardCopiesSatisfied` preserves the trigger, destination and prescribed manner.

## Section 6

- **s 6(2A)(a):** when the respondent appears but the complainant does not, the clerk notifies the complainant of the extended date; when neither appears, the clerk notifies both. `DVASection6_2AClerkReturnDateNotificationSatisfied` preserves the two attendance branches and the court's extension of the interim order and return date.
- **s 6(2B)(b):** when the court sets a new return date for oral evidence under s 6(2B)(a)(i), the clerk notifies the parties. `DVASection6_2BClerkNewReturnDateNotificationSatisfied` does not activate on the separate discharge route.
- **s 6(5):** service of the final order and warrant is by the clerk, sheriff or peace officer identified by the court. The same `DVASection5And6DirectedServiceCompliant` actor model is reused.
- **s 6(6)(a):** on issue of a final order, the clerk immediately forwards certified copies of the order and warrant to the police station chosen by the complainant. `DVASection6ClerkForwardCopiesSatisfied` preserves the issue trigger, immediate timing and prescribed manner.

## Implementation

Added `DVAActOnly/ClerkConsumersSections5And6.lean`, imported into `DomesticViolenceActCore.lean`. Core theorems expose the clerk route for directed service and the same qualified clerk identity for each clerk notification/forwarding duty.

Positive and negative regressions cover the clerk service route, the peace-officer court-identification condition, immediate interim-order notification, no-interim-order return-date notification, court-directed respondent service, post-respondent notification and complainant service, forwarding to the complainant-chosen police station, both s 6(2A) attendance branches, s 6(2B) new-date notification, and immediate final-order forwarding.

## Remaining clerk consumers

Sections 7(4A)(e), 8, 9, 10 and 13 remain for the next source-first tranche. Section 18A directive-content references remain excluded. The section 1 clerk A5 row remains Partial.

## Verification

Module commit `6cd3754a388c7a50b3625bb0a2d9ec645de6615a`; core integration commit `bcccab3a0ed642132f4e0c4ea93d0dbd1e86ea4d`. Exact-head full CI is pending; no acceptance is claimed.

## Sheriff and peace-officer definition closure — 29 December 2026

The s 5(3)(a) and s 6(5)(a) service-agent alternatives now consume the DVA s 1 sheriff and peace-officer qualifications. A sheriff must satisfy `IsDvaSheriff`; a peace officer must satisfy `IsDvaPeaceOfficer` AND be identified by the court. The external Sheriffs Act and Criminal Procedure Act qualifications remain opaque inputs. Positive and negative regressions are in `DVAActOnly/ClerkConsumersSections5And6.lean`. Exact-head CI pending. Source: `source/dva-section1-sheriff-peace-officer-service-consumers-2026-12-29.md`.


## Sheriff and peace-officer service actor qualification — accepted 29 December 2026

Sections 5(3)(a) and 6(5)(a)–(b) now consume DVA sheriff and peace-officer qualifications. Sheriff status is identity-bound and accepts either appointment under Sheriffs Act s 2(1) or acting appointment under s 5(1). Peace-officer status is identity-bound and requires identification by the same court directing service. Exact-head full CI [52434356685](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52434356685) passed at `557cef1764b59d9cc3b2e10ef9f0a769aafe0491`. External qualifications remain opaque.
