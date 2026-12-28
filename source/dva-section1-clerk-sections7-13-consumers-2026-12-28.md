# DVA section 1 “clerk of the court” — sections 7 to 13 consumer tranche — 28 December 2026

## Source boundary

This tranche covers the DVA's own clerk references in ss 7(4A)(e), 8(3), 8(4)(d), 9(2), 9(4)(a), 10(3) and 13(1)(a)–(b). The s 1 appointment qualification under s 13 of the Magistrates' Courts Act remains opaque. Prescribed forms and manner are opaque references only. External Firearms Control Act consideration is not imported.

Section 18A's directives and disciplinary content are excluded. The DVA's own s 18A issuance/submission duties remain distinct from directive contents and do not create a clerk-content model.

## Consumer links

- **s 7(4A)(e):** a copy of the s 6 hearing record may be produced at the enquiry if certified or purporting to be certified as a true copy by the clerk, or, where proceedings were recorded electronically, by the person who transcribed them. `DVASection7_4ARecordCertificationQualifies` preserves the two alternative certifier routes and requires the electronic/transcriber identity match on the second route.
- **s 8(3):** the clerk must issue a second/further warrant where the complainant files an affidavit in prescribed form stating that the warrant is required for their protection and the existing warrant was executed and cancelled, or lost/destroyed. `DVASection8FurtherWarrantDutySatisfied` preserves the affidavit trigger, protection statement and disjunctive existing-warrant states.
- **s 8(4)(d):** the member forwards a duplicate original notice to the clerk concerned. `DVASection8DuplicateOriginalRecipientQualifies` is a recipient/identity link only; it does not invent a new duty on the clerk.
- **s 9(2):** for the specified seized-weapon class, the court directs the clerk to refer a copy of the evidence record to the station commander, and a copy is submitted to the National Commissioner. `DVASection9ClerkRecordReferralSatisfied` models the DVA referral and copy-submission requirements; Firearms Control Act consideration remains opaque.
- **s 9(4)(a):** after a final protection order is issued against the respondent, the clerk informs the station commander and National Commissioner as soon as reasonably possible. `DVASection9ClerkFinalOrderNotificationSatisfied` preserves both recipients and timing.
- **s 10(3):** if the protection order is varied or set aside, the clerk forwards the prescribed notice to complainant and respondent. `DVASection10ClerkNoticeForwardingSatisfied` preserves both recipients and the prescribed-manner reference.
- **s 13(1)(a):** service must be effected immediately on the affected person at residence, business, employment or study by clerk, sheriff or peace officer. `DVASection13ServiceCompliant` represents the four locations, immediate timing, opaque prescribed manner and service-agent alternatives; the clerk route binds the same DVA-defined clerk.
- **s 13(1)(b):** where complainant and respondent share a residence, the specified s 5/s 6 documents must be served by hand on the respondent or complainant personally according to the document group. `DVASection13SharedResidencePersonalServiceCompliant` preserves the two recipient-specific groups and the shared-residence trigger.

## Implementation

Added `DVAActOnly/ClerkConsumersSections7To13.lean`, imported into `DomesticViolenceActCore.lean`. Core projections expose the same qualified clerk for the clerk routes in record certification, further-warrant issue, duplicate-original receipt, s 9 referrals/notifications, s 10 notice forwarding and s 13 service.

Positive and negative regressions cover clerk/transcriber certification alternatives, mismatched transcriber, further-warrant trigger and no-trigger boundary, duplicate-original recipient, s 9 referral and notification, s 10 dual-recipient notice, s 13 locations/service route and shared-residence personal service.

## Verification

Module commit `d4c8dfea8066b86a4ad2fe52f4217bb1929a8881`; core integration commit `cdf43bae21b9d2a531879219d9f080fc68f28c01`. CI [52227202720](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227202720) exposed an incorrect negative s 8(3) fixture: with no affidavit/warrant-status trigger, the conditional duty is not activated. The negative case now includes a qualifying lost/destroyed warrant trigger while the further warrant remains unissued. Corrected code head `5e3f8d04a9ee7a7f098676aa5dc2092840138ea3`; exact-head full CI [52227331310](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52227331310) passed, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.