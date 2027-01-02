import DVAActOnly.Functionary
import DVAActOnly.Section18BDirectives

namespace DomesticViolenceAct

/-!
# DVA section 1 "functionary" — section 18B(3) directive-failure consumer

Section 18B(3) requires adequate disciplinary steps against a functionary or
any other person who fails to comply with a directive. The functionary
branch consumes the DVA's seven-route section 1 definition. External
professional qualifications and the directive designation remain opaque.
The "any other person" branch does not acquire functionary-only conditions.
-/

inductive DVASection18BFailureActorClass
  | functionary
  | otherPerson
  deriving DecidableEq, Repr

structure DVASection18BFunctionaryFailureLinkFacts where
  failureFacts : DVASection18BDirectiveFailureFacts
  actorClass : DVASection18BFailureActorClass
  functionaryEvidence : Option DVASection1FunctionaryDetailedEvidence

def DVASection18BFunctionaryFailureLinked
    (f : DVASection18BFunctionaryFailureLinkFacts) : Prop :=
  DVASection18BSubsection3Compliant f.failureFacts ∧
  (match f.actorClass with
   | .functionary =>
       ∃ evidence,
         f.functionaryEvidence = some evidence ∧
         evidence.personIdentity = f.failureFacts.personIdentity ∧
         DVASection1FunctionaryDetailedQualifies evidence
   | .otherPerson => True)

theorem dva_s18b_3_functionary_failure_uses_DVA_functionary_definition
    (f : DVASection18BFunctionaryFailureLinkFacts)
    (h : DVASection18BFunctionaryFailureLinked f)
    (hFunctionary : f.actorClass = .functionary) :
    ∃ evidence,
      f.functionaryEvidence = some evidence ∧
      evidence.personIdentity = f.failureFacts.personIdentity ∧
      DVASection1FunctionaryDetailedQualifies evidence := by
  simpa [hFunctionary] using h.2

theorem dva_s18b_3_health_care_personnel_route_uses_both_DVA_conditions
    (f : DVASection18BFunctionaryFailureLinkFacts)
    (h : DVASection18BFunctionaryFailureLinked f)
    (hFunctionary : f.actorClass = .functionary)
    (hHealthRoute :
      ∀ evidence : DVASection1FunctionaryDetailedEvidence,
        evidence.personIdentity = f.failureFacts.personIdentity →
          evidence.route = .healthCarePersonnel) :
    ∃ evidence healthFacts,
      f.functionaryEvidence = some evidence ∧
      evidence.personIdentity = f.failureFacts.personIdentity ∧
      evidence.route = .healthCarePersonnel ∧
      evidence.healthCarePersonnelEvidence = some healthFacts ∧
      healthFacts.personIdentity = evidence.personIdentity ∧
      DVASection1HealthCarePersonnelQualifies healthFacts := by
  rcases dva_s18b_3_functionary_failure_uses_DVA_functionary_definition
      f h hFunctionary with
    ⟨evidence,hSome,hIdentity,hQualifies⟩
  have hRoute := hHealthRoute evidence hIdentity
  rcases dva_s1_functionary_health_care_personnel_requires_both_DVA_conditions
      evidence hRoute hQualifies with
    ⟨healthFacts,hHealthSome,hHealthIdentity,hHealthQualifies⟩
  exact ⟨evidence,healthFacts,hSome,hIdentity,hRoute,
    hHealthSome,hHealthIdentity,hHealthQualifies⟩

theorem dva_s18b_3_disciplinary_steps_remain_bound_to_actor
    (f : DVASection18BFunctionaryFailureLinkFacts)
    (h : DVASection18BFunctionaryFailureLinked f)
    (hFailure : f.failureFacts.failedToComplyWithAnyDirective) :
    f.failureFacts.disciplinaryStepsAgainstPersonIdentity =
      f.failureFacts.personIdentity ∧
    f.failureFacts.adequateDisciplinaryStepsTaken :=
  h.1 hFailure

private def s18bHealthCareFunctionaryEvidence :
    DVASection1FunctionaryDetailedEvidence :=
  { personIdentity := 100
    route := .healthCarePersonnel
    medicalPractitionerEvidence := none
    healthCarePersonnelEvidence := some {
      personIdentity := 100
      qualifiesUnderReferencedDefinition := True
      belongsToCategoryOrClassDesignatedAsFunctionaryUnderDVASection18BDirective := True }
    socialWorkerEvidence := none
    publicHealthEstablishmentOfficialEvidence := none
    educatorEvidence := none
    careGiverEvidence := none
    section2A1Designation := none }

private def s18bHealthCareFunctionaryFailure :
    DVASection18BFunctionaryFailureLinkFacts :=
  { failureFacts := {
      personIdentity := 100
      failedToComplyWithAnyDirective := True
      disciplinaryStepsAgainstPersonIdentity := 100
      adequateDisciplinaryStepsTaken := True }
    actorClass := .functionary
    functionaryEvidence := some s18bHealthCareFunctionaryEvidence }

example : DVASection18BFunctionaryFailureLinked
    s18bHealthCareFunctionaryFailure := by
  simp [DVASection18BFunctionaryFailureLinked,
    DVASection18BSubsection3Compliant,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1HealthCarePersonnelQualifies,
    s18bHealthCareFunctionaryFailure,
    s18bHealthCareFunctionaryEvidence]

example : ¬ DVASection18BFunctionaryFailureLinked
    { s18bHealthCareFunctionaryFailure with
      functionaryEvidence := some {
        s18bHealthCareFunctionaryEvidence with personIdentity := 101 } } := by
  simp [DVASection18BFunctionaryFailureLinked,
    DVASection18BSubsection3Compliant,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1HealthCarePersonnelQualifies,
    s18bHealthCareFunctionaryFailure,
    s18bHealthCareFunctionaryEvidence]

example : ¬ DVASection18BFunctionaryFailureLinked
    { s18bHealthCareFunctionaryFailure with
      functionaryEvidence := some {
        s18bHealthCareFunctionaryEvidence with
        healthCarePersonnelEvidence := some {
          personIdentity := 100
          qualifiesUnderReferencedDefinition := True
          belongsToCategoryOrClassDesignatedAsFunctionaryUnderDVASection18BDirective := False } } } := by
  simp [DVASection18BFunctionaryFailureLinked,
    DVASection18BSubsection3Compliant,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1HealthCarePersonnelQualifies,
    s18bHealthCareFunctionaryFailure,
    s18bHealthCareFunctionaryEvidence]

example : DVASection18BFunctionaryFailureLinked
    { failureFacts := {
        personIdentity := 200
        failedToComplyWithAnyDirective := True
        disciplinaryStepsAgainstPersonIdentity := 200
        adequateDisciplinaryStepsTaken := True }
      actorClass := .otherPerson
      functionaryEvidence := none } := by
  simp [DVASection18BFunctionaryFailureLinked,
    DVASection18BSubsection3Compliant]

example : ¬ DVASection18BFunctionaryFailureLinked
    { failureFacts := {
        personIdentity := 200
        failedToComplyWithAnyDirective := True
        disciplinaryStepsAgainstPersonIdentity := 201
        adequateDisciplinaryStepsTaken := True }
      actorClass := .otherPerson
      functionaryEvidence := none } := by
  simp [DVASection18BFunctionaryFailureLinked,
    DVASection18BSubsection3Compliant]

private def s18bEducatorFunctionaryEvidence : DVASection1FunctionaryDetailedEvidence :=
  { personIdentity := 300
    route := .educator
    medicalPractitionerEvidence := none
    healthCarePersonnelEvidence := none
    socialWorkerEvidence := none
    publicHealthEstablishmentOfficialEvidence := none
    educatorEvidence := some {
      personIdentity := 300
      activity := .teaches
      institution := .independentSchool
      schoolQualifiesUnderReferencedDefinition := True }
    careGiverEvidence := none
    section2A1Designation := none }

private def s18bEducatorFunctionaryFailure : DVASection18BFunctionaryFailureLinkFacts :=
  { failureFacts := {
      personIdentity := 300
      failedToComplyWithAnyDirective := True
      disciplinaryStepsAgainstPersonIdentity := 300
      adequateDisciplinaryStepsTaken := True }
    actorClass := .functionary
    functionaryEvidence := some s18bEducatorFunctionaryEvidence }

example : DVASection18BFunctionaryFailureLinked s18bEducatorFunctionaryFailure := by
  simp [DVASection18BFunctionaryFailureLinked, DVASection18BSubsection3Compliant,
    DVASection1FunctionaryDetailedQualifies, DVASection1EducatorQualifies,
    DVASection1EducatorInstitutionQualifies, s18bEducatorFunctionaryFailure,
    s18bEducatorFunctionaryEvidence]

example : ¬ DVASection18BFunctionaryFailureLinked
    { s18bEducatorFunctionaryFailure with
      functionaryEvidence := some {
        s18bEducatorFunctionaryEvidence with
        educatorEvidence := some {
          personIdentity := 301
          activity := .teaches
          institution := .independentSchool
          schoolQualifiesUnderReferencedDefinition := True } } } := by
  simp [DVASection18BFunctionaryFailureLinked, DVASection18BSubsection3Compliant,
    DVASection1FunctionaryDetailedQualifies, DVASection1EducatorQualifies,
    DVASection1EducatorInstitutionQualifies, s18bEducatorFunctionaryFailure,
    s18bEducatorFunctionaryEvidence]

example : ¬ DVASection18BFunctionaryFailureLinked
    { s18bEducatorFunctionaryFailure with
      functionaryEvidence := some {
        s18bEducatorFunctionaryEvidence with
        educatorEvidence := some {
          personIdentity := 300
          activity := .teaches
          institution := .independentSchool
          schoolQualifiesUnderReferencedDefinition := False } } } := by
  simp [DVASection18BFunctionaryFailureLinked, DVASection18BSubsection3Compliant,
    DVASection1FunctionaryDetailedQualifies, DVASection1EducatorQualifies,
    DVASection1EducatorInstitutionQualifies, s18bEducatorFunctionaryFailure,
    s18bEducatorFunctionaryEvidence]

end DomesticViolenceAct
