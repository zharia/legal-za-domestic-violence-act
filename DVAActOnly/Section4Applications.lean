import DVAActOnly.Functionary
import DVAActOnly.Complainant
import DVAActOnly.ClerkConsumers

namespace DomesticViolenceAct

/-!
# DVA section 4(1)(a): complainant's protection-order application

The applicant must be a person qualifying as a complainant under the DVA's
own section 1 definition. The prescribed form and manner are retained as
opaque statutory conditions; their contents are not modelled.
-/

structure DVASection4DirectApplicationFacts where
  applicantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  applicationMade : Prop
  applicationMadeExParte : Prop
  prescribedFormAndMannerRequirementSatisfied : Prop

def DVASection4DirectApplicationPermitted
    (f : DVASection4DirectApplicationFacts) : Prop :=
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.complainantEvidence =
    f.applicantIdentity ∧
  f.applicationMade ∧
  f.applicationMadeExParte ∧
  f.prescribedFormAndMannerRequirementSatisfied

theorem dva_s4_1_a_applicant_must_qualify_as_DVA_complainant
    (f : DVASection4DirectApplicationFacts)
    (h : DVASection4DirectApplicationPermitted f) :
    DVASection1ComplainantQualifies f.complainantEvidence :=
  h.1

theorem dva_s4_1_a_binds_applicant_to_actual_complainant
    (f : DVASection4DirectApplicationFacts)
    (h : DVASection4DirectApplicationPermitted f) :
    DVASection1ComplainantPersonIdentity f.complainantEvidence =
      f.applicantIdentity :=
  h.2.1

theorem dva_s4_1_a_requires_ex_parte_and_prescribed_form_and_manner
    (f : DVASection4DirectApplicationFacts)
    (h : DVASection4DirectApplicationPermitted f) :
    f.applicationMadeExParte ∧
      f.prescribedFormAndMannerRequirementSatisfied :=
  ⟨h.2.2.2.1,h.2.2.2.2⟩

/-!
# DVA section 4(3)–(4): applications on behalf of complainants and child applications

Section 4(3)(a) permits an application on behalf of a complainant by a
functionary or another person with a material interest in the complainant's
wellbeing. Section 4(3)(b) requires written consent, subject to its two
stated exceptions. Section 4(4) separately permits any child, or any person
on behalf of a child, to apply without consent or assistance of a parent,
guardian or any other person.

Only the DVA's own child and functionary definitions are consumed. The
court's best-interests and inability opinions remain facts required by the
DVA text; no external consent or guardianship law is imported.
-/

inductive DVASection4OnBehalfApplicantRoute
  | functionary
  | otherPersonWithMaterialInterest
  deriving DecidableEq, Repr

structure DVASection4ChildComplainantFacts where
  complainantIdentity : Nat
  ageInYears : Nat

structure DVASection4OnBehalfApplicationFacts where
  complainantIdentity : Nat
  applicantIdentity : Nat
  applicantRoute : DVASection4OnBehalfApplicantRoute
  functionaryEvidence : Option DVASection1FunctionaryDetailedEvidence
  otherPersonHasMaterialInterestInComplainantWellbeing : Prop
  writtenConsentOfComplainant : Prop
  childComplainantEvidence : Option DVASection4ChildComplainantFacts
  courtConsidersApplicationInChildBestInterests : Prop
  courtConsidersComplainantUnableToProvideRequiredConsent : Prop

def DVASection4OnBehalfApplicantQualifies
    (f : DVASection4OnBehalfApplicationFacts) : Prop :=
  match f.applicantRoute with
  | .functionary =>
      ∃ functionaryFacts,
        f.functionaryEvidence = some functionaryFacts ∧
        functionaryFacts.personIdentity = f.applicantIdentity ∧
        DVASection1FunctionaryDetailedQualifies functionaryFacts
  | .otherPersonWithMaterialInterest =>
      f.otherPersonHasMaterialInterestInComplainantWellbeing

def DVASection4ChildBestInterestsConsentException
    (f : DVASection4OnBehalfApplicationFacts) : Prop :=
  ∃ childFacts,
    f.childComplainantEvidence = some childFacts ∧
    childFacts.complainantIdentity = f.complainantIdentity ∧
    DVASection1Child childFacts.ageInYears ∧
    f.courtConsidersApplicationInChildBestInterests

def DVASection4OnBehalfConsentRequirementSatisfied
    (f : DVASection4OnBehalfApplicationFacts) : Prop :=
  f.writtenConsentOfComplainant ∨
  DVASection4ChildBestInterestsConsentException f ∨
  f.courtConsidersComplainantUnableToProvideRequiredConsent

def DVASection4OnBehalfApplicationQualifies
    (f : DVASection4OnBehalfApplicationFacts) : Prop :=
  DVASection4OnBehalfApplicantQualifies f ∧
  DVASection4OnBehalfConsentRequirementSatisfied f

/-- Section 4(3) uses the DVA-defined complainant class. The
identity is the actual complainant: for the child-in-care extension it is
the child, while the primary complainant remains the qualifying person
whose care relationship supports that extension. -/
structure DVASection4OnBehalfComplainantDefinitionLinkFacts where
  applicationFacts : DVASection4OnBehalfApplicationFacts
  complainantEvidence : DVASection1ComplainantEvidence

def DVASection4OnBehalfComplainantDefinitionLinked
    (f : DVASection4OnBehalfComplainantDefinitionLinkFacts) : Prop :=
  DVASection4OnBehalfApplicationQualifies f.applicationFacts ∧
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.complainantEvidence =
    f.applicationFacts.complainantIdentity

theorem dva_s4_3_on_behalf_application_consumes_DVA_complainant_definition
    (f : DVASection4OnBehalfComplainantDefinitionLinkFacts)
    (h : DVASection4OnBehalfComplainantDefinitionLinked f) :
    DVASection4OnBehalfApplicationQualifies f.applicationFacts ∧
    DVASection1ComplainantQualifies f.complainantEvidence :=
  ⟨h.1,h.2.1⟩

theorem dva_s4_3_on_behalf_application_binds_actual_complainant_identity
    (f : DVASection4OnBehalfComplainantDefinitionLinkFacts)
    (h : DVASection4OnBehalfComplainantDefinitionLinked f) :
    DVASection1ComplainantPersonIdentity f.complainantEvidence =
      f.applicationFacts.complainantIdentity :=
  h.2.2

theorem dva_s4_3_on_behalf_requires_functionary_or_material_interest
    (f : DVASection4OnBehalfApplicationFacts)
    (h : DVASection4OnBehalfApplicationQualifies f) :
    DVASection4OnBehalfApplicantQualifies f :=
  h.1

theorem dva_s4_3_functionary_applicant_requires_same_applicant_identity
    (f : DVASection4OnBehalfApplicationFacts)
    (h : DVASection4OnBehalfApplicantQualifies f)
    (hRoute : f.applicantRoute = .functionary) :
    ∃ functionaryFacts,
      f.functionaryEvidence = some functionaryFacts ∧
      functionaryFacts.personIdentity = f.applicantIdentity ∧
      DVASection1FunctionaryDetailedQualifies functionaryFacts := by
  simpa [DVASection4OnBehalfApplicantQualifies,hRoute] using h

theorem dva_s4_3_care_giver_functionary_applicant_binds_same_applicant
    (f : DVASection4OnBehalfApplicationFacts)
    (h : DVASection4OnBehalfApplicationQualifies f)
    (hApplicantRoute : f.applicantRoute = .functionary)
    (functionaryFacts : DVASection1FunctionaryDetailedEvidence)
    (hEvidence : f.functionaryEvidence = some functionaryFacts)
    (hRoute : functionaryFacts.route = .careGiver) :
    functionaryFacts.personIdentity = f.applicantIdentity ∧
    ∃ careGiverFacts,
      functionaryFacts.careGiverEvidence = some careGiverFacts ∧
      careGiverFacts.personIdentity = f.applicantIdentity ∧
      DVASection1CareGiverQualifies careGiverFacts := by
  have hApplicant :
      functionaryFacts.personIdentity = f.applicantIdentity ∧
      DVASection1FunctionaryDetailedQualifies functionaryFacts := by
    simpa [DVASection4OnBehalfApplicantQualifies,hApplicantRoute,hEvidence] using h.1
  rcases dva_s1_functionary_care_giver_uses_DVA_care_giver_definition
      functionaryFacts hRoute hApplicant.2 with
    ⟨careGiverFacts,hCareGiverEvidence,hCareGiverIdentity,hCareGiver⟩
  exact ⟨hApplicant.1,careGiverFacts,hCareGiverEvidence,
    hCareGiverIdentity.trans hApplicant.1,hCareGiver⟩


theorem dva_s4_3_on_behalf_requires_written_consent_or_statutory_exception
    (f : DVASection4OnBehalfApplicationFacts)
    (h : DVASection4OnBehalfApplicationQualifies f) :
    DVASection4OnBehalfConsentRequirementSatisfied f :=
  h.2

theorem dva_s4_3_child_exception_requires_same_complainant_and_under_18
    (f : DVASection4OnBehalfApplicationFacts)
    (h : DVASection4ChildBestInterestsConsentException f) :
    ∃ childFacts,
      f.childComplainantEvidence = some childFacts ∧
      childFacts.complainantIdentity = f.complainantIdentity ∧
      DVASection1Child childFacts.ageInYears ∧
      f.courtConsidersApplicationInChildBestInterests :=
  h

/-! Section 4(4) is a separate route: it does not inherit s 4(3)'s written
consent requirement or its functionary/material-interest applicant limits. -/

inductive DVASection4ChildApplicationApplicantRoute
  | childApplyingPersonally
  | personApplyingOnBehalfOfChild
  deriving DecidableEq, Repr

def dvaSection4ChildApplicationApplicantRoutes :
    List DVASection4ChildApplicationApplicantRoute :=
  [.childApplyingPersonally,.personApplyingOnBehalfOfChild]

theorem dva_s4_4_has_two_child_application_routes :
    dvaSection4ChildApplicationApplicantRoutes.length = 2 := by decide

structure DVASection4ChildIndependentApplicationFacts where
  childIdentity : Nat
  childAgeInYears : Nat
  applicantIdentity : Nat
  applicantRoute : DVASection4ChildApplicationApplicantRoute
  applicationMade : Prop

def DVASection4ChildIndependentApplicationPermitted
    (f : DVASection4ChildIndependentApplicationFacts) : Prop :=
  DVASection1Child f.childAgeInYears ∧
  f.applicationMade ∧
  match f.applicantRoute with
  | .childApplyingPersonally =>
      f.applicantIdentity = f.childIdentity
  | .personApplyingOnBehalfOfChild => True

theorem dva_s4_4_child_application_requires_under_18
    (f : DVASection4ChildIndependentApplicationFacts)
    (h : DVASection4ChildIndependentApplicationPermitted f) :
    DVASection1Child f.childAgeInYears :=
  h.1

theorem dva_s4_4_child_or_person_on_behalf_may_apply
    (f : DVASection4ChildIndependentApplicationFacts)
    (h : DVASection4ChildIndependentApplicationPermitted f) :
    f.applicantRoute = .childApplyingPersonally ∧
      f.applicantIdentity = f.childIdentity ∨
    f.applicantRoute = .personApplyingOnBehalfOfChild := by
  cases f with
  | mk childIdentity childAgeInYears applicantIdentity applicantRoute applicationMade =>
    cases applicantRoute with
    | childApplyingPersonally =>
        exact Or.inl ⟨rfl,h.2.2⟩
    | personApplyingOnBehalfOfChild =>
        exact Or.inr rfl


private def section4FunctionaryCareGiver
    (personIdentity : Nat) : DVASection1FunctionaryDetailedEvidence :=
  { personIdentity := personIdentity
    route := .careGiver
    medicalPractitionerEvidence := none
    healthCarePersonnelEvidence := none
    socialWorkerQualifies := False
    publicHealthEstablishmentOfficialEvidence := none
    educatorEvidence := none
    careGiverEvidence := some {
      personIdentity := personIdentity
      personAgeInYears := 30
      careRecipientIdentity := 90
      careRecipientFacts := {
        personIdentity := 90
        statusEvidence := .child 12 }
      takesResponsibilityForMeetingDailyNeeds := True
      isInSubstantialContact := False }
    section2A1Designation := none }

example : DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 90
      applicantIdentity := 10
      applicantRoute := .functionary
      functionaryEvidence := some (section4FunctionaryCareGiver 10)
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := True
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    section4FunctionaryCareGiver,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 90
      applicantIdentity := 10
      applicantRoute := .functionary
      functionaryEvidence := some (section4FunctionaryCareGiver 10)
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := False
      childComplainantEvidence := some {
        complainantIdentity := 90
        ageInYears := 12 }
      courtConsidersApplicationInChildBestInterests := True
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ChildBestInterestsConsentException,
    section4FunctionaryCareGiver,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 90
      applicantIdentity := 10
      applicantRoute := .functionary
      functionaryEvidence := some (section4FunctionaryCareGiver 10)
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := False
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ChildBestInterestsConsentException,
    section4FunctionaryCareGiver,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]

example : DVASection4ChildIndependentApplicationPermitted
    { childIdentity := 20
      childAgeInYears := 17
      applicantIdentity := 20
      applicantRoute := .childApplyingPersonally
      applicationMade := True } := by
  simp [DVASection4ChildIndependentApplicationPermitted,
    DVASection1Child]

example : DVASection4ChildIndependentApplicationPermitted
    { childIdentity := 20
      childAgeInYears := 12
      applicantIdentity := 99
      applicantRoute := .personApplyingOnBehalfOfChild
      applicationMade := True } := by
  simp [DVASection4ChildIndependentApplicationPermitted,
    DVASection1Child]

example : ¬ DVASection4ChildIndependentApplicationPermitted
    { childIdentity := 20
      childAgeInYears := 18
      applicantIdentity := 20
      applicantRoute := .childApplyingPersonally
      applicationMade := True } := by
  simp [DVASection4ChildIndependentApplicationPermitted,
    DVASection1Child]

example : ¬ DVASection4ChildIndependentApplicationPermitted
    { childIdentity := 20
      childAgeInYears := 17
      applicantIdentity := 99
      applicantRoute := .childApplyingPersonally
      applicationMade := True } := by
  simp [DVASection4ChildIndependentApplicationPermitted,
    DVASection1Child]


example : DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 91
      applicantIdentity := 11
      applicantRoute := .otherPersonWithMaterialInterest
      functionaryEvidence := none
      otherPersonHasMaterialInterestInComplainantWellbeing := True
      writtenConsentOfComplainant := True
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied]

example : ¬ DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 91
      applicantIdentity := 11
      applicantRoute := .otherPersonWithMaterialInterest
      functionaryEvidence := none
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := True
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied]

example : DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 90
      applicantIdentity := 10
      applicantRoute := .functionary
      functionaryEvidence := some (section4FunctionaryCareGiver 10)
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := False
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := True } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    section4FunctionaryCareGiver,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]

example : ¬ DVASection4OnBehalfApplicationQualifies
    { complainantIdentity := 90
      applicantIdentity := 10
      applicantRoute := .functionary
      functionaryEvidence := some (section4FunctionaryCareGiver 10)
      otherPersonHasMaterialInterestInComplainantWellbeing := False
      writtenConsentOfComplainant := False
      childComplainantEvidence := some {
        complainantIdentity := 91
        ageInYears := 12 }
      courtConsidersApplicationInChildBestInterests := True
      courtConsidersComplainantUnableToProvideRequiredConsent := False } := by
  simp [DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection4ChildBestInterestsConsentException,
    section4FunctionaryCareGiver,
    DVASection1FunctionaryDetailedQualifies,
    DVASection1CareGiverQualifies,DVASection1CareRecipientQualifies,
    DVASection1ProtectedPersonQualifies,DVASection1Child]


private def section4ComplainantRelationship
    (person respondent : Nat) : DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := person
    respondentIdentity := respondent
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def section4ComplainantDV
    (person : Nat) : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := person
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := person
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def section4PrimaryComplainant
    (person respondent : Nat) : DVASection1DirectComplainantFacts :=
  { personIdentity := person
    respondentIdentity := respondent
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence :=
      section4ComplainantRelationship person respondent
    domesticViolenceFacts := section4ComplainantDV person }

private def section4ChildInCareEvidence :
    DVASection1ComplainantEvidence :=
  .childInCare {
    childIdentity := 90
    childAgeInYears := 12
    primaryComplainantFacts := section4PrimaryComplainant 10 20
    childInCareOfPrimaryComplainant := True }

/-- Section 4(2) distinguishes the complainant from the person
applying on the complainant's behalf under subsection (3). Only the
complainant-recipient branch consumes the section 1 complainant definition;
the subsection (3) applicant branch is kept separate. -/
inductive DVASection4ClerkInformationRecipientEvidence
  | complainant (evidence : DVASection1ComplainantEvidence)
  | subsection3Applicant

structure DVASection4ClerkInformationComplainantLinkFacts where
  informationFacts : DVASection4ClerkInformationFacts
  recipientEvidence : DVASection4ClerkInformationRecipientEvidence

def DVASection4ClerkInformationComplainantLinked
    (f : DVASection4ClerkInformationComplainantLinkFacts) : Prop :=
  DVASection4ClerkInformationDutySatisfied f.informationFacts ∧
  match f.recipientEvidence with
  | .complainant evidence =>
      f.informationFacts.recipientRole = .complainant ∧
      DVASection1ComplainantQualifies evidence ∧
      DVASection1ComplainantPersonIdentity evidence =
        f.informationFacts.complainantIdentity
  | .subsection3Applicant =>
      f.informationFacts.recipientRole = .subsection3Applicant

theorem dva_s4_2_complainant_information_recipient_uses_DVA_definition
    (f : DVASection4ClerkInformationComplainantLinkFacts)
    (h : DVASection4ClerkInformationComplainantLinked f)
    (evidence : DVASection1ComplainantEvidence)
    (hEvidence : f.recipientEvidence = .complainant evidence) :
    DVASection1ComplainantQualifies evidence ∧
    DVASection1ComplainantPersonIdentity evidence =
      f.informationFacts.complainantIdentity := by
  cases hEvidence
  exact ⟨h.2.2.1,h.2.2.2⟩

theorem dva_s4_2_subsection3_applicant_branch_does_not_impose_complainant_status
    (f : DVASection4ClerkInformationComplainantLinkFacts)
    (h : DVASection4ClerkInformationComplainantLinked f)
    (hApplicant : f.recipientEvidence = .subsection3Applicant) :
    f.informationFacts.recipientRole = .subsection3Applicant := by
  cases hApplicant
  exact h.2

private def section4ChildOnBehalfLink :
    DVASection4OnBehalfComplainantDefinitionLinkFacts :=
  { applicationFacts := {
      complainantIdentity := 90
      applicantIdentity := 30
      applicantRoute := .otherPersonWithMaterialInterest
      functionaryEvidence := none
      otherPersonHasMaterialInterestInComplainantWellbeing := True
      writtenConsentOfComplainant := True
      childComplainantEvidence := none
      courtConsidersApplicationInChildBestInterests := False
      courtConsidersComplainantUnableToProvideRequiredConsent := False }
    complainantEvidence := section4ChildInCareEvidence }

example : DVASection4OnBehalfComplainantDefinitionLinked
    section4ChildOnBehalfLink := by
  simp [DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4ChildOnBehalfLink,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4OnBehalfComplainantDefinitionLinked
    { section4ChildOnBehalfLink with
      applicationFacts := {
        section4ChildOnBehalfLink.applicationFacts with
        complainantIdentity := 91 } } := by
  simp [DVASection4OnBehalfComplainantDefinitionLinked,
    DVASection4OnBehalfApplicationQualifies,
    DVASection4OnBehalfApplicantQualifies,
    DVASection4OnBehalfConsentRequirementSatisfied,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4ChildOnBehalfLink,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]



example : DVASection4DirectApplicationPermitted
    { applicantIdentity := 90
      complainantEvidence := section4ChildInCareEvidence
      applicationMade := True
      applicationMadeExParte := True
      prescribedFormAndMannerRequirementSatisfied := True } := by
  simp [DVASection4DirectApplicationPermitted,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]

example : ¬ DVASection4DirectApplicationPermitted
    { applicantIdentity := 91
      complainantEvidence := section4ChildInCareEvidence
      applicationMade := True
      applicationMadeExParte := True
      prescribedFormAndMannerRequirementSatisfied := True } := by
  simp [DVASection4DirectApplicationPermitted,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]

example : ¬ DVASection4DirectApplicationPermitted
    { applicantIdentity := 90
      complainantEvidence := section4ChildInCareEvidence
      applicationMade := True
      applicationMadeExParte := False
      prescribedFormAndMannerRequirementSatisfied := True } := by
  simp [DVASection4DirectApplicationPermitted,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4ChildInCareEvidence,section4PrimaryComplainant,
    section4ComplainantRelationship,section4ComplainantDV]



private def section4ClerkInformationFixture
    (recipientIdentity complainantIdentity : Nat) :
    DVASection4ClerkInformationFacts :=
  { clerkIdentity := 50
    clerkFacts := {
      personIdentity := 50
      role := .clerk
      appointedUnderReferencedMagistratesCourtsActSection13 := True }
    recipientRole := .complainant
    recipientIdentity := recipientIdentity
    complainantIdentity := complainantIdentity
    subsection3ApplicantIdentity := 60
    recipientNotRepresentedByLegalRepresentative := True
    respondentCommittedCriminalOffence := True
    informedOfReliefAvailableUnderThisAct := True
    informedOfRightToLayCriminalComplaint := True
    informationProvidedInPrescribedManner := True }

example : DVASection4ClerkInformationComplainantLinked
    { informationFacts := section4ClerkInformationFixture 90 90
      recipientEvidence := .complainant section4ChildInCareEvidence } := by
  simp [DVASection4ClerkInformationComplainantLinked,
    DVASection4ClerkInformationDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4ClerkInformationFixture,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : ¬ DVASection4ClerkInformationComplainantLinked
    { informationFacts := section4ClerkInformationFixture 91 90
      recipientEvidence := .complainant section4ChildInCareEvidence } := by
  simp [DVASection4ClerkInformationComplainantLinked,
    DVASection4ClerkInformationDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1Child,DVASection1ComplainantPersonIdentity,
    section4ClerkInformationFixture,section4ChildInCareEvidence,
    section4PrimaryComplainant,section4ComplainantRelationship,
    section4ComplainantDV]

example : DVASection4ClerkInformationComplainantLinked
    { informationFacts :=
        { section4ClerkInformationFixture 60 90 with
          recipientRole := .subsection3Applicant
          recipientIdentity := 60 }
      recipientEvidence := .subsection3Applicant } := by
  simp [DVASection4ClerkInformationComplainantLinked,
    DVASection4ClerkInformationDutySatisfied,
    DVASection1ClerkOfCourtQualifies,
    section4ClerkInformationFixture]


end DomesticViolenceAct
