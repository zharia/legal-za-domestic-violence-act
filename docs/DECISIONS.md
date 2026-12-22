# Formalisation decisions log

**Last updated:** 19 December 2026  
**Status:** Living record. Decisions below describe the current model; they are not legal opinions.

| ID | Decision | Rationale / boundary | Current implementation |
|---|---|---|---|
| DEC-001 | Use the supplied 3 April 2024 Act consolidation as the base text, with later primary-source amendments recorded as explicit patches. | Do not imply that the base PDF is a certified current consolidation. | `source/domestic-violence-act-116-of-1998.md`; `source/instruments/2023-2026-instruments.md` |
| DEC-002 | Treat section 6A as awaiting proclamation until an actual commencement proclamation is verified. | Proclamation 117 of 2023 excluded section 6A. The December 2025 ministerial reply says it remains excluded; a September 2026 speech's broad statement that the Amendment Act is operationalised does not identify a section 6A proclamation. | `DomesticViolence/Model.lean`; source status caveat in progress ledger |
| DEC-003 | Distinguish section 18(2) prosecution policy/directives, section 18A clerk directives, section 18B departmental directives, section 18(5) reporting and section 19A reporting. | These are distinct statutory powers, actors, instruments and reporting obligations; one stream's tabling does not establish another's compliance. | `DomesticViolence/WholeAct.lean`; `DomesticViolence/Instruments.lean`; source register |
| DEC-004 | Treat open-textured standards as explicit propositions supplied to the model, not as mechanically adjudicated facts. | Terms such as reasonable belief, best interests, good cause, close relationship and reasonable necessity require evidence and legal evaluation. | Core model structures and predicates |
| DEC-005 | Distinguish statutory issuance validity from factual proof that a particular instrument was actually issued and is in force. | A model of the enabling conditions is not evidence of compliance by a department or office. | Section 18B issuance facts and separate unresolved instrument register |
| DEC-006 | Model section 19A's original dates from assent on 25 January 2022: 25 January 2023 submission deadline and a failure report due before the end of February 2023. Publication and commencement on 28 January 2022 are distinct from assent. | Use calendar dates, not a 365-day approximation; late submission validity is distinct from the failure-report obligation. | `DomesticViolence/Sanctions.lean` |
| DEC-007 | Model the section 17(1)(d) offence using both statutory document routes, wilfulness and materiality. | Act 15 of 2023 expressly added a declaration relating to any application under the Act to the specified section 8(4)(a) affidavit route. | `DomesticViolence/Offences.lean`; `DomesticViolence/WholeAct.lean` |
| DEC-008 | Treat the 53 Form 6A entries as schema fields, not as a declaration that every field is mandatory. | Some fields are conditional or repeatable; affected-person and witness fields are represented as repeatable. | `DomesticViolence/Regulations.lean` |
| DEC-009 | Do not equate a green Lean build or a count of indexed rules with legal or semantic completeness. | Compilation verifies the encoded propositions only. It does not establish source accuracy or correct legal interpretation. | README; completion specification; progress ledger |
| DEC-010 | Keep external enactments as versioned dependencies unless their operative text is separately modelled and verified. | A reference to another Act is not a formalisation of that Act. | `DomesticViolence/WholeAct.lean` dependency register |

## Change control

A decision is changed only when an authoritative source or a documented model defect requires it. Record the source, affected provision, old/new interpretation, code changes, regression evidence and review date in the same commit series.


| DEC-011 | Keep section 3(1) and 3(2) arrest routes distinct; section 3(1) does not require the respondent to be at the scene. | The respondent-at-scene condition appears in the mandatory s 3(2) route, not the discretionary s 3(1) route. Do not import it across subsections. | `DomesticViolence/ArrestAndEntry.lean`; regressions |
| DEC-012 | Section 4A force is not mandatory; if force is used to overcome resistance, it must be reasonably necessary. | Preserve the conditional authority and proportionality limit without converting it into an obligation to use force. | `DomesticViolence/Application.lean` |
| DEC-013 | Section 5C urgent relief may be issued notwithstanding an existing order for a limited period; non-contradiction applies to the ordinary route. | Do not let the ordinary non-contradiction rule erase the express urgent exception; require an opportunity to seek amendment/variation/set-aside. | `DomesticViolence/ElectronicCommunications.lean` |
| DEC-014 | Distinguish section 5B's five ordinary court-day provider response, one further five-day extension, 14-day removal-order challenge and 48-hour respondent notification. | These clocks have different triggers and recipients; they must not be collapsed into one generic deadline. | `DomesticViolence/ElectronicCommunications.lean` |
| DEC-015 | Limit section 11 support-person attendance to actual support persons and a maximum of three per party. | The support-person exception is not a general permission for otherwise unauthorised attendees. | `DomesticViolence/ProceedingsAndCosts.lean` |
| DEC-016 | Activate section 6A repository implementation duties only after a commencement proclamation. | Proclamation 117 of 2023 excluded section 6A; modelling the future duty does not make it operative. | `DomesticViolence/Repository.lean` |
| DEC-017 | Keep administrative form distribution class distinct from prescribed legal existence and from field-level schema. | A missing public download does not repeal a prescribed form; court-official forms are not applicant-completed forms; Form 6A remains a separate office-use-only attachment. | `DomesticViolence/Regulations.lean`; `DomesticViolence/FormSchemas.lean` |
| DEC-018 | Treat National Instruction 7/1999 as an operational SAPS instrument, not an amendment to the Act. | Operational details may implement statutory duties but cannot silently alter the Act's thresholds or powers. | `DomesticViolence/NationalInstruction.lean`; source records |
| DEC-019 | Do not self-certify independent South African legal review. | Formal proofs and internal source checks cannot substitute for a qualified independent reviewer. | Checklist F8; unresolved issue register |


| DEC-020 | Section 4A certified-copy forwarding occurs on issue; notification of service is a separate service/return-triggered duty. | Do not condition the copy on respondent service; the statute lists these as separate clerk actions. | `DomesticViolence/Application.lean` |
| DEC-021 | Section 4A monitoring requires at least one selected notice action; entry is only required where that entry action is included and the member is prevented from seeing the complainant; force is constrained if used. | Preserve the statutory "any or all" selection and conditional entry/force structure. | `DomesticViolence/Application.lean` |
| DEC-022 | Section 5(1A) Family Advocate and designated social-worker investigations are distinct discretionary routes with different child-welfare/protection triggers and external Acts. | Do not collapse both investigation routes into a generic social-work duty. | `DomesticViolence/InterimOrders.lean` |
| DEC-023 | Section 7 shared-residence entry exclusions, including exclusion from a specified part, require the complainant's best interests. | The condition applies to both whole-residence and specified-part exclusions. | `DomesticViolence/ProtectionOrders.lean` |
| DEC-024 | Section 7(4A) substance-abuse referral includes a warrant-on-prosecutor-request path after failure to appear and statutory consequences on execution. | Keep the referral threshold separate from later warrant execution and section 35 treatment. | `DomesticViolence/ProtectionOrders.lean` |


| DEC-025 | Keep FCA s 102 Registrar-declaration procedure separate from DVA s 9 seizure/referral, and distinguish operative original text from amendments awaiting proclamation. | Operative s 102(2)(e) already contains the prior-court bar for firearm conviction facts; the 2006 muzzle-loader extension and s 102(2A) non-attendance route remain separately typed as uncommenced on the reviewed source record. | `DomesticViolence/NationalInstruction.lean`; `source/fca-section-102-registrar-process.md` |


| DEC-026 | For DVA s 15(2), final-order issue always triggers a respondent costs order, but each of the four enumerated cost heads is included where costs under that head were incurred. | The statute mandates an order in respect of the listed heads; the model must not imply that all four kinds of expense necessarily arise in every case. This separates the mandatory order from the existence/amount of each expense. | `DomesticViolence/ProceedingsAndCosts.lean`; `Section15MandatoryCostsDuty`; regressions in `Verification.lean` (20 December 2026) |


| DEC-027 | DVA s 16 incorporates the appeal and review provisions contemplated in both the Magistrates' Courts Act 1944 and Superior Courts Act 2013 for proceedings under the DVA; the trigger is a DVA proceeding, not an already-instituted appeal. | The substituted text applies those appeal/review provisions to any DVA proceedings. Keep the incorporated procedural content external and do not add a forum condition absent from the DVA wording. | `DomesticViolence/ProceedingsAndCosts.lean`; `Section16ExternalProcedureInterface`; regressions in `Verification.lean` (20 December 2026) |


| DEC-028 | Treat DVA s 11(1)(b) as a non-derogation rule preserving other court powers, not as a new grant or an exhaustive description of those powers. | The subsection expressly says s 11(1) does not limit other powers to hear proceedings in camera or exclude any person. Model the preserved categories while leaving the independent source and conditions of those powers outside the DVA predicate. | `DomesticViolence/ProceedingsAndCosts.lean`; `Section11OtherCourtPowerPreserved`; regressions in `Verification.lean` (20 December 2026) |


| DEC-029 | Apply the s 11(1)(f) and (g) three-person attendance limits independently to complainant and respondent support persons. | The subsection states a separate maximum for each party. A support attendee's eligibility must not depend on the other party's count. | `DomesticViolence/ProceedingsAndCosts.lean`; `Section11SupportAttendancePermitted`; regressions in `Verification.lean` (20 December 2026) |


| DEC-030 | Represent s 12 jurisdiction as the disjunction of eleven typed location connections, with no minimum period for the party-based connections, and treat s 12(3) as Republic-wide enforceability. | The amended s 12(1) separately lists permanent/temporary residence, study, business and employment for either party, plus cause-of-action location; ss 12(2)–(3) add independent no-minimum-period and nationwide-enforceability rules. | `DomesticViolence/WholeAct.lean`; `Section12JurisdictionConnection`, `Section12PartyConnectionNoMinimumPeriodRequired`, `Section12NationwideEnforceability`; regressions in `Verification.lean` (20 December 2026) |


| DEC-031 | Scope the s 12(2) no-minimum-period rule to the complainant/respondent connections in s 12(1)(a)–(b), not the cause-of-action connection in s 12(1)(c). | The subsection expressly refers only to subsection (1)(a) or (b). A general predicate would overstate the statutory text. | `DomesticViolence/WholeAct.lean`; `Section12PartyConnectionNoMinimumPeriodRequired`; regressions in `Verification.lean` (20 December 2026) |


| DEC-032 | Connect the section 1 clerk qualification to both DVA s 9 clerk duties, with separate trigger conditions for s 9(2) and s 9(4)(a). | Section 9(2) makes the court direct the clerk to refer the paragraph (a) weapon evidentiary record; s 9(4)(a) makes the clerk notify after a final protection order, as soon as reasonably possible and in the prescribed manner. Keep the other-weapon custody branch and the no-final-order case outside those clerk gates. | DomesticViolence/ProtectionOrders.lean, DomesticViolence/WholeAct.lean; Section9CustodyClerkDefinitionLink, Section9FinalOrderClerkDefinitionLink; regressions in Verification.lean (22 December 2026). |


| DEC-033 | Connect the section 1 clerk qualification to the DVA s 8(3) further-warrant issuer only when the prescribed statutory trigger is met. | Section 8(3) requires the prescribed affidavit stating the warrant is needed for protection and an existing warrant that was executed/cancelled or lost/destroyed. The appointed assistant-clerk route is included; no clerk qualification condition is imposed when the trigger is absent. | DomesticViolence/WholeAct.lean; Section8ReplacementWarrantClerkDefinitionLink; regressions in Verification.lean (22 December 2026). |


| DEC-034 | Connect the DVA section 1 clerk qualification to the clerk-specific disciplinary route in R.3282 directive 9, implementing s 18A(3), without qualifying the other three directive 9 roles as clerks. | Keep the same-person identity correspondence explicit; preserve the directive's misconduct and disciplinary-framework consequence; do not infer R.3282 legal effect from Gazette publication because s 18A(2) prior parliamentary submission remains separately evidenced. | `DomesticViolence/ClerkDirectives.lean`; `R3282ClerkDisciplinaryDefinitionLink`; regressions in `Verification.lean` (22 December 2026). |


| DEC-035 | Connect the section 1 Director-General definition to the issuer represented in the section 18A(1) R.3282 instrument-status record. | Require the same office-holder to satisfy the Director-General: Justice and Constitutional Development qualification when issuance is asserted. Preserve the independent Gazette-publication and prior-parliamentary-submission conditions for effect; do not infer submission from publication. | `DomesticViolence/ClerkDirectives.lean`; `R3282IssuerDefinitionLink`; regression in `Verification.lean` (22 December 2026). |


| DEC-036 | Link the DVA section 1 “Minister” definition to the issuer of a section 2A(1) functionary designation. | Require the statutory Minister qualification, same-office-holder identity, the effective-dated ministerial portfolio and a Gazette notice on/after section 2A commencement. Preserve the person-class and employee-of-entity-class alternatives and the “other person” boundary; do not infer an actual designation from the model. | `DomesticViolence/WholeAct.lean`; `Section2AMinisterialDesignationDefinitionLink`; regressions in `Verification.lean` (22 December 2026). |
