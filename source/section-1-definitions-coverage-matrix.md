# Section 1 statutory-definition coverage matrix

**Primary source:** Domestic Violence Act 116 of 1998, s 1(1)–(2), in `source/domestic-violence-act-116-of-1998.md`. Audit date: 20 December 2026.

All 52 defined terms in the repository's consolidated section 1 text now have a corresponding Lean semantic declaration, type, predicate or explicit cross-reference. The prior matrix omitted “capture”; its existing Lean anchor is `IsDvaCapture`. The matrix records the implementation location; it does not claim that every incorporated external definition is current or that every cross-section use has been reconciled.

| Statutory term | Lean model anchor |
|---|---|
| capture | `IsDvaCapture` |
| care giver | `IsCareGiver`; `CareGiverDefinitionAssessment.Qualifies`; `CareGiverQualification`; `CareGiverProtectedPersonQualification.Qualifies` (child → `IsChildByAge`; disability → `IsDvaDisability`; older person → `OlderPersonStatus.qualifiesUnderOlderPersonsAct`); `IsDvaCareGiver`; section 2A(2)/4(3) typed functionary consumers |
| child | `IsChild`; `IsChildByAge`; `IsChildInCare`; `Section4ChildApplicationSubjectLink` (s 4(4)); `Section5FamilyAdvocateChildIdentityLink`; `Section5DesignatedSocialWorkerChildIdentityLink` (s 5(1A)(a)–(b), same-child and under-18 gates; bounded CI 51662262757); `Section19LegalAidChildRecipientQualified` (s 19(1)(c), same-recipient age evidence; exact-head CI 51814247743; U-097 resolved). E2 Children's Act version/designation review and other child consumers remain open. |
| clerk of court | `IsDvaClerkOfCourt`; `Section18AClerkDisciplineClassDefinitionLink` (s 18A(3), disciplinary class); `R3282ClerkDisciplinaryDefinitionLink` (R.3282 directive 9, same qualified actor); `R3282ClerkTrainingParticipantLink` (R.3282 directive 2(2), individual annual-training record bound to same defined clerk identity; exact-head CI 51824841247 passed; U-103 resolved) |
| close relationship | `CloseRelationshipJudicialAssessment.Valid`; `CloseRelationshipDomesticRoute.Qualifies` |
| coercive behaviour | `CoerciveBehaviourRoute`; `CoerciveBehaviourFacts`; `CoerciveBehaviourQualifies` (direction-bound lawful-right alternatives); `Section4ComplainantAllegationLinkedCompliant`; `Section5InterimDomesticViolenceEvidenceLinkedCompliant` (typed A5 consumers; s 4 allegation / s 5 prima facie threshold) |
| communication | `NonElectronicCommunicationContent`; `CommunicationQualification`; `IsDvaCommunication`; `HarassmentCommunicationContent`; `HarassmentCommunicationEvent`; `HarassmentCommunicationEvidence`; `HarassmentCommunicationEvidenceLinked` (paragraphs (c), (d), (h), (i) typed and identity-joined; U-084 resolved) |
| complainant; `Section19LegalAidComplainantRecipientQualified` (s 19(1)(c), same-recipient definition assessment; exact-head CI 51817055464; U-098 resolved) | `ComplainantDefinitionAssessment.Qualifies`; `Section4ComplainantDefinitionLinkedCompliant`; `RelationshipBasis.toStatutoryRoute`; `DomesticRelationshipResidenceDefinitionLinked` (six routes, same parties, route (f) court assessment + shared residence; U-085 resolved, exact-head CI 51650965786) |
| controlling behaviour | `ControllingBehaviourMechanism`; `ControllingBehaviourFacts`; `ControllingBehaviourQualifies` (dependent OR subservient; inclusive examples optional); `Section4ComplainantAllegationLinkedCompliant`; `Section5InterimDomesticViolenceEvidenceLinkedCompliant` (typed A5 consumers; s 4 allegation / s 5 prima facie threshold) |
| court | `CourtQualification`; `IsDvaCourt`; `Section4CourtDefinitionLink` (s 4(1), same court/district); `Section4ACourtDefinitionLink` (s 4A(1)(b), (4)–(6), same application/notice-decision/qualification identity; exact-head CI 51825814800; U-104 resolved); `Section12CourtDefinitionLink` and `Section12VersionedCourtDefinitionLink` (same district, original/amended date-sensitive gateway); `Section15DiscretionaryCostsCourtLink` (s 15(1), conditional exercise); `Section15MandatoryCostsCourtLink` (s 15(2), final-order/costs-order/qualification identity); `Section11CourtRestrictionDefinitionLink` (s 11(2)(b)); `Section11AttendanceCourtDefinitionLink` (s 11(1)(a) discretionary permission/exclusion); `Section13AlternativeServiceJudicialLink` (s 13(1)(c)); `Section5CourtDefinitionLink` (s 5(1)–(2)); `Section5ACourtDefinitionLink` (s 5A(1)–(2)(b)); `Section5BCourtDefinitionLink` (s 5B(1)(a)–(b)); `Section5CCourtDefinitionLink` (s 5C(1)–(3), conditional same-court identity); `Section6FinalOrderCourtDefinitionLink` (s 6(1)–(4) identified routes, event-conditional); `Section7CourtDefinitionLink` (s 7(1)–(2)(a)(i)–(ii), same proceeding/order/qualification identity); `Section8WarrantCourtDefinitionLink` (s 8(1), same protection-order/warrant/qualification identity); `Section9CourtDefinitionLink` (s 9(1), s 9(3) custody/return, conditional same-court identity); `Section10CourtDefinitionLink` (s 10(1)(a), final-order court/notice/qualification identity). **Bounded A5 closure:** all identified operative DVA court uses in the 3 April 2024 comparison snapshot (ss 4, 4A, 5, 5A, 5B, 5C, 6–13 and 15) are linked; s 16, s 18A and Schedule literal hits are classified as statutory-title, clerk-actor or external-Act amendment text, not additional DVA court powers. Combined exact-head CI 51825814800 passed. See `source/section-1-court-definition-consumer-closure-2026-12-25.md`. Later source discovery/versioning and independent legal review remain open. |
| damage to property | `PropertyDamageQualifies` |
| disclose by means of electronic communications service | `IsDvaElectronicDisclosure` |
| Director-General | `IsDvaDirectorGeneral`; s 18A(1) R.3282 issuer (`R3282IssuerDefinitionLink`); s 19A(1)(b) Justice departmental reporting office and s 19A(2) responsible Minister remain distinct (`Section19A18AReportingDefinitionLink`, `Section19ARegulationReportingDefinitionLink`). The five s 18B departmental Directors-General are not this section 1-defined Justice office and use separate department-specific qualifications. |
| disability | `DisabilityStatus`; `DisabilityDefinitionAssessment.Qualifies`; `VulnerableComplainantQualification` (ss 2A/2B); `EmergencyMaintenanceFacts` / `Section7EmergencyReliefDefinitionLink` (s 7(4)); `Section18BDisabilityServiceClassDefinitionLink` (class-level s 18B(2)(a)–(b)); `Section19LegalAidDisabilityRecipientQualified` (s 19(1)(c), same recipient/evidence identity) |
| domestic relationship | `DomesticRelationshipEstablished` |
| domestic violence | `DomesticViolenceAct`; `violenceForms` |
| economic abuse | `EconomicAbuseMechanism` |
| educator | `IsDvaEducator`; typed direct functionary branch embedded in `FunctionaryQualification`; inherited by s 2A(2), s 4(3) and GN R.3289 reg 4(1) through canonical `IsFunctionary`; positive/negative route regressions and no-bypass acceptance in exact-head CI 51374992843. Institutional class and educational activity remain evidence inputs; incorporated education-statute versioning remains external. |
| elder abuse | `ElderAbuseQualifies` |
| electronic communication | `IsDvaElectronicCommunication`; s 7(1)(gA) typed communication prohibition through `Section7CommunicationDefinitionLink`, with same communication/order identity and disjoint electronic/non-electronic classes; the s 5B disclosure route remains separately represented by `IsDvaElectronicDisclosure` and its provider-direction gateway. Exact-head CI 51367606350 for the s 7 consumer. |
| electronic communications identity number | `IsDvaElectronicCommunicationsIdentityNumber` |
| electronic communications network | `IsDvaElectronicCommunicationsNetwork` |
| electronic communications service | `IsDvaElectronicCommunicationsService` |
| electronic communications service provider | `IsDvaElectronicCommunicationsServiceProvider`; s 5B(1)(b)–(11) provider-direction and downstream response/removal/list/offence provisions. `Section5BProviderDefinitionLink` keeps statutory provider qualification separate from the court's belief that the particular provider can furnish the required particulars. ECA licence/exemption remains an external evidence input; source note `section-1-electronic-service-provider-section-5b-link.md`. |
| emergency monetary relief | `QualifiesAsEmergencyMonetaryRelief`; `Section7EmergencyReliefDefinitionLink` (s 7(4)), conditionally binding ordered relief to one of the two statutory categories (pre-/at-order domestic-violence loss compensation, or interim maintenance for a child/person with disability/older person in complainant's care where respondent owes duty of care). No-order boundary and financial-needs/resources consideration remain separate; exact-head CI 51377000145. |
| emotional, verbal or psychological abuse | `EmotionalAbuseQualifies` |
| expose a child to domestic violence | `ChildExposureQualifies` |
| functionary | `IsFunctionary`; canonical typed direct routes for medical practitioner, social worker, educator and care giver; separate NHA/designated health-care-personnel, public-health-employment/DG Health designation, and Ministerial Gazette routes. Operative consumers include s 2A(2), s 4(3) and GN R.3289 reg 4(1); typed-route bypass rejected by exact-head CI 51374992843. |
| harassment | `HarassmentMechanism` |
| health care personnel | `IsDvaHealthCarePersonnel` |
| integrated electronic repository | `IsDvaIntegratedElectronicRepository` |
| intimidation | `IntimidationQualifies` |
| medical practitioner | `IsDvaMedicalPractitioner`; `FunctionaryQualification` embedded typed evidence; s 2A(2) and s 4(3) direct functionary routes, including `Section2AFunctionaryMedicalPractitionerDefinitionLink` and `Section4RepresentativeMedicalPractitionerDefinitionLink`; canonical no-bypass regression exact-head CI 51374992843. Health Professions Act registration remains an evidence input. |
| member of the South African Police Service | `IsDvaSAPSMember` |
| Minister | `IsDvaMinister`; `Section2AMinisterialDesignationDefinitionLink` (s 2A(1)); `Section5BMinisterialTariffDefinitionLink` (s 5B(9)); `Section9MinisterWeaponValueDefinitionLink` (s 9(3)(b)(i)); `Section18MinisterConsultationDefinitionLink` (s 18(2)); `Section19ARegulationReportingDefinitionLink` (s 19A(2)); `R3282MinisterialSubmissionDefinitionLink` (R.3282 parliamentary-submission route). Issuer/consultee identity and effective portfolio are separate evidence conditions; actual notices/submissions remain unproven. |
| official in the employ of a public health establishment | `IsDvaPublicHealthOfficial` |
| peace officer | `IsDvaPeaceOfficer`; s 3(1) discretionary arrest, s 3(2) mandatory arrest and s 3(3) non-SAPS assistance (`Section3PeaceOfficerArrestDefinitionLink`, `Section3AssistanceDefinitionLink`); s 5(3)(a) interim-order service; s 7(2)(a)(ii) court-conditioned personal-property accompaniment; s 13(1)(a) alternative service actor; s 18B(2)(d) scene-assistance responder and s 18B(2)(e) complaint-subject class. Each route remains conditional on its own trigger; CPA qualification and actual officer identity remain evidence inputs. |
| physical abuse | `PhysicalAbuseMechanism` |
| prescribed | `IsDvaPrescribed` |
| protection order | `IsDvaProtectionOrder` |
| related person | `IsRelatedPersonByStatutoryDefinition` |
| related person abuse | `RelatedPersonAbuseQualifies` |
| residence | **Consumer links covered for all identified snapshot hits:** `Residence`; `IsDvaResidence`; `ResidenceRelation`; s 3A private-residence evidence; s 4A application, notice and execution; s 7 residence prohibitions; s 13(1)(a) ordinary service and s 13(1)(b) shared-residence hand service; s 1 close-relationship/shared-or-formerly-shared route. See the dated consumer-closure note in the textual-use inventory. |
| respondent; `Section19LegalAidRespondentRecipientQualified` (s 19(1)(c), same-recipient definition assessment; exact-head CI 51817055464; U-098 resolved) | `RespondentDefinitionAssessment.Qualifies`; `RespondentDefinitionRelationshipLinked` (same-party, route-matched, evidence-backed domestic relationship); `RespondentDefinitionProtectionOrderLink` / `RespondentDefinitionProtectionOrderLinked` (same complainant/respondent pair on an issued interim or final protection order; exact-head CI 51685214684 passed) |
| sexual abuse | `SexualAbuseQualifies` |
| sexual harassment | `SexualHarassmentQualifies` |
| sheriff | `IsDvaSheriff` |
| social worker | `IsDvaSocialWorker`; s 5(1A)(b) designated-investigation actor (cumulative Social Service Professions Act s 17 registration and Children's Act s 47 designation); s 2A(2)(a)(ii), s 2B(1) individual initial-recipient branch and s 2B(2)(c) prescribed-submission recipient; direct functionary branch in s 2A(2)/s 4(3). The two s 2B recipient stages may be different people. Functionary route is canonically typed; exact-head CI 51374992843. |
| spiritual abuse | `SpiritualAbuseMechanism` |
| third party actor | `ThirdPartyActorDefinitionAssessment.Qualifies`; `DomesticRelationshipOutsiderEvidence`; `DomesticRelationshipOutsiderEstablished` (six conjunctive route exclusions); `ThirdPartyActorOutsiderDefinitionLink` / `ThirdPartyActorOutsiderDefinitionLinked`; `ThirdPartyAttributionOutsiderLink` / `ThirdPartyAttributionOutsiderLinked` (respondent-involvement and actor-conduct OR alternatives preserved; U-086 bounded scope accepted in CI 51652300281); `RespondentThirdPartyAttributionLink` / `RespondentThirdPartyAttributionLinked` (respondent-definition third-party-use limb joined to same respondent/complainant attribution identities; exact-head CI 51772188889 passed) |
| this Act | `DvaActIncludesRegulations` |
| weapon | `WeaponClass`; `IsDvaWeapon`; `Section7WeaponDefinitionLink` (s 7(2)(a)(i)); `Section9WeaponDefinitionLink` (ss 9(2)–(3)); `Section18AggravatingFacts.WeaponThreatDefinitionLinked` and `.WeaponThreatEvidenceQualified` (s 18(1)(b)(ii)); theorems `section18_weapon_threat_requires_dva_weapon` and `section18_no_weapon_threat_no_dva_weapon_evidence` |

## Remaining qualification

1. **Incorporated enactments:** the National Health Act, Children's Act, Older Persons Act, Health Professions Act, Social Service Professions Act, SAPS Act, ECTA/ECA and education-sector enactments still require current-version and effective-interval verification. See `source/external-dependency-interface-register.md`.
2. **Cross-section usage:** each definition must be traced to every operative use in the Act, Schedule, Regulations, forms, section 18A/18B directives and National Instruction. A defined term's existence in `Definitions.lean` does not close that traceability task.
3. **Judicial/evidential standards:** court assessments (close relationship, disability, harm, related-person status) are modelled as evidence-sensitive predicates; the model does not replace adjudication or infer facts.
4. **Source consolidation:** the working consolidated Act is dated 3 April 2024. Full paragraph redline against every amending Act remains open.

A5 is therefore **PARTIAL**: term-level model coverage is now represented for all 52 defined terms in the consolidated section 1 text; external-law versioning and cross-section reconciliation remain open under E2, A1 and B1–B10.


## Cross-reference discovery

The 52-term candidate textual-use index is recorded in `source/section-1-defined-term-textual-use-inventory.md`. Its literal hits are discovery leads, not yet validated operative uses. The index therefore does not alter the partial status recorded above.


## “Residence” consumer increment — 23 December 2026

The section 1 “residence” definition now has an operative `IsDvaResidence` predicate requiring use as a place of residence by a natural person. Section 13(1)(a)'s `residence` service-place route now requires typed `Residence` evidence satisfying that predicate; business, employment and study routes remain independent. Positive/negative/boundary tests and the bounded scope are recorded in `source/section-1-residence-definition-section-13-service-link-2026-12-23.md`. The s 3A, s 4A, s 7 and s 1 domestic-relationship consumers remain open; A5 stays partial.


**Section 7 residence consumer link (23 Dec 2026):** the three residence prohibitions in s 7(1)(c)–(e) now consume `IsDvaResidence` evidence. Shared-residence/part prohibitions require a matching place ID and same complainant/respondent relation; the complainant-residence route requires complainant use but does not import shared occupancy. See `source/section-1-residence-definition-section-7-protection-link-2026-12-23.md`. The s 3A, s 4A and s 1 domestic-relationship residence consumers remain open; A5 remains partial. Exact-head CI passed in run [51409803123](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51409803123).


**Section 4A residence consumer increment (23 Dec 2026):** the joint-residence application route now requires a qualifying `IsDvaResidence` and a matching relation for the same complainant/respondent; the court's s 4A(5)–(6) notice route binds typed residence evidence to the same sworn-information assessment record. See `source/section-1-residence-definition-section-4a-monitoring-link-2026-12-23.md`. The s 3A and s 1 domestic-relationship residence consumers remain open. Exact-head full CI [51625638007](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51625638007) passed for code head `99c5ee6512e78913770d035255f0eff8ec9457b8`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.


**Section 3A private-residence consumer increment (23 Dec 2026):** added a typed evidence link requiring the place to satisfy the section 1 “residence” definition, separately establish private-residence character, and locate the potential information-holder at that same place. This deliberately does not equate every defined residence with a private residence. Positive, absent-evidence and non-private-place regressions are included. See `source/section-1-residence-definition-section-3a-private-residence-link-2026-12-23.md`. CI pending; A5 remains partial.


## Superseding residence-consumer status — 23 December 2026

The section 1 “residence” consumer audit has since advanced beyond the earlier historical notes above. Implemented typed links now cover s 3A(1) (with private-residence status kept distinct from the defined term), s 4A(1) and (5)–(6), s 7(1)(c)–(e), s 13(1)(a), and the section 1 close-relationship/shared-or-formerly-shared-residence route. The s 4A application/notice identity links passed exact-head CI run [51412644023](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51412644023). The s 3A private-residence link and regressions passed exact-head CI run [51413162856](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51413162856), which includes code head `1feef6ca12de90a846d67357f8512138b882d2d4`. This is not A5 completion: other terms and consumer contexts, source-unit joins and incorporated-definition versioning remain open.


**Section 4A(10) execution join (23 Dec 2026):** the executing member's event is now linked to the same issued notice and the same qualifying joint residence established by the court's sworn-information assessment. Visit/entry execution requires matching notice and residence IDs, in addition to existing same-qualified-member and prescribed-manner conditions. Mismatched notice/residence regressions passed exact-head CI [51414443607](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51414443607). See `source/section-4a-execution-notice-residence-continuity-2026-12-23.md`. This is a bounded s 4A join, not full A5 closure.


**Section 13(1)(b) shared-residence service consumer (23 Dec 2026):** added `Section13SharedResidenceDefinitionLink`. The personal-hand-service branches now require a qualifying s 1 residence and a same-party shared-residence relation; the no-shared-residence branch remains outside the extra evidence requirement. Positive, wrong-respondent and boundary regressions passed exact-head CI [51415179515](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51415179515). Detailed note: `source/section-13-shared-residence-service-definition-link-2026-12-23.md`.


**Term-level A5 disposition — “residence” (23 Dec 2026):** all identified uses in the 3 April 2024 comparison snapshot (ss 3A, 4A, 7 and 13) now have typed definition/consumer links, including the section 4A execution-to-notice/residence join and the section 13 shared-residence hand-service join. The section 1 close-relationship route also consumes the defined residence predicate. Verification: s 3A run 51413162856; s 4A application/notice run 51412644023; s 4A execution run 51414443607; s 13(1)(b) run 51415179515. This closes the identified “residence” consumer tranche only. A5 remains open for the other 51 terms, full source-unit classification and version-aware reconciliation.


**Section 13(1)(c) court qualification:** the matrix entry above is now supported by exact-head CI [51422529786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51422529786). The court's evidence-backed satisfaction is not sufficient unless the decision-maker also satisfies `IsDvaCourt`; no alternative order means no qualification requirement is activated.


## “Court” definition-use reconciliation — 24 December 2026

The section 1 “court” definition now has an additional typed consumer link for s 5(1)–(2): `Section5CourtDefinitionLink` in `DomesticViolence/InterimOrders.lean`. It binds the court considering the application and exercising the interim-order duty to a same-identity `CourtQualification` satisfying `IsDvaCourt`. Positive and negative regressions are in `DomesticViolence/Verification.lean`; see `source/section-1-court-definition-section-5-interim-process-link-2026-12-24.md`. This closes only the s 5(1)–(2) court-definition tranche, not all judicial uses or A5.


## “Court” definition-use reconciliation — section 5A (24 December 2026)

The section 1 court definition is now consumed by both s 5A(1) subpoena issuance and s 5A(2)(b) warning-to-remain powers through `Section5ACourtDefinitionLink`. The same qualified DVA court must conduct the proceedings, exercise the power and match the qualification record. Regressions cover non-Magistrates’ Court, identity mismatch, non-district court, court outside the Magistrates’ Courts Act framework, and the no-subpoena/no-warning boundaries. Source: `source/section-1-court-definition-section-5a-witness-powers-link-2026-12-24.md`. The s 5A(3) warning-to-offence person-identity join remains open; this is not closure of s 5A or A5.

 
## “Court” definition-use reconciliation — section 5B(1) (24 December 2026)

`Section5BCourtDefinitionLink` now applies the section 1 defined court class to the discretionary adjournment and provider-direction powers. It binds proceedings, judicial actor and qualification identities. Both powers preserve the s 4 application, qualifying electronic-communication and necessity gateway; the provider direction additionally retains the independent provider-belief condition. Positive and negative regressions include a qualified court, non-Magistrates’ Court, identity mismatch, missing electronic-communication trigger and no-adjournment boundary. Source: `source/section-1-court-definition-section-5b-judicial-powers-link-2026-12-24.md`. This closes only the s 5B(1) court-definition consumer link; s 5B and A5 remain incomplete.


## Close relationship — updated disposition (24 December 2026)

The `CloseRelationshipJudicialAssessment.Valid` model now treats the five statutory factors as an evaluative list rather than five cumulative mandatory gates: at least one listed criterion is recorded as considered, alongside the court's evaluative conclusion. This is provisional pending U-083 legal review. The s 1(1)(f) shared/former-shared-residence condition remains distinct; the related-person route does not import it. Source/hierarchy note: `source/b1-primary-source-reconciliation-section-1-close-relationship-2026-12-24.md`.

## “Coercive behaviour” and “controlling behaviour” semantic correction — 24 December 2026

The coercive-behaviour model now keeps the two statutory directions as separate route constructors, each pairing compulsion/force with the lawful-right condition specific to that direction. Controlling behaviour now models dependence and subservience as alternatives; the four examples are optional, non-exhaustive mechanism evidence rather than mandatory gateways. Definition-level regressions are recorded in `DomesticViolence/Verification.lean`. Source and interpretation boundary: `source/b1-primary-source-reconciliation-section-1-coercive-and-controlling-behaviour-2026-12-24.md`.


## “Communication” definition — B1 and consumer trace (24 December 2026)

The s 1(1) “communication” definition is one unnumbered parent with no enacted paragraph children. U-084 is **RESOLVED for the identified harassment consumers**: paragraphs (c), (d), (h) and (i) now use typed communication/electronic-communication evidence and same-item identity joins, preserving each statutory alternative. Exact-head full CI [51647544684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51647544684) passed at code head `f0024a42b079b4cb1e3005c1ac5131c08371632c`. The s 7(1)(gA) link remains separate; this closure does not close all harassment semantics or the wider A5 52-term consumer audit. Source note: `source/b1-primary-source-reconciliation-section-1-communication-2026-12-24.md`.


**A5 consumer update — sections 4(1) and 5(2), 24 December 2026:** the complainant definition is linked to a typed allegation through `Section4ComplainantAllegationLinkedCompliant`; the umbrella domestic-violence definition's form classification is linked to the s 5(2) prima facie limb through `Section5InterimDomesticViolenceEvidenceLinkedCompliant`. Both wrappers preserve direct respondent and third-party attribution alternatives. Section 4 remains allegation-stage; section 5 remains prima facie, with harm and immediate necessity separate. Exact-head CI passed for code head `42b8c94c00548adf21a32043045249a7afda2fa4` in run 51656930600; additional child-in-care and independent-harm/necessity regressions at head `1438c95f6ed2ba375e90d43af35790d68cc96413` passed exact-head CI in run 51657087659.

**Child definition consumer update — 25 December 2026:** the bounded s 4/s 5 child consumer audit includes `Section4ChildApplicationSubjectLink` (s 4(4) child-to-application/record subject continuity), `Section5FamilyAdvocateChildIdentityLink` and `Section5DesignatedSocialWorkerChildIdentityLink` (same-child and under-18 requirements conditional on the relevant s 5(1A) investigation order). Positive and negative examples cover age-17, age-18, wrong-child, personal/on-behalf s 4(4) capacity and the s 5 no-order boundary. Exact-head full CI [51657087659](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51657087659) passed at code head `1438c95f6ed2ba375e90d43af35790d68cc96413`, including the executable model inventory. **A5 DVA consumer link accepted; U-088 remains open only for E2 Children’s Act definition/version verification and any further source-grounded consumer discovery.** Source: `source/section-4-5-child-identity-age-continuity-2026-12-24.md`.


**Section 6 court-definition extension (25 Dec 2026):** the same `Section6FinalOrderCourtDefinitionLink` now also composes with the activated s 6(2) opposed hearing, s 6(2A) interim non-appearance route, s 6(2B) no-interim route and s 6(3)(b) protected-questioning power. Each court-qualification gate is conditional on its own event; the no-trigger s 6(2A) regression preserves the boundary. Source: `source/section-1-court-definition-section-6-final-order-link-2026-12-25.md`. Expanded code head `eb55176700a621422919bcd640ecc62f3cdfb0b0`; exact-head CI pending.
