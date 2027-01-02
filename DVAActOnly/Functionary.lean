import DVAActOnly.Definitions
import DVAActOnly.Educator
import DVAActOnly.CareGiver
import DVAActOnly.HealthCarePersonnel
import DVAActOnly.MedicalPractitioner
import DVAActOnly.PublicHealthEstablishmentOfficial
import DVAActOnly.Section18BDirectives

namespace DomesticViolenceAct

/-!
# DVA section 1(1): functionary

Source-unit IDs: `DVA:s1-def:L354:functionary`,
`DVA:s-1:L356:a`, and `DVA:s-1:L359:b`.

This is the DVA's seven-route definition. External professional or
institutional classifications remain opaque predicates. The DVA's own
educator definition and section 2A(1) designation route are reused directly.
For health care personnel, both the referenced external definition and the
DVA section 18B directive-designation condition are retained.
-/

inductive DVASection1FunctionaryRoute
  | medicalPractitioner
  | healthCarePersonnel
  | socialWorker
  | publicHealthEstablishmentOfficial
  | educator
  | careGiver
  | additionalPersonDesignatedUnderSection2A1
  deriving DecidableEq, Repr

def dvaSection1FunctionaryRoutes : List DVASection1FunctionaryRoute :=
  [ .medicalPractitioner, .healthCarePersonnel, .socialWorker
  , .publicHealthEstablishmentOfficial, .educator, .careGiver
  , .additionalPersonDesignatedUnderSection2A1 ]

theorem dva_s1_functionary_has_seven_routes :
    dvaSection1FunctionaryRoutes.length = 7 := by decide

structure DVASection1FunctionaryDetailedEvidence where
  personIdentity : Nat
  route : DVASection1FunctionaryRoute
  medicalPractitionerEvidence : Option DVASection1MedicalPractitionerFacts
  healthCarePersonnelEvidence : Option DVASection1HealthCarePersonnelFacts
  socialWorkerEvidence : Option DVASection1SocialWorkerFacts
  publicHealthEstablishmentOfficialEvidence : Option DVASection1PublicHealthEstablishmentOfficialFacts
  educatorEvidence : Option DVASection1EducatorFacts
  careGiverEvidence : Option DVASection1CareGiverFacts
  section2A1Designation : Option DVASection2A1DesignationFacts

def DVASection1FunctionaryDetailedQualifies
    (f : DVASection1FunctionaryDetailedEvidence) : Prop :=
  match f.route with
  | .medicalPractitioner =>
      ∃ evidence, f.medicalPractitionerEvidence = some evidence ∧
        evidence.personIdentity = f.personIdentity ∧
        DVASection1MedicalPractitionerQualifies evidence
  | .healthCarePersonnel =>
      ∃ evidence, f.healthCarePersonnelEvidence = some evidence ∧
        evidence.personIdentity = f.personIdentity ∧
        DVASection1HealthCarePersonnelQualifies evidence
  | .socialWorker =>
      ∃ evidence, f.socialWorkerEvidence = some evidence ∧
        evidence.personIdentity = f.personIdentity ∧
        DVASection1SocialWorkerQualifies evidence
  | .publicHealthEstablishmentOfficial =>
      ∃ evidence, f.publicHealthEstablishmentOfficialEvidence = some evidence ∧
        evidence.personIdentity = f.personIdentity ∧
        DVASection1PublicHealthEstablishmentOfficialQualifies evidence
  | .educator =>
      ∃ educator, f.educatorEvidence = some educator ∧
        educator.personIdentity = f.personIdentity ∧
        DVASection1EducatorQualifies educator
  | .careGiver =>
      ∃ evidence, f.careGiverEvidence = some evidence ∧
        evidence.personIdentity = f.personIdentity ∧
        DVASection1CareGiverQualifies evidence
  | .additionalPersonDesignatedUnderSection2A1 =>
      ∃ designation, f.section2A1Designation = some designation ∧
        designation.designatedPersonIdentity = f.personIdentity ∧
        DVASection2A1DesignationValid designation

theorem dva_s1_functionary_social_worker_requires_same_person
    (f : DVASection1FunctionaryDetailedEvidence)
    (hRoute : f.route = .socialWorker)
    (h : DVASection1FunctionaryDetailedQualifies f) :
    ∃ evidence, f.socialWorkerEvidence = some evidence ∧
      evidence.personIdentity = f.personIdentity ∧
      DVASection1SocialWorkerQualifies evidence := by
  simpa [DVASection1FunctionaryDetailedQualifies,hRoute] using h

example : DVASection1FunctionaryDetailedQualifies
    { personIdentity := 77
      route := .socialWorker
      medicalPractitionerEvidence := none
      healthCarePersonnelEvidence := none
      socialWorkerEvidence := some {
        personIdentity := 77
        qualifiesUnderReferencedDefinition := True }
      publicHealthEstablishmentOfficialEvidence := none
      educatorEvidence := none
      careGiverEvidence := none
      section2A1Designation := none } := by
  simp [DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies]

example : ¬ DVASection1FunctionaryDetailedQualifies
    { personIdentity := 77
      route := .socialWorker
      medicalPractitionerEvidence := none
      healthCarePersonnelEvidence := none
      socialWorkerEvidence := some {
        personIdentity := 78
        qualifiesUnderReferencedDefinition := True }
      publicHealthEstablishmentOfficialEvidence := none
      educatorEvidence := none
      careGiverEvidence := none
      section2A1Designation := none } := by
  simp [DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies]

example : ¬ DVASection1FunctionaryDetailedQualifies
    { personIdentity := 77
      route := .socialWorker
      medicalPractitionerEvidence := none
      healthCarePersonnelEvidence := none
      socialWorkerEvidence := some {
        personIdentity := 77
        qualifiesUnderReferencedDefinition := False }
      publicHealthEstablishmentOfficialEvidence := none
      educatorEvidence := none
      careGiverEvidence := none
      section2A1Designation := none } := by
  simp [DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies]

theorem dva_s1_functionary_health_care_personnel_requires_both_DVA_conditions
    (f : DVASection1FunctionaryDetailedEvidence)
    (hRoute : f.route = .healthCarePersonnel)
    (h : DVASection1FunctionaryDetailedQualifies f) :
    ∃ evidence, f.healthCarePersonnelEvidence = some evidence ∧
      evidence.personIdentity = f.personIdentity ∧
      DVASection1HealthCarePersonnelQualifies evidence := by
  simpa [DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,hRoute] using h

theorem dva_s1_functionary_public_health_official_requires_office_and_employment
    (f : DVASection1FunctionaryDetailedEvidence)
    (hRoute : f.route = .publicHealthEstablishmentOfficial)
    (h : DVASection1FunctionaryDetailedQualifies f) :
    ∃ evidence,
      f.publicHealthEstablishmentOfficialEvidence = some evidence ∧
      evidence.personIdentity = f.personIdentity ∧
      evidence.employedByPublicHealthEstablishmentUnderReferencedDefinition ∧
      evidence.belongsToCategoryOrClassDesignatedByDirectorGeneralHealthAsFunctionaryUnderDVASection18BDirective := by
  simpa [DVASection1FunctionaryDetailedQualifies,hRoute] using h

theorem dva_s1_functionary_educator_uses_DVA_educator_definition
    (f : DVASection1FunctionaryDetailedEvidence)
    (hRoute : f.route = .educator)
    (h : DVASection1FunctionaryDetailedQualifies f) :
    ∃ educator, f.educatorEvidence = some educator ∧
      educator.personIdentity = f.personIdentity ∧
      DVASection1EducatorQualifies educator := by
  simpa [DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,hRoute] using h

theorem dva_s1_functionary_care_giver_uses_DVA_care_giver_definition
    (f : DVASection1FunctionaryDetailedEvidence)
    (hRoute : f.route = .careGiver)
    (h : DVASection1FunctionaryDetailedQualifies f) :
    ∃ evidence, f.careGiverEvidence = some evidence ∧
      evidence.personIdentity = f.personIdentity ∧
      DVASection1CareGiverQualifies evidence := by
  simpa [DVASection1FunctionaryDetailedQualifies,hRoute] using h

theorem dva_s1_functionary_designated_route_uses_DVA_s2A1
    (f : DVASection1FunctionaryDetailedEvidence)
    (hRoute : f.route = .additionalPersonDesignatedUnderSection2A1)
    (h : DVASection1FunctionaryDetailedQualifies f) :
    ∃ designation, f.section2A1Designation = some designation ∧
      designation.designatedPersonIdentity = f.personIdentity ∧
      DVASection2A1DesignationValid designation := by
  simpa [DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,hRoute] using h

private def functionaryFixture
    (route : DVASection1FunctionaryRoute)
    (medical health healthDesignated socialWorker official employed careGiver : Prop) :
    DVASection1FunctionaryDetailedEvidence :=
  { personIdentity := 77
    route := route
    medicalPractitionerEvidence := some {
      personIdentity := 77
      registeredAsMedicalPractitionerUnderReferencedAct := medical }
    healthCarePersonnelEvidence := some {
      personIdentity := 77
      qualifiesUnderReferencedDefinition := health
      belongsToCategoryOrClassDesignatedAsFunctionaryUnderDVASection18BDirective := healthDesignated }
    socialWorkerEvidence := some {
      personIdentity := 77
      qualifiesUnderReferencedDefinition := socialWorker }
    publicHealthEstablishmentOfficialEvidence := some {
      personIdentity := 77
      employedByPublicHealthEstablishmentUnderReferencedDefinition := employed
      belongsToCategoryOrClassDesignatedByDirectorGeneralHealthAsFunctionaryUnderDVASection18BDirective := official }
    educatorEvidence := none
    careGiverEvidence := some {
      personIdentity := 77
      personAgeInYears := 30
      careRecipientIdentity := 78
      careRecipientFacts := {
        personIdentity := 78
        statusEvidence := { personIdentity := 78, statusEvidence := .child 12 } }
      takesResponsibilityForMeetingDailyNeeds := careGiver
      isInSubstantialContact := False }
    section2A1Designation := none }

example : DVASection1FunctionaryDetailedQualifies
    (functionaryFixture .medicalPractitioner True False False False False False False) := by
  simp [functionaryFixture,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,DVASection1HealthCarePersonnelQualifies,DVASection1PublicHealthEstablishmentOfficialQualifies,DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection1FunctionaryDetailedQualifies
    (functionaryFixture .healthCarePersonnel False True True False False False False) := by
  simp [functionaryFixture,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,DVASection1HealthCarePersonnelQualifies,DVASection1PublicHealthEstablishmentOfficialQualifies,DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection1FunctionaryDetailedQualifies
    (functionaryFixture .healthCarePersonnel False True False False False False False) := by
  simp [functionaryFixture,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,DVASection1HealthCarePersonnelQualifies,DVASection1PublicHealthEstablishmentOfficialQualifies,DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection1FunctionaryDetailedQualifies
    (functionaryFixture .socialWorker False False False True False False False) := by
  simp [functionaryFixture,DVASection1FunctionaryDetailedQualifies,DVASection1SocialWorkerQualifies,DVASection1MedicalPractitionerQualifies,DVASection1HealthCarePersonnelQualifies,DVASection1PublicHealthEstablishmentOfficialQualifies,DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection1FunctionaryDetailedQualifies
    (functionaryFixture .publicHealthEstablishmentOfficial False False False False True True False) := by
  simp [functionaryFixture,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,DVASection1HealthCarePersonnelQualifies,DVASection1PublicHealthEstablishmentOfficialQualifies,DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection1FunctionaryDetailedQualifies
    (functionaryFixture .publicHealthEstablishmentOfficial False False False False True False False) := by
  simp [functionaryFixture,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,DVASection1HealthCarePersonnelQualifies,DVASection1PublicHealthEstablishmentOfficialQualifies,DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection1FunctionaryDetailedQualifies
    (functionaryFixture .careGiver False False False False False False True) := by
  simp [functionaryFixture,DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,DVASection1HealthCarePersonnelQualifies,DVASection1PublicHealthEstablishmentOfficialQualifies,DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,DVASection1ProtectedPersonFactsQualifies,DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection1FunctionaryDetailedQualifies
    { personIdentity := 77
      route := .additionalPersonDesignatedUnderSection2A1
      medicalPractitionerEvidence := none
      healthCarePersonnelEvidence := none
      socialWorkerEvidence := none
      publicHealthEstablishmentOfficialEvidence := none
      educatorEvidence := none
      careGiverEvidence := none
      section2A1Designation := some {
        designatedPersonIdentity := 77
        ministerDesignatesPersonOrCategory := True
        designationRoute := .personBelongingToClassOrCategory
        personBelongsToDesignatedClassOrCategory := True
        personEmployedByEntityWithinDesignatedClassOrCategory := False
        designationPublishedByNoticeInGazette := True } } := by
  simp [DVASection1FunctionaryDetailedQualifies,DVASection1MedicalPractitionerQualifies,
    DVASection2A1DesignationValid]

private def educatorFunctionaryFixture : DVASection1FunctionaryDetailedEvidence :=
  { personIdentity := 88
    route := .educator
    medicalPractitionerEvidence := none
    healthCarePersonnelEvidence := none
    socialWorkerEvidence := none
    publicHealthEstablishmentOfficialEvidence := none
    educatorEvidence := some {
      personIdentity := 88
      activity := .educates
      institution := .publicSchool
      schoolQualifiesUnderReferencedDefinition := True }
    careGiverEvidence := none
    section2A1Designation := none }

example : DVASection1FunctionaryDetailedQualifies educatorFunctionaryFixture := by
  simp [educatorFunctionaryFixture, DVASection1FunctionaryDetailedQualifies,
    DVASection1EducatorQualifies, DVASection1EducatorInstitutionQualifies]

example : ¬ DVASection1FunctionaryDetailedQualifies
    { educatorFunctionaryFixture with
      educatorEvidence := some {
        personIdentity := 89
        activity := .educates
        institution := .publicSchool
        schoolQualifiesUnderReferencedDefinition := True } } := by
  simp [educatorFunctionaryFixture, DVASection1FunctionaryDetailedQualifies,
    DVASection1EducatorQualifies, DVASection1EducatorInstitutionQualifies]

end DomesticViolenceAct
