# B2 rule catalogue crosswalk — first reconciliation pass

**Source:** `DomesticViolence/WholeAct.lean`, definition `wholeActRules`, read from `main` on 23 December 2026.  
**Exact catalogue cardinality:** 93 (the Lean theorem `whole_act_rule_catalogue_count` proves the list length).  
**Status:** every row below has been extracted and given a stable local ID; none is thereby considered semantically complete.

## Method

Each constructor row in `wholeActRules` is assigned an ordinal `AR-nnn`, its final textual statutory anchor is retained, and the descriptive row is copied in abbreviated form. These anchors are not yet normalized into the full nested paragraph IDs required by B1. A combined anchor such as `s 2B(4); s 17(4)` intentionally remains cross-cutting. The `ActRule` structure itself stores actor, force, effect, trigger, consequence and anchor as data; its trigger and consequence are text, not Lean predicates or proof obligations. The first eighteen rows now have declaration-level semantic dispositions. AR-001–AR-003, AR-005 and AR-008–AR-018 have substantive predicates/links; AR-004 and AR-006 have shared but not yet report-linked protection predicates; AR-007 has a direct s 2B-to-s 17(4) identity link added in this increment. AR-019–AR-093 remain unassessed at declaration level. The modelled/partial labels do not imply independent legal review.

## Reconciliation table

| Rule ID | Current statutory anchor | Existing catalogue descriptor | B2 status |
|---|---|---|---|
| AR-001 | s 2(a)-(c) | ⟨.sapsMember,.duty,.assistanceAndRightsNotice,"attends incident or receives report","assist; facilitate shelter and medical care; provide and explain rights notice where reasonably possible","s 2(a)-(c)"⟩, | Substantive predicate: `DomesticViolence/Model.lean` — `Section2AssistanceAssessment` / `Section2AssistanceAssessment.Compliant`; `EvidenceBacked` kept separate. Proofs: `section2_compliance_requires_notice_assessment_made`, `section2_compliance_requires_explanation_assessment_made`, `section2_assistance_duty_is_not_excused_by_notice_impossibility`, `section2_notice_conditionally_requires_preferred_language`, `section2_explanation_conditionally_covers_remedies_and_complaint_right`. Regressions: `Verification.lean` around 7836–7925. Status: model and conditional boundaries present; exact primary-source/legal review remains open. |
| AR-002 | s 2A(1) | ⟨.minister,.power,.referralAndRiskAssessment,"class or category designated by Gazette notice","designate additional functionaries","s 2A(1)"⟩, | Substantive designation link: `WholeAct.lean` — `Section2AMinisterialDesignationDefinitionLink`, `Section2AMinisterialDesignationDefinitionLinked`; theorems `section2a_ministerial_designation_requires_statutory_minister`, `...requires_gazette_notice`, `...respects_effective_dated_portfolio`, `...yields_functionary`. Regressions: `Verification.lean` around 6178–6304. Status: modelled; actual Gazette designation evidence is not inferred. |
| AR-003 | s 2A(2) | ⟨.functionary,.duty,.reportAndConfidentiality,"reasonable grounds after evaluation to believe or suspect vulnerable person may be complainant","complete and submit report without delay; conduct risk assessment; refer or provide further services where appropriate","s 2A(2)"⟩, | Substantive reporting model: `Reporting.lean` — `Section2AReportFacts`, `Section2ACompliant`, `Section2AMayProvideFurtherServices`; proof `section2a_compliance_requires_all_mandatory_steps`. Cross-section identity/qualification: `WholeAct.Section2AFunctionaryDefinitionLink` and `Section2AFunctionaryDefinitionLinkedCompliant`. Regressions: `Verification.lean` around 226–234 and 6048–6100. Status: modelled; prescribed-form schema and operational risk methodology remain instrument-level dependencies. |
| AR-004 | s 2A(3) | ⟨.functionary,.immunity,.reportAndConfidentiality,"report made in good faith under s 2A","immunity from civil, criminal or disciplinary action on basis of report; identity confidential unless interests of justice require otherwise","s 2A(3)"⟩, | Partial shared protection model: `Reporting.lean` — `ReportingProtectionFacts`, `GoodFaithReportingImmunity`, `ReportingIdentityConfidentialityCompliant`; proofs `reporting_immunity_requires_good_faith`, `reporting_confidentiality_has_interests_of_justice_exception`. The facts are not yet linked to the same section 2A report record/actor, so the exact s 2A(3) consumer relationship remains open. |
| AR-005 | s 2B(1)-(2) | ⟨.adultReporter,.duty,.reportAndConfidentiality,"knows, believes or reasonably suspects domestic violence against child, person with disability or older person","report as soon as possible in prescribed form and manner","s 2B(1)-(2)"⟩, | Substantive adult-reporting model: `Reporting.lean` — `Section2BReportFacts`, `Section2BReportingEpistemicTrigger`, `Section2BCompliant`; proofs `section2b_compliance_requires_residual_adult_route`, `section2b_compliance_requires_form_reasons_and_submission`. Recipient identity links: `Section2BInitialRecipientDefinitionLinked` and `Section2BRecipientDefinitionLinkedCompliant`. Regressions: `Verification.lean` around 236–374 and 12537 onward. Status: modelled; prescribed form schema and external recipient-instrument details remain open. |
| AR-006 | s 2B(3) | ⟨.adultReporter,.immunity,.reportAndConfidentiality,"good-faith report under s 2B","reporting immunity and identity confidentiality, subject to interests of justice","s 2B(3)"⟩, | Partial shared protection model: `Reporting.lean` — `ReportingProtectionFacts`, `GoodFaithReportingImmunity`, `ReportingIdentityConfidentialityCompliant`; proofs `reporting_immunity_requires_good_faith`, `reporting_confidentiality_has_interests_of_justice_exception`. The facts are not yet linked to the same adult-report record/actor, so the exact s 2B(3) consumer relationship remains open. |
| AR-007 | s 2B(4); s 17(4) | ⟨.adultReporter,.duty,.offenceAndPenalty,"failure to make report required by s 2B(1)","criminal offence; penalty in s 17(4)","s 2B(4); s 17(4)"⟩, | Substantive offence link added in this increment: `Offences.Section17AdultReportingOffenceFacts.reportingFacts` now reuses the full `Reporting.Section2BReportFacts`; `Section17AdultReportingOffenceCommitted` is definitionally `Section2BFailureOffence`. Proofs: `section17_4_offence_projects_to_section2b_failure`, `section17_4_offence_is_exact_section2b_failure`. Regressions reject a non-triggered or completed report. `Section17_4Penalty` remains the statutory maximum profile. Exact-head CI pending. |
| AR-008 | s 3(1) | `ArrestAndEntry.lean`, `WholeAct.lean`, `Verification.lean` | `Section3MayArrest`, `section3_discretionary_arrest_requires_scene_and_suspicion`, actor link and identity proofs; modelled, subject to source/legal review |
| AR-009 | s 3(2) | `ArrestAndEntry.lean`, `WholeAct.lean`, `Verification.lean` | `Section3MustArrest`, `section3_mandatory_arrest_requires_violence_offence`, actor/identity proofs; modelled, subject to source/legal review |
| AR-010 | s 3(3) | `ArrestAndEntry.lean`, `Verification.lean` | `Section3AssistanceCompliant`, medical/notice/explanation conditionality proofs; modelled, subject to source/legal review |
| AR-011 | s 3A(1) | `ArrestAndEntry.lean`, `Verification.lean` | `Section3AMayEnter`, SAPS-member definition link, report/physical-violence/private-residence/suspicion proofs; modelled, subject to source/legal review |
| AR-012 | s 3A(2) | `ArrestAndEntry.lean`, `Verification.lean` | `Section3AEntryProcedureCompliant`, audible-demand/purpose-notice/refusal/resistance/necessity proofs; modelled, subject to source/legal review |
| AR-013 | s 4(1) | `Application.lean`, `WholeAct.lean`, `Verification.lean` | Substantive application gateway: `Application.lean` — `Section4ApplicationFacts`, `Section4ApplicationPermitted`, `Section4UrgentDirectLodgement.Permitted`; complainant-definition identity link `Section4ComplainantDefinitionLinkedCompliant`. Proof `section4_application_requires_ex_parte_and_prescribed_process`; regressions around `Verification.lean:1286`. Status: modelled; prescribed-form content remains a separate instrument dependency. |
| AR-014 | s 4(2) | `Application.lean`, `WholeAct.lean`, `Verification.lean` | Substantive clerk-information duty: `Application.lean` — `Section4ClerkInformationFacts`, `Section4ClerkInformationDuty`; proof `section4_unrepresented_applicant_receives_both_explanations`; clerk qualification link in `WholeAct.Section4ClerkDefinitionLink`. Regressions around `Verification.lean:1455`. Status: modelled. |
| AR-015 | s 4(3) | `Model.lean`, `WholeAct.lean`, `Verification.lean` | Substantive representative-application gateway: `Model.lean` — `RepresentativeApplicationFacts`, `RepresentativeApplicationPermitted`; proofs `representative_application_requires_eligible_applicant`, `representative_application_requires_consent_or_statutory_exception`. `WholeAct.lean` adds typed functionary, medical-practitioner, social-worker, educator and care-giver definition links. Regressions around `Verification.lean:659`. Status: modelled; the material-interest route remains separate from functionary qualification. |
| AR-016 | s 4(4) | `Model.lean`, `Verification.lean` | Substantive child capacity rule: `Model.lean` — `ChildApplicationFacts`, `ChildApplicationPermittedWithoutParentalConsent`; proofs `child_can_apply_without_parental_consent`, `person_can_apply_on_behalf_of_child_without_parental_consent`. Regressions in `Verification.lean`. Status: modelled; no parental-consent condition is imported. |
| AR-017 | s 4(5) | `Application.lean`, `Verification.lean` | Substantive urgent-hearing gateway: `Application.lean` — `Section4UrgentConsiderationFacts`, `Section4UrgentConsiderationGateway`; proof `section4_urgent_consideration_requires_application_information`. Regression around `Verification.lean:1465`. Status: modelled; the court's reasonable-belief condition remains distinct from ordinary application eligibility. |
| AR-018 | s 4(7) | `Application.lean`, `WholeAct.lean`, `Verification.lean` | Substantive clerk submission/capture duty: `Application.lean` — `Section4ImmediateSubmissionFacts`, `Section4ImmediateSubmissionCompliant`, `Section4RepositoryCaptureFacts`, `RepositoryCaptureComplete`; proof `section4_clerk_must_immediately_submit_application_and_affidavits`. Regressions around `Verification.lean:1479`; clerk qualification link in `WholeAct.lean`. Status: modelled; capture and immediate submission are distinct events. |
| AR-019 | s 4A(1)-(4) | ⟨.complainant,.entitlement,.safetyMonitoring,"complainant and respondent share joint residence and application is procedurally eligible","may apply for safety-monitoring notice at the stages specified by the section","s 4A(1)-(4)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-020 | s 4A(5)-(8) | ⟨.court,.power,.safetyMonitoring,"oath/affirmation evidence supports shared residence and reasonable suspicion of threat","may issue monitoring notice with prescribed actions and conditions","s 4A(5)-(8)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-021 | s 4A(7),(10) | ⟨.sapsMember,.duty,.safetyMonitoring,"monitoring notice directs periodic contact, visits or private communication","perform specified monitoring; entry and proportionate force only in statutory circumstances","s 4A(7),(10)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-022 | s 4A(9)-(11) | ⟨.clerk,.duty,.safetyMonitoring,"monitoring application or notice processed","notify parties, serve/forward copies and capture prescribed records","s 4A(9)-(11)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-023 | s 4A(12) | ⟨.nationalCommissionerSaps,.duty,.safetyMonitoring,"implementation of s 4A by SAPS","issue national instructions in consultation with Director-General","s 4A(12)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-024 | s 5(1),(1A) | ⟨.court,.duty,.interimOrder,"application received","consider as soon as reasonably possible; may receive further evidence and direct child-welfare investigations","s 5(1),(1A)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-025 | s 5(2) | ⟨.court,.duty,.interimOrder,"prima facie domestic violence, harm suffered or likely, and immediate necessity","issue interim order notwithstanding absence of prior notice to respondent","s 5(2)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-026 | s 5(3),(4),(7)-(8) | ⟨.clerk,.duty,.interimOrder,"interim order issued or refused","serve process, notify complainant, record service and repository material, forward warrant and certified copy","s 5(3),(4),(7)-(8)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-027 | s 5(5) | ⟨.respondent,.entitlement,.interimOrder,"return date set","receive at least ten days after service, unless respondent anticipates on at least 24 hours' written notice","s 5(5)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-028 | s 5(6),(9) | ⟨.court,.duty,.interimOrder,"interim order made","order takes effect on service of its existence and content and remains until set aside","s 5(6),(9)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-029 | s 5A(1) | ⟨.court,.power,.witnessCompulsion,"evidence or document appears essential to just decision","may subpoena witness or production at any stage","s 5A(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-030 | s 5A(2)-(3); s 17(2) | ⟨.witness,.duty,.witnessCompulsion,"subpoena or judicial warning to remain","attend, remain and produce specified material; non-compliance is offence","s 5A(2)-(3); s 17(2)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-031 | s 5B(1) | ⟨.court,.power,.providerDisclosureDirection,"provider particulars needed to determine who disclosed electronic communication","may adjourn and direct provider to furnish specified identity, routing, hosting and removal-capability information by affidavit","s 5B(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-032 | s 5B(2)-(4) | ⟨.ecsp,.duty,.providerDisclosureDirection,"direction served","furnish information within five ordinary court days, subject to permitted extension or cancellation application","s 5B(2)-(4)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-033 | s 5B(6) | ⟨.ecsp,.duty,.providerRemovalDirection,"protection order issues and provider service hosted/disclosed relevant communication","immediately remove communication or disable access; provider may challenge within 14 days","s 5B(6)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-034 | s 5B(7) | ⟨.ecsp,.duty,.providerDisclosureDirection,"provider furnished information to court","notify respondent within 48 hours with information, direction reference and court address","s 5B(7)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-035 | s 5B(8) | ⟨.directorGeneralCommunications,.duty,.providerDisclosureDirection,"provider identification list required","compile, maintain and make provider list available to courts","s 5B(8)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-036 | s 5B(9) | ⟨.minister,.duty,.providerDisclosureDirection,"provider work under s 5B","prescribe reasonable compensation tariffs by Gazette notice","s 5B(9)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-037 | s 5B(10) | ⟨.court,.power,.providerDisclosureDirection,"complainant means inquiry and circumstances considered","may allocate provider costs, including State payment within available resources and repayment directions","s 5B(10)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-038 | s 5B(11); s 17(3) | ⟨.ecsp,.duty,.offenceAndPenalty,"specified provider failure, material false affidavit or failure to obey removal/notification duty","provider or employee commits offence with differentiated penalty","s 5B(11); s 17(3)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-039 | s 5C(1) | ⟨.court,.duty,.consolidationOfProceedings,"before interim or final order","establish whether other relevant orders exist","s 5C(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-040 | s 5C(2) | ⟨.court,.duty,.consolidationOfProceedings,"parallel application between same parties","deal with applications together, adjourn for s 6 hearing and direct notice/service","s 5C(2)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-041 | s 5C(3) | ⟨.court,.duty,.consolidationOfProceedings,"existing relevant orders","record and avoid contradiction; urgent temporary relief may be granted with limited duration to permit variation elsewhere","s 5C(3)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-042 | s 6(1) | ⟨.court,.duty,.finalOrder,"respondent absent after interim order and proper service plus prima facie evidence","issue final order","s 6(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-043 | s 6(1A) | ⟨.court,.duty,.finalOrder,"respondent absent after no-interim route and proper service","hear evidence and issue final order only on balance of probabilities","s 6(1A)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-044 | s 6(2)-(4) | ⟨.court,.duty,.finalOrder,"respondent opposes order","hear evidence; manage disputes of fact and extend interim order where required","s 6(2)-(4)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-045 | s 6(2A)-(2B) | ⟨.court,.duty,.finalOrder,"non-appearance combinations on return date","apply distinct extension, notification, new-date or discharge routes","s 6(2A)-(2B)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-046 | s 6(5)-(6) | ⟨.clerk,.duty,.finalOrder,"final order issued","serve original on respondent within 48 hours or as soon as reasonably possible; serve certified copy and warrant on complainant; forward and capture records","s 6(5)-(6)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-047 | s 6(7) | ⟨.court,.duty,.finalOrder,"final order issued","order effective on service of existence and content; remains until set aside; appeal does not itself stay execution","s 6(7)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-048 | s 6A(1) | ⟨.directorGeneralJustice,.duty,.repositoryEstablishmentAndGovernance,"s 6A commenced and applicable","establish and maintain integrated electronic repository","s 6A(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-049 | s 6A(2)-(3) | ⟨.directorGeneralJustice,.duty,.repositoryEstablishmentAndGovernance,"repository governance required","appoint fit and proper administrator; issue technical, access, security, retention and capture directives with required consultation","s 6A(2)-(3)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-050 | s 7(1)-(2) | ⟨.court,.power,.protectionOrderCondition,"protection-order proceeding","prohibit specified conduct, entry, third-party enlistment and disclosure; impose reasonably necessary safety conditions","s 7(1)-(2)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-051 | s 7(1)(c),(3)-(4) | ⟨.court,.power,.protectionOrderCondition,"shared-residence exclusion or monetary conditions considered","consider best interests and financial needs/resources; may order rent, mortgage and emergency monetary relief","s 7(1)(c),(3)-(4)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-052 | s 7(4A) | ⟨.court,.power,.protectionOrderCondition,"evidence supports substance-abuse statutory threshold","may direct appearance for statutory enquiry and related process","s 7(4A)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-053 | s 7(5)-(6) | ⟨.court,.duty,.protectionOrderCondition,"order drafted or child affected","protect addresses/contact details; apply child-address restriction; determine child contact by best interests","s 7(5)-(6)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-054 | s 7(7) | ⟨.court,.prohibition,.protectionOrderCondition,"other remedies exist","must not refuse relief merely because another legal remedy exists; may time-limit provisions to permit relief under other law","s 7(7)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-055 | s 8(1)-(2) | ⟨.court,.duty,.warrantAndBreachResponse,"interim or final order issued","authorise warrant and suspend its execution while order terms are obeyed","s 8(1)-(2)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-056 | s 8(3) | ⟨.clerk,.duty,.warrantAndBreachResponse,"existing warrant executed/cancelled, lost or destroyed and complainant files affidavit","issue further warrant","s 8(3)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-057 | s 8(4) | ⟨.sapsMember,.duty,.warrantAndBreachResponse,"warrant and prescribed affidavit presented; reasonable grounds complainant may suffer harm","immediately arrest respondent; otherwise issue notice to appear and transmit duplicate","s 8(4)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-058 | s 8(5)-(6) | ⟨.sapsMember,.duty,.warrantAndBreachResponse,"assessing harm risk on alleged breach","consider safety, seriousness, elapsed time and prior harm; explain criminal-charge right","s 8(5)-(6)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-059 | s 9(1) | ⟨.court,.duty,.weaponSeizureAndCustody,"specified threat or possession not in best interests on statutory grounds","order SAPS seizure notwithstanding employment possession requirements","s 9(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-060 | s 9(2)-(3) | ⟨.sapsMember,.duty,.weaponSeizureAndCustody,"weapon seized","retain firearm-class weapon and refer evidence; mark and retain other weapon; return only by court order; possible forfeiture","s 9(2)-(3)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-061 | s 9(4) | ⟨.stationCommander,.duty,.weaponSeizureAndCustody,"final order against respondent","determine firearm authorisation and fitness under Firearms Control Act; notify National Commissioner","s 9(4)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-062 | s 10(1) | ⟨.complainant,.entitlement,.variationOrSetAside,"final order in force","may apply on written notice to vary or set aside","s 10(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-063 | s 10(1) | ⟨.respondent,.entitlement,.variationOrSetAside,"final order in force","may apply on written notice; opposing party has ten days to respond","s 10(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-064 | s 10(2) | ⟨.court,.power,.variationOrSetAside,"material change, good cause and proper service established","may vary or set aside; complainant application must be free and voluntary","s 10(2)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-065 | s 10(3) | ⟨.clerk,.duty,.variationOrSetAside,"order varied or set aside","notify complainant and respondent","s 10(3)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-066 | s 11(1) | ⟨.court,.power,.closedProceedingsAndPublicationBan,"proceedings under Act","limit attendance to listed persons and permitted support persons; may exclude where interests of justice","s 11(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-067 | s 11(2) | ⟨.anyPerson,.prohibition,.closedProceedingsAndPublicationBan,"identity of party may be revealed directly or indirectly","no person may publish identifying information; court may prohibit other publication subject to bona fide law-report exception","s 11(2)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-068 | s 12 | ⟨.court,.entitlement,.jurisdictionAndNationalEnforcement,"complainant or respondent residence, study, business or employment, or cause of action within area","court has jurisdiction; no minimum residence period; order enforceable throughout Republic","s 12"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-069 | s 13(1) | ⟨.clerk,.duty,.serviceAndFeeAssistance,"document requires service","serve immediately by clerk, sheriff or peace officer at prescribed address; personal hand service in specified shared-residence cases; court may authorise alternative method","s 13(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-070 | s 13(2) | ⟨.minister,.duty,.serviceAndFeeAssistance,"party lacks means to pay service fees","regulations must provide State financial assistance","s 13(2)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-071 | s 14 | ⟨.partyToProceedings,.entitlement,.legalRepresentation,"party to proceedings","any party may be represented by a legal representative","s 14"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-072 | s 15(1) | ⟨.court,.power,.costs,"frivolous, vexatious or unreasonable conduct","may award costs against party","s 15(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-073 | s 15(2) | ⟨.court,.duty,.costs,"final protection order issued","must award specified service, provider-information and removal costs against respondent","s 15(2)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-074 | s 16 | ⟨.court,.entitlement,.appealAndReview,"proceedings under Act","appeal and review rules of Magistrates' Courts Act and Superior Courts Act apply","s 16"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-075 | s 17(1)(a) | ⟨.respondent,.prohibition,.offenceAndPenalty,"prohibition, condition, obligation or order under s 7","contravention is offence; penalty escalates on repeat conviction","s 17(1)(a)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-076 | s 17(1)(b); s 17(1)(ii) | ⟨.anyPerson,.prohibition,.offenceAndPenalty,"contravenes section 11(2)(a) publication prohibition","offence; first conviction fine or imprisonment up to two years or both; repeat conviction up to four years or fine or both","s 17(1)(b); s 17(1)(ii)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-077 | s 17(1)(c); s 17(1)(ii) | ⟨.anyPerson,.prohibition,.offenceAndPenalty,"fails to comply with a direction under section 11(2)(b)","offence; first conviction fine or imprisonment up to two years or both; repeat conviction up to four years or fine or both","s 17(1)(c); s 17(1)(ii)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-078 | s 17(1)(d), as substituted by s 19 of Act 15 of 2023 | ⟨.anyPerson,.prohibition,.offenceAndPenalty,"wilfully makes a materially false statement in an affidavit under s 8(4)(a) or a declaration relating to any application under the Act","offence; first conviction fine or imprisonment up to two years or both; repeat conviction up to four years or fine or  | Catalogue descriptor only; semantic mapping pending |
| AR-079 | s 17(2) | ⟨.witness,.prohibition,.offenceAndPenalty,"failure to comply with witness subpoena/warning","offence; maximum six months or fine or both","s 17(2)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-080 | s 17(3) | ⟨.ecsp,.prohibition,.offenceAndPenalty,"provider contravention listed in s 5B(11)","provider fine up to R10 000; employee fine or imprisonment up to six months or both","s 17(3)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-081 | s 17(4) | ⟨.adultReporter,.prohibition,.offenceAndPenalty,"failure to report under s 2B(1)","offence; maximum three months or fine or both","s 17(4)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-082 | s 18(1) | ⟨.prosecutor,.prohibition,.prosecutionPolicyAndPoliceInstructions,"specified serious domestic-relationship offences","may not refuse prosecution or withdraw charge absent prescribed DPP authorisation","s 18(1)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-083 | s 18(2) | ⟨.ndpp,.duty,.prosecutionPolicyAndPoliceInstructions,"offences arising from domestic-violence incident","determine prosecution policy and issue directives after statutory consultations","s 18(2)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-084 | s 18(3) | ⟨.nationalCommissionerSaps,.duty,.prosecutionPolicyAndPoliceInstructions,"SAPS execution of Act","issue Gazette-published national instructions binding members","s 18(3)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-085 | s 18(4)-(5) | ⟨.civilianSecretariat,.duty,.parliamentaryReporting,"reported SAPS non-compliance","receive immediate notice; Secretariat and SAPS undertake statutory discipline and six-month reporting","s 18(4)-(5)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-086 | s 18A(1),(3) | ⟨.directorGeneralJustice,.duty,.courtClerkDirectives,"clerks performing functions under the Act","issue and Gazette-publish directives governing clerk functions, including adequate disciplinary steps for non-compliance","s 18A(1),(3)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-087 | s 18A(2),(4) | ⟨.minister,.duty,.courtClerkDirectives,"Director-General issues directives under s 18A(1)","submit the directives to Parliament before they take effect; amendments and withdrawals follow the same manner","s 18A(2),(4)"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-088 | s 18B | ⟨.directorGeneralHealth,.duty,.departmentalDirectives,"functionary and service delivery implementation","publish cross-department directives after prescribed consultation, including services, risk assessment, shelters, education and discipline","s 18B"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-089 | s 19 | ⟨.minister,.power,.regulations,"forms, financial assistance, legal aid and matters necessary to Act's objects","may make regulations subject to parliamentary submission and finance consultation where expenditure results; regulation may create offence within one-year ceiling","s 19"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-090 | s 19A | ⟨.directorGeneralJustice,.duty,.parliamentaryReporting,"directive or regulation submission timetable","submit within 12 months of assent; report failure and reasons; late submission does not invalidate later instruments","s 19A"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-091 | s 20; Schedule | ⟨.parliament,.entitlement,.consequentialAmendment,"Schedule identifies consequential amendments","amendments to listed Acts take effect to stated extent","s 20; Schedule"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-092 | s 21 | ⟨.parliament,.duty,.repealAndSavings,"commencement of repeal provision","repeal specified sections of Prevention of Family Violence Act; deem pending applications, proceedings and interdicts under this Act","s 21"⟩, | Catalogue descriptor only; semantic mapping pending |
| AR-093 | s 22 | ⟨.minister,.power,.commencement,"date fixed by President by Gazette proclamation","short title is Domestic Violence Act, 1998; Act commences on proclaimed date","s 22"⟩ | Catalogue descriptor only; semantic mapping pending |

## Next pass and acceptance criteria

For each AR row, normalize its anchor to one or more B1 source-unit IDs; identify the substantive Lean declaration(s) that implement the actor, trigger, threshold, exception, discretion, deadline and consequence; identify positive, negative and boundary regressions; and record unresolved source/legal questions. If the statutory language is not appropriately reducible to a formal predicate, record a reasoned non-mechanisable disposition and the retained human/legal decision boundary. Rows with no implementation remain missing; rows with only a declaration name or prose comment remain descriptive-only.

The 93-row extraction is a reconciliation worklist, not a claim that 93 is the total number of operative statutory propositions. A provision may contain several propositions, and a single rule may depend on multiple sections or external-law interfaces. B2 remains open.


## Provisional B1-to-B2 source-unit join — 23 December 2026

A mechanical join was run between each ActRule anchor and the section/label candidates extracted into the B1 ledger. **All 93 of 93 catalogue rows found at least one matching section/label candidate** in the comparison transcription. This is a coarse candidate join only: where an anchor names a subsection, the matching label is found; it does not yet establish nested paragraph hierarchy, full textual extent, source authority, or semantic adequacy. The join must be manually checked for ranges, repeated labels, compound references and provisions expressed in unlabelled prose.

| Rule ID | Existing ActRule anchor | Provisional B1 source-unit candidates |
|---|---|---|
| AR-001 | s 2(a)-(c) | Substantive predicate: `DomesticViolence/Model.lean` — `Section2AssistanceAssessment` / `Section2AssistanceAssessment.Compliant`; `EvidenceBacked` kept separate. Proofs: `section2_compliance_requires_notice_assessment_made`, `section2_compliance_requires_explanation_assessment_made`, `section2_assistance_duty_is_not_excused_by_notice_impossibility`, `section2_notice_conditionally_requires_preferred_language`, `section2_explanation_conditionally_covers_remedies_and_complaint_right`. Regressions: `Verification.lean` around 7836–7925. Status: model and conditional boundaries present; exact primary-source/legal review remains open. |
| AR-002 | s 2A(1) | Substantive designation link: `WholeAct.lean` — `Section2AMinisterialDesignationDefinitionLink`, `Section2AMinisterialDesignationDefinitionLinked`; theorems `section2a_ministerial_designation_requires_statutory_minister`, `...requires_gazette_notice`, `...respects_effective_dated_portfolio`, `...yields_functionary`. Regressions: `Verification.lean` around 6178–6304. Status: modelled; actual Gazette designation evidence is not inferred. |
| AR-003 | s 2A(2) | Substantive reporting model: `Reporting.lean` — `Section2AReportFacts`, `Section2ACompliant`, `Section2AMayProvideFurtherServices`; proof `section2a_compliance_requires_all_mandatory_steps`. Cross-section identity/qualification: `WholeAct.Section2AFunctionaryDefinitionLink` and `Section2AFunctionaryDefinitionLinkedCompliant`. Regressions: `Verification.lean` around 226–234 and 6048–6100. Status: modelled; prescribed-form schema and operational risk methodology remain instrument-level dependencies. |
| AR-004 | s 2A(3) | Partial shared protection model: `Reporting.lean` — `ReportingProtectionFacts`, `GoodFaithReportingImmunity`, `ReportingIdentityConfidentialityCompliant`; proofs `reporting_immunity_requires_good_faith`, `reporting_confidentiality_has_interests_of_justice_exception`. The facts are not yet linked to the same section 2A report record/actor, so the exact s 2A(3) consumer relationship remains open. |
| AR-005 | s 2B(1)-(2) | Substantive adult-reporting model: `Reporting.lean` — `Section2BReportFacts`, `Section2BReportingEpistemicTrigger`, `Section2BCompliant`; proofs `section2b_compliance_requires_residual_adult_route`, `section2b_compliance_requires_form_reasons_and_submission`. Recipient identity links: `Section2BInitialRecipientDefinitionLinked` and `Section2BRecipientDefinitionLinkedCompliant`. Regressions: `Verification.lean` around 236–374 and 12537 onward. Status: modelled; prescribed form schema and external recipient-instrument details remain open. |
| AR-006 | s 2B(3) | Partial shared protection model: `Reporting.lean` — `ReportingProtectionFacts`, `GoodFaithReportingImmunity`, `ReportingIdentityConfidentialityCompliant`; proofs `reporting_immunity_requires_good_faith`, `reporting_confidentiality_has_interests_of_justice_exception`. The facts are not yet linked to the same adult-report record/actor, so the exact s 2B(3) consumer relationship remains open. |
| AR-007 | s 2B(4); s 17(4) | Substantive offence link added in this increment: `Offences.Section17AdultReportingOffenceFacts.reportingFacts` now reuses the full `Reporting.Section2BReportFacts`; `Section17AdultReportingOffenceCommitted` is definitionally `Section2BFailureOffence`. Proofs: `section17_4_offence_projects_to_section2b_failure`, `section17_4_offence_is_exact_section2b_failure`. Regressions reject a non-triggered or completed report. `Section17_4Penalty` remains the statutory maximum profile. Exact-head CI pending. |
| AR-008 | s 3(1) | `Section3MayArrest`, `section3_discretionary_arrest_requires_scene_and_suspicion`, actor link and identity proofs; modelled, subject to source/legal review |
| AR-009 | s 3(2) | `Section3MustArrest`, `section3_mandatory_arrest_requires_violence_offence`, actor/identity proofs; modelled, subject to source/legal review |
| AR-010 | s 3(3) | `Section3AssistanceCompliant`, medical/notice/explanation conditionality proofs; modelled, subject to source/legal review |
| AR-011 | s 3A(1) | `Section3AMayEnter`, SAPS-member definition link, report/physical-violence/private-residence/suspicion proofs; modelled, subject to source/legal review |
| AR-012 | s 3A(2) | `Section3AEntryProcedureCompliant`, audible-demand/purpose-notice/refusal/resistance/necessity proofs; modelled, subject to source/legal review |
| AR-013 | s 4(1) | Substantive application gateway: `Application.lean` — `Section4ApplicationFacts`, `Section4ApplicationPermitted`, `Section4UrgentDirectLodgement.Permitted`; complainant-definition identity link `Section4ComplainantDefinitionLinkedCompliant`. Proof `section4_application_requires_ex_parte_and_prescribed_process`; regressions around `Verification.lean:1286`. Status: modelled; prescribed-form content remains a separate instrument dependency. |
| AR-014 | s 4(2) | Substantive clerk-information duty: `Application.lean` — `Section4ClerkInformationFacts`, `Section4ClerkInformationDuty`; proof `section4_unrepresented_applicant_receives_both_explanations`; clerk qualification link in `WholeAct.Section4ClerkDefinitionLink`. Regressions around `Verification.lean:1455`. Status: modelled. |
| AR-015 | s 4(3) | Substantive representative-application gateway: `Model.lean` — `RepresentativeApplicationFacts`, `RepresentativeApplicationPermitted`; proofs `representative_application_requires_eligible_applicant`, `representative_application_requires_consent_or_statutory_exception`. `WholeAct.lean` adds typed functionary, medical-practitioner, social-worker, educator and care-giver definition links. Regressions around `Verification.lean:659`. Status: modelled; the material-interest route remains separate from functionary qualification. |
| AR-016 | s 4(4) | Substantive child capacity rule: `Model.lean` — `ChildApplicationFacts`, `ChildApplicationPermittedWithoutParentalConsent`; proofs `child_can_apply_without_parental_consent`, `person_can_apply_on_behalf_of_child_without_parental_consent`. Regressions in `Verification.lean`. Status: modelled; no parental-consent condition is imported. |
| AR-017 | s 4(5) | Substantive urgent-hearing gateway: `Application.lean` — `Section4UrgentConsiderationFacts`, `Section4UrgentConsiderationGateway`; proof `section4_urgent_consideration_requires_application_information`. Regression around `Verification.lean:1465`. Status: modelled; the court's reasonable-belief condition remains distinct from ordinary application eligibility. |
| AR-018 | s 4(7) | Substantive clerk submission/capture duty: `Application.lean` — `Section4ImmediateSubmissionFacts`, `Section4ImmediateSubmissionCompliant`, `Section4RepositoryCaptureFacts`, `RepositoryCaptureComplete`; proof `section4_clerk_must_immediately_submit_application_and_affidavits`. Regressions around `Verification.lean:1479`; clerk qualification link in `WholeAct.lean`. Status: modelled; capture and immediate submission are distinct events. |
| AR-019 | s 4A(1)-(4) | `DVA:4a-domestic-violence-safety-monitoring-notice:L809:1`; `DVA:4a-domestic-violence-safety-monitoring-notice:L829:4`; `DVA:4a-domestic-violence-safety-monitoring-notice:L819:2`; `DVA:4a-domestic-violence-safety-monitoring-notice:L826:3` |
| AR-020 | s 4A(5)-(8) | `DVA:4a-domestic-violence-safety-monitoring-notice:L832:5`; `DVA:4a-domestic-violence-safety-monitoring-notice:L868:8`; `DVA:4a-domestic-violence-safety-monitoring-notice:L837:6`; `DVA:4a-domestic-violence-safety-monitoring-notice:L847:7` |
| AR-021 | s 4A(7),(10) | `DVA:4a-domestic-violence-safety-monitoring-notice:L847:7`; `DVA:4a-domestic-violence-safety-monitoring-notice:L890:10` |
| AR-022 | s 4A(9)-(11) | `DVA:4a-domestic-violence-safety-monitoring-notice:L872:9`; `DVA:4a-domestic-violence-safety-monitoring-notice:L893:11` |
| AR-023 | s 4A(12) | `DVA:4a-domestic-violence-safety-monitoring-notice:L897:12` |
| AR-024 | s 5(1),(1A) | `DVA:5-consideration-of-application-and-issuing-of-interim-protection-order:L904:1`; `DVA:5-consideration-of-application-and-issuing-of-interim-protection-order:L909:1A` |
| AR-025 | s 5(2) | `DVA:5-consideration-of-application-and-issuing-of-interim-protection-order:L922:2` |
| AR-026 | s 5(3),(4),(7)-(8) | `DVA:5-consideration-of-application-and-issuing-of-interim-protection-order:L938:3`; `DVA:5-consideration-of-application-and-issuing-of-interim-protection-order:L960:4`; `DVA:5-consideration-of-application-and-issuing-of-interim-protection-order:L986:7`; `DVA:5-consideration-of-application-and-issuing-of-interim-protection-order:L1001:8` |
| AR-027 | s 5(5) | `DVA:5-consideration-of-application-and-issuing-of-interim-protection-order:L974:5` |
| AR-028 | s 5(6),(9) | `DVA:5-consideration-of-application-and-issuing-of-interim-protection-order:L983:6`; `DVA:5-consideration-of-application-and-issuing-of-interim-protection-order:L1010:9` |
| AR-029 | s 5A(1) | `DVA:5a-attendance-of-witnesses:L1017:1` |
| AR-030 | s 5A(2)-(3); s 17(2) | `DVA:5a-attendance-of-witnesses:L1022:2`; `DVA:5a-attendance-of-witnesses:L1034:3`; `DVA:17-offences:L1909:2` |
| AR-031 | s 5B(1) | `DVA:5b-electronic-communications-service-provider-to-furnish-particulars-to-court:L1050:1` |
| AR-032 | s 5B(2)-(4) | `DVA:5b-electronic-communications-service-provider-to-furnish-particulars-to-court:L1090:2`; `DVA:5b-electronic-communications-service-provider-to-furnish-particulars-to-court:L1118:4`; `DVA:5b-electronic-communications-service-provider-to-furnish-particulars-to-court:L1095:3` |
| AR-033 | s 5B(6) | `DVA:5b-electronic-communications-service-provider-to-furnish-particulars-to-court:L1140:6` |
| AR-034 | s 5B(7) | `DVA:5b-electronic-communications-service-provider-to-furnish-particulars-to-court:L1163:7` |
| AR-035 | s 5B(8) | `DVA:5b-electronic-communications-service-provider-to-furnish-particulars-to-court:L1173:8` |
| AR-036 | s 5B(9) | `DVA:5b-electronic-communications-service-provider-to-furnish-particulars-to-court:L1199:9` |
| AR-037 | s 5B(10) | `DVA:5b-electronic-communications-service-provider-to-furnish-particulars-to-court:L1209:10` |
| AR-038 | s 5B(11); s 17(3) | `DVA:5b-electronic-communications-service-provider-to-furnish-particulars-to-court:L1232:11`; `DVA:17-offences:L1913:3` |
| AR-039 | s 5C(1) | `DVA:5c-existing-and-reciprocal-orders-or-applications:L1255:1` |
| AR-040 | s 5C(2) | `DVA:5c-existing-and-reciprocal-orders-or-applications:L1260:2` |
| AR-041 | s 5C(3) | `DVA:5c-existing-and-reciprocal-orders-or-applications:L1270:3` |
| AR-042 | s 6(1) | `DVA:6-issuing-of-final-protection-order:L1287:1` |
| AR-043 | s 6(1A) | `DVA:6-issuing-of-final-protection-order:L1297:1A` |
| AR-044 | s 6(2)-(4) | `DVA:6-issuing-of-final-protection-order:L1309:2`; `DVA:6-issuing-of-final-protection-order:L1371:4`; `DVA:6-issuing-of-final-protection-order:L1354:3` |
| AR-045 | s 6(2A)-(2B) | `DVA:6-issuing-of-final-protection-order:L1326:2A`; `DVA:6-issuing-of-final-protection-order:L1341:2B` |
| AR-046 | s 6(5)-(6) | `DVA:6-issuing-of-final-protection-order:L1375:5`; `DVA:6-issuing-of-final-protection-order:L1385:6` |
| AR-047 | s 6(7) | `DVA:6-issuing-of-final-protection-order:L1404:7` |
| AR-048 | s 6A(1) | `DVA:6a-integrated-electronic-repository-for-domestic-violence-protection-orders:L1416:1` |
| AR-049 | s 6A(2)-(3) | `DVA:6a-integrated-electronic-repository-for-domestic-violence-protection-orders:L1419:2`; `DVA:6a-integrated-electronic-repository-for-domestic-violence-protection-orders:L1438:3` |
| AR-050 | s 7(1)-(2) | `DVA:7-court-s-powers-in-respect-of-protection-order:L1472:1`; `DVA:7-court-s-powers-in-respect-of-protection-order:L1499:2` |
| AR-051 | s 7(1)(c),(3)-(4) | `DVA:7-court-s-powers-in-respect-of-protection-order:L1472:1`; `DVA:7-court-s-powers-in-respect-of-protection-order:L1479:c`; `DVA:7-court-s-powers-in-respect-of-protection-order:L1538:c`; `DVA:7-court-s-powers-in-respect-of-protection-order:L1565:c`; `DVA:7-court-s-powers-in-respect-of-protection-order:L1515:3`; `DVA:7-court-s-powers-in-respect-of-protection-order:L1519:4` |
| AR-052 | s 7(4A) | `DVA:7-court-s-powers-in-respect-of-protection-order:L1523:4A` |
| AR-053 | s 7(5)-(6) | `DVA:7-court-s-powers-in-respect-of-protection-order:L1554:5`; `DVA:7-court-s-powers-in-respect-of-protection-order:L1570:6` |
| AR-054 | s 7(7) | `DVA:7-court-s-powers-in-respect-of-protection-order:L1576:7` |
| AR-055 | s 8(1)-(2) | `DVA:8-warrant-of-arrest-upon-issuing-of-protection-order:L1595:1`; `DVA:8-warrant-of-arrest-upon-issuing-of-protection-order:L1605:2` |
| AR-056 | s 8(3) | `DVA:8-warrant-of-arrest-upon-issuing-of-protection-order:L1608:3` |
| AR-057 | s 8(4) | `DVA:8-warrant-of-arrest-upon-issuing-of-protection-order:L1616:4` |
| AR-058 | s 8(5)-(6) | `DVA:8-warrant-of-arrest-upon-issuing-of-protection-order:L1647:5`; `DVA:8-warrant-of-arrest-upon-issuing-of-protection-order:L1661:6` |
| AR-059 | s 9(1) | `DVA:9-seizure-of-weapons:L1669:1` |
| AR-060 | s 9(2)-(3) | `DVA:9-seizure-of-weapons:L1688:2`; `DVA:9-seizure-of-weapons:L1695:3` |
| AR-061 | s 9(4) | `DVA:9-seizure-of-weapons:L1717:4` |
| AR-062 | s 10(1) | `DVA:10-variation-or-setting-aside-of-protection-order:L1738:1` |
| AR-063 | s 10(1) | `DVA:10-variation-or-setting-aside-of-protection-order:L1738:1` |
| AR-064 | s 10(2) | `DVA:10-variation-or-setting-aside-of-protection-order:L1748:2` |
| AR-065 | s 10(3) | `DVA:10-variation-or-setting-aside-of-protection-order:L1760:3` |
| AR-066 | s 11(1) | `DVA:11-attendance-of-proceedings-and-prohibition-of-publication-of-certain-information:L1765:1` |
| AR-067 | s 11(2) | `DVA:11-attendance-of-proceedings-and-prohibition-of-publication-of-certain-information:L1792:2` |
| AR-068 | s 12 | `DVA:12-jurisdiction:whole` |
| AR-069 | s 13(1) | `DVA:13-service-of-documents:L1825:1` |
| AR-070 | s 13(2) | `DVA:13-service-of-documents:L1844:2` |
| AR-071 | s 14 | `DVA:14-legal-representation:whole` |
| AR-072 | s 15(1) | `DVA:15-orders-as-to-costs-of-service-and-directions:L1854:1` |
| AR-073 | s 15(2) | `DVA:15-orders-as-to-costs-of-service-and-directions:L1858:2` |
| AR-074 | s 16 | `DVA:16-appeal-and-review:whole` |
| AR-075 | s 17(1)(a) | `DVA:17-offences:L1879:1`; `DVA:17-offences:L1881:a`; `DVA:17-offences:L1917:a` |
| AR-076 | s 17(1)(b); s 17(1)(ii) | `DVA:17-offences:L1879:1`; `DVA:17-offences:L1883:b`; `DVA:17-offences:L1919:b`; `DVA:17-offences:L1901:ii` |
| AR-077 | s 17(1)(c); s 17(1)(ii) | `DVA:17-offences:L1879:1`; `DVA:17-offences:L1885:c`; `DVA:17-offences:L1901:ii` |
| AR-078 | s 17(1)(d), as substituted by s 19 of Act 15 of 2023 | `DVA:17-offences:L1879:1`; `DVA:17-offences:L1887:d` |
| AR-079 | s 17(2) | `DVA:17-offences:L1909:2` |
| AR-080 | s 17(3) | `DVA:17-offences:L1913:3` |
| AR-081 | s 17(4) | `DVA:17-offences:L1922:4` |
| AR-082 | s 18(1) | `DVA:18-application-of-act-by-prosecuting-authority-and-members-of-south-african-police-service:L1929:1` |
| AR-083 | s 18(2) | `DVA:18-application-of-act-by-prosecuting-authority-and-members-of-south-african-police-service:L1948:2` |
| AR-084 | s 18(3) | `DVA:18-application-of-act-by-prosecuting-authority-and-members-of-south-african-police-service:L1954:3` |
| AR-085 | s 18(4)-(5) | `DVA:18-application-of-act-by-prosecuting-authority-and-members-of-south-african-police-service:L1959:4`; `DVA:18-application-of-act-by-prosecuting-authority-and-members-of-south-african-police-service:L1973:5` |
| AR-086 | s 18A(1),(3) | `DVA:18a-directives-for-clerks-of-court:L1997:1`; `DVA:18a-directives-for-clerks-of-court:L2004:3` |
| AR-087 | s 18A(2),(4) | `DVA:18a-directives-for-clerks-of-court:L2001:2`; `DVA:18a-directives-for-clerks-of-court:L2006:4` |
| AR-088 | s 18B | `DVA:18b-directives-by-departments-of-health-social-development-basic-education-higher:whole` |
| AR-089 | s 19 | `DVA:19-regulations:whole` |
| AR-090 | s 19A | `DVA:19a-period-within-which-directives-and-regulations-must-be-submitted-to-parliament:whole` |
| AR-091 | s 20; Schedule | `DVA:20-amendment-of-laws:whole` |
| AR-092 | s 21 | `DVA:21-repeal-of-laws-and-savings:whole` |
| AR-093 | s 22 | `DVA:22-short-title-and-commencement:whole` |

**Result:** 93/93 rows have at least one candidate; zero unmatched anchors in this coarse join. This is not 93/93 semantic matches. B2 remains open and all rows retain their catalogue-only status until each candidate is validated against primary source text and substantive Lean predicates/tests.


## Candidate Lean module crosswalk — 23 December 2026

The following module map uses the statutory section number in each ActRule anchor to identify likely Lean source files. It is an index of candidate implementation locations only. A file's existence or a section-number comment is not evidence that the corresponding rule's full legal semantics are implemented. The next semantic pass must identify exact declaration names and Verification examples, then inspect whether all material elements and exceptions are represented.

| Rule ID | Anchor | Candidate Lean module(s) | Semantic conclusion |
|---|---|---|---|
| AR-001 | s 2(a)-(c) | `Model.lean`, `Verification.lean` | Substantive predicate: `DomesticViolence/Model.lean` — `Section2AssistanceAssessment` / `Section2AssistanceAssessment.Compliant`; `EvidenceBacked` kept separate. Proofs: `section2_compliance_requires_notice_assessment_made`, `section2_compliance_requires_explanation_assessment_made`, `section2_assistance_duty_is_not_excused_by_notice_impossibility`, `section2_notice_conditionally_requires_preferred_language`, `section2_explanation_conditionally_covers_remedies_and_complaint_right`. Regressions: `Verification.lean` around 7836–7925. Status: model and conditional boundaries present; exact primary-source/legal review remains open. |
| AR-002 | s 2A(1) | `WholeAct.lean`, `Institutions.lean`, `Verification.lean` | Substantive designation link: `WholeAct.lean` — `Section2AMinisterialDesignationDefinitionLink`, `Section2AMinisterialDesignationDefinitionLinked`; theorems `section2a_ministerial_designation_requires_statutory_minister`, `...requires_gazette_notice`, `...respects_effective_dated_portfolio`, `...yields_functionary`. Regressions: `Verification.lean` around 6178–6304. Status: modelled; actual Gazette designation evidence is not inferred. |
| AR-003 | s 2A(2) | `Reporting.lean`, `WholeAct.lean`, `Verification.lean` | Substantive reporting model: `Reporting.lean` — `Section2AReportFacts`, `Section2ACompliant`, `Section2AMayProvideFurtherServices`; proof `section2a_compliance_requires_all_mandatory_steps`. Cross-section identity/qualification: `WholeAct.Section2AFunctionaryDefinitionLink` and `Section2AFunctionaryDefinitionLinkedCompliant`. Regressions: `Verification.lean` around 226–234 and 6048–6100. Status: modelled; prescribed-form schema and operational risk methodology remain instrument-level dependencies. |
| AR-004 | s 2A(3) | `Reporting.lean`, `Verification.lean` | Partial shared protection model: `Reporting.lean` — `ReportingProtectionFacts`, `GoodFaithReportingImmunity`, `ReportingIdentityConfidentialityCompliant`; proofs `reporting_immunity_requires_good_faith`, `reporting_confidentiality_has_interests_of_justice_exception`. The facts are not yet linked to the same section 2A report record/actor, so the exact s 2A(3) consumer relationship remains open. |
| AR-005 | s 2B(1)-(2) | `Reporting.lean`, `WholeAct.lean`, `Verification.lean` | Substantive adult-reporting model: `Reporting.lean` — `Section2BReportFacts`, `Section2BReportingEpistemicTrigger`, `Section2BCompliant`; proofs `section2b_compliance_requires_residual_adult_route`, `section2b_compliance_requires_form_reasons_and_submission`. Recipient identity links: `Section2BInitialRecipientDefinitionLinked` and `Section2BRecipientDefinitionLinkedCompliant`. Regressions: `Verification.lean` around 236–374 and 12537 onward. Status: modelled; prescribed form schema and external recipient-instrument details remain open. |
| AR-006 | s 2B(3) | `Reporting.lean`, `Verification.lean` | Partial shared protection model: `Reporting.lean` — `ReportingProtectionFacts`, `GoodFaithReportingImmunity`, `ReportingIdentityConfidentialityCompliant`; proofs `reporting_immunity_requires_good_faith`, `reporting_confidentiality_has_interests_of_justice_exception`. The facts are not yet linked to the same adult-report record/actor, so the exact s 2B(3) consumer relationship remains open. |
| AR-007 | s 2B(4); s 17(4) | `Reporting.lean`, `Offences.lean`, `Sanctions.lean`, `Verification.lean` | Substantive offence link added in this increment: `Offences.Section17AdultReportingOffenceFacts.reportingFacts` now reuses the full `Reporting.Section2BReportFacts`; `Section17AdultReportingOffenceCommitted` is definitionally `Section2BFailureOffence`. Proofs: `section17_4_offence_projects_to_section2b_failure`, `section17_4_offence_is_exact_section2b_failure`. Regressions reject a non-triggered or completed report. `Section17_4Penalty` remains the statutory maximum profile. Exact-head CI pending. |
| AR-008 | s 3(1) | `ArrestAndEntry.lean`, `WholeAct.lean`, `Verification.lean` | `Section3MayArrest`, `section3_discretionary_arrest_requires_scene_and_suspicion`, actor link and identity proofs; modelled, subject to source/legal review |
| AR-009 | s 3(2) | `ArrestAndEntry.lean`, `WholeAct.lean`, `Verification.lean` | `Section3MustArrest`, `section3_mandatory_arrest_requires_violence_offence`, actor/identity proofs; modelled, subject to source/legal review |
| AR-010 | s 3(3) | `ArrestAndEntry.lean`, `Verification.lean` | `Section3AssistanceCompliant`, medical/notice/explanation conditionality proofs; modelled, subject to source/legal review |
| AR-011 | s 3A(1) | `ArrestAndEntry.lean`, `Verification.lean` | `Section3AMayEnter`, SAPS-member definition link, report/physical-violence/private-residence/suspicion proofs; modelled, subject to source/legal review |
| AR-012 | s 3A(2) | `ArrestAndEntry.lean`, `Verification.lean` | `Section3AEntryProcedureCompliant`, audible-demand/purpose-notice/refusal/resistance/necessity proofs; modelled, subject to source/legal review |
| AR-013 | s 4(1) | `Application.lean`, `WholeAct.lean`, `Verification.lean` | Substantive application gateway: `Application.lean` — `Section4ApplicationFacts`, `Section4ApplicationPermitted`, `Section4UrgentDirectLodgement.Permitted`; complainant-definition identity link `Section4ComplainantDefinitionLinkedCompliant`. Proof `section4_application_requires_ex_parte_and_prescribed_process`; regressions around `Verification.lean:1286`. Status: modelled; prescribed-form content remains a separate instrument dependency. |
| AR-014 | s 4(2) | `Application.lean`, `WholeAct.lean`, `Verification.lean` | Substantive clerk-information duty: `Application.lean` — `Section4ClerkInformationFacts`, `Section4ClerkInformationDuty`; proof `section4_unrepresented_applicant_receives_both_explanations`; clerk qualification link in `WholeAct.Section4ClerkDefinitionLink`. Regressions around `Verification.lean:1455`. Status: modelled. |
| AR-015 | s 4(3) | `Model.lean`, `WholeAct.lean`, `Verification.lean` | Substantive representative-application gateway: `Model.lean` — `RepresentativeApplicationFacts`, `RepresentativeApplicationPermitted`; proofs `representative_application_requires_eligible_applicant`, `representative_application_requires_consent_or_statutory_exception`. `WholeAct.lean` adds typed functionary, medical-practitioner, social-worker, educator and care-giver definition links. Regressions around `Verification.lean:659`. Status: modelled; the material-interest route remains separate from functionary qualification. |
| AR-016 | s 4(4) | `Model.lean`, `Verification.lean` | Substantive child capacity rule: `Model.lean` — `ChildApplicationFacts`, `ChildApplicationPermittedWithoutParentalConsent`; proofs `child_can_apply_without_parental_consent`, `person_can_apply_on_behalf_of_child_without_parental_consent`. Regressions in `Verification.lean`. Status: modelled; no parental-consent condition is imported. |
| AR-017 | s 4(5) | `Application.lean`, `Verification.lean` | Substantive urgent-hearing gateway: `Application.lean` — `Section4UrgentConsiderationFacts`, `Section4UrgentConsiderationGateway`; proof `section4_urgent_consideration_requires_application_information`. Regression around `Verification.lean:1465`. Status: modelled; the court's reasonable-belief condition remains distinct from ordinary application eligibility. |
| AR-018 | s 4(7) | `Application.lean`, `WholeAct.lean`, `Verification.lean` | Substantive clerk submission/capture duty: `Application.lean` — `Section4ImmediateSubmissionFacts`, `Section4ImmediateSubmissionCompliant`, `Section4RepositoryCaptureFacts`, `RepositoryCaptureComplete`; proof `section4_clerk_must_immediately_submit_application_and_affidavits`. Regressions around `Verification.lean:1479`; clerk qualification link in `WholeAct.lean`. Status: modelled; capture and immediate submission are distinct events. |
| AR-019 | s 4A(1)-(4) | `Application.lean` | **Not assessed** |
| AR-020 | s 4A(5)-(8) | `Application.lean` | **Not assessed** |
| AR-021 | s 4A(7),(10) | `Application.lean` | **Not assessed** |
| AR-022 | s 4A(9)-(11) | `Application.lean` | **Not assessed** |
| AR-023 | s 4A(12) | `Application.lean` | **Not assessed** |
| AR-024 | s 5(1),(1A) | `InterimOrders.lean` | **Not assessed** |
| AR-025 | s 5(2) | `InterimOrders.lean` | **Not assessed** |
| AR-026 | s 5(3),(4),(7)-(8) | `InterimOrders.lean` | **Not assessed** |
| AR-027 | s 5(5) | `InterimOrders.lean` | **Not assessed** |
| AR-028 | s 5(6),(9) | `InterimOrders.lean` | **Not assessed** |
| AR-029 | s 5A(1) | `InterimOrders.lean`, `Offences.lean` | **Not assessed** |
| AR-030 | s 5A(2)-(3); s 17(2) | `InterimOrders.lean`, `Offences.lean`, `Sanctions.lean` | **Not assessed** |
| AR-031 | s 5B(1) | `ElectronicCommunications.lean`, `Section5BServiceTiming.lean`, `Offences.lean` | **Not assessed** |
| AR-032 | s 5B(2)-(4) | `ElectronicCommunications.lean`, `Section5BServiceTiming.lean`, `Offences.lean` | **Not assessed** |
| AR-033 | s 5B(6) | `ElectronicCommunications.lean`, `Section5BServiceTiming.lean`, `Offences.lean` | **Not assessed** |
| AR-034 | s 5B(7) | `ElectronicCommunications.lean`, `Section5BServiceTiming.lean`, `Offences.lean` | **Not assessed** |
| AR-035 | s 5B(8) | `ElectronicCommunications.lean`, `Section5BServiceTiming.lean`, `Offences.lean` | **Not assessed** |
| AR-036 | s 5B(9) | `ElectronicCommunications.lean`, `Section5BServiceTiming.lean`, `Offences.lean` | **Not assessed** |
| AR-037 | s 5B(10) | `ElectronicCommunications.lean`, `Section5BServiceTiming.lean`, `Offences.lean` | **Not assessed** |
| AR-038 | s 5B(11); s 17(3) | `ElectronicCommunications.lean`, `Section5BServiceTiming.lean`, `Offences.lean`, `Sanctions.lean` | **Not assessed** |
| AR-039 | s 5C(1) | `ElectronicCommunications.lean` | **Not assessed** |
| AR-040 | s 5C(2) | `ElectronicCommunications.lean` | **Not assessed** |
| AR-041 | s 5C(3) | `ElectronicCommunications.lean` | **Not assessed** |
| AR-042 | s 6(1) | `FinalOrders.lean` | **Not assessed** |
| AR-043 | s 6(1A) | `FinalOrders.lean` | **Not assessed** |
| AR-044 | s 6(2)-(4) | `FinalOrders.lean` | **Not assessed** |
| AR-045 | s 6(2A)-(2B) | `FinalOrders.lean` | **Not assessed** |
| AR-046 | s 6(5)-(6) | `FinalOrders.lean` | **Not assessed** |
| AR-047 | s 6(7) | `FinalOrders.lean` | **Not assessed** |
| AR-048 | s 6A(1) | `Repository.lean` | **Not assessed** |
| AR-049 | s 6A(2)-(3) | `Repository.lean` | **Not assessed** |
| AR-050 | s 7(1)-(2) | `ProtectionOrders.lean` | **Not assessed** |
| AR-051 | s 7(1)(c),(3)-(4) | `ProtectionOrders.lean` | **Not assessed** |
| AR-052 | s 7(4A) | `ProtectionOrders.lean` | **Not assessed** |
| AR-053 | s 7(5)-(6) | `ProtectionOrders.lean` | **Not assessed** |
| AR-054 | s 7(7) | `ProtectionOrders.lean` | **Not assessed** |
| AR-055 | s 8(1)-(2) | `ProtectionOrders.lean` | **Not assessed** |
| AR-056 | s 8(3) | `ProtectionOrders.lean` | **Not assessed** |
| AR-057 | s 8(4) | `ProtectionOrders.lean` | **Not assessed** |
| AR-058 | s 8(5)-(6) | `ProtectionOrders.lean` | **Not assessed** |
| AR-059 | s 9(1) | `ProtectionOrders.lean` | **Not assessed** |
| AR-060 | s 9(2)-(3) | `ProtectionOrders.lean` | **Not assessed** |
| AR-061 | s 9(4) | `ProtectionOrders.lean` | **Not assessed** |
| AR-062 | s 10(1) | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-063 | s 10(1) | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-064 | s 10(2) | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-065 | s 10(3) | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-066 | s 11(1) | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-067 | s 11(2) | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-068 | s 12 | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-069 | s 13(1) | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-070 | s 13(2) | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-071 | s 14 | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-072 | s 15(1) | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-073 | s 15(2) | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-074 | s 16 | `ProceedingsAndCosts.lean` | **Not assessed** |
| AR-075 | s 17(1)(a) | `Offences.lean`, `Sanctions.lean` | **Not assessed** |
| AR-076 | s 17(1)(b); s 17(1)(ii) | `Offences.lean`, `Sanctions.lean` | **Not assessed** |
| AR-077 | s 17(1)(c); s 17(1)(ii) | `Offences.lean`, `Sanctions.lean` | **Not assessed** |
| AR-078 | s 17(1)(d), as substituted by s 19 of Act 15 of 2023 | `Offences.lean`, `Sanctions.lean`, `Regulations.lean`, `RegulationSemantics.lean` | **Not assessed** |
| AR-079 | s 17(2) | `Offences.lean`, `Sanctions.lean` | **Not assessed** |
| AR-080 | s 17(3) | `Offences.lean`, `Sanctions.lean` | **Not assessed** |
| AR-081 | s 17(4) | `Offences.lean`, `Sanctions.lean` | **Not assessed** |
| AR-082 | s 18(1) | `Prosecution.lean`, `Institutions.lean` | **Not assessed** |
| AR-083 | s 18(2) | `Prosecution.lean`, `Institutions.lean` | **Not assessed** |
| AR-084 | s 18(3) | `Prosecution.lean`, `Institutions.lean` | **Not assessed** |
| AR-085 | s 18(4)-(5) | `Prosecution.lean`, `Institutions.lean` | **Not assessed** |
| AR-086 | s 18A(1),(3) | `ClerkDirectives.lean` | **Not assessed** |
| AR-087 | s 18A(2),(4) | `ClerkDirectives.lean` | **Not assessed** |
| AR-088 | s 18B | `DepartmentalDirectives.lean` | **Not assessed** |
| AR-089 | s 19 | `Regulations.lean`, `RegulationSemantics.lean` | **Not assessed** |
| AR-090 | s 19A | `Sanctions.lean`, `AmendmentChronology.lean` | **Not assessed** |
| AR-091 | s 20; Schedule | `Schedule.lean` | **Not assessed** |
| AR-092 | s 21 | `TransitionAndCommencement.lean` | **Not assessed** |
| AR-093 | s 22 | `TransitionAndCommencement.lean` | **Not assessed** |


### Section 21(2) anchor refinement

The `AR-092` section 21 catalogue descriptor must be read with the corrected statutory trigger: predecessor-Act origin **and** pending at DVA commencement. The implementation is in `DomesticViolence/TransitionAndCommencement.lean`; tests are in `DomesticViolence/Verification.lean`. This remains a catalogue-to-model candidate link pending complete semantic audit and source/legal review.


## B2 declaration-level tranche 1 — AR-001 to AR-007 (23 December 2026)

The first seven ActRule entries now have exact Lean declaration and regression references in the reconciliation table and candidate-module crosswalk. Four are presently modelled at predicate/link level (AR-001, AR-002, AR-003, AR-005); two have a shared protection predicate but lack a report-specific identity/actor link (AR-004, AR-006); AR-007 is now linked definitionally to the complete s 2B failure predicate. The previous s 17(4) interface accepted only two detached propositions (trigger and omission); it now carries the full `Section2BReportFacts` and delegates to `Section2BFailureOffence`. Source note: `section-2b-17-4-offence-link.md`. Exact-head CI for the final integrated code head is pending. AR-008–AR-093 remain unassessed at declaration level. This tranche is not B2 closure.


### B2 declaration-level tranche 2 — AR-008 to AR-012

The s 3 / s 3A ActRule entries now point to exact predicates and proof names. The crosswalk distinguishes s 3(1)'s discretionary arrest from s 3(2)'s mandatory arrest, retains s 3(3)'s conditional non-SAPS assistance duties, and separates s 3A(1) entry authority from s 3A(2) entry procedure/force constraints. These are mappings to existing verified modules, not new code in this tranche. Source and actor attribution details remain in `source/sections-3-3a-arrest-and-entry.md`; exact primary-source/legal review remains open.


### B2 declaration-level tranche 3 — AR-013 to AR-018

The six s 4 ActRule entries now point to the application, clerk-information, representative-applicant, child-capacity, urgent-hearing and immediate-submission predicates, with exact proof names and regression locations. The representative route preserves the material-interest alternative separately from the functionary qualification links; child capacity does not import parental consent; and the urgent-hearing threshold is distinct from ordinary application eligibility. Prescribed form and delegated-form field semantics remain separate instrument dependencies. This is declaration-level mapping of existing models, not a claim of independent legal review.
