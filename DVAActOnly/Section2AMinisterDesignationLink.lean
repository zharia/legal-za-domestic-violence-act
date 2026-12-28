import DVAActOnly.Functionary
import DVAActOnly.Minister

namespace DomesticViolenceAct

/-!
# DVA section 2A(1): section 1 Minister → functionary designation

Section 2A(1) gives the Minister the power to designate another person as a
functionary by notice in the Gazette, using either of the two stated person
or employment-class routes. This composition binds the designating actor to
the section 1 Minister definition and binds the designated person to the
section 1 functionary route. No appointment law, portfolio-allocation source,
or Gazette instrument content is imported.
-/

structure DVASection2A1MinisterDesignationLinkFacts where
  ministerFacts : DVASection1MinisterFacts
  designatingMinisterIdentity : Nat
  designationFacts : DVASection2A1DesignationFacts
  designatedPersonIdentity : Nat
  designatedFunctionaryFacts : DVASection1FunctionaryDetailedEvidence

def DVASection2A1MinisterDesignationLinkQualifies
    (f : DVASection2A1MinisterDesignationLinkFacts) : Prop :=
  DVASection1MinisterQualifies f.ministerFacts ∧
  f.ministerFacts.personIdentity = f.designatingMinisterIdentity ∧
  DVASection2A1DesignationValid f.designationFacts ∧
  f.designatedFunctionaryFacts.personIdentity = f.designatedPersonIdentity ∧
  f.designatedFunctionaryFacts.route =
    .additionalPersonDesignatedUnderSection2A1 ∧
  f.designatedFunctionaryFacts.section2A1Designation =
    some f.designationFacts ∧
  DVASection1FunctionaryDetailedQualifies f.designatedFunctionaryFacts

theorem dva_s2a1_designation_requires_DVA_defined_minister
    (f : DVASection2A1MinisterDesignationLinkFacts)
    (h : DVASection2A1MinisterDesignationLinkQualifies f) :
    DVASection1MinisterQualifies f.ministerFacts :=
  h.1

theorem dva_s2a1_designation_binds_same_minister_identity
    (f : DVASection2A1MinisterDesignationLinkFacts)
    (h : DVASection2A1MinisterDesignationLinkQualifies f) :
    f.ministerFacts.personIdentity = f.designatingMinisterIdentity :=
  h.2.1

theorem dva_s2a1_designation_requires_Gazette_notice
    (f : DVASection2A1MinisterDesignationLinkFacts)
    (h : DVASection2A1MinisterDesignationLinkQualifies f) :
    f.designationFacts.designationPublishedByNoticeInGazette :=
  h.2.2.1.2

theorem dva_s2a1_designation_binds_same_designated_functionary
    (f : DVASection2A1MinisterDesignationLinkFacts)
    (h : DVASection2A1MinisterDesignationLinkQualifies f) :
    f.designatedFunctionaryFacts.personIdentity = f.designatedPersonIdentity ∧
    f.designatedFunctionaryFacts.route =
      .additionalPersonDesignatedUnderSection2A1 ∧
    f.designatedFunctionaryFacts.personIdentity = f.designatedPersonIdentity ∧
    f.designatedFunctionaryFacts.route =
      .additionalPersonDesignatedUnderSection2A1 ∧
    f.designatedFunctionaryFacts.section2A1Designation =
      some f.designationFacts ∧
    DVASection1FunctionaryDetailedQualifies f.designatedFunctionaryFacts :=
  ⟨h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2⟩

private def s2a1DesignationFixture
    (ministerIdentity designatedIdentity : Nat) :
    DVASection2A1MinisterDesignationLinkFacts :=
  let designation : DVASection2A1DesignationFacts :=
    { ministerDesignatesPersonOrCategory := True
      designationRoute := .personBelongingToClassOrCategory
      designationPublishedByNoticeInGazette := True }
  { ministerFacts :=
      { personIdentity := ministerIdentity
        isCabinetMember := True
        responsibleForAdministrationOfJustice := True }
    designatingMinisterIdentity := ministerIdentity
    designationFacts := designation
    designatedPersonIdentity := designatedIdentity
    designatedFunctionaryFacts :=
      { personIdentity := designatedIdentity
        route := .additionalPersonDesignatedUnderSection2A1
        medicalPractitionerEvidence := none
        healthCarePersonnelEvidence := none
        socialWorkerQualifies := False
        publicHealthEstablishmentOfficialEvidence := none
        educatorEvidence := none
        careGiverEvidence := none
        section2A1Designation := some designation } }

example : DVASection2A1MinisterDesignationLinkQualifies
    (s2a1DesignationFixture 1 2) := by
  simp [DVASection2A1MinisterDesignationLinkQualifies,
    DVASection1MinisterQualifies,
    DVASection2A1DesignationValid,
    DVASection1FunctionaryDetailedQualifies,
    s2a1DesignationFixture]

example : ¬ DVASection2A1MinisterDesignationLinkQualifies
    { (s2a1DesignationFixture 1 2) with
      designatingMinisterIdentity := 3 } := by
  simp [DVASection2A1MinisterDesignationLinkQualifies,
    DVASection1MinisterQualifies,
    DVASection2A1DesignationValid,
    DVASection1FunctionaryDetailedQualifies,
    s2a1DesignationFixture]

example : ¬ DVASection2A1MinisterDesignationLinkQualifies
    { (s2a1DesignationFixture 1 2) with
      ministerFacts := {
        personIdentity := 1
        isCabinetMember := True
        responsibleForAdministrationOfJustice := False } } := by
  simp [DVASection2A1MinisterDesignationLinkQualifies,
    DVASection1MinisterQualifies,
    DVASection2A1DesignationValid,
    DVASection1FunctionaryDetailedQualifies,
    s2a1DesignationFixture]

example : ¬ DVASection2A1MinisterDesignationLinkQualifies
    { (s2a1DesignationFixture 1 2) with
      designationFacts := {
        ministerDesignatesPersonOrCategory := True
        designationRoute := .personEmployedByClassOrCategoryOfEntities
        designationPublishedByNoticeInGazette := False } } := by
  simp [DVASection2A1MinisterDesignationLinkQualifies,
    DVASection1MinisterQualifies,
    DVASection2A1DesignationValid,
    DVASection1FunctionaryDetailedQualifies,
    s2a1DesignationFixture]

example : ¬ DVASection2A1MinisterDesignationLinkQualifies
    { (s2a1DesignationFixture 1 2) with
      designatedPersonIdentity := 9
      designatedFunctionaryFacts := {
        personIdentity := 9
        route := .additionalPersonDesignatedUnderSection2A1
        medicalPractitionerEvidence := none
        healthCarePersonnelEvidence := none
        socialWorkerQualifies := False
        publicHealthEstablishmentOfficialEvidence := none
        educatorEvidence := none
        careGiverEvidence := none
        section2A1Designation := some
          (s2a1DesignationFixture 1 2).designationFacts } } := by
  simp [DVASection2A1MinisterDesignationLinkQualifies,
    DVASection1MinisterQualifies,
    DVASection2A1DesignationValid,
    DVASection1FunctionaryDetailedQualifies,
    s2a1DesignationFixture]

end DomesticViolenceAct
