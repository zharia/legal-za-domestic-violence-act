# DVA-internal offence composition for section 17(2) and (4) — 27 December 2026

## Scope

This increment uses only DVA ss 2B, 5A and 17 and their own text. No external enactment, regulation, form, case, directive or administrative instrument is imported.

## Section 17(2) → section 5A(3)

DVAActOnly/Section5AWitness.lean defines DVASection5AWitnessOffenceFacts and DVASection5AWitnessOffence. The offence is a conjunction of:

1. a person being subpoenaed under s 5A(1) or warned by the court under s 5A(2); and
2. at least one of the four enumerated s 5A(3) failures: failure to attend/remain at proceedings; failure to appear at adjourned proceedings; failure to remain at adjourned proceedings; failure to produce specified subpoenaed material.

The module proves the subpoena/warning gateway and enumerated-failure requirement, and rejects an offence where neither process route exists or none of the four failures occurs. DVAActOnly/Offences.lean now defines the s 17(2) offence as the exact s 5A offence predicate, retaining the six-month/fine/both penalty from s 17(2).

## Section 17(4) → section 2B(4)

DVAActOnly/Reporting.lean defines the s 2B(1) reporting trigger and s 2B(4) failure offence. The offence requires:

- the residual adult route (s 2A functionary circumstances do not apply);
- an adult reporter, represented as age 18 or older under the DVA's own child definition;
- a protected person in one of the DVA's three classes: child, person with a disability or older person;
- at least one of the three express epistemic bases: knows, believes or reasonably suspects that the person is or has been subjected to domestic violence; and
- failure to comply with the s 2B(1) reporting duty, represented by failure to report to a permitted recipient and/or failure to report as soon as possible.

The model intentionally does not import external definitions of social worker, SAPS member or older person. Those are retained only as DVA-defined qualification inputs. The prescribed form, prescribed manner and reasons requirements in s 2B(2) are not added to the s 2B(4) offence, because the offence clause refers to failure to comply with subsection (1).

DVAActOnly/Offences.lean now defines the s 17(4) offence as the exact s 2B(4) failure predicate, retaining the three-year/fine/both penalty in s 17(4).

## Core and executable inventory

DomesticViolenceActCore now asserts the four s 5A failure-route count and three s 2B protected-person classes. Main.lean exposes both inventories alongside the section 17 paragraph, version and penalty inventory.

## Verification

The initial s 17(1) predicate theorem exposed a dependent-elimination issue and was removed as redundant; version-specific paragraph (d) theorems remain. The s 5B failure mapping's first CI attempt used unavailable Function.Injective and was replaced with a direct constructor-equality theorem. The current integrated code is subject to exact-head CI; no success is claimed in this source record until the full DVA-only Lake build and executable inventory pass.


## Section 17(3) → section 5B(11)(a)–(d) detailed composition — 27 December 2026

Added DVAActOnly/Section5BProviderDuties.lean with four DVA-only offence predicates:

- s 5B(11)(a): a served provider direction plus failure to furnish the information within five ordinary court days, or within a validly granted additional period (the extension is bounded to five additional ordinary court days and requires the statutory affidavit/inability conditions).
- s 5B(11)(b): an affidavit furnished under s 5B(2) containing a statement false in a material respect.
- s 5B(11)(c): a removal/disabling order served on the provider and not complied with.
- s 5B(11)(d): information furnished to the court, followed by failure to satisfy the electronic respondent-notification duty within 48 hours, including the required information, direction reference number and issuing court address.

DVAActOnly/Section17ECSP.lean now stores these four detailed fact records and selects the matching s 5B predicate according to the s 17(3) failure route. The existing actor distinction and actor-identity link remain; DVAActOnly/Offences.lean selects the s 17(3) penalty from the identity-linked service-provider/employee actor. The new module imports no external statute or regulation.

The detailed provider-duty module's exact-head CI run 52160517712 passed. The integration run 52160565311 had completed the full Lean build and was executing the model inventory at the time this note was written. The later integration and core-inventory runs 52160541318, 52160569641 and 52160576523 were still pending.


## Section 5B clause-to-model crosswalk

| DVA provision | Condition modelled | Lean declaration |
|---|---|---|
| s 5B(2)–(3), engaged by s 17(3)(a) | Provider direction served; information furnished within five ordinary court days or within a valid extension (affidavit, inability to comply initially, and no more than five additional ordinary court days) | DVASection5BResponseFacts; DVASection5BExtensionValid; DVASection5BResponseDeadlineSatisfied; DVASection5BInformationResponseFailure |
| s 5B(2), engaged by s 17(3)(b) | Affidavit furnished under s 5B(2) and statement false in a material respect | DVASection5BFalseAffidavitFacts; DVASection5BMateriallyFalseAffidavitOffence |
| s 5B(6)(a), engaged by s 17(3)(c) | Removal/disabling order served and not complied with | DVASection5BRemovalOrderFacts; DVASection5BRemovalOrderFailure |
| s 5B(7), engaged by s 17(3)(d) | Respondent electronically notified within 48 hours of information furnished, with the information, direction reference number and issuing court address | DVASection5BRespondentNotificationFacts; DVASection5BRespondentNotificationDutySatisfied; DVASection5BRespondentNotificationFailure |
| s 5B(11)(a)–(d) | Four offence routes, mapped one-to-one to s 17(3)'s four failure classes | DVASection5B11Paragraph; Section17ECSPFailure; DVASection5B11Paragraph.failure; DVASection5B11Paragraph.OffenceCommitted |
| s 17(3) | Provider or employee actor identity linked to the same provider, then actor-specific penalty selected | Section17ECSPActorIdentityLink; Section17ECSPOffenceActorRouteLink; DVASection17_3PenaltyForOffenceActor |

## Verification correction and accepted code head

The first integration build failed because Lean cannot branch on an arbitrary Prop using an if-expression without Decidable. The response-deadline rule was rewritten as a disjunction of extension-granted and no-extension cases. No axiom, sorry or admit was introduced. Exact-head workflow 52160709868 passed at f4e0784b759ca2b4eeb223e94bcf7af19072f04b. Additional regressions for a valid five-day extension, invalid six-day extension and exact 48-hour notification boundary passed exact-head workflow 52160737899 at 52fbabc65dac223122ebf98f4fef9b4f2ffc10f9. The subsequent documentation update is not part of the code proof, but its own CI is queued.


## Section 1 protected-person qualification in the s 2B offence

The former free-standing protected-person proposition has been replaced by DVASection1ProtectedPersonEvidence. The child route uses the DVA's under-18 definition; the disability route uses the DVA's six impairment categories, moderate/severe degree and functional/daily-activity limitation; the older-person route remains an opaque proposition because s 1 expressly refers to the Older Persons Act. The s 2B(4) offence now requires this evidence to qualify. See source/dva-section1-protected-person-definitions-2026-12-27.md. The initial child-boundary proof needed explicit unfolding of DVASection1Child; correction CI is pending.
