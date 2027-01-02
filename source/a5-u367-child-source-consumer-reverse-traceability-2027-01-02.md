# U-367 — child definition: paragraph-to-consumer reverse traceability acceptance

**Date:** 2 January 2027  
**Status:** ACT-ONLY OCCURRENCE / CONSUMER TRACEABILITY ACCEPTED; COMMENCEMENT BOUNDARY SEPARATE  
**DVA anchor:** s 1(1), “child”; uses in s 1, ss 2A, 2B, 4, 5, 7, 18B and 19  
**Related work:** U-341, U-364, U-248, U-272  
**Base exact-head full CI:** [53335590821](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53335590821) passed at `22b5d4262adc17017006a3854c791a7307ccabd9`. This U-367 increment is documentation-only; its synchronised head must pass CI before final acceptance.

## 1. Reconciled source universe

U-341 identifies 25 singular-substring locators and four additional plural-form search matches. The plural searches overlap the singular substring search and are not added to produce an artificial 29-occurrence legal denominator. U-364 assigns every locator group to the precise DVA paragraph, definition parent or non-operative context and reuses the section-specific B1 primary-source collation records.

The semantic consumer inventory consists of the following 19 source-use-site classes:

| # | Exact DVA source site | Classification | Active Act-only consumer / reverse anchor |
|---:|---|---|---|
| 1 | s 1(1), “child” | Definition | `ChildSourceUnits.lean`; `DVASection1Child`; exact under-18 iff, age-17 positive and age-18 negative theorems. |
| 2 | s 1(1), “care giver” | Defined-class consumer | `CareGiver.lean`; `DVASection1CareRecipientQualifies`; `dva_s1_care_giver_recipient_must_be_DVA_protected_class`; positive child-recipient and negative age/identity cases. |
| 3 | s 1(1), “complainant” | Child-in-care inclusion | `Complainant.lean`; `DVASection1ComplainantQualifies (.childInCare …)`; `dva_s1_complainant_child_in_care_requires_under_18_and_qualifying_primary_complainant`; child identity projection theorem. |
| 4 | s 1(1), “domestic relationship” para (c) | Parent/parental-responsibility route | `Relationships.lean`, `RespondentParentChildRelationshipLink.lean`, `ParentChildRelationshipComplainantLink.lean`; `dva_s1_parent_child_relationship_requires_DVA_child_and_same_child`; both-party parental-link theorem and positive/negative regressions. |
| 5 | s 1(1), “domestic violence” para (hD) | Defined domestic-violence form | `ChildExposure.lean`; `DVASection1ChildExposureQualifies`; child, intention, same-child/event theorems; positive and negative route regressions. |
| 6 | s 1(1), “emergency monetary relief” para (b) | Maintenance-beneficiary class | `EmergencyMonetaryRelief.lean`; `DVASection1EmergencyMaintenanceQualifies`; under-18 beneficiary theorem and same-beneficiary/evidence identity joins. |
| 7 | s 1(1), “expose a child to domestic violence” | Nested defined term | `ChildExposure.lean`; same-child and underlying-event link; three exposure modes and negative cases. |
| 8 | s 2A(2) | Protected-person class in functionary trigger | `Section2AFunctionaryReporting.lean`; `DVASection2AProtectedPersonEvidenceLinked` and `DVASection2AReportingTrigger`; protected-person facts reduce through `DVASection1ProtectedPersonFactsQualifies` and the child constructor. |
| 9 | s 2B(1) | Protected-person class in adult-reporting route | `Reporting.lean`; `DVASection2BProtectedPersonEvidenceLinked` / `DVASection2BFailureOffence`; same-protected-person theorem and child positive/negative examples. |
| 10 | s 4(3)(b)(i) | Child complainant consent exception | `Section4Applications.lean`; `DVASection4ChildBestInterestsConsentException`; `dva_s4_3_child_exception_requires_same_complainant_and_under_18`. |
| 11 | s 4(4) | Independent child application capacity | `Section4Applications.lean`; `DVASection4ChildIndependentApplicationPermitted`; under-18 theorem, two applicant routes, same-child representative theorem and positive/negative regressions. |
| 12 | s 5(1A)(a) | Family Advocate investigation | `Section5ChildInvestigation.lean`; `DVASection5FamilyAdvocateInvestigationQualifies`; DVA-child and same-child/court theorems. |
| 13 | s 5(1A)(b) | Designated social-worker investigation | `Section5ChildInvestigation.lean`; `DVASection5DesignatedSocialWorkerInvestigationQualifies`; DVA-child and same-child/court theorems. |
| 14 | s 7(5)(c) | Child address non-disclosure | `Section7ChildSafeguards.lean`; `DVASection7ChildAddressNonDisclosureCompliant`; child, order and protected-person identity theorems; positive/negative cases. |
| 15 | s 7(6) | Child best-interests contact power | `Section7ChildSafeguards.lean`; `DVASection7ChildContactPowerQualifies`; same-child theorem and both statutory outcome alternatives with positive/negative cases. |
| 16 | s 18B(2)(a) | Minimum directive-topic class | `Section18BDirectives.lean`; child-related topic coverage; `dva_s18b_subsection2_child_topics_use_DVA_child_definition`. |
| 17 | s 18B(2)(b) | Minimum protective-handling topic class | Same Act-only topic coverage and theorem; no directive content is imported. |
| 18 | s 18B(2)(d) | Assistance to complainant and affected children | Same Act-only topic coverage and theorem; plural “affected children” is a class-level statutory topic, not an individual case record. |
| 19 | s 19(1)(c) | Child recipient alternative | `Section19Regulations.lean`; `DVASection19LegalAidChildRecipientQualifies`; `dva_s19_1_c_child_recipient_uses_DVA_child_definition_and_same_identity`; positive/negative recipient-identity and age cases. |

## 2. Source/version boundary

The source paragraph reconciliation is complete against the permitted enacted Act/amending-Act source records. Act 14 of 2021 s 2 is the enacted substitution for the s 1 definition, and its own s 28(1) makes commencement proclamation-dependent. The permitted source corpus does not establish that effective date. The interval therefore remains **unresolved**; no proclamation or external source is imported to fill it.

This unresolved interval is a separate statutory status qualification, not a missing consumer mapping and not a reason to leave the A5 lexical/source/consumer disposition incomplete. The formalisation represents the enacted amended text and preserves the unknown commencement boundary explicitly.

## 3. Scope exclusions and safeguards

- The Preamble mention is contextual, not an operative defined-term consumer.
- “Children's Act” and “children's court” references are retained as opaque DVA cross-references/institutional labels; no external child-law test or procedure is imported.
- s 18B's own mandatory minimum-topic requirements are represented; actual directive text and procedures are excluded.
- s 19(1)(c)'s DVA-stated recipient class is represented; actual regulations and Legal Aid rules are excluded.
- The age test remains strictly under 18; no external child classification is used.

## 4. Acceptance decision

U-341's occurrence classification, U-364's exact paragraph reconciliation, the existing DVA-only consumer models, the 19-row reverse traceability matrix above, their theorem/regression anchors and the base full CI collectively close the A5 “child” term within the Act-only corpus.

- [x] Singular and plural-form search classes reconciled without double counting.
- [x] Every source locator assigned to exact DVA provision/context.
- [x] All 19 semantic source-use-site classes mapped to active Act-only consumers.
- [x] Consumer predicates, key proof anchors and positive/negative regressions recorded.
- [x] Cross-reference and delegated-instrument contents remain opaque.
- [x] Current amended wording is source-reconciled.
- [x] Commencement interval remains explicitly unresolved; no date inferred.
- [ ] Independent qualified South African legal review remains a whole-project release gate, not a per-term acceptance dependency.
- [ ] Exact-head full CI for this documentation-synchronised U-367 commit.

**A5 effect:** child is accepted as the 49th of 52 bounded per-occurrence term dispositions. The remaining term queue is clerk of the court, close relationship and harassment: **49/52 accepted; 3/52 open**. This is term-disposition accounting, not a whole-project legal-completeness percentage.
