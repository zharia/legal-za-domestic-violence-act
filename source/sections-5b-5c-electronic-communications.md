# Sections 5B and 5C — electronic communications and reciprocal orders

**Primary source:** Domestic Violence Act 116 of 1998, sections 5B and 5C, inserted by section 10 of Domestic Violence Amendment Act 14 of 2021, effective 14 April 2023.  
**Official consolidated text:** https://justice.gov.za/legislation/acts/1998-116.pdf  
**Amending Act:** https://justice.gov.za/legislation/acts/2021-014.pdf

## Section 5B — electronic communications service providers

The model covers the statutory provider-disclosure direction gateway, the six categories of particulars, prescribed affidavit/service, five ordinary court-day response, one further five-day extension on affidavit and inability to provide timeously, and cancellation grounds. It represents the court's duty to consider/decide provider applications and communicate outcomes, while keeping requests for additional affidavit evidence discretionary and treating evidence actually received as part of the record.

The model also covers the relationship between provider affidavit information and section 5(1) evidence; the mandatory simultaneous removal/disabling order when a protection order issues against the hosting/disclosing provider; the provider's 14-day challenge route and court-attributed `GoodCauseAssessment` threshold for variation/set-aside; the 48-hour electronic respondent notification and required contents; DG provider-list compilation/maintenance, required particulars and updates; the three tariff events; complainant cost liability and means inquiry/State-payment/refund discretion; and the statutory definition of "host".

Section 5B(11) offence branches are represented in `DomesticViolence/Offences.lean` with separate predicates for each of the four failure classes.

## Section 5C — existing and reciprocal orders

The model requires the court to establish whether relevant prior orders exist before interim/final issue. Pending applications between the same parties must be dealt with together, adjourned for a section 6 hearing, and accompanied by party-notification/document-service directions. Existing orders must be recorded and non-contradiction preserved; urgent relief notwithstanding another order is represented as a limited-period exception that affords the complainant an opportunity to seek amendment, variation or setting aside.

## Limitations

The actual ECSP list, provider operational records, complete prescribed affidavit/forms, proof of service, data provenance and detailed costs inquiry are not populated from live provider records. The existing R.3281 tariffs are represented in `Instruments.lean` but require ongoing currency verification. The model does not establish that any provider can furnish a particular requested item or remove/disable a specific communication. Sections 5B/5C remain partial pending scenario and source-to-Lean audits.

Regression examples are in `DomesticViolence/Verification.lean`; exact-code CI is pending.


## A5 refinement — section 5B(7) notification chronology (23 December 2026)

The first `Section5BRespondentNotificationCompliant` predicate enforced the 48-hour upper bound and required electronic notification with the prescribed contents, but did not enforce the statutory sequence: notification must occur **after** the provider furnishes the information to the court. A timestamp earlier than the furnishing event could therefore satisfy the old predicate.

The predicate now requires both:
- information-furnishing time ≤ respondent-notification time; and
- respondent-notification time ≤ furnishing time + 48 hours.

Verification adds a negative regression rejecting notification before furnishing. The model uses a shared relative-hour axis; it does not model calendar/time-zone conversion or prove the factual timestamps. Exact-head CI is pending.


## Exact-head verification — section 5B(7) notification sequence (23 December 2026)

The temporal-order refinement and its negative premature-notification regression passed the full pinned workflow, including `DomesticViolence.Verification` and the executable inventory, in [run 51312453409](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51312453409) on combined code/Verification head `7f81c9a7df1e08ef10574940bee6f22f16a9c067`. The preceding model-only commit's workflow failed because Verification still projected the former predicate shape; the subsequent Verification commit resolved that mismatch and passed. This intermediate failure remains recorded.


## A5 refinement — section 5B service completion and response-clock linkage (23 December 2026)

The source sequence is explicit: the court issues a prescribed-form direction; the direction is served on the provider in the prescribed manner; only then does the five-ordinary-court-day response period run. If the court is satisfied that prescribed service cannot be effected, it may authorise service in the form and manner specified in its order. A direction merely issued, or an alternative-service order not yet carried out, does not establish the service event from which subsection (3)(a)'s period runs.

Added DomesticViolence/Section5BServiceTiming.lean and imported it into the aggregate formalisation. Section5BDirectionServed now provides an explicit service-completion gate: either actual prescribed service after issue, or actual alternative service after the court's inability-to-effect-prescribed-service satisfaction and an order specifying the alternative form. The service-linked response predicates require that gate before applying the five-day default, extension or cancellation rules. The extension/cancellation wrapper also requires the provider's application to be made in the prescribed manner, by affidavit and in the prescribed form.

Positive and negative regressions cover direct service, unserved issued directions, the alternative-service route, missing court satisfaction, incomplete alternative service, and missing prescribed-form affidavit application. This is a model-level event and compliance abstraction; it does not calculate ordinary court days or prove real-world service.

**Residual work:** reconcile provider application/decision lifecycle end-to-end; distinguish extension from cancellation in the court-decision record; ensure the service-completion facts are consumed by every downstream s 5B response/offence rule; and complete the remaining s 5B–5C scenario audit. Exact-head CI passed in [run 51314594496](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51314594496) for `475431e47e4b16b054d8600e7c1d5bb00305bc2a`. The first aggregate-import attempt exposed a proof failure in the initial regression formulation; the test was corrected and the final exact-head workflow passed all checks.
