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


## A5 refinement — section 5B(11)(a) service-linked failure-to-furnish route (23 December 2026)

The new service-linked timing module now distinguishes an actual court-granted extension from a merely non-triggered extension condition. The linked extension predicate requires an extension to have been granted, the provider application to have been made in the prescribed manner by affidavit and in the prescribed form, and the statutory inability-to-provide-timeously / further-five-day conditions. The linked cancellation predicate likewise requires an actual cancellation request before its grounds predicate is treated as applicable.

Added Section5BFailureToFurnishAssessment and Section5BFailureToFurnishInTime in DomesticViolence/Section5BServiceTiming.lean. The s 5B(11)(a) route requires completed service, non-furnishing, no court cancellation of the direction, and expiry of the five-day period or a validly modelled further five-day extension. It projects into the existing actor- and branch-specific s 17(3) ECSP offence interface, retaining provider/employee actor classes and keeping the other three offence branches separate.

Scenario regressions cover the day-five boundary, failure after day five without extension, the day-ten boundary under a valid extension, failure after the extended period, and an invalid nominal extension. The court-cancellation and actual-furnishing exceptions are represented separately.

**Verification:** the first attempt [51315028626](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51315028626) exposed a tuple-projection error in the cancellation regression; it failed during Verification compilation, while the aggregate build had passed. The projection was corrected in commit b6620db6d7dd026efb75788c45def36cf5605041. Exact-head workflow [51315251205](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51315251205) passed for code head b6620db6d7dd026efb75788c45def36cf5605041. Pinned Lean setup, whitespace validation, proof-hole scan, aggregate build and executable inventory all completed successfully. The earlier tuple-projection failure in run 51315028626 was corrected before this exact-head pass.

**Boundary:** ordinary-court-day arithmetic remains an abstract elapsed-day input; the model does not decide criminal liability or prove the factual failure. The direction-cancellation fact is an explicit input pending full provider application/decision lifecycle correlation.


## A5 refinement — section 5B(4) outcome notice form and manner (23 December 2026)

The court's duty after receiving a provider application is to inform the electronic communications service provider of the outcome **in the prescribed form and in the prescribed manner**. The prior model required only the prescribed form and therefore left the separate manner requirement unrepresented.

Added the providerInformedOfOutcomeInPrescribedManner field to Section5BProviderApplicationDecision and made it a mandatory part of Section5BProviderApplicationDecisionCompliant whenever an application is received. Positive projection and negative omission regressions are in DomesticViolence/Section5BServiceTiming.lean.

Code commits: d7fb3068757507a46e478a603eea6ec85dd4025b and 68cacad131def7e2afe794b5484cd82f6a2ced74. Exact-head Lean workflow [51316065504](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316065504) passed for code head 68cacad131def7e2afe794b5484cd82f6a2ced74, including pinned Lean setup, whitespace validation, proof-hole scan, aggregate build and executable inventory. Documentation head 714049394d53fe5b410322857eb3ec1d2ea44dbe also passed in [run 51316208005](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51316208005).

**Residual:** this closes only the missing prescribed-manner limb. The same-direction correlation of application, additional evidence, decision outcome and cancellation/extension state remains open.


## Section 15(2) cross-reference comparison — 23 December 2026

The current s 5B numbering is:
- **s 5B(6):** the protection-order-triggered provider order to remove or disable access to the electronic communication;
- **s 5B(7):** the provider's electronic notification to the respondent within 48 hours after furnishing information to the court.

Compare the s 15(2)(c) reference to “providing of the information referred to in section 5B(6)” and s 15(2)(d) reference to removal/disabling “contemplated in section 5B(7)”. The enacted s 15 references appear reversed relative to the subject matter of s 5B(6) and (7). The mismatch is recorded in source/section-15-exact-gazette-collation.md and U-076. The source text and model labels remain literal; no silent correction is made.


## Source-boundary supersession — 29 December 2026

**This historical overview is not an admissible source-proof record and must not be relied on for commencement or current delegated-law content.** The opening statement that sections 5B and 5C were effective from 14 April 2023 is withdrawn: the effective interval depends on Act 14/2021 s 28(1), which requires a proclamation outside the controlling source corpus. Preserve the enacted text/version operation without assigning that date. The two external Justice URLs above, the R.3281 tariff material, prescribed forms, and any other delegated or external material are excluded from substantive proof under the controlling DVA-only source mandate. They are retained here only as historical references in this legacy overview; they are not authority for a formalisation predicate.

The historical model summary and older verification entries above describe prior work and are not proof that the current DVA-only modules satisfy every nested statutory unit. Current acceptance must be established from the active DVA-only module, permitted Act source record, nested-unit mapping, regressions and exact-head CI. In particular, the current source/version and semantic audit of s 5B remains open; s 5C and the wider Stage 1 audit remain open. See `docs/OUT_OF_SCOPE_QUARANTINE_REGISTER_2026-12-29.md`, `docs/WHOLE_ACT_AGGREGATE_STATUS_AND_COMPLETION_PLAN.md`, and `source/whole-act-nested-unit-audit-2026-12-29.md`.
