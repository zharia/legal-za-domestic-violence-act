# Regulation 16 — Form 18 field-level affidavit formalisation

**Date:** 26 December 2026  
**Primary instrument:** GN R.3289, Government Gazette 48428, 14 April 2023, regulation 16 and Form 18.  
**Official instrument:** https://www.justice.gov.za/legislation/notices/2023/20230414-gg48428rg11572gon3289-DVAA-Regulations.pdf  
**Lean model:** `DomesticViolence/RegulationSemantics.lean`  
**Regression suite:** `DomesticViolence/Verification.lean`

## Source-derived requirements

Regulation 16 requires the identified ECSP to complete a Form 18 affidavit and send it to the clerk by hand or electronically. The clerk must upload and capture it on ICMS and submit it to court. Form 18 itself is marked confidential and contains two alternative information bases: the originating electronic communications identity number is specified in the direction, or it was unavailable and the provider is asked to identify it from its records.

The Form 18 model now represents:
- direction, application, provider, affidavit and deponent identities;
- the clerk's name/contact particulars and the deponent's name, designation, provider and address;
- the identified-number branch, including client particulars, communication outcome, conditional date/time/duration details and other-provider particulars where applicable;
- the unavailable-number branch, including a provider-record search and conditional particulars where an originating number is found;
- hosting-provider information and the provider's assessment of its ability to remove communications or disable access; in the unavailable-number branch, other information available to identify the respondent or provider is recorded conditionally, rather than imposed on the identified-number branch;
- the respondent notification within 48 hours after the information is furnished, including the electronic method, destination identity, information supplied, direction reference and court name/address;
- attached deponent authorisation, confidentiality marking, signed declaration, oath/affirmation and commissioner-of-oaths identity/details, including the requirement that the deponent's signature is placed in the commissioner's presence. The model does not infer an ordering between signature placement and administration of the oath beyond what the prescribed text states.

The additional-information Part B is represented as optional and is not made a universal compliance condition. The extra respondent/provider-identification information in Form 18 Part A's unavailable-number route is separately conditional on such information being available.

## Identity and regression coverage

The Form 18 content record is joined to the existing Regulation 16 filing identity record. Its affidavit, direction and provider identities must match the filing join. Regressions cover the unavailable-number route, missing 48-hour respondent notification, missing deponent authorisation, missing client particulars where the number is assigned to the provider, missing communication date/time/duration where contact occurred, and a substituted affidavit identity.

## Interpretation limits

The predicates establish required content/evidence fields, not the truth of provider records, the factual accuracy of supplied identity particulars, or the adequacy of any additional information. The Form 18 fields remain source-bounded to the prescribed form and Regulation 16; they do not purport to decide the separate substantive duties under section 5B or section 17(3). Exact-head CI is pending.


## Deponent-to-authorisation identity join

The Form 18 filing join now requires the named deponent identity in the affidavit content to equal the person identity recorded in the attached provider authorisation. The valid fixture binds both to identity 502; a negative regression rejects a substituted authorisation identity. This establishes identity continuity only and does not decide the legal sufficiency or truth of the authorisation instrument. Exact-head CI pending.
