import DomesticViolence.Model


namespace DomesticViolenceAct

/-- The caregiver definition requires adulthood and either stated care connection. -/
def IsCareGiver (ageInYears : Nat) (meetsDailyNeeds substantialContact : Prop) : Prop :=
  18 < ageInYears ∧ (meetsDailyNeeds ∨ substantialContact)


/-- The Act imports the definition of older person from external legislation. -/
structure OlderPersonStatus where
  qualifiesUnderOlderPersonsAct : Prop

inductive DisabilityDomain
  | physical | sensory | communication | intellectual | mental | psychological
  deriving DecidableEq, Repr

structure DisabilityStatus where
  moderatelyToSeverelyLimited : Prop
  abilityToFunctionOrPerformDailyActivitiesLimited : Prop
  limitationResultsFromImpairment : Prop
  impairmentDomain : DisabilityDomain

/-- Section 1(1) disability qualification: a moderate-to-severe limitation
of functioning or daily activities must result from one of the six
enumerated impairment domains. The domain is closed by DisabilityDomain. -/
def IsDvaDisability (d : DisabilityStatus) : Prop :=
  d.moderatelyToSeverelyLimited ∧
    d.abilityToFunctionOrPerformDailyActivitiesLimited ∧
    d.limitationResultsFromImpairment

theorem dva_disability_requires_moderate_to_severe_limitation
    (d : DisabilityStatus) (h : IsDvaDisability d) :
    d.moderatelyToSeverelyLimited := h.1

theorem dva_disability_requires_functional_or_daily_activity_limitation
    (d : DisabilityStatus) (h : IsDvaDisability d) :
    d.abilityToFunctionOrPerformDailyActivitiesLimited := h.2.1

theorem dva_disability_requires_impairment_causation
    (d : DisabilityStatus) (h : IsDvaDisability d) :
    d.limitationResultsFromImpairment := h.2.2

/-- The care-giver definition's protected-person referent has three
independent statutory classes. Disability uses the DVA's own section 1
definition; child uses the under-eighteen definition; older person remains
qualified under the Older Persons Act. -/
inductive CareGiverProtectedPersonQualification
  | child (ageInYears : Nat)
  | personWithDisability (evidence : DisabilityStatus)
  | olderPerson (status : OlderPersonStatus)

def CareGiverProtectedPersonQualification.Qualifies :
    CareGiverProtectedPersonQualification → Prop
  | .child ageInYears => IsChildByAge ageInYears
  | .personWithDisability evidence => IsDvaDisability evidence
  | .olderPerson status => status.qualifiesUnderOlderPersonsAct

/-- Typed evidence for the DVA care-giver definition, preserving the
strictly-over-eighteen threshold, the qualifying protected-person class,
and the alternative care/contact limbs. -/
structure CareGiverQualification where
  ageInYears : Nat
  protectedPerson : CareGiverProtectedPersonQualification
  responsibleForDailyNeeds : Prop
  substantialContactWithProtectedPerson : Prop

def IsDvaCareGiver (c : CareGiverQualification) : Prop :=
  IsCareGiver c.ageInYears
    c.responsibleForDailyNeeds c.substantialContactWithProtectedPerson ∧
  c.protectedPerson.Qualifies

/-- The DVA imports the National Health Act definition of health-care
personnel, then adds a separate DG Health designation gate under s 18B. -/
structure HealthCarePersonnelQualification where
  qualifiesUnderNationalHealthActSection1 : Prop
  categoryDesignatedByDGHealthUnder18B : Prop

def IsDvaHealthCarePersonnel (h : HealthCarePersonnelQualification) : Prop :=
  h.qualifiesUnderNationalHealthActSection1 ∧
  h.categoryDesignatedByDGHealthUnder18B

/-- A public-health-establishment official must be employed by an entity
that meets the National Health Act definition and belong to a category/class
designated by the DG Health under s 18B. -/
structure PublicHealthOfficialQualification where
  employedByPublicHealthEstablishment : Prop
  employerQualifiesAsPublicHealthEstablishmentUnderNationalHealthActSection1 : Prop
  categoryDesignatedByDGHealthUnder18B : Prop

def IsDvaPublicHealthOfficial (p : PublicHealthOfficialQualification) : Prop :=
  p.employedByPublicHealthEstablishment ∧
  p.employerQualifiesAsPublicHealthEstablishmentUnderNationalHealthActSection1 ∧
  p.categoryDesignatedByDGHealthUnder18B

inductive DomesticRelationshipRoute
  | marriedUnderLawCustomOrReligion
  | cohabitingInNatureOfMarriage
  | parentOrParentalResponsibility
  | familyConsanguinityAffinityAdoption
  | engagedDatingOrCustomaryOrIntimate
  | closeRelationshipAndSharedResidence
  deriving DecidableEq, Repr

/-- The statutory alternatives in section 1(1)(a)-(f). The route register
is explicit so that an accidental extra constructor cannot silently qualify. -/
def statutoryRelationshipRoutes : List DomesticRelationshipRoute :=
  [ .marriedUnderLawCustomOrReligion
  , .cohabitingInNatureOfMarriage
  , .parentOrParentalResponsibility
  , .familyConsanguinityAffinityAdoption
  , .engagedDatingOrCustomaryOrIntimate
  , .closeRelationshipAndSharedResidence ]

/-- Exact correspondence between the core route label and the six
evidence-backed statutory section 1 relationship alternatives. -/
def RelationshipBasis.toStatutoryRoute : RelationshipBasis → DomesticRelationshipRoute
  | .marriage => .marriedUnderLawCustomOrReligion
  | .maritalCohabitation => .cohabitingInNatureOfMarriage
  | .parenthoodOrParentalResponsibility => .parentOrParentalResponsibility
  | .familyByConsanguinityAffinityOrAdoption => .familyConsanguinityAffinityAdoption
  | .engagementDatingOrCustomaryRelationship => .engagedDatingOrCustomaryOrIntimate
  | .closeRelationshipAndSharedResidence => .closeRelationshipAndSharedResidence

def RelationshipRouteIsStatutory (r : DomesticRelationshipRoute) : Prop :=
  r ∈ statutoryRelationshipRoutes

theorem every_registered_relationship_route_is_statutory
    (r : DomesticRelationshipRoute) (h : r ∈ statutoryRelationshipRoutes) :
    RelationshipRouteIsStatutory r := h

/-- Section 1(1): a route label alone does not prove that a particular
relationship exists. These explicit factual propositions represent the
route-specific legal facts, with the close-relationship assessment retained
as a court evaluation rather than a numeric formula. -/
structure DomesticRelationshipEvidence where
  complainantIdentity : Person := 0
  respondentIdentity : Person := 0
  route : DomesticRelationshipRoute
  marriedUnderLawCustomOrReligion : Prop
  cohabitedInNatureOfMarriage : Prop
  parentOrHadParentalResponsibility : Prop
  familyRelatedByConsanguinityAffinityOrAdoption : Prop
  engagementDatingCustomaryOrActualOrPerceivedIntimateRelationship : Prop
  /-- Typed court assessment over the statutory close-relationship criteria. -/
  closeRelationshipAssessment : Option CloseRelationshipJudicialAssessment := none
  sharedOrFormerlySharedResidence : Prop

def DomesticRelationshipEstablished
    (e : DomesticRelationshipEvidence) : Prop :=
  match e.route with
  | .marriedUnderLawCustomOrReligion =>
      e.marriedUnderLawCustomOrReligion
  | .cohabitingInNatureOfMarriage =>
      e.cohabitedInNatureOfMarriage
  | .parentOrParentalResponsibility =>
      e.parentOrHadParentalResponsibility
  | .familyConsanguinityAffinityAdoption =>
      e.familyRelatedByConsanguinityAffinityOrAdoption
  | .engagedDatingOrCustomaryOrIntimate =>
      e.engagementDatingCustomaryOrActualOrPerceivedIntimateRelationship
  | .closeRelationshipAndSharedResidence =>
      (∃ assessment, e.closeRelationshipAssessment = some assessment ∧
        assessment.Valid ∧
        assessment.ConcernsParties e.complainantIdentity e.respondentIdentity) ∧
      e.sharedOrFormerlySharedResidence

theorem close_relationship_route_requires_court_assessment_and_shared_residence
    (e : DomesticRelationshipEvidence)
    (h : DomesticRelationshipEstablished e)
    (hr : e.route = .closeRelationshipAndSharedResidence) :
    (∃ assessment, e.closeRelationshipAssessment = some assessment ∧
      assessment.Valid ∧
      assessment.ConcernsParties e.complainantIdentity e.respondentIdentity) ∧
      e.sharedOrFormerlySharedResidence := by
  simp [DomesticRelationshipEstablished, hr] at h
  exact h

theorem domestic_relationship_close_assessment_requires_same_parties
    (e : DomesticRelationshipEvidence)
    (h : DomesticRelationshipEstablished e)
    (hr : e.route = .closeRelationshipAndSharedResidence) :
    ∃ assessment, e.closeRelationshipAssessment = some assessment ∧
      assessment.ConcernsParties e.complainantIdentity e.respondentIdentity := by
  rcases (close_relationship_route_requires_court_assessment_and_shared_residence
    e h hr).1 with ⟨assessment, hPresent, _, hParties⟩
  exact ⟨assessment, hPresent, hParties⟩



/-- Section 1(1) "related person" has three alternative routes:
family membership, household membership, or a close relationship assessed
by the court. Unlike the domestic-relationship s 1(1)(f) route, the
related-person close-relationship route does not add a shared-residence
condition. -/
structure RelatedPersonDefinitionEvidence where
  complainant : Person
  person : Person
  familyMemberOfComplainant : Prop
  memberOfComplainantHousehold : Prop
  closeRelationshipAssessment : Option CloseRelationshipJudicialAssessment

def IsRelatedPersonByStatutoryDefinition
    (e : RelatedPersonDefinitionEvidence) : Prop :=
  e.familyMemberOfComplainant ∨
  e.memberOfComplainantHousehold ∨
  ∃ assessment,
    e.closeRelationshipAssessment = some assessment ∧
    assessment.Valid ∧
    assessment.ConcernsParties e.complainant e.person

theorem related_person_family_route_suffices
    (e : RelatedPersonDefinitionEvidence)
    (h : e.familyMemberOfComplainant) :
    IsRelatedPersonByStatutoryDefinition e :=
  Or.inl h

theorem related_person_household_route_suffices
    (e : RelatedPersonDefinitionEvidence)
    (h : e.memberOfComplainantHousehold) :
    IsRelatedPersonByStatutoryDefinition e :=
  Or.inr (Or.inl h)

theorem related_person_close_route_requires_court_assessment
    (e : RelatedPersonDefinitionEvidence)
    (h : IsRelatedPersonByStatutoryDefinition e)
    (notFamily : ¬ e.familyMemberOfComplainant)
    (notHousehold : ¬ e.memberOfComplainantHousehold) :
    ∃ a, e.closeRelationshipAssessment = some a ∧ a.Valid := by
  rcases h with hf | hh | ⟨assessment, hAssessment, hValid, _⟩
  · exact False.elim (notFamily hf)
  · exact False.elim (notHousehold hh)
  · exact ⟨assessment, hAssessment, hValid⟩

theorem related_person_close_route_requires_same_assessed_parties
    (e : RelatedPersonDefinitionEvidence)
    (h : IsRelatedPersonByStatutoryDefinition e)
    (notFamily : ¬ e.familyMemberOfComplainant)
    (notHousehold : ¬ e.memberOfComplainantHousehold) :
    ∃ a, e.closeRelationshipAssessment = some a ∧
      a.ConcernsParties e.complainant e.person := by
  rcases h with hf | hh | ⟨assessment, hAssessment, _, hParties⟩
  · exact False.elim (notFamily hf)
  · exact False.elim (notHousehold hh)
  · exact ⟨assessment, hAssessment, hParties⟩

inductive CommunicationType
  | nonElectronicCommunication
  | electronicCommunication
  deriving DecidableEq, Repr

inductive ElectronicPayload
  | voice | sound | data | text | video | animation | stillImage
  | movingImage | simulatedOrManipulatedImage | combination
  | otherElectronicRepresentation
  deriving DecidableEq, Repr


/-- The electronic-communication definition is a payload disclosed through
a qualifying electronic communications service. The payload list is open-ended
because the Act says “includes without limitation”. -/
structure ElectronicCommunicationQualification where
  payload : ElectronicPayload
  disclosedByMeansOfDvaElectronicCommunicationsService : Prop
  /-- External characterisation for payloads outside the non-exhaustive
  examples expressly listed by the Act. -/
  otherPayloadIsElectronicRepresentation : Prop := False

def ElectronicPayloadQualifies (e : ElectronicCommunicationQualification) : Prop :=
  match e.payload with
  | .otherElectronicRepresentation => e.otherPayloadIsElectronicRepresentation
  | _ => True

def IsDvaElectronicCommunication
    (e : ElectronicCommunicationQualification) : Prop :=
  e.disclosedByMeansOfDvaElectronicCommunicationsService ∧
    ElectronicPayloadQualifies e

inductive NonElectronicCommunicationContent
  | letter
  | text
  | photo
  | videoRecording
  | audioRecording
  | otherInformationOrIdeas
  deriving DecidableEq, Repr

structure CommunicationQualification where
  content : NonElectronicCommunicationContent
  usedToImpartInformationOrIdeas : Prop
  isElectronicCommunication : Prop

def IsDvaCommunication (c : CommunicationQualification) : Prop :=
  c.usedToImpartInformationOrIdeas ∧ ¬ c.isElectronicCommunication

/-- The DVA definition of “medical practitioner” imports registration under
the Health Professions Act 1974. -/
structure MedicalPractitionerQualification where
  registeredUnderHealthProfessionsAct : Prop

def IsDvaMedicalPractitioner (m : MedicalPractitionerQualification) : Prop :=
  m.registeredUnderHealthProfessionsAct

inductive DisclosureAct
  | sendToIntendedRecipient
  | sendToOtherRecipient
  | storeOnAccessibleNetwork
  | provideLinkToStoredContent
  deriving DecidableEq, Repr

inductive NetworkKind
  | electronicCommunicationsNetwork
  | computerSystem
  deriving DecidableEq, Repr

inductive ServiceKind
  | electronicCommunicationsService
  | broadcastingService
  deriving DecidableEq, Repr

def WithinElectronicCommunicationsService (k : ServiceKind) : Prop :=
  k = ServiceKind.electronicCommunicationsService

/-- Section 1 imports the network definition from ECA s 1 and expressly
includes a computer system. -/
structure ElectronicNetworkQualification where
  isEcaElectronicCommunicationsNetwork : Prop
  isComputerSystem : Prop

def IsDvaElectronicCommunicationsNetwork (n : ElectronicNetworkQualification) : Prop :=
  n.isEcaElectronicCommunicationsNetwork ∨ n.isComputerSystem

/-- The DVA service definition requires wholly-or-mainly conveyance over a
qualifying network and expressly excludes broadcasting services. -/
structure ElectronicServiceQualification where
  whollyOrMainlyConveysElectronicCommunication : Prop
  conveysOverDvaElectronicCommunicationsNetwork : Prop
  isBroadcastingService : Prop

def IsDvaElectronicCommunicationsService (s : ElectronicServiceQualification) : Prop :=
  s.whollyOrMainlyConveysElectronicCommunication ∧
  s.conveysOverDvaElectronicCommunicationsNetwork ∧
  ¬ s.isBroadcastingService

/-- A provider may be either a natural/legal person or an entity, but must
hold a Chapter 3 ECA licence or exemption to provide the qualifying service. -/
inductive ProviderPersonhood
  | person
  | entity
  deriving DecidableEq, Repr

structure ElectronicCommunicationsProviderQualification where
  personhood : ProviderPersonhood
  licensedUnderEcaChapter3 : Prop
  exemptedFromEcaChapter3Licensing : Prop
  providesDvaElectronicCommunicationsService : Prop

def IsDvaElectronicCommunicationsServiceProvider
    (p : ElectronicCommunicationsProviderQualification) : Prop :=
  (p.licensedUnderEcaChapter3 ∨ p.exemptedFromEcaChapter3Licensing) ∧
  p.providesDvaElectronicCommunicationsService

/-- The identity number is a technical label, not necessarily a telephone
number or a natural-person identifier. -/
structure ElectronicCommunicationsIdentityNumber where
  technicalIdentificationLabel : Nat
  representsOrigin : Prop
  representsDestination : Prop

def IsDvaElectronicCommunicationsIdentityNumber
    (n : ElectronicCommunicationsIdentityNumber) : Prop :=
  n.representsOrigin ∨ n.representsDestination

/-- The general communication definition expressly excludes electronic
communications. This matters for the non-electronic harassment limbs. -/
def IsDvaNonElectronicCommunication (kind : CommunicationType) : Prop :=
  kind = .nonElectronicCommunication

inductive EducatorInstitution
  | publicOrIndependentSchoolUnderSASA
  | publicOrPrivateCollege
  | publicOrPrivateFETInstitutionUnderFETCA
  | publicOrPrivateHigherEducationInstitutionUnderHEA
  deriving DecidableEq, Repr

structure EducatorActivity where
  teachesEducatesOrTrains : Prop
  providesProfessionalEducationalServices : Prop
  providesProfessionalTherapy : Prop
  providesEducationalPsychologicalServices : Prop

def IsDvaEducatorActivity (a : EducatorActivity) : Prop :=
  a.teachesEducatesOrTrains ∨
  a.providesProfessionalEducationalServices ∨
  a.providesProfessionalTherapy ∨
  a.providesEducationalPsychologicalServices

structure EducatorQualification where
  institution : EducatorInstitution
  activity : EducatorActivity
  exclusivelyExtracurricularAppointment : Prop

/-- Exclusive extracurricular appointment does not disqualify an educator;
the person must still perform one of the enumerated educational activities
at an institution within the statutory list. -/
def IsDvaEducator (e : EducatorQualification) : Prop :=
  IsDvaEducatorActivity e.activity

theorem educator_extracurricular_appointment_does_not_disqualify
    (e : EducatorQualification) (h : IsDvaEducator e) :
    IsDvaEducator e := h


structure SocialWorkerQualification where
  registeredUnderSocialServiceProfessionsActSection17 : Prop

def IsDvaSocialWorker (s : SocialWorkerQualification) : Prop :=
  s.registeredUnderSocialServiceProfessionsActSection17

/-- The functionary definition has five directly enumerated routes and
two routes that require a separate section 18B designation. The section
2A(1) Ministerial designation is an additional, Gazette-based route.
The four direct professional/care routes carry their own typed evidence:
a route flag without its matching qualification is insufficient. -/
structure FunctionaryQualification where
  registeredMedicalPractitioner : Prop
  qualifiesAsSocialWorker : Prop
  educator : Prop
  careGiver : Prop
  healthCarePersonnelUnderNationalHealthAct : Prop
  healthCarePersonnelCategoryDesignatedByDGHealthUnder18B : Prop
  employedByPublicHealthEstablishment : Prop
  publicHealthOfficialCategoryDesignatedByDGHealthUnder18B : Prop
  otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 : Prop
  otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1 : Prop
  medicalPractitionerEvidence : Option MedicalPractitionerQualification := none
  socialWorkerEvidence : Option SocialWorkerQualification := none
  educatorEvidence : Option EducatorQualification := none
  careGiverEvidence : Option CareGiverQualification := none

/-- A functionary qualifies only through an enacted route. Each of the
four direct medical/social/educator/care-giver routes must be supported by
its corresponding section 1 qualification. Health-care personnel and
public-health-establishment officials retain their separate conjunctive
section 18B designation gates. The section 2A(1) route requires a Gazette
designation by the Minister. -/
def IsFunctionary (f : FunctionaryQualification) : Prop :=
  (f.registeredMedicalPractitioner ∧
    ∃ m, f.medicalPractitionerEvidence = some m ∧ IsDvaMedicalPractitioner m) ∨
  (f.qualifiesAsSocialWorker ∧
    ∃ sw, f.socialWorkerEvidence = some sw ∧ IsDvaSocialWorker sw) ∨
  (f.educator ∧
    ∃ e, f.educatorEvidence = some e ∧ IsDvaEducator e) ∨
  (f.careGiver ∧
    ∃ c, f.careGiverEvidence = some c ∧ IsDvaCareGiver c) ∨
  (f.healthCarePersonnelUnderNationalHealthAct ∧
    f.healthCarePersonnelCategoryDesignatedByDGHealthUnder18B) ∨
  (f.employedByPublicHealthEstablishment ∧
    f.publicHealthOfficialCategoryDesignatedByDGHealthUnder18B) ∨
  f.otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 ∨
  f.otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1

theorem functionary_health_care_personnel_requires_both_conditions
    (f : FunctionaryQualification) (h : IsFunctionary f)
    (route : f.healthCarePersonnelUnderNationalHealthAct)
    (not_other_routes :
      ¬ (f.registeredMedicalPractitioner ∧
        ∃ m, f.medicalPractitionerEvidence = some m ∧ IsDvaMedicalPractitioner m) ∧
      ¬ (f.qualifiesAsSocialWorker ∧
        ∃ sw, f.socialWorkerEvidence = some sw ∧ IsDvaSocialWorker sw) ∧
      ¬ (f.educator ∧
        ∃ e, f.educatorEvidence = some e ∧ IsDvaEducator e) ∧
      ¬ (f.careGiver ∧
        ∃ c, f.careGiverEvidence = some c ∧ IsDvaCareGiver c) ∧
      ¬ (f.employedByPublicHealthEstablishment ∧
        f.publicHealthOfficialCategoryDesignatedByDGHealthUnder18B) ∧
      ¬ f.otherPersonInGazettedMinisterialClassOrCategoryUnder2A1 ∧
      ¬ f.otherPersonEmployedByGazettedMinisterialClassOrCategoryOfEntitiesUnder2A1) :
    f.healthCarePersonnelUnderNationalHealthAct ∧
      f.healthCarePersonnelCategoryDesignatedByDGHealthUnder18B := by
  rcases h with hmp | hsw | he | hc | hh | ho | hm1 | hm2
  · exact False.elim (not_other_routes.1 hmp)
  · exact False.elim (not_other_routes.2.1 hsw)
  · exact False.elim (not_other_routes.2.2.1 he)
  · exact False.elim (not_other_routes.2.2.2.1 hc)
  · exact ⟨route, hh.2⟩
  · exact False.elim (not_other_routes.2.2.2.2.1 ⟨ho.1, ho.2⟩)
  · exact False.elim (not_other_routes.2.2.2.2.2.1 hm1)
  · exact False.elim (not_other_routes.2.2.2.2.2.2 hm2)


/-! ## Imported office, appointment and repository terms (s 1) -/

/-- The DVA court definition is limited to a district magistrates' court
within the Magistrates' Courts Act framework. -/
structure CourtQualification where
  isMagistratesCourt : Prop
  isForDistrict : Prop
  contemplatedByMagistratesCourtsAct : Prop
  /-- District identity of the magistrates' court, correlated by s 12. -/
  districtIdentity : Nat

def IsDvaCourt (c : CourtQualification) : Prop :=
  c.isMagistratesCourt ∧ c.isForDistrict ∧
  c.contemplatedByMagistratesCourtsAct

structure ClerkQualification where
  appointedUnderMagistratesCourtsActSection13 : Prop
  isAssistantClerkSoAppointed : Prop

def IsDvaClerkOfCourt (c : ClerkQualification) : Prop :=
  c.appointedUnderMagistratesCourtsActSection13 ∨
  c.isAssistantClerkSoAppointed

structure SheriffQualification where
  appointedUnderSheriffsActSection2 : Prop
  actingSheriffAppointedUnderSection5 : Prop

def IsDvaSheriff (s : SheriffQualification) : Prop :=
  s.appointedUnderSheriffsActSection2 ∨
  s.actingSheriffAppointedUnderSection5


structure PeaceOfficerQualification where
  qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1 : Prop

def IsDvaPeaceOfficer (p : PeaceOfficerQualification) : Prop :=
  p.qualifiesAsPeaceOfficerUnderCriminalProcedureActSection1

structure SAPSMemberQualification where
  qualifiesAsMemberUnderSAPSActSection1 : Prop

def IsDvaSAPSMember (m : SAPSMemberQualification) : Prop :=
  m.qualifiesAsMemberUnderSAPSActSection1

structure DirectorGeneralQualification where
  holdsDirectorGeneralJusticeAndConstitutionalDevelopmentOffice : Prop

def IsDvaDirectorGeneral (d : DirectorGeneralQualification) : Prop :=
  d.holdsDirectorGeneralJusticeAndConstitutionalDevelopmentOffice

structure MinisterQualification where
  cabinetMemberResponsibleForAdministrationOfJustice : Prop

def IsDvaMinister (m : MinisterQualification) : Prop :=
  m.cabinetMemberResponsibleForAdministrationOfJustice

/-- Capture is not mere upload: the document is stored in the integrated
repository using both the manner and format provided by s 6A(3)(i) directives. -/
structure CaptureQualification where
  document : DocumentId
  integratedRepositoryEstablishedUnder6A : Prop
  prescribedMannerUnder6A3i : Prop
  prescribedFormatUnder6A3i : Prop
  documentStoredInRepository : Prop

def IsDvaCapture (c : CaptureQualification) : Prop :=
  c.integratedRepositoryEstablishedUnder6A ∧
  c.prescribedMannerUnder6A3i ∧
  c.prescribedFormatUnder6A3i ∧
  c.documentStoredInRepository


/-- A document-specific occurrence of a statutory capture duty. The actor
and document are correlation identities; the capture qualification must
refer to that same document. The event trigger is kept separate from the
fact that capture was completed. -/
structure DvaCaptureEventEvidence where
  statutorySection : SectionRef
  responsibleActor : Person
  documentIdentity : DocumentId
  captureQualification : CaptureQualification
  eventOccurred : Prop
  captureDutySatisfied : Prop
  actorIdentityEstablished : Prop

def DvaCaptureEventEvidenceCompliant
    (e : DvaCaptureEventEvidence) : Prop :=
  e.captureQualification.document = e.documentIdentity ∧
    e.actorIdentityEstablished ∧
    (e.eventOccurred →
      (e.captureDutySatisfied ∧ IsDvaCapture e.captureQualification))

theorem dva_capture_event_requires_same_document
    (e : DvaCaptureEventEvidence)
    (h : DvaCaptureEventEvidenceCompliant e) :
    e.captureQualification.document = e.documentIdentity := h.1

theorem dva_capture_event_requires_repository_manner_and_format
    (e : DvaCaptureEventEvidence)
    (h : DvaCaptureEventEvidenceCompliant e)
    (hOccurred : e.eventOccurred) :
    e.captureDutySatisfied ∧
      (e.captureQualification.integratedRepositoryEstablishedUnder6A ∧
       e.captureQualification.prescribedMannerUnder6A3i ∧
       e.captureQualification.prescribedFormatUnder6A3i ∧
       e.captureQualification.documentStoredInRepository) := by
  rcases h.2.2 hOccurred with ⟨hDuty, hCapture⟩
  exact ⟨hDuty, hCapture⟩

structure IntegratedRepositoryQualification where
  establishedUnderSection6A : Prop
  forDomesticViolenceProtectionOrders : Prop

def IsDvaIntegratedElectronicRepository
    (r : IntegratedRepositoryQualification) : Prop :=
  r.establishedUnderSection6A ∧ r.forDomesticViolenceProtectionOrders

/-- “Prescribed” is a reference to a regulation made under section 19. -/
structure PrescribedMatter where
  providedForBySection19Regulation : Prop

def IsDvaPrescribed (p : PrescribedMatter) : Prop :=
  p.providedForBySection19Regulation

/-- The definition of “this Act” includes regulations made under it. -/
def DvaActIncludesRegulations : Prop := True

/-- Protection-order status is context-sensitive: an interim order issued
under s 5 is within the general definition, but s 6 expressly excludes an
interim protection order when that section uses the term. -/
structure ProtectionOrderDefinitionAssessment where
  issuedUnderSection5 : Prop
  issuedUnderSection6 : Prop
  interimProtectionOrder : Prop
  termUsedInSection6 : Prop

def IsDvaProtectionOrder (p : ProtectionOrderDefinitionAssessment) : Prop :=
  (p.issuedUnderSection5 ∨ p.issuedUnderSection6) ∧
  (¬ p.termUsedInSection6 ∨ ¬ p.interimProtectionOrder)




/-! ## Section 1: electronic disclosure and emergency monetary relief -/

/-- The storage and link limbs require content on a network where it can
actually be viewed, copied or downloaded. Sending is a separate route. -/
structure ElectronicDisclosureFacts where
  act : DisclosureAct
  isElectronicCommunication : Prop
  madeByMeansOfElectronicCommunicationsService : Prop
  storedContentOnElectronicCommunicationsNetwork : Prop
  storedContentCanBeViewedCopiedOrDownloaded : Prop

def IsDvaElectronicDisclosure (d : ElectronicDisclosureFacts) : Prop :=
  d.isElectronicCommunication ∧
  d.madeByMeansOfElectronicCommunicationsService ∧
  match d.act with
  | .sendToIntendedRecipient => True
  | .sendToOtherRecipient => True
  | .storeOnAccessibleNetwork =>
      d.storedContentOnElectronicCommunicationsNetwork ∧
      d.storedContentCanBeViewedCopiedOrDownloaded
  | .provideLinkToStoredContent =>
      d.storedContentOnElectronicCommunicationsNetwork ∧
      d.storedContentCanBeViewedCopiedOrDownloaded

inductive EmergencyLossKind
  | lossOfEarnings
  | medicalOpticalDentalOrRelatedExpenses
  | relocationOrAccommodationExpenses
  | householdNecessities
  | educationExpenses
  | transportationCosts
  | psychosocialServicesOrCounselling
  | otherMonetaryLoss
  deriving DecidableEq, Repr

structure EmergencyCompensationFacts where
  lossKind : EmergencyLossKind
  lossSufferedBeforeOrAtProtectionOrderIssue : Prop
  lossResultedFromDomesticViolence : Prop
  /-- External characterisation for monetary losses outside the illustrative
  categories listed in the non-exhaustive statutory definition. -/
  otherLossFallsWithinCompensableMeaning : Prop := False

def EmergencyLossKindQualifies (f : EmergencyCompensationFacts) : Prop :=
  match f.lossKind with
  | .otherMonetaryLoss => f.otherLossFallsWithinCompensableMeaning
  | _ => True

def QualifiesAsEmergencyCompensation (f : EmergencyCompensationFacts) : Prop :=
  f.lossSufferedBeforeOrAtProtectionOrderIssue ∧
  f.lossResultedFromDomesticViolence ∧
  EmergencyLossKindQualifies f

inductive EmergencyMaintenanceBeneficiary
  | child
  | personWithDisability
  | olderPerson
  deriving DecidableEq, Repr

structure EmergencyMaintenanceFacts where
  beneficiary : EmergencyMaintenanceBeneficiary
  beneficiaryInComplainantCare : Prop
  respondentHasDutyOfCare : Prop
  maintenanceProceedingsUnderMaintenanceActPendingFinalisation : Prop
  disabilityEvidence : Option DisabilityStatus := none
  childAgeInYears : Option Nat := none
  olderPersonCategory : Option OlderPersonStatutoryCategory := none
  olderPersonAgeInYears : Option Nat := none

def QualifiesAsEmergencyMaintenance (f : EmergencyMaintenanceFacts) : Prop :=
  f.beneficiaryInComplainantCare ∧
  f.respondentHasDutyOfCare ∧
  f.maintenanceProceedingsUnderMaintenanceActPendingFinalisation ∧
  (f.beneficiary = .personWithDisability →
    ∃ evidence, f.disabilityEvidence = some evidence ∧ IsDvaDisability evidence) ∧
  (f.beneficiary = .child →
    ∃ age, f.childAgeInYears = some age ∧ IsChild age) ∧
  (f.beneficiary = .olderPerson →
    ∃ category age, f.olderPersonCategory = some category ∧
      f.olderPersonAgeInYears = some age ∧
      olderPersonAgeDetermination category age = some true)

theorem emergency_maintenance_disability_beneficiary_requires_defined_disability
    (f : EmergencyMaintenanceFacts)
    (h : QualifiesAsEmergencyMaintenance f)
    (hDisabled : f.beneficiary = .personWithDisability) :
    ∃ evidence, f.disabilityEvidence = some evidence ∧ IsDvaDisability evidence :=
  h.2.2.2.left hDisabled

inductive EmergencyMonetaryReliefKind
  | compensation (facts : EmergencyCompensationFacts)
  | maintenance (facts : EmergencyMaintenanceFacts)

def QualifiesAsEmergencyMonetaryRelief : EmergencyMonetaryReliefKind → Prop
  | .compensation facts => QualifiesAsEmergencyCompensation facts
  | .maintenance facts => QualifiesAsEmergencyMaintenance facts

inductive ResidenceKind
  | building | house | room | shed | hut | tent | mobileHome | caravan | boat | otherPlace
  deriving DecidableEq, Repr

structure Residence where
  id : Nat
  kind : ResidenceKind
  usedAsNaturalPersonResidence : Prop

/- Section 13 service consumer: the selected residence must satisfy the section 1 definition. -/
/-- Section 1(1) "residence": a listed or residual part/place qualifies
when it is used as a place of residence by a natural person. The type does
not impose exclusive occupancy; the statutory definition expressly applies
irrespective of whether other persons also occupy the structure. -/
def IsDvaResidence (r : Residence) : Prop :=
  r.usedAsNaturalPersonResidence

theorem dva_residence_requires_natural_person_residential_use
    (r : Residence) (h : IsDvaResidence r) :
    r.usedAsNaturalPersonResidence := h


structure ResidenceRelation where
  complainant : Person
  respondent : Person
  residenceId : Nat := 0
  shared : Prop
  sharedOrFormerlyShared : Prop := False
  complainantUsesResidence : Prop := False
  complainantExclusivePart : Prop

/-- Section 1 domestic-relationship route (f) uses the defined term
"residence". The close-relationship route is linked to a qualifying place
and a same-party shared-or-formerly-shared relation. Other relationship
routes do not acquire a residence requirement. -/
structure DomesticRelationshipResidenceDefinitionLink where
  evidence : DomesticRelationshipEvidence
  residenceEvidence : Option Residence
  relationEvidence : Option ResidenceRelation

def DomesticRelationshipResidenceDefinitionLinked
    (link : DomesticRelationshipResidenceDefinitionLink) : Prop :=
  DomesticRelationshipEstablished link.evidence ∧
    (match link.evidence.route with
     | .closeRelationshipAndSharedResidence =>
         ∃ residence, link.residenceEvidence = some residence ∧
           IsDvaResidence residence ∧
           ∃ relation, link.relationEvidence = some relation ∧
             relation.residenceId = residence.id ∧
             relation.complainant = link.evidence.complainantIdentity ∧
             relation.respondent = link.evidence.respondentIdentity ∧
             relation.sharedOrFormerlyShared
     | _ => True)


/-- The respondent definition consumes the same evidence-backed statutory
relationship as the complainant definition. A route label in the core record
is not, by itself, proof of a domestic relationship. -/
structure RespondentDefinitionRelationshipLink where
  assessment : RespondentDefinitionAssessment
  relationshipEvidence : DomesticRelationshipResidenceDefinitionLink

def RespondentDefinitionRelationshipLinked
    (link : RespondentDefinitionRelationshipLink) : Prop :=
  let evidence := link.relationshipEvidence.evidence
  link.assessment.Qualifies ∧
  evidence.complainantIdentity = link.assessment.relationship.complainant ∧
  evidence.respondentIdentity = link.assessment.relationship.respondent ∧
  evidence.route = link.assessment.relationship.basis.toStatutoryRoute ∧
  DomesticRelationshipResidenceDefinitionLinked link.relationshipEvidence

theorem respondent_definition_requires_evidence_backed_relationship
    (link : RespondentDefinitionRelationshipLink)
    (h : RespondentDefinitionRelationshipLinked link) :
    link.assessment.Qualifies ∧
      link.relationshipEvidence.evidence.complainantIdentity =
        link.assessment.relationship.complainant ∧
      link.relationshipEvidence.evidence.respondentIdentity =
        link.assessment.relationship.respondent ∧
      link.relationshipEvidence.evidence.route =
        link.assessment.relationship.basis.toStatutoryRoute ∧
      DomesticRelationshipResidenceDefinitionLinked link.relationshipEvidence :=
  h

/-- The defined term "respondent" is activated only for a person against
whom a protection order has actually been issued. The order's complainant
and respondent must be the same parties as the evidence-backed relationship
and the respondent-definition assessment. Interim and final orders remain
distinct order kinds; both are protection orders for this definition. -/
structure RespondentDefinitionProtectionOrderLink where
  relationshipLink : RespondentDefinitionRelationshipLink
  protectionOrder : ProtectionOrder

def RespondentDefinitionProtectionOrderLinked
    (link : RespondentDefinitionProtectionOrderLink) : Prop :=
  RespondentDefinitionRelationshipLinked link.relationshipLink ∧
    link.protectionOrder.issued ∧
    link.protectionOrder.respondent =
      link.relationshipLink.assessment.person ∧
    link.protectionOrder.complainant =
      link.relationshipLink.relationshipEvidence.evidence.complainantIdentity

theorem respondent_definition_requires_issued_order_and_same_parties
    (link : RespondentDefinitionProtectionOrderLink)
    (h : RespondentDefinitionProtectionOrderLinked link) :
    link.protectionOrder.issued ∧
      link.protectionOrder.respondent =
        link.relationshipLink.assessment.person ∧
      link.protectionOrder.complainant =
        link.relationshipLink.relationshipEvidence.evidence.complainantIdentity :=
  ⟨h.2.1, h.2.2.1, h.2.2.2⟩


inductive PropertyInterest
  | ownership
  | possession
  | control
  | vestedInterest
  deriving DecidableEq, Repr

structure PropertyRelation where
  complainant : Person
  propertyId : Nat
  interest : PropertyInterest

inductive WeaponClass
  | airgun
  | ammunition
  | imitationFirearm
  | muzzleLoadingFirearm
  | firearm
  | handgun
  | otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound
  deriving DecidableEq, Repr

/-- Evidence for the section 1 weapon definition. The six enumerated
Firearms Control Act categories require an external s 1 FCA classification
input; the residual-object category requires the DVA's own likelihood
condition if used to commit an assault. -/
structure WeaponDefinitionEvidence where
  weaponClass : WeaponClass
  qualifiesUnderFirearmsControlActSection1 : Prop
  residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault : Prop

def IsDvaWeapon (e : WeaponDefinitionEvidence) : Prop :=
  match e.weaponClass with
  | .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound =>
      e.residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault
  | .airgun | .ammunition | .imitationFirearm | .muzzleLoadingFirearm |
    .firearm | .handgun =>
      e.qualifiesUnderFirearmsControlActSection1

theorem residual_object_weapon_requires_likelihood
    (e : WeaponDefinitionEvidence)
    (hClass : e.weaponClass =
      .otherObjectLikelyToCauseGrievousBodilyHarmOrDangerousWound)
    (h : IsDvaWeapon e) :
    e.residualObjectLikelyToInflictGrievousBodilyHarmOrDangerousWoundIfUsedToCommitAssault := by
  simpa [IsDvaWeapon, hClass] using h

inductive AnimalWelfareConnection
  | welfareAffectsComplainantWellbeing
  | other
  deriving DecidableEq, Repr

/-- The statutory conduct category is coupled to its fact pattern elsewhere. -/
structure ConductClassification where
  form : ViolenceForm
  harmBasis : HarmBasis
  incident : IncidentId

/-- Physical abuse includes withholding or threatening to withhold medication. -/
inductive PhysicalAbuseMechanism
  | physicalViolence
  | threatOfPhysicalViolence
  | deprivationOfLiberty
  | threatOfDeprivationOfLiberty
  | nonConsensualHarmfulSubstanceAdministration
  | attemptedAdministration
  | threatenedAdministration
  | withholdingMedication
  | threatToWithholdMedication
  deriving DecidableEq, Repr

inductive PhysicalAbuseSubstanceClass
  | drugDefinedByDrugsAndDrugTraffickingAct
  | scheduledSubstanceAffectingJudgementOrHarmful
  | harmfulChemicalOrOtherSubstance
  deriving DecidableEq, Repr

/-- The physical-abuse definition is complainant-directed. Substance
administration additionally requires a qualifying statutory substance and
absence of consent; the other listed mechanisms have no consent qualifier. -/
structure PhysicalAbuseFacts where
  complainantIdentity : Person
  mechanism : PhysicalAbuseMechanism
  directedAtComplainant : Prop
  substanceClass : Option PhysicalAbuseSubstanceClass
  substanceAdministrationWithoutConsent : Prop

def PhysicalAbuseQualifies (f : PhysicalAbuseFacts) : Prop :=
  f.directedAtComplainant ∧
    match f.mechanism with
    | .nonConsensualHarmfulSubstanceAdministration
    | .attemptedAdministration
    | .threatenedAdministration =>
        f.substanceAdministrationWithoutConsent ∧ f.substanceClass.isSome
    | _ => True

inductive EconomicAbuseMechanism
  | deprivationOfLegallyDueOrNecessaryResources
  | unauthorisedDisposalOfHouseholdEffectsOrOtherPropertyInterest
  | unauthorisedUseOfFinancialResources
  | coercionToRelinquishAssetOrIncomeControl
  | coercionToSignFinancialManagementDocument
  | otherIncludedEconomicAbuse
  deriving DecidableEq, Repr

/-- Each economic-abuse route retains its own statutory qualifier. Deprivation
requires resources legally due or necessary; disposal requires household
effects or other property in which the complainant has an interest plus no
permission; use requires financial resources plus no permission. -/
structure EconomicAbuseFacts where
  mechanism : EconomicAbuseMechanism
  complainantIdentity : Person
  deprivationOfResourcesOccurred : Prop
  resourcesLegallyDueUnderLaw : Prop
  resourcesRequiredOutOfNecessity : Prop
  disposalOfHouseholdEffectsOccurred : Prop
  disposalOfOtherPropertyInWhichComplainantHasInterestOccurred : Prop
  disposalWithoutComplainantPermission : Prop
  useOfComplainantFinancialResourcesOccurred : Prop
  useWithoutComplainantPermission : Prop
  coercedRelinquishmentOfAssetOrIncomeControl : Prop
  coercedSignatureOfFinancialManagementDocument : Prop
  /-- Open residual route because the Act says economic abuse “includes”.
  This is an externally supported characterisation, not a model-invented test. -/
  otherConductFallsWithinEconomicAbuseMeaning : Prop := False

def EconomicAbuseQualifies (f : EconomicAbuseFacts) : Prop :=
  match f.mechanism with
  | .deprivationOfLegallyDueOrNecessaryResources =>
      f.deprivationOfResourcesOccurred ∧
        (f.resourcesLegallyDueUnderLaw ∨ f.resourcesRequiredOutOfNecessity)
  | .unauthorisedDisposalOfHouseholdEffectsOrOtherPropertyInterest =>
      (f.disposalOfHouseholdEffectsOccurred ∨
        f.disposalOfOtherPropertyInWhichComplainantHasInterestOccurred) ∧
      f.disposalWithoutComplainantPermission
  | .unauthorisedUseOfFinancialResources =>
      f.useOfComplainantFinancialResourcesOccurred ∧ f.useWithoutComplainantPermission
  | .coercionToRelinquishAssetOrIncomeControl =>
      f.coercedRelinquishmentOfAssetOrIncomeControl
  | .coercionToSignFinancialManagementDocument =>
      f.coercedSignatureOfFinancialManagementDocument
  | .otherIncludedEconomicAbuse =>
      f.otherConductFallsWithinEconomicAbuseMeaning

inductive HarassmentMechanism
  | followingWatchingStalkingPursuingAccosting
  | loiteringNearRelevantPlace
  | repeatedElectronicServiceContact
  | repeatedDeliveryOrPlacement
  | unauthorisedCommunicationAccess
  | nonConsensualMonitoringOrTracking
  | unauthorisedEntryIntoExclusiveArea
  | interferenceWithExclusiveProperty
  | abusiveCommunicationToComplainant
  | abusiveCommunicationMadeAvailableToAnother
  deriving DecidableEq, Repr

inductive HarassmentTarget
  | complainant
  | relatedPerson
  deriving DecidableEq, Repr

inductive HarassmentDisclosureEffect
  | abusiveDegradingOffensiveOrHumiliating
  | violatesSexualIntegrityOrDignity
  | inspiresBeliefOfHarmOrPropertyDamage
  | containsPrivateInformation
  deriving DecidableEq, Repr

/-- The defined communication class and the electronic-communication
class are distinct in harassment. Each event records its content class and
operation; the evidence identity is joined to the event identity below. -/
inductive HarassmentCommunicationContent
  | nonElectronic (qualification : CommunicationQualification)
  | electronic (qualification : ElectronicCommunicationQualification)

inductive HarassmentCommunicationEvent
  | repeatedSendingOrDeliveryOfCommunication
  | communicationLeftForDiscovery
  | unauthorisedAccess
  | electronicDisclosureToComplainant
  | nonElectronicReceiptByComplainant
  | electronicDisclosureToAnotherPerson
  | nonElectronicAvailabilityToAnotherPerson
  deriving DecidableEq, Repr

structure HarassmentCommunicationEvidence where
  identity : Nat
  content : HarassmentCommunicationContent
  event : HarassmentCommunicationEvent

def HarassmentCommunicationEvidence.QualifiesFor
    (e : HarassmentCommunicationEvidence)
    (expected : HarassmentCommunicationEvent) : Prop :=
  e.event = expected ∧
    match expected, e.content with
    | .repeatedSendingOrDeliveryOfCommunication, .nonElectronic q =>
        IsDvaCommunication q
    | .communicationLeftForDiscovery, .nonElectronic q =>
        IsDvaCommunication q
    | .unauthorisedAccess, .nonElectronic q =>
        IsDvaCommunication q
    | .unauthorisedAccess, .electronic q =>
        IsDvaElectronicCommunication q
    | .electronicDisclosureToComplainant, .electronic q =>
        IsDvaElectronicCommunication q
    | .nonElectronicReceiptByComplainant, .nonElectronic q =>
        IsDvaCommunication q
    | .electronicDisclosureToAnotherPerson, .electronic q =>
        IsDvaElectronicCommunication q
    | .nonElectronicAvailabilityToAnotherPerson, .nonElectronic q =>
        IsDvaCommunication q
    | _, _ => False

/-- Section 1 harassment facts are kept separate for each statutory
mechanism. Communication evidence is typed and identity-joined: non-electronic
communication cannot stand in for electronic disclosure, or vice versa. -/
structure HarassmentFacts where
  mechanism : HarassmentMechanism
  target : HarassmentTarget
  complainantIdentity : Person
  relatedPersonEvidence : Option RelatedPersonDefinitionEvidence
  followingOrLoiteringIsUnreasonable : Prop
  followingOrLoiteringInspiresBeliefOfHarmOrPropertyDamage : Prop
  repeatedElectronicContactOccurred : Prop
  contactByElectronicCommunicationsService : Prop
  repeatedSendingOrDeliveringPackageOrOtherObjectOccurred : Prop
  packageOrOtherObjectLeftWhereTheyMayBeFoundByOrBroughtToComplainantAttention : Prop
  unauthorisedAccessToComplainantCommunicationOccurred : Prop
  monitoringOrTrackingOfComplainantOccurred : Prop
  complainantConsentToMonitoringOrTracking : Prop
  entryIntoPartOfJointResidenceExclusivelyUsedByComplainant : Prop := False
  entryIntoOtherPropertyOfComplainant : Prop := False
  entryWithoutComplainantPermission : Prop
  propertyInterferenceOccurred : Prop
  propertyIsExclusivelyUsedOrPossessedByComplainant : Prop
  propertyInWhichComplainantHasVestedInterest : Prop := False
  propertyInterferenceIsUnreasonable : Prop
  communicationDisclosedToOrCausedToBeReceivedByComplainant : Prop
  communicationMadeAvailableToAnotherPersonConcerningComplainant : Prop
  disclosureEffect : Option HarassmentDisclosureEffect
  communicationEvidence : Option HarassmentCommunicationEvidence := none
  communicationEventIdentity : Option Nat := none

/-- The evidence record must identify the same communication item as
the event record. The event constructor also enforces the statutory distinction
between electronic disclosure and non-electronic receipt/availability. -/
def HarassmentCommunicationEvidenceLinked
    (f : HarassmentFacts)
    (expected : HarassmentCommunicationEvent) : Prop :=
  ∃ evidence,
    f.communicationEvidence = some evidence ∧
    f.communicationEventIdentity = some evidence.identity ∧
    evidence.QualifiesFor expected

/-- Only the following/loitering limb permits a related-person target. When
that route is selected, its target must satisfy the section 1 definition
relative to the complainant. -/
def HarassmentTargetDefinitionLinked (f : HarassmentFacts) : Prop :=
  match f.target with
  | .complainant => f.relatedPersonEvidence = none
  | .relatedPerson =>
      ∃ evidence, f.relatedPersonEvidence = some evidence ∧
        evidence.complainant = f.complainantIdentity ∧
        IsRelatedPersonByStatutoryDefinition evidence

/-- The trailing "which inspires the belief" clause in section 1(1)(a)
admits two syntactic scopes: it may qualify both listed alternatives, or
only the immediately preceding loitering alternative. Keep that choice
explicit until independent legal interpretation resolves it. -/
inductive HarassmentParagraphABeliefScope
  | bothFollowingAndLoitering
  | loiteringOnly
  deriving DecidableEq, Repr

/-- Evaluate harassment while making the disputed scope of the paragraph
1(1)(a) belief clause an explicit parameter. The loitering limb requires
the belief condition under either reading. -/
def HarassmentQualifiesUnder
    (beliefScope : HarassmentParagraphABeliefScope)
    (f : HarassmentFacts) : Prop :=
  match f.mechanism with
  | .followingWatchingStalkingPursuingAccosting =>
      HarassmentTargetDefinitionLinked f ∧
      f.followingOrLoiteringIsUnreasonable ∧
      (beliefScope = .loiteringOnly ∨
        f.followingOrLoiteringInspiresBeliefOfHarmOrPropertyDamage)
  | .loiteringNearRelevantPlace =>
      HarassmentTargetDefinitionLinked f ∧
      f.followingOrLoiteringIsUnreasonable ∧
      f.followingOrLoiteringInspiresBeliefOfHarmOrPropertyDamage
  | .repeatedElectronicServiceContact =>
      f.target = .complainant ∧ f.relatedPersonEvidence = none ∧
      f.repeatedElectronicContactOccurred ∧
      f.contactByElectronicCommunicationsService
  | .repeatedDeliveryOrPlacement =>
      f.target = .complainant ∧ f.relatedPersonEvidence = none ∧
      (f.repeatedSendingOrDeliveringPackageOrOtherObjectOccurred ∨
       f.packageOrOtherObjectLeftWhereTheyMayBeFoundByOrBroughtToComplainantAttention ∨
       HarassmentCommunicationEvidenceLinked f .repeatedSendingOrDeliveryOfCommunication ∨
       HarassmentCommunicationEvidenceLinked f .communicationLeftForDiscovery)
  | .unauthorisedCommunicationAccess =>
      f.target = .complainant ∧ f.relatedPersonEvidence = none ∧
      f.unauthorisedAccessToComplainantCommunicationOccurred ∧
      (HarassmentCommunicationEvidenceLinked f .unauthorisedAccess)
  | .nonConsensualMonitoringOrTracking =>
      f.target = .complainant ∧ f.relatedPersonEvidence = none ∧
      f.monitoringOrTrackingOfComplainantOccurred ∧
      ¬ f.complainantConsentToMonitoringOrTracking
  | .unauthorisedEntryIntoExclusiveArea =>
      f.target = .complainant ∧ f.relatedPersonEvidence = none ∧
      (f.entryIntoPartOfJointResidenceExclusivelyUsedByComplainant ∨
        f.entryIntoOtherPropertyOfComplainant) ∧
      f.entryWithoutComplainantPermission
  | .interferenceWithExclusiveProperty =>
      f.target = .complainant ∧ f.relatedPersonEvidence = none ∧
      f.propertyInterferenceOccurred ∧
      (f.propertyIsExclusivelyUsedOrPossessedByComplainant ∨
        f.propertyInWhichComplainantHasVestedInterest) ∧
      f.propertyInterferenceIsUnreasonable
  | .abusiveCommunicationToComplainant =>
      f.target = .complainant ∧ f.relatedPersonEvidence = none ∧
      f.communicationDisclosedToOrCausedToBeReceivedByComplainant ∧
      (HarassmentCommunicationEvidenceLinked f .electronicDisclosureToComplainant ∨
        HarassmentCommunicationEvidenceLinked f .nonElectronicReceiptByComplainant) ∧
      (f.disclosureEffect = some .abusiveDegradingOffensiveOrHumiliating ∨
        f.disclosureEffect = some .violatesSexualIntegrityOrDignity ∨
        f.disclosureEffect = some .inspiresBeliefOfHarmOrPropertyDamage)
  | .abusiveCommunicationMadeAvailableToAnother =>
      f.target = .complainant ∧ f.relatedPersonEvidence = none ∧
      f.communicationMadeAvailableToAnotherPersonConcerningComplainant ∧
      (HarassmentCommunicationEvidenceLinked f .electronicDisclosureToAnotherPerson ∨
        HarassmentCommunicationEvidenceLinked f .nonElectronicAvailabilityToAnotherPerson) ∧
      f.disclosureEffect.isSome

/-- Existing default interpretation: the paragraph 1(1)(a) belief clause
applies to both following and loitering. This is retained as the default
until the statutory scope question receives independent legal review. -/
def HarassmentQualifies (f : HarassmentFacts) : Prop :=
  HarassmentQualifiesUnder .bothFollowingAndLoitering f

inductive SexualHarassmentMechanism
  | unwelcomeSexualAttention
  | unwelcomeSexualConductOrCommunication
  | promiseOfRewardForSexualCompliance
  | threatOrReprisalForRefusal
  deriving DecidableEq, Repr

inductive SpiritualAbuseMechanism
  | advocacyOfHatredConstitutingIncitement
  | preventionOfConstitutionalReligiousOrConscienceFreedom
  | manipulationOfBeliefsToJustifyAbuse
  deriving DecidableEq, Repr

/-- The advocacy route requires both the religious/spiritual-belief nexus
and incitement to cause harm. The other two routes are separate alternatives. -/
inductive SpiritualFreedomInterest
  | conscience
  | religion
  | thought
  | belief
  | opinion
  | externalManifestationOfConvictions
  deriving DecidableEq, Repr

structure SpiritualAbuseFacts where
  mechanism : SpiritualAbuseMechanism
  respondentIdentity : Person := 0
  complainantIdentity : Person := 0
  directedAtComplainant : Prop
  hatredAdvocatedBecauseOfReligiousOrSpiritualBeliefs : Prop
  advocacyConstitutesIncitementToCauseHarm : Prop
  spiritualFreedomInterferences : List SpiritualFreedomInterest := []
  manipulatesBeliefsToJustifyOrRationaliseAbuse : Prop

def SpiritualAbuseQualifies (f : SpiritualAbuseFacts) : Prop :=
  f.directedAtComplainant ∧
    match f.mechanism with
    | .advocacyOfHatredConstitutingIncitement =>
        f.hatredAdvocatedBecauseOfReligiousOrSpiritualBeliefs ∧
        f.advocacyConstitutesIncitementToCauseHarm
    | .preventionOfConstitutionalReligiousOrConscienceFreedom =>
        ¬ f.spiritualFreedomInterferences.isEmpty
    | .manipulationOfBeliefsToJustifyAbuse =>
        f.manipulatesBeliefsToJustifyOrRationaliseAbuse

inductive ControllingBehaviourMechanism
  | isolationFromSupport
  | exploitationForPersonalGain
  | deprivationOfIndependenceResistanceOrEscape
  | regulationOfEverydayBehaviour
  deriving DecidableEq, Repr

/-- Residual conduct is not an unrestricted category: its harm threshold remains. -/
structure ResidualConductFacts where
  intimidatingThreateningAbusiveDegradingOffensiveOrHumiliating : Prop
  directedAtComplainant : Prop
  harmOrReasonableBeliefOfHarm : Prop

def ResidualConductQualifies (f : ResidualConductFacts) : Prop :=
  f.intimidatingThreateningAbusiveDegradingOffensiveOrHumiliating ∧
  f.directedAtComplainant ∧ f.harmOrReasonableBeliefOfHarm

/-- The four intimidation paragraphs are alternatives. The electronic
communication and fear conditions are confined to paragraph (d); the final
lawful-conduct compulsion intent qualifies every route. -/
inductive IntimidationRoute
  | physicalViolence (target : Person) (violenceOccurs : Prop)
  | propertyDamage (propertyOwner : Person) (damageOccurs : Prop)
  | threatOfPhysicalViolence (target : Person) (threatOccurs : Prop)
  | threatOfPropertyDamage (propertyOwner : Person) (threatOccurs : Prop)
  | deprivationOfLiberty (target : Person) (deprivationOccurs : Prop)
  | threatOfLibertyDeprivation (target : Person) (threatOccurs : Prop)
  | electronicThreatOfPhysicalViolence
      (target : Person) (conveyedElectronically : Prop)
      (inducesFearInComplainant : Prop)
  | electronicThreatOfPropertyDamage
      (propertyOwner : Person) (conveyedElectronically : Prop)
      (inducesFearInComplainant : Prop)

def IntimidationRouteQualifies (route : IntimidationRoute) : Prop :=
  match route with
  | .physicalViolence _ violence => violence
  | .propertyDamage _ damage => damage
  | .threatOfPhysicalViolence _ threat => threat
  | .threatOfPropertyDamage _ threat => threat
  | .deprivationOfLiberty _ deprivation => deprivation
  | .threatOfLibertyDeprivation _ threat => threat
  | .electronicThreatOfPhysicalViolence _ electronic fear =>
      electronic ∧ fear
  | .electronicThreatOfPropertyDamage _ electronic fear =>
      electronic ∧ fear

/-- The route target may be the complainant or another person, as the
statutory text expressly provides. The paragraph (d) fear condition is
specifically fear induced in the complainant. -/
structure IntimidationFacts where
  route : IntimidationRoute
  intentToCompelLawfulActOrAbstention : Prop

def IntimidationQualifies (f : IntimidationFacts) : Prop :=
  IntimidationRouteQualifies f.route ∧
  f.intentToCompelLawfulActOrAbstention

/-- Each related-person-abuse route carries its own event facts.
Where the enacted paragraph says "or", the alternative harm modes remain
disjunctive rather than being collapsed into a combined requirement. -/
inductive RelatedPersonAbuseRoute
  | threatenComplainantThroughRelatedPerson
      (threatensComplainant : Prop)
      (threatensViolenceToRelatedPerson : Prop)
      (threatensDamageToRelatedPersonProperty : Prop)
  | threatenRelatedPerson
      (threatensRelatedPerson : Prop)
      (threatensViolenceToRelatedPerson : Prop)
      (threatensDamageToRelatedPersonProperty : Prop)
  | threatenRelatedPersonThroughComplainant
      (threatensRelatedPerson : Prop)
      (threatensViolenceToComplainant : Prop)
      (threatensDamageToComplainantProperty : Prop)
  | actAgainstRelatedPerson
      (physicalViolenceAgainstRelatedPerson : Prop)
      (damageToRelatedPersonProperty : Prop)

def RelatedPersonAbuseRouteQualifies (route : RelatedPersonAbuseRoute) : Prop :=
  match route with
  | .threatenComplainantThroughRelatedPerson threat violence damage =>
      threat ∧ (violence ∨ damage)
  | .threatenRelatedPerson threat violence damage =>
      threat ∧ (violence ∨ damage)
  | .threatenRelatedPersonThroughComplainant threat violence damage =>
      threat ∧ (violence ∨ damage)
  | .actAgainstRelatedPerson violence damage =>
      violence ∨ damage

/-- Every route identifies the related person whose status is assessed
relative to the complainant; the statutory harm-capability condition is
separate and applies to all four routes. -/
structure RelatedPersonAbuseFacts where
  complainantIdentity : Person
  route : RelatedPersonAbuseRoute
  relatedPersonEvidence : RelatedPersonDefinitionEvidence
  capableInCircumstancesOfHarmingComplainant : Prop

def RelatedPersonAbuseQualifies (f : RelatedPersonAbuseFacts) : Prop :=
  RelatedPersonAbuseRouteQualifies f.route ∧
  f.capableInCircumstancesOfHarmingComplainant ∧
  f.relatedPersonEvidence.complainant = f.complainantIdentity ∧
  IsRelatedPersonByStatutoryDefinition f.relatedPersonEvidence

/-- The eight statutory examples are evidence annotations, not a closed
list of qualifying conduct. Each constructor keeps its own statutory
qualifier attached to the example it qualifies. -/
inductive EmotionalAbuseIllustration
  | insultsRidiculeOrNameCalling (subject : Person) (conductOccurs : Prop)
  | threatsToCauseEmotionalPain (subject : Person) (threatOccurs : Prop)
  | obsessivePossessivenessOrJealousy (subject : Person)
      (possessiveOrJealousConduct : Prop)
      (constitutesSeriousInvasionOfPrivacyLibertyIntegrityOrSecurity : Prop)
  | wilfulPropertyDamageInCloseVicinity (subject : Person)
      (wilfulDamageOrDestruction : Prop)
      (propertyInCloseVicinityOfSubject : Person)
  | harmOrThreatToAnimal (subject : Person)
      (harmOrThreatOccurs : Prop)
      (animalWelfareAffectsSubject : Person)
  | nonConsensualDisclosureOfPrivateInformation (subject : Person)
      (disclosureOrThreatenedDisclosure : Prop)
      (noConsent : Prop)
      (informationIsSexualOrientationOrOtherPrivateInformation : Prop)
  | threatAgainstAnotherPersonOrTheirProperty (subject : Person)
      (threatOccurs : Prop)
      (threatConcernsDeathOrInjuryOfAnotherOrDamageToTheirProperty : Prop)
  | threatOfSuicideOrSelfHarm (subject : Person) (threatOccurs : Prop)

def EmotionalAbuseIllustrationQualifies
    (complainant : Person) (e : EmotionalAbuseIllustration) : Prop :=
  match e with
  | .insultsRidiculeOrNameCalling subject conduct =>
      subject = complainant ∧ conduct
  | .threatsToCauseEmotionalPain subject threat =>
      subject = complainant ∧ threat
  | .obsessivePossessivenessOrJealousy subject conduct seriousInvasion =>
      subject = complainant ∧ conduct ∧ seriousInvasion
  | .wilfulPropertyDamageInCloseVicinity subject damage vicinityOf =>
      subject = complainant ∧ damage ∧ vicinityOf = complainant
  | .harmOrThreatToAnimal subject harmOrThreat welfareAffects =>
      subject = complainant ∧ harmOrThreat ∧ welfareAffects = complainant
  | .nonConsensualDisclosureOfPrivateInformation subject disclosure noConsent privateInformation =>
      subject = complainant ∧ disclosure ∧ noConsent ∧ privateInformation
  | .threatAgainstAnotherPersonOrTheirProperty subject threat specifiedTarget =>
      subject = complainant ∧ threat ∧ specifiedTarget
  | .threatOfSuicideOrSelfHarm subject threat =>
      subject = complainant ∧ threat

/-- Emotional/verbal/psychological abuse is tied to mental or psychological
harm. An optional statutory illustration can qualify and support the
characterisation, but is never a mandatory gateway: the statutory list is
introduced by "including". -/
structure EmotionalAbuseFacts where
  complainantIdentity : Person
  degradingManipulatingThreateningOffensiveIntimidatingOrHumiliatingConduct : Prop
  causesMentalOrPsychologicalHarm : Prop
  illustrativeEvidence : Option EmotionalAbuseIllustration := none

def EmotionalAbuseQualifies (f : EmotionalAbuseFacts) : Prop :=
  f.degradingManipulatingThreateningOffensiveIntimidatingOrHumiliatingConduct ∧
  f.causesMentalOrPsychologicalHarm ∧
  (match f.illustrativeEvidence with
   | none => True
   | some illustration => EmotionalAbuseIllustrationQualifies f.complainantIdentity illustration)

/-- Sexual abuse is defined by violation of sexual integrity, not by a criminal-offence prerequisite. -/
structure SexualAbuseFacts where
  abusesHumiliatesDegradesOrViolatesSexualIntegrity : Prop

/-- The statutory definition does not require the conduct to constitute a sexual offence. -/
def SexualAbuseQualifies (f : SexualAbuseFacts) : Prop :=
  f.abusesHumiliatesDegradesOrViolatesSexualIntegrity

structure PropertyDamageFacts where
  wilfulDamageDestructionOrThreat : Prop
  propertyBelongsToIsPossessedOrControlledByComplainantOrVestedInterest : Prop

def PropertyDamageQualifies (f : PropertyDamageFacts) : Prop :=
  f.wilfulDamageDestructionOrThreat ∧
  f.propertyBelongsToIsPossessedOrControlledByComplainantOrVestedInterest

/-- The coercive-behaviour definition contains two disjunctive routes.
The route constructor keeps the direction of compulsion joined to its own
lawful-right condition, preventing the two limbs from being cross-matched. -/
inductive CoerciveBehaviourRoute
  | forcedAbstention (compelledOrForced : Prop)
      (complainantHasLawfulRightToDoConduct : Prop)
  | forcedAction (compelledOrForced : Prop)
      (complainantHasLawfulRightToAbstainFromConduct : Prop)

structure CoerciveBehaviourFacts where
  route : CoerciveBehaviourRoute

def CoerciveBehaviourQualifies (f : CoerciveBehaviourFacts) : Prop :=
  match f.route with
  | .forcedAbstention compelled lawfulRight =>
      compelled ∧ lawfulRight
  | .forcedAction compelled lawfulRight =>
      compelled ∧ lawfulRight

theorem coercive_behaviour_first_statutory_alternative
    (p q : Prop) (hp : p) (hq : q) :
    CoerciveBehaviourQualifies
      { route := .forcedAbstention p q } :=
  ⟨hp, hq⟩

theorem coercive_behaviour_second_statutory_alternative
    (p q : Prop) (hp : p) (hq : q) :
    CoerciveBehaviourQualifies
      { route := .forcedAction p q } :=
  ⟨hp, hq⟩

/-- The four controlling-behaviour examples are inclusive, not an exhaustive
closed list. The outcome condition is disjunctive: dependence OR subservience.
A listed mechanism may be recorded, but is not a separate gateway. -/
structure ControllingBehaviourFacts where
  makesComplainantDependentOnRespondent : Prop
  makesComplainantSubservientToRespondent : Prop
  mechanisms : List ControllingBehaviourMechanism := []

def ControllingBehaviourQualifies (f : ControllingBehaviourFacts) : Prop :=
  f.makesComplainantDependentOnRespondent ∨
    f.makesComplainantSubservientToRespondent

theorem controlling_behaviour_can_qualify_without_listed_example
    (f : ControllingBehaviourFacts)
    (hEffect : f.makesComplainantDependentOnRespondent) :
    ControllingBehaviourQualifies f :=
  Or.inl hEffect

structure ChildExposureFacts where
  childIdentity : Person
  childAgeInYears : Nat
  intentional : Prop
  childSeesDomesticViolence : Prop
  childHearsDomesticViolence : Prop
  childExperiencesEffectsOfDomesticViolence : Prop

def ChildExposureQualifies (f : ChildExposureFacts) : Prop :=
  IsChild f.childAgeInYears ∧
  f.intentional ∧
  (f.childSeesDomesticViolence ∨ f.childHearsDomesticViolence ∨
    f.childExperiencesEffectsOfDomesticViolence)

inductive UnauthorisedEntryPlace
  | separatePermanentOrTemporaryResidence
  | workplaceNotShared
  | placeOfStudyNotShared
  deriving DecidableEq, Repr

structure UnauthorisedEntryFacts where
  withoutConsent : Prop
  partiesDoNotShareRelevantResidenceWorkplaceOrStudyPlace : Prop
  place : UnauthorisedEntryPlace

def UnauthorisedEntryQualifies (f : UnauthorisedEntryFacts) : Prop :=
  f.withoutConsent ∧ f.partiesDoNotShareRelevantResidenceWorkplaceOrStudyPlace

/-- Older Persons Act s 30(2): the incorporated abuse test is expressed
as conduct or omission in a relationship of expected trust, causing or
likely to cause harm or distress. -/
structure OlderPersonsActAbuseFacts where
  conductOrLackOfAppropriateAction : Prop
  relationshipWhereTrustIsExpected : Prop
  causesHarmOrDistress : Prop
  likelyToCauseHarmOrDistress : Prop

def OlderPersonsActAbuseQualifies (f : OlderPersonsActAbuseFacts) : Prop :=
  f.conductOrLackOfAppropriateAction ∧
  f.relationshipWhereTrustIsExpected ∧
  (f.causesHarmOrDistress ∨ f.likelyToCauseHarmOrDistress)

/-- The DVA elder-abuse form incorporates the Older Persons Act's current
older-person threshold and s 30(2) abuse definition, and separately requires
the abuse to occur within a domestic relationship. -/
structure ElderAbuseFacts where
  olderPersonIdentity : Person
  olderPersonCategory : OlderPersonStatutoryCategory
  olderPersonAgeInYears : Nat
  abuseFacts : OlderPersonsActAbuseFacts
  occursWithinDomesticRelationship : Prop

def ElderAbuseQualifies (f : ElderAbuseFacts) : Prop :=
  olderPersonAgeDetermination f.olderPersonCategory f.olderPersonAgeInYears =
      some true ∧
    OlderPersonsActAbuseQualifies f.abuseFacts ∧
    f.occursWithinDomesticRelationship

inductive SexualHarassmentConductKind
  | behaviour
  | suggestion
  | gesture
  | remark
  | communicationSentOrDelivered
  | electronicCommunicationDisclosed
  deriving DecidableEq, Repr

inductive SexualHarassmentExpressionMode
  | explicit
  | implicit
  deriving DecidableEq, Repr

inductive SexualHarassmentContentNature
  | sexualNature
  | regardingComplainantSexualOrientationGenderOrGenderExpression
  | regardingRelatedPersonSexualOrientationGenderOrGenderExpression
  deriving DecidableEq, Repr

structure SexualHarassmentFacts where
  mechanism : SexualHarassmentMechanism
  respondentIdentity : Person
  complainantIdentity : Person
  sexualAttentionOccurred : Prop := False
  unwelcomeConductOccurred : Prop := False
  respondentKnowsOrOughtToKnowUnwelcome : Prop := False
  conductKind : Option SexualHarassmentConductKind := none
  expressionMode : Option SexualHarassmentExpressionMode := none
  contentNature : Option SexualHarassmentContentNature := none
  relatedPersonEvidence : Option RelatedPersonDefinitionEvidence := none
  conductOffendsIntimidatesOrHumiliatesComplainant : Prop := False
  promiseOfRewardIfComplainantCompliesWithSexuallyOrientedRequest : Prop := False
  sexuallyOrientedRequest : Prop := False
  threatOfReprisalForRefusalMadeToComplainant : Prop := False
  actualReprisalForRefusalAgainstComplainant : Prop := False
  refusalToComplyWithSexuallyOrientedRequest : Prop := False

def SexualHarassmentQualifies (f : SexualHarassmentFacts) : Prop :=
  match f.mechanism with
  | .unwelcomeSexualAttention =>
      f.sexualAttentionOccurred ∧
      f.respondentKnowsOrOughtToKnowUnwelcome
  | .unwelcomeSexualConductOrCommunication =>
      f.unwelcomeConductOccurred ∧
      f.conductKind.isSome ∧
      f.expressionMode.isSome ∧
      (match f.contentNature with
       | some .regardingRelatedPersonSexualOrientationGenderOrGenderExpression =>
           ∃ evidence, f.relatedPersonEvidence = some evidence ∧
             evidence.complainant = f.complainantIdentity ∧
             IsRelatedPersonByStatutoryDefinition evidence
       | some _ => f.relatedPersonEvidence = none
       | none => False) ∧
      f.conductOffendsIntimidatesOrHumiliatesComplainant
  | .promiseOfRewardForSexualCompliance =>
      f.promiseOfRewardIfComplainantCompliesWithSexuallyOrientedRequest ∧
      f.sexuallyOrientedRequest
  | .threatOrReprisalForRefusal =>
      (f.threatOfReprisalForRefusalMadeToComplainant ∨
        f.actualReprisalForRefusalAgainstComplainant) ∧
      f.sexuallyOrientedRequest ∧
      f.refusalToComplyWithSexuallyOrientedRequest

/-! ## Section 1: composition of defined violence forms into the umbrella definition -/

/-- Source-grounded evidence for each of the sixteen constituent forms in
the section 1(1) definition of domestic violence. Each constructor carries
the dedicated facts used to qualify that form. -/
inductive DomesticViolenceFormEvidence
  | physicalAbuse (facts : PhysicalAbuseFacts)
  | sexualAbuse (facts : SexualAbuseFacts)
  | emotionalAbuse (facts : EmotionalAbuseFacts)
  | economicAbuse (facts : EconomicAbuseFacts)
  | intimidation (facts : IntimidationFacts)
  | harassment (facts : HarassmentFacts)
  | sexualHarassment (facts : SexualHarassmentFacts)
  | relatedPersonAbuse (facts : RelatedPersonAbuseFacts)
  | spiritualAbuse (facts : SpiritualAbuseFacts)
  | damageToProperty (facts : PropertyDamageFacts)
  | elderAbuse (facts : ElderAbuseFacts)
  | coerciveBehaviour (facts : CoerciveBehaviourFacts)
  | controllingBehaviour (facts : ControllingBehaviourFacts)
  | exposeChild (facts : ChildExposureFacts)
  | unauthorisedEntry (facts : UnauthorisedEntryFacts)
  | residualConduct (facts : ResidualConductFacts)

def DomesticViolenceFormEvidence.form : DomesticViolenceFormEvidence → ViolenceForm
  | .physicalAbuse _ => .physicalAbuse
  | .sexualAbuse _ => .sexualAbuse
  | .emotionalAbuse _ => .emotionalVerbalPsychologicalAbuse
  | .economicAbuse _ => .economicAbuse
  | .intimidation _ => .intimidation
  | .harassment _ => .harassment
  | .sexualHarassment _ => .sexualHarassment
  | .relatedPersonAbuse _ => .relatedPersonAbuse
  | .spiritualAbuse _ => .spiritualAbuse
  | .damageToProperty _ => .damageToProperty
  | .elderAbuse _ => .elderAbuse
  | .coerciveBehaviour _ => .coerciveBehaviour
  | .controllingBehaviour _ => .controllingBehaviour
  | .exposeChild _ => .exposingChildToDomesticViolence
  | .unauthorisedEntry _ => .unauthorisedEntry
  | .residualConduct _ => .residualConduct

def DomesticViolenceFormEvidence.qualifies : DomesticViolenceFormEvidence → Prop
  | .physicalAbuse facts => PhysicalAbuseQualifies facts
  | .sexualAbuse facts => SexualAbuseQualifies facts
  | .emotionalAbuse facts => EmotionalAbuseQualifies facts
  | .economicAbuse facts => EconomicAbuseQualifies facts
  | .intimidation facts => IntimidationQualifies facts
  | .harassment facts => HarassmentQualifies facts
  | .sexualHarassment facts => SexualHarassmentQualifies facts
  | .relatedPersonAbuse facts => RelatedPersonAbuseQualifies facts
  | .spiritualAbuse facts => SpiritualAbuseQualifies facts
  | .damageToProperty facts => PropertyDamageQualifies facts
  | .elderAbuse facts => ElderAbuseQualifies facts
  | .coerciveBehaviour facts => CoerciveBehaviourQualifies facts
  | .controllingBehaviour facts => ControllingBehaviourQualifies facts
  | .exposeChild facts => ChildExposureQualifies facts
  | .unauthorisedEntry facts => UnauthorisedEntryQualifies facts
  | .residualConduct facts => ResidualConductQualifies facts

/-- The section 1 list is disjunctive: each listed form is governed by
its own constituent definition. The harm/reasonable-belief qualification
belongs to residual paragraph (j) and is already represented inside
ResidualConductQualifies; it is not a further threshold for paragraphs (a)-(i).
The selected form must match the incident classification. -/
structure DomesticViolenceDefinitionFacts where
  classification : DomesticViolenceAct
  formEvidence : DomesticViolenceFormEvidence

def DomesticViolenceFormEvidence.targetMatches
    (e : DomesticViolenceFormEvidence) (target : Person) : Prop :=
  match e with
  | .physicalAbuse facts => facts.complainantIdentity = target
  | .elderAbuse facts => facts.olderPersonIdentity = target
  | .exposeChild facts => facts.childIdentity = target
  | .sexualHarassment facts => facts.complainantIdentity = target
  | .spiritualAbuse facts => facts.complainantIdentity = target
  | .economicAbuse facts => facts.complainantIdentity = target
  | _ => True

def DomesticViolenceFormEvidence.actorMatches
    (e : DomesticViolenceFormEvidence) (actor : Person) : Prop :=
  match e with
  | .sexualHarassment facts => facts.respondentIdentity = actor
  | .spiritualAbuse facts => facts.respondentIdentity = actor
  | _ => True

def DomesticViolenceDefinitionQualifies
    (f : DomesticViolenceDefinitionFacts) : Prop :=
  f.classification.form = f.formEvidence.form ∧
  f.formEvidence.qualifies ∧
  f.formEvidence.targetMatches f.classification.target ∧
  f.formEvidence.actorMatches f.classification.actor

theorem domestic_violence_form_evidence_is_listed
    (e : DomesticViolenceFormEvidence) :
    e.form ∈ violenceForms := by
  cases e <;> simp [DomesticViolenceFormEvidence.form, violenceForms]

theorem domestic_violence_definition_requires_form_match_and_constituent_qualification
    (f : DomesticViolenceDefinitionFacts)
    (h : DomesticViolenceDefinitionQualifies f) :
    f.classification.form = f.formEvidence.form ∧
    f.formEvidence.qualifies ∧
    f.formEvidence.targetMatches f.classification.target ∧
    f.formEvidence.actorMatches f.classification.actor := h

theorem child_iff_under_eighteen (age : Nat) :
    IsChild age ↔ age < 18 := Iff.rfl

theorem residual_conduct_requires_harm_threshold (f : ResidualConductFacts)
    (h : ResidualConductQualifies f) : f.harmOrReasonableBeliefOfHarm := h.2.2

theorem intimidation_requires_compulsion_intent (f : IntimidationFacts)
    (h : IntimidationQualifies f) : f.intentToCompelLawfulActOrAbstention := h.2

theorem related_person_abuse_requires_complainant_harm_link
    (f : RelatedPersonAbuseFacts) (h : RelatedPersonAbuseQualifies f) :
    f.capableInCircumstancesOfHarmingComplainant := h.2.1

theorem related_person_abuse_requires_defined_related_person
    (f : RelatedPersonAbuseFacts) (h : RelatedPersonAbuseQualifies f) :
    f.relatedPersonEvidence.complainant = f.complainantIdentity ∧
      IsRelatedPersonByStatutoryDefinition f.relatedPersonEvidence :=
  ⟨h.2.2.1, h.2.2.2⟩

end DomesticViolenceAct


namespace DomesticViolenceAct


/-! ## Section 1(1): evidence-backed third-party outsider status

The third-party actor definition requires that the actor is not and has not
been in a domestic relationship with the complainant. This is not inferred
from a missing positive relationship record: the six statutory routes are
each expressly checked for the same actor/complainant pair. -/

/-- Route-complete negative evidence for the third-party actor outsider
condition. The identity pair is actor first, complainant second. Each field
records the absence of the corresponding current or former relationship. -/
structure DomesticRelationshipOutsiderEvidence where
  actorIdentity : Person
  complainantIdentity : Person
  noMarriageOrCivilUnionRelationship : Prop
  noMaritalNatureCohabitation : Prop
  noParenthoodOrParentalResponsibilityRelationship : Prop
  noFamilyConsanguinityAffinityOrAdoptionRelationship : Prop
  noEngagementDatingCustomaryOrIntimateRelationship : Prop
  noCourtAssessedCloseRelationshipWithSharedResidence : Prop

/-- All six statutory routes must be excluded; omission of a route cannot
silently establish outsider status. -/
def DomesticRelationshipOutsiderEstablished
    (e : DomesticRelationshipOutsiderEvidence) : Prop :=
  e.noMarriageOrCivilUnionRelationship ∧
  e.noMaritalNatureCohabitation ∧
  e.noParenthoodOrParentalResponsibilityRelationship ∧
  e.noFamilyConsanguinityAffinityOrAdoptionRelationship ∧
  e.noEngagementDatingCustomaryOrIntimateRelationship ∧
  e.noCourtAssessedCloseRelationshipWithSharedResidence

/-- The definition-level assessment is linked to route-complete evidence
for the exact actor and complainant. Existing respondent-attribution and
conduct alternatives remain untouched. -/
structure ThirdPartyActorOutsiderDefinitionLink where
  actorAssessment : ThirdPartyActorDefinitionAssessment
  complainantIdentity : Person
  outsiderEvidence : DomesticRelationshipOutsiderEvidence

def ThirdPartyActorOutsiderDefinitionLinked
    (link : ThirdPartyActorOutsiderDefinitionLink) : Prop :=
  link.outsiderEvidence.actorIdentity = link.actorAssessment.actor ∧
  link.outsiderEvidence.complainantIdentity = link.complainantIdentity ∧
  link.actorAssessment.Qualifies ∧
  DomesticRelationshipOutsiderEstablished link.outsiderEvidence


/-- The attribution model is likewise tied to the same actor/complainant
pair; conspiracy/procurement/use and commission/aiding remain disjunctions
inside RespondentAttributed. -/
structure ThirdPartyAttributionOutsiderLink where
  attribution : ThirdPartyAttribution
  complainantIdentity : Person
  outsiderEvidence : DomesticRelationshipOutsiderEvidence

def ThirdPartyAttributionOutsiderLinked
    (link : ThirdPartyAttributionOutsiderLink) : Prop :=
  link.outsiderEvidence.actorIdentity = link.attribution.actor ∧
  link.outsiderEvidence.complainantIdentity = link.complainantIdentity ∧
  RespondentAttributed link.attribution ∧
  DomesticRelationshipOutsiderEstablished link.outsiderEvidence


/-! ## Section 1(2)(a): preserved Protection from Harassment Act remedy

The preserved remedy is tied to the defined third-party actor and to the
same respondent/actor/complainant attribution record. The Protection from
Harassment Act merits test remains an explicit external-law input. -/

structure Section1ThirdPartyHarassmentRemedyFacts where
  complainant : Person
  thirdPartyActor : Person
  actorDefinitionLink : ThirdPartyActorOutsiderDefinitionLink
  respondentDefinitionLink : RespondentDefinitionProtectionOrderLink
  attributionLink : ThirdPartyAttributionOutsiderLink
  conductWouldBeDomesticViolenceIfCommittedByRespondent : Prop
  conductConstitutesHarassmentUnderProtectionFromHarassmentAct : Prop

def Section1ThirdPartyActorAttributionLinked
    (f : Section1ThirdPartyHarassmentRemedyFacts) : Prop :=
  RespondentDefinitionProtectionOrderLinked f.respondentDefinitionLink ∧
  f.respondentDefinitionLink.protectionOrder.complainant = f.complainant ∧
  f.respondentDefinitionLink.relationshipLink.assessment.usedOrAllegedlyUsedThirdPartyActor ∧
  ThirdPartyAttributionOutsiderLinked f.attributionLink ∧
  f.attributionLink.attribution.respondent =
    f.respondentDefinitionLink.relationshipLink.assessment.person ∧
  f.attributionLink.attribution.actor = f.thirdPartyActor ∧
  f.attributionLink.complainantIdentity = f.complainant ∧
  f.attributionLink.outsiderEvidence =
    f.actorDefinitionLink.outsiderEvidence ∧
  f.attributionLink.attribution.actorIsOrWasInDomesticRelationshipWithComplainant =
    f.actorDefinitionLink.actorAssessment.isOrWasInDomesticRelationshipWithComplainant ∧
  (f.attributionLink.attribution.conspiredWithRespondent ∨
    f.attributionLink.attribution.procuredByRespondent ∨
    f.attributionLink.attribution.usedByRespondent) =
      f.actorDefinitionLink.actorAssessment.conspiredOrProcuredOrUsedByRespondent ∧
  (f.attributionLink.attribution.committedOrAllegedlyCommitted ∨
    f.attributionLink.attribution.aidedOrAllegedlyAided) =
      f.actorDefinitionLink.actorAssessment.committedOrAllegedlyCommittedOrAidedAct

def Section1ThirdPartyHarassmentRemedyAvailable
    (f : Section1ThirdPartyHarassmentRemedyFacts) : Prop :=
  ThirdPartyActorOutsiderDefinitionLinked f.actorDefinitionLink ∧
  f.actorDefinitionLink.complainantIdentity = f.complainant ∧
  f.actorDefinitionLink.actorAssessment.actor = f.thirdPartyActor ∧
  Section1ThirdPartyActorAttributionLinked f ∧
  f.conductWouldBeDomesticViolenceIfCommittedByRespondent ∧
  f.conductConstitutesHarassmentUnderProtectionFromHarassmentAct

theorem section1_2a_remedy_requires_qualifying_third_party_actor
    (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : Section1ThirdPartyHarassmentRemedyAvailable f) :
    ThirdPartyActorOutsiderDefinitionLinked f.actorDefinitionLink := h.1

theorem section1_2a_remedy_requires_same_complainant
    (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : Section1ThirdPartyHarassmentRemedyAvailable f) :
    f.actorDefinitionLink.complainantIdentity = f.complainant := h.2.1

theorem section1_2a_remedy_requires_same_third_party_actor
    (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : Section1ThirdPartyHarassmentRemedyAvailable f) :
    f.actorDefinitionLink.actorAssessment.actor = f.thirdPartyActor := h.2.2.1

theorem section1_2a_remedy_requires_identity_bound_respondent_attribution
    (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : Section1ThirdPartyHarassmentRemedyAvailable f) :
    Section1ThirdPartyActorAttributionLinked f := h.2.2.2.1

theorem section1_2a_remedy_requires_counterfactual_domestic_violence
    (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : Section1ThirdPartyHarassmentRemedyAvailable f) :
    f.conductWouldBeDomesticViolenceIfCommittedByRespondent := h.2.2.2.2.1

theorem section1_2a_remedy_requires_harassment_under_external_act
    (f : Section1ThirdPartyHarassmentRemedyFacts)
    (h : Section1ThirdPartyHarassmentRemedyAvailable f) :
    f.conductConstitutesHarassmentUnderProtectionFromHarassmentAct := h.2.2.2.2.2


/-- Section 1(2)(b): the concurrent route composes the actual qualifying
paragraph (a) remedy with the s 4 application for the same complainant. -/
structure Section1ConcurrentApplicationFacts where
  paragraphAApplication : Section1ThirdPartyHarassmentRemedyFacts
  section4ApplicationComplainant : Person
  section4ApplicationMade : Prop
  applicationsMadeSimultaneously : Prop

def Section1ConcurrentApplicationRouteAvailable
    (f : Section1ConcurrentApplicationFacts) : Prop :=
  Section1ThirdPartyHarassmentRemedyAvailable f.paragraphAApplication ∧
  f.section4ApplicationMade ∧
  f.applicationsMadeSimultaneously ∧
  f.section4ApplicationComplainant = f.paragraphAApplication.complainant

theorem section1_2b_concurrent_route_requires_paragraph_a_application
    (f : Section1ConcurrentApplicationFacts)
    (h : Section1ConcurrentApplicationRouteAvailable f) :
    Section1ThirdPartyHarassmentRemedyAvailable f.paragraphAApplication := h.1

theorem section1_2b_concurrent_route_requires_section4_application
    (f : Section1ConcurrentApplicationFacts)
    (h : Section1ConcurrentApplicationRouteAvailable f) :
    f.section4ApplicationMade := h.2.1

theorem section1_2b_concurrent_route_requires_simultaneity
    (f : Section1ConcurrentApplicationFacts)
    (h : Section1ConcurrentApplicationRouteAvailable f) :
    f.applicationsMadeSimultaneously := h.2.2.1

theorem section1_2b_concurrent_route_requires_same_complainant
    (f : Section1ConcurrentApplicationFacts)
    (h : Section1ConcurrentApplicationRouteAvailable f) :
    f.section4ApplicationComplainant = f.paragraphAApplication.complainant :=
  h.2.2.2

theorem third_party_outsider_link_requires_all_six_routes
    (e : DomesticRelationshipOutsiderEvidence)
    (h : DomesticRelationshipOutsiderEstablished e) :
    e.noMarriageOrCivilUnionRelationship ∧
    e.noMaritalNatureCohabitation ∧
    e.noParenthoodOrParentalResponsibilityRelationship ∧
    e.noFamilyConsanguinityAffinityOrAdoptionRelationship ∧
    e.noEngagementDatingCustomaryOrIntimateRelationship ∧
    e.noCourtAssessedCloseRelationshipWithSharedResidence := h


end DomesticViolenceAct


namespace DomesticViolenceAct

/-! ## Section 1: respondent use of a third-party actor — cross-definition join

The respondent definition's third-party-use limb and the third-party-actor
definition are separate statutory tests. This composition binds them to the
same respondent, complainant and actor, while retaining the independently
typed outsider-status evidence and respondent/actor involvement alternatives.
-/

/-- A respondent's reliance on a third-party actor is joined to the
third-party actor's own definition assessment. The respondent link retains
the evidence-backed domestic relationship; the attribution link retains the
actor's outsider status, respondent involvement and commission/aiding
alternatives. -/
structure RespondentThirdPartyAttributionLink where
  respondentRelationshipLink : RespondentDefinitionRelationshipLink
  attributionOutsiderLink : ThirdPartyAttributionOutsiderLink

/-- The composite route is available only where the respondent definition
selects the third-party-use limb and the linked attribution identifies that
same respondent and complainant. -/
def RespondentThirdPartyAttributionLinked
    (link : RespondentThirdPartyAttributionLink) : Prop :=
  RespondentDefinitionRelationshipLinked link.respondentRelationshipLink ∧
  link.respondentRelationshipLink.assessment.usedOrAllegedlyUsedThirdPartyActor ∧
  link.attributionOutsiderLink.attribution.respondent =
    link.respondentRelationshipLink.assessment.person ∧
  link.attributionOutsiderLink.complainantIdentity =
    link.respondentRelationshipLink.assessment.relationship.complainant ∧
  ThirdPartyAttributionOutsiderLinked link.attributionOutsiderLink

theorem respondent_third_party_attribution_requires_selected_use_limb
    (link : RespondentThirdPartyAttributionLink)
    (h : RespondentThirdPartyAttributionLinked link) :
    link.respondentRelationshipLink.assessment.usedOrAllegedlyUsedThirdPartyActor :=
  h.2.1

theorem respondent_third_party_attribution_requires_same_respondent
    (link : RespondentThirdPartyAttributionLink)
    (h : RespondentThirdPartyAttributionLinked link) :
    link.attributionOutsiderLink.attribution.respondent =
      link.respondentRelationshipLink.assessment.person :=
  h.2.2.1

theorem respondent_third_party_attribution_requires_same_complainant
    (link : RespondentThirdPartyAttributionLink)
    (h : RespondentThirdPartyAttributionLinked link) :
    link.attributionOutsiderLink.complainantIdentity =
      link.respondentRelationshipLink.assessment.relationship.complainant :=
  h.2.2.2.1

theorem respondent_third_party_attribution_rejects_wrong_respondent
    (link : RespondentThirdPartyAttributionLink)
    (hMismatch :
      link.attributionOutsiderLink.attribution.respondent ≠
        link.respondentRelationshipLink.assessment.person) :
    ¬ RespondentThirdPartyAttributionLinked link := by
  intro h
  exact hMismatch h.2.2.1

theorem respondent_third_party_attribution_rejects_wrong_complainant
    (link : RespondentThirdPartyAttributionLink)
    (hMismatch :
      link.attributionOutsiderLink.complainantIdentity ≠
        link.respondentRelationshipLink.assessment.relationship.complainant) :
    ¬ RespondentThirdPartyAttributionLinked link := by
  intro h
  exact hMismatch h.2.2.2.1

end DomesticViolenceAct
