# Section 4 — application for a protection order

**Primary source:** Domestic Violence Act 116 of 1998, section 4, as substituted by section 7 of the Domestic Violence Amendment Act 14 of 2021, effective 14 April 2023.  
**Official consolidated text:** https://justice.gov.za/legislation/acts/1998-116.pdf  
**Amending Act:** https://justice.gov.za/legislation/acts/2021-014.pdf

## Operative dispositions

| Provision | Legal effect | Formalisation |
|---|---|---|
| s 4(1)(a), (b)(i) | Any complainant may apply ex parte in prescribed form/manner; ordinary filing is with the clerk or electronically to the court having jurisdiction. | `Section4ApplicationFacts`, `Section4ApplicationPermitted`, `Section4CourtDefinitionLink`, `Section4CourtDefinitionLinkedPermitted`, and `Section4ComplainantAllegationLink` / `Section4ComplainantAllegationLinkedCompliant`. The court link requires a same-identity section 1 DVA court and same district while preserving the separate jurisdiction assessment. The allegation link binds the principal complainant/respondent parties, alleged-act target and direct/third-party actor route without converting allegation into a merits finding. See `source/section-1-court-definition-section-4-application-link-2026-12-24.md` and `source/section-1-domestic-violence-consumer-links-sections-4-and-5-2026-12-24.md`. |
| s 4(1)(b)(ii) | Urgent out-of-hours/non-court-day filing may be submitted directly to court, subject to court direction. | `Section4UrgentDirectLodgement` and `Permitted`. |
| s 4(2) | For an unrepresented complainant or s 4(3) applicant, the clerk must explain available relief and the right to lodge a criminal complaint where an offence has been committed. | `Section4ClerkInformationFacts` and conditional duty. |
| s 4(3)–(4) | Representative eligibility, consent exceptions and independent child applications. | Existing `RepresentativeApplicationFacts`, `RepresentativeApplicationPermitted` and child application predicates in `DomesticViolence/Model.lean`. |
| s 4(5) | Out-of-hours consideration is available where application information supports a reasonable belief of harm if not dealt with immediately. | `Section4UrgentConsiderationGateway`; preserves the evidentiary source and open-textured reasonable-belief standard. |
| s 4(6) | Supporting affidavits from persons with knowledge may accompany an application. | `Section4SupportingAffidavitPermitted`; deliberately not a universal filing prerequisite. |
| s 4(7)(a) | Clerk must capture applications, supporting affidavits and other prescribed information in the integrated repository. | `Section4RepositoryCaptureComplete`. |
| s 4(7)(b) | Clerk must immediately submit the ordinary-route application and supporting affidavits to court. | `Section4ImmediateSubmissionCompliant`. |

## Section 4A safety-monitoring notice

The same implementation file also contains a separate section 4A model:

- The applicant must be the complainant and the complainant and respondent must share a joint residence. The three statutory timing windows are distinct: simultaneous with the section 4 application; before final order/discharge where no interim order has issued; or while an interim/final order is in force. The prescribed-form-and-manner condition applies only to the subsection (1)(b) route while an interim/final order is in force.
- Filing is with the clerk or electronically to the court. Supporting affidavits from knowledgeable persons may accompany the application but are not made universally mandatory.
- The clerk submits and the court considers the application as soon as reasonably possible. Additional evidence may be received and forms part of the record.
- The discretionary notice-issuing gateway requires sworn/affirmed information supporting both reasonable grounds to believe the parties share a joint residence and reasonable grounds to suspect a threat to personal safety. Both are now represented as court-attributed assessments: `ReasonableBeliefAssessment.CourtDetermined` for joint residence and `ReasonableSuspicionAssessment.CourtDetermined` for the personal-safety threat.
- Monitoring terms preserve a specified period and conditions, distinguish electronic contacts and residence visits, and require private access if the member is prevented from seeing the complainant. Force is not treated as mandatory: if used to overcome resistance against entry, actual resistance and reasonable necessity are both required.
- The notice is served on the station commander and respondent, while the electronic-contact annexure is withheld from the respondent.
- `Section4ANoticeLifecycleFacts` connects the court's discretionary issue gateway to prescribed service, optional monitoring terms/execution, clerk notification/certified-copy/repository/return duties and the expiry report. It preserves the no-issue path: a satisfied gateway does not compel issue, and no notice/service records may be invented when the court declines.

## Important boundaries

- “May” in sections 4(1), 4(5) and 4(6) is not converted into an unconditional duty.
- The urgent direct-to-court channel is not treated as the ordinary clerk/electronic filing route.
- The section 4(5) reasonable belief is an explicit evidentiary input, not an automated finding by the model.
- Supporting affidavits are permitted; section 4(6) does not make them a universal condition of a valid application.
- The model does not determine which court has jurisdiction, whether a prescribed form is substantively complete, or whether the factual belief of harm is objectively justified. Those are external legal/factual determinations.
- The section 4A model covers its principal statutory gateways and the connected notice lifecycle, but does not validate every prescribed-form field or implement every detailed SAPS National Instruction. `Section4AClerkAdministrationFacts` also remains proposition-valued and is not yet tied to typed same-person evidence for the section 1 clerk qualification; the Whole-Act clerk link still consumes section 4A processing rather than the notice lifecycle.

## Verification

The module `DomesticViolence/Application.lean` is imported by the aggregate library and Main's verification entry point. Compile-time regressions cover section 4 processing and the section 4A eligibility, route/form boundary, force/resistance, court gateway, service, clerk administration and connected notice lifecycle. Exact-head CI passed on code commit `12198e8cf1ed83f07cddd81698c6c669473f4573` in [run 51256136544](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51256136544).

### Section 4A(6)–(11) clerk identity attribution (23 December 2026)

The notice-lifecycle administration record now carries a stable clerk identifier and the section 1 `ClerkQualification`. Compliance requires the appointed-clerk or appointed-assistant-clerk route. The Whole-Act link binds the same identifier and qualification evidence to the lifecycle record; regressions reject an unappointed actor and preserve the assistant-clerk alternative. Exact code-head CI passed in [run 51258801858](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51258801858) for `f5fe671310a60bfa837ff6c9dd5c04880339ae9e`.

The identifier is an opaque in-model correlation token, not proof of real-world identity, uniqueness or authentication. The same-person connection from the earlier s 4A(4) clerk submission to the later notice lifecycle remains open; see U-059.

### Section 4A(4)–(11) same-clerk continuity (23 December 2026)

The subsection (4) processing facts now carry a clerk correlation identifier. `Section4AClerkContinuityLink` in `WholeAct.lean` binds that exact processing record to the section 4 clerk actor link and the later notice-lifecycle actor link. It requires the same section 1 clerk qualification and equal clerk identifiers across processing and notice administration. The projection and mismatch-rejection theorems are recorded in `WholeAct.lean`. Exact-head CI [run 51259590363](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51259590363) was queued at documentation time.

The identifier is an opaque model correlation token, not real-world identity or authentication proof. The wider clerk-use audit remains open.


## Section 1 SAPS-member definition-use link — sections 4A(6)–(7) — 23 December 2026

`Section4ASAPSMemberDefinitionLink` in `DomesticViolence/Application.lean` connects the member assigned to the notice's monitoring terms to `SAPSMemberQualification` / `IsDvaSAPSMember` and requires the qualification identity to match `Section4AMonitoringTerms.memberIdentity`. The link preserves the station-commander relationship, specified period and conditions, selected monitoring actions, and the existing conditions for private entry and force.

Positive and negative regressions cover a qualified same-identity member, an unqualified person, identity mismatch and missing identity. Exact-head CI passed in [run 51332682491](https://github.com/zharia/legal-za-domestic-violence-act) for code head `784df3e0765a18219155e76bdbb58f2e0955edcd`.

This is an A5 actor-definition link only. It does not close B5's broader s 4A application, notice, service, monitoring or National Instruction work and does not prove actual SAPS membership or assignment.


## Section 4(3) — section 1 functionary qualification for representative applicants

`RepresentativeApplicationFacts` now records `applicantFunctionaryIdentity`. `Section4RepresentativeFunctionaryDefinitionLink` in `DomesticViolence/WholeAct.lean` requires a functionary representative to satisfy `IsFunctionary` and match the identity on the application, while retaining the independent material-interest route and the existing consent/exception predicate. Exact-head Lean CI passed in [run 51337315433](https://github.com/zharia/legal-za-domestic-violence-act) for code head `90e12c446b42f53dc9c4057398e054b08d118775`.

The link does not establish actual occupational registration or identity. It closes this definition-to-use connection only; the broader s 4 application model remains within B5 and is not declared complete.
