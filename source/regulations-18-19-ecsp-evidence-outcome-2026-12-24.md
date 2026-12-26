# Regulations 18–19 — ECSP additional evidence and application outcome

**Primary instrument:** Domestic Violence Regulations, 2022, GN R.3289, Government Gazette 48428, Regulation Gazette 11572, 14 April 2023.  
**Official source:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Relevant provisions:** Regulations 18(1)–(5), 19(1)–(3), and 32(2), (7)–(12).  
**Lean model:** `DomesticViolence/RegulationSemantics.lean`  
**Regression suite:** `DomesticViolence/Verification.lean`

## Regulation 18 — Form 20 request and Form 21 affidavit

The Form 20 request is no longer represented merely by a form-correspondence assertion. The predicate now separately requires the request to:

- be marked confidential;
- identify the underlying application and direction;
- identify the ECSP and provide the court contact channels;
- state the additional evidence sought;
- specify the deadline by which the affidavit must be furnished;
- identify the clerk directed by the court and the service address; and
- be served by hand or electronically, with the request and return captured on ICMS and in the integrated electronic repository.

The request is joined to the underlying Regulation 17/Form 19 application. The join binds the same case reference, application identity, direction identity, provider identity and requested relief (extension or cancellation). This prevents a Form 20 request concerning one application or relief type from being paired with a different Form 19 application.

The Form 21 response predicate separately requires that the affidavit:

- correspond substantially with Form 21 and remain marked confidential;
- identify the same application and direction;
- identify the clerk and provider deponent;
- respond to the additional evidence actually requested;
- be properly sworn or affirmed;
- be submitted by the deadline specified in Form 20 and by hand or electronically; and
- be captured on ICMS and submitted by the clerk to the court.

The same Form 20 request identity is bound across service return, ICMS/repository capture and the Form 21 affidavit. The provider identity and case reference are continuous across request, service return, affidavit, capture and court submission.

## Regulation 19 — Form 22 outcome

Form 22 is joined to the underlying Regulation 17/Form 19 application rather than modelled as an independent provider notification. The join binds:

- the same case reference;
- the application identity and original direction identity;
- the ECSP identity;
- the same extension/cancellation relief type; and
- the outcome document, service return, ICMS capture and service event.

The Form 22 outcome predicate requires exactly one of the successful/unsuccessful outcome selections. If unsuccessful, the reasons for the unsuccessful outcome must be recorded. The court-identified clerk identity is bound to the serving clerk, and service is joined to Regulation 32 authority, return and electronic-proof conditions. The form and return are captured on ICMS and in the integrated electronic repository.

## Regression coverage

The suite exercises:

- Form 20/21 request and response with same-request identity;
- rejection of a substituted request identity in Form 21;
- rejection of a Form 20 request that names relief inconsistent with the underlying Form 19 application;
- valid Form 22 outcome tied to the same Form 19 application;
- rejection of a Form 22 outcome associated with the wrong Form 19 relief;
- rejection of an unsuccessful Form 22 outcome without reasons;
- provider-recipient substitution rejection;
- court-identified clerk substitution rejection; and
- in-person and electronic service paths.

Exact-head full CI [51580676451](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51580676451) passed against code head `b51ef47d2969a9a583e34c8e1327515e562eaba9`, including Lean build, admitted-proof/proof-hole checks and executable model inventory.

## Limits and remaining work

The model is source-bounded and still abstracts individual Form 20/21/22 particulars into semantic predicates. It does not prove the truth or sufficiency of provider evidence, the correctness of a court's decision, or the operation of deployed ICMS/repository systems. The Form 20 deadline is represented as a compliance condition; this model does not yet calculate court-day deadlines or resolve all section 5B timing questions.

The detailed field-level reconciliation of Forms 18 and 19 remains open. Regulations 20–31 and the complete Regulations 1–37 source-to-model audit remain outstanding. Independent South African legal review is required.


## Form 20 and Form 21 field-level content refinement — 26 December 2026

The previous Reg 18 predicates grouped individual Form 20 and Form 21 particulars into broad propositions. The field-level model now records Form 20's application/direction/provider/request identities; the selected extension or cancellation ground; Magistrate's Court fax, email and telephone particulars; the additional evidence requested; the court-directed clerk identity and qualification; the provider service destination; the affidavit deadline date and time; confidentiality; magistrate signature/date; and the directed clerk's fax, telephone, cellular, email and physical address, signature, Persal number and date.

Form 21 now separately records the affidavit/request/application/direction/provider/deponent/clerk identities; clerk contact details; designated person and provider contact details; deponent name, identity, designation, provider and address; response to the requested evidence; signature and date; all three oath-question answers; the commissioner's acknowledgement of understanding; signature in the commissioner's presence; oath/affirmation administration; commissioner identity and appointment/work particulars; and confidentiality. The Form 20 and Form 21 request, application, direction, provider and clerk identities are bound across the form pair and Regulation 32 service join; Form 21 affidavit and deponent identities are bound to capture/court-submission provenance.

Negative regressions reject an invalid Form 20 deadline time, an omitted Form 21 oath-conscience answer and a substituted Form 21 deponent. The model formalises prescribed fields and identity continuity, not the truth or legal sufficiency of the affidavit's substantive assertions. Exact-head CI pending.


### Form 20 cancellation-ground continuity

The Form 20 selected cancellation ground is now required to equal the ground selected in the underlying Form 19 application. A negative Regulation 18–32 regression constructs a valid Form 19 cancellation application but substitutes a different Form 20 cancellation ground; the joined workflow rejects it. Extension remains the no-cancellation-ground branch. Exact-head CI pending.


## Form 22 field-level outcome content refinement — 26 December 2026

Form 22 is now represented by a typed content record with outcome, application, direction and provider identities; the extension/cancellation selection; mutually exclusive successful/unsuccessful selections; reasons where unsuccessful; the court-identified clerk and provider service destination; magistrate signature/date; and the clerk's identity, contact details, signature, Persal number, date and office stamp. The Form 22 outcome/application/direction/provider/clerk identities are joined to the Regulation 19 application and Regulation 32 service record. The unsuccessful-outcome regression now changes the typed Form 22 fields themselves, and a separate regression rejects omission of the clerk's Persal particulars. Exact-head CI pending.


### Form 22 cancellation-ground continuity

Form 22 now records the selected cancellation ground as a typed field. The Form 22 ground must equal the ground in the underlying Form 19 application. A positive cancellation path and a negative mismatched-ground path are both represented in the Regulation 19–32 joined regressions. The extension branch requires no cancellation ground. Exact-head CI pending.


Form 22's provider contact block also explicitly requires the provider fax, email, telephone and physical address particulars, in addition to the service destination used by the directed clerk.


### Form 21 submission deadline as an actual timestamp

The Form 20 deadline is recorded as a date and time. The Form 21 submission event now records its actual filing date and time, and Regulation 18 compliance compares the two timestamps directly (including the inclusive deadline minute). The legacy deadline-compliance proposition remains as an evidence assertion, but it cannot override a timestamp that is later than the Form 20 deadline. A negative regression rejects a filing one minute after the specified deadline.
