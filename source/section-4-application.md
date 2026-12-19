# Section 4 — application for a protection order

**Primary source:** Domestic Violence Act 116 of 1998, section 4, as substituted by section 7 of the Domestic Violence Amendment Act 14 of 2021, effective 14 April 2023.  
**Official consolidated text:** https://justice.gov.za/legislation/acts/1998-116.pdf  
**Amending Act:** https://justice.gov.za/legislation/acts/2021-014.pdf

## Operative dispositions

| Provision | Legal effect | Formalisation |
|---|---|---|
| s 4(1)(a) | Any complainant may apply ex parte, in prescribed form and manner, to a court with jurisdiction. | `Section4ApplicationFacts`, `Section4ApplicationPermitted` |
| s 4(1)(b)(i) | Ordinary filing is with the clerk or electronically to the court's electronic address. | `Section4OrdinaryLodgement` enumerates the two channels. |
| s 4(1)(b)(ii) | Urgent out-of-hours/non-court-day filing may be submitted directly to court, subject to court direction. | `Section4UrgentDirectLodgement` and `Permitted`. |
| s 4(2) | For an unrepresented complainant or s 4(3) applicant, the clerk must explain available relief and the right to lodge a criminal complaint where an offence has been committed. | `Section4ClerkInformationFacts` and conditional duty. |
| s 4(3)–(4) | Representative eligibility, consent exceptions and independent child applications. | Existing `RepresentativeApplicationFacts`, `RepresentativeApplicationPermitted` and child application predicates in `DomesticViolence/Model.lean`. |
| s 4(5) | Out-of-hours consideration is available where application information supports a reasonable belief of harm if not dealt with immediately. | `Section4UrgentConsiderationGateway`; preserves the evidentiary source and open-textured reasonable-belief standard. |
| s 4(6) | Supporting affidavits from persons with knowledge may accompany an application. | `Section4SupportingAffidavitPermitted`; deliberately not a universal filing prerequisite. |
| s 4(7)(a) | Clerk must capture applications, supporting affidavits and other prescribed information in the integrated repository. | `Section4RepositoryCaptureComplete`. |
| s 4(7)(b) | Clerk must immediately submit the ordinary-route application and supporting affidavits to court. | `Section4ImmediateSubmissionCompliant`. |

## Important boundaries

- “May” in sections 4(1), 4(5) and 4(6) is not converted into an unconditional duty.
- The urgent direct-to-court channel is not treated as the ordinary clerk/electronic filing route.
- The section 4(5) reasonable belief is an explicit evidentiary input, not an automated finding by the model.
- Supporting affidavits are permitted; section 4(6) does not make them a universal condition of a valid application.
- The model does not determine which court has jurisdiction, whether a prescribed form is substantively complete, or whether the factual belief of harm is objectively justified. Those are external legal/factual determinations.
- Section 4A safety-monitoring notices are a separate statutory procedure and are not claimed to be completed by this section 4 increment.

## Verification

The new module `DomesticViolence/Application.lean` is imported by the aggregate library and Main's verification entry point. Compile-time regression examples cover the ex parte/prescribed-process conditions, both clerk explanations, urgent consideration evidence, the permissive affidavit character and immediate submission. Exact-commit CI is required before this increment is accepted.
