import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1(1): educator

This module formalises the DVA's own activity and institutional categories.
The South African Schools Act, Further Education and Training Colleges Act
and Higher Education Act references are represented only as opaque
qualification inputs. No external statutory definition, institution test or
employment rule is imported.
-/

inductive DVASection1ProfessionalEducationalServiceKind
  | professionalTherapy
  | educationPsychologicalServices
  | otherProfessionalEducationalService
  deriving DecidableEq, Repr

inductive DVASection1EducatorActivity
  | teaches
  | educates
  | trainsOtherPersons
  | providesProfessionalEducationalServices
      (serviceKind : DVASection1ProfessionalEducationalServiceKind)
  deriving DecidableEq, Repr

inductive DVASection1EducatorInstitutionKind
  | publicSchool
  | independentSchool
  | publicCollege
  | privateCollege
  | publicFurtherEducationAndTrainingInstitution
  | privateFurtherEducationAndTrainingInstitution
  | publicHigherEducationInstitution
  | privateHigherEducationInstitution
  deriving DecidableEq, Repr

def dvaSection1EducatorActivities : List DVASection1EducatorActivity :=
  [ .teaches, .educates, .trainsOtherPersons
  , DVASection1EducatorActivity.providesProfessionalEducationalServices DVASection1ProfessionalEducationalServiceKind.professionalTherapy
  , DVASection1EducatorActivity.providesProfessionalEducationalServices DVASection1ProfessionalEducationalServiceKind.educationPsychologicalServices
  , DVASection1EducatorActivity.providesProfessionalEducationalServices DVASection1ProfessionalEducationalServiceKind.otherProfessionalEducationalService ]

def dvaSection1EducatorInstitutionKinds : List DVASection1EducatorInstitutionKind :=
  [ .publicSchool, .independentSchool, .publicCollege, .privateCollege
  , .publicFurtherEducationAndTrainingInstitution
  , .privateFurtherEducationAndTrainingInstitution
  , .publicHigherEducationInstitution, .privateHigherEducationInstitution ]

theorem dva_s1_educator_has_six_activity_variants :
    dvaSection1EducatorActivities.length = 6 := by decide

theorem dva_s1_educator_has_eight_institution_classes :
    dvaSection1EducatorInstitutionKinds.length = 8 := by decide

structure DVASection1EducatorFacts where
  personIdentity : Nat
  activity : DVASection1EducatorActivity
  institution : DVASection1EducatorInstitutionKind
  /-- Opaque DVA cross-reference: school status as defined by the named Act. -/
  schoolQualifiesUnderReferencedDefinition : Prop := False
  /-- Opaque DVA cross-reference: FET institution established, declared or
  registered under the named Act. -/
  furtherEducationInstitutionHasReferencedStatus : Prop := False
  /-- Opaque DVA cross-reference: higher education institution as defined by
  the named Act. -/
  higherEducationInstitutionQualifiesUnderReferencedDefinition : Prop := False
  /-- The DVA expressly includes a person appointed exclusively to perform
  extracurricular duties. This is recorded but is not an additional
  qualification gate or an alternative to the activity/institution wording. -/
  appointedExclusivelyToPerformExtracurricularDuties : Prop := False

def DVASection1EducatorInstitutionQualifies
    (f : DVASection1EducatorFacts) : Prop :=
  match f.institution with
  | .publicSchool | .independentSchool =>
      f.schoolQualifiesUnderReferencedDefinition
  | .publicCollege | .privateCollege => True
  | .publicFurtherEducationAndTrainingInstitution
  | .privateFurtherEducationAndTrainingInstitution =>
      f.furtherEducationInstitutionHasReferencedStatus
  | .publicHigherEducationInstitution | .privateHigherEducationInstitution =>
      f.higherEducationInstitutionQualifiesUnderReferencedDefinition

def DVASection1EducatorQualifies
    (f : DVASection1EducatorFacts) : Prop :=
  DVASection1EducatorInstitutionQualifies f

theorem dva_s1_educator_school_routes_retain_external_definition
    (f : DVASection1EducatorFacts)
    (hInstitution : f.institution = .publicSchool ∨
      f.institution = .independentSchool)
    (h : DVASection1EducatorQualifies f) :
    f.schoolQualifiesUnderReferencedDefinition := by
  rcases hInstitution with hPublic | hIndependent
  · simp [DVASection1EducatorQualifies,
      DVASection1EducatorInstitutionQualifies,hPublic] at h
    exact h
  · simp [DVASection1EducatorQualifies,
      DVASection1EducatorInstitutionQualifies,hIndependent] at h
    exact h

theorem dva_s1_educator_fet_routes_retain_external_status
    (f : DVASection1EducatorFacts)
    (hInstitution : f.institution =
      .publicFurtherEducationAndTrainingInstitution ∨
      f.institution = .privateFurtherEducationAndTrainingInstitution)
    (h : DVASection1EducatorQualifies f) :
    f.furtherEducationInstitutionHasReferencedStatus := by
  rcases hInstitution with hPublic | hPrivate
  · simp [DVASection1EducatorQualifies,
      DVASection1EducatorInstitutionQualifies,hPublic] at h
    exact h
  · simp [DVASection1EducatorQualifies,
      DVASection1EducatorInstitutionQualifies,hPrivate] at h
    exact h

theorem dva_s1_educator_higher_education_routes_retain_external_definition
    (f : DVASection1EducatorFacts)
    (hInstitution : f.institution =
      .publicHigherEducationInstitution ∨
      f.institution = .privateHigherEducationInstitution)
    (h : DVASection1EducatorQualifies f) :
    f.higherEducationInstitutionQualifiesUnderReferencedDefinition := by
  rcases hInstitution with hPublic | hPrivate
  · simp [DVASection1EducatorQualifies,
      DVASection1EducatorInstitutionQualifies,hPublic] at h
    exact h
  · simp [DVASection1EducatorQualifies,
      DVASection1EducatorInstitutionQualifies,hPrivate] at h
    exact h

example : DVASection1EducatorQualifies
    { personIdentity := 1
      activity := .teaches
      institution := .publicSchool
      schoolQualifiesUnderReferencedDefinition := True } := by
  simp [DVASection1EducatorQualifies,
    DVASection1EducatorInstitutionQualifies]

example : DVASection1EducatorQualifies
    { personIdentity := 2
      activity := .providesProfessionalEducationalServices .professionalTherapy
      institution := .publicCollege } := by
  simp [DVASection1EducatorQualifies,
    DVASection1EducatorInstitutionQualifies]

example : DVASection1EducatorQualifies
    { personIdentity := 3
      activity := .trainsOtherPersons
      institution := .privateFurtherEducationAndTrainingInstitution
      furtherEducationInstitutionHasReferencedStatus := True
      appointedExclusivelyToPerformExtracurricularDuties := True } := by
  simp [DVASection1EducatorQualifies,
    DVASection1EducatorInstitutionQualifies]

example : DVASection1EducatorQualifies
    { personIdentity := 4
      activity := .educates
      institution := .privateHigherEducationInstitution
      higherEducationInstitutionQualifiesUnderReferencedDefinition := True } := by
  simp [DVASection1EducatorQualifies,
    DVASection1EducatorInstitutionQualifies]

example : ¬ DVASection1EducatorQualifies
    { personIdentity := 5
      activity := .teaches
      institution := .independentSchool
      schoolQualifiesUnderReferencedDefinition := False } := by
  simp [DVASection1EducatorQualifies,
    DVASection1EducatorInstitutionQualifies]

example : ¬ DVASection1EducatorQualifies
    { personIdentity := 6
      activity := .trainsOtherPersons
      institution := .publicFurtherEducationAndTrainingInstitution
      furtherEducationInstitutionHasReferencedStatus := False } := by
  simp [DVASection1EducatorQualifies,
    DVASection1EducatorInstitutionQualifies]

example : ¬ DVASection1EducatorQualifies
    { personIdentity := 7
      activity := .providesProfessionalEducationalServices .otherProfessionalEducationalService
      institution := .publicHigherEducationInstitution
      higherEducationInstitutionQualifiesUnderReferencedDefinition := False } := by
  simp [DVASection1EducatorQualifies,
    DVASection1EducatorInstitutionQualifies]

end DomesticViolenceAct
