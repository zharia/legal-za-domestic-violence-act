import DVAActOnly.Minister
import DVAActOnly.Definitions

namespace DomesticViolenceAct

/-!
# DVA section 19: regulation-making power and conditions

Section 19 is the substituted text under Act 14 of 2021, s 25, effective
14 April 2023. This module formalises only the subject-matter options and
conditions in the DVA. It does not import or reproduce regulations.
-/

inductive DVASection19RegulationSubject
  | prescribedForms
  | financialAssistanceComplainantOrRespondent
  | financialAssistanceWitness
  | legalAidAtStateExpense
  | otherRequiredPrescribedMatter
  | otherNecessaryOrExpedientMatter
  deriving DecidableEq, Repr

def dvaSection19RegulationSubjects : List DVASection19RegulationSubject :=
  [ .prescribedForms
  , .financialAssistanceComplainantOrRespondent
  , .financialAssistanceWitness
  , .legalAidAtStateExpense
  , .otherRequiredPrescribedMatter
  , .otherNecessaryOrExpedientMatter ]

inductive DVASection19LegalAidRecipient
  | complainant
  | respondent
  | personWithDisability
  | olderPerson
  | child
  deriving DecidableEq, Repr

def dvaSection19LegalAidRecipients : List DVASection19LegalAidRecipient :=
  [ .complainant,.respondent,.personWithDisability,.olderPerson,.child ]

/-- The child-recipient branch in section 19(1)(c), using only the
DVA's own section 1 age definition. This models the statutory beneficiary
class in the regulation-making provision; it does not model legal-aid rules
or any regulation. -/
structure DVASection19LegalAidChildRecipientFacts where
  ageInYears : Nat
  childRecipientCovered : Prop

def DVASection19LegalAidChildRecipientQualifies
    (f : DVASection19LegalAidChildRecipientFacts) : Prop :=
  DVASection1Child f.ageInYears ∧ f.childRecipientCovered

theorem dva_s19_1_c_child_recipient_uses_DVA_child_definition
    (f : DVASection19LegalAidChildRecipientFacts)
    (h : DVASection19LegalAidChildRecipientQualifies f) :
    DVASection1Child f.ageInYears :=
  h.1

structure DVASection19LegalAidProvisionFacts where
  recipientCovered : DVASection19LegalAidRecipient → Prop
  appropriateCasesOnly : Prop
  consultedLegalAidSouthAfrica : Prop
  assistsWithApplicationForProtectionOrder : Prop

def DVASection19LegalAidProvisionCompliant
    (f : DVASection19LegalAidProvisionFacts) : Prop :=
  (∃ recipient, f.recipientCovered recipient) ∧
    f.appropriateCasesOnly ∧
    f.consultedLegalAidSouthAfrica ∧
    f.assistsWithApplicationForProtectionOrder

inductive DVASection19RegulationPenalty
  | fine
  | imprisonmentMonths (months : Nat)
  deriving DecidableEq, Repr

def DVASection19RegulationPenaltyCompliant
    (penalty : DVASection19RegulationPenalty) : Prop :=
  match penalty with
  | .fine => True
  | .imprisonmentMonths months => 1 ≤ months ∧ months ≤ 12

structure DVASection19RegulationFacts where
  ministerFacts : DVASection1MinisterFacts
  regulationMade : Prop
  subjects : List DVASection19RegulationSubject
  financialAssistanceForComplainantOrRespondentWithoutMeans : Prop
  financialAssistanceForWitnessAttendingProceedings : Prop
  legalAidFacts : Option DVASection19LegalAidProvisionFacts
  otherMatterIsRequiredToBePrescribed : Prop
  ministerDeemsOtherMatterNecessaryOrExpedientForObjects : Prop
  regulationMayResultInStateExpenditure : Prop
  consultedCabinetMemberResponsibleForFinance : Prop
  regulationPublishedInGazette : Prop
  submittedToParliamentBeforeGazettePublication : Prop
  offenceProvisionIncluded : Prop
  offencePenalty : Option DVASection19RegulationPenalty

def DVASection19RegulationCompliant
    (f : DVASection19RegulationFacts) : Prop :=
  f.regulationMade →
    (DVASection1MinisterQualifies f.ministerFacts ∧
      f.subjects ≠ [] ∧
      (∀ subject, subject ∈ f.subjects →
        match subject with
        | .prescribedForms => True
        | .financialAssistanceComplainantOrRespondent =>
            f.financialAssistanceForComplainantOrRespondentWithoutMeans
        | .financialAssistanceWitness =>
            f.financialAssistanceForWitnessAttendingProceedings
        | .legalAidAtStateExpense =>
            ∃ legalAidFacts,
              f.legalAidFacts = some legalAidFacts ∧
              DVASection19LegalAidProvisionCompliant legalAidFacts
        | .otherRequiredPrescribedMatter =>
            f.otherMatterIsRequiredToBePrescribed
        | .otherNecessaryOrExpedientMatter =>
            f.ministerDeemsOtherMatterNecessaryOrExpedientForObjects) ∧
      (f.regulationMayResultInStateExpenditure →
        f.consultedCabinetMemberResponsibleForFinance) ∧
      (f.regulationPublishedInGazette →
        f.submittedToParliamentBeforeGazettePublication) ∧
      (f.offenceProvisionIncluded →
        ∃ penalty,
          f.offencePenalty = some penalty ∧
          DVASection19RegulationPenaltyCompliant penalty))

theorem dva_s19_regulation_must_be_made_by_DVA_defined_minister
    (f : DVASection19RegulationFacts)
    (h : DVASection19RegulationCompliant f)
    (hMade : f.regulationMade) :
    DVASection1MinisterQualifies f.ministerFacts :=
  (h hMade).1

theorem dva_s19_expenditure_regulation_requires_finance_consultation
    (f : DVASection19RegulationFacts)
    (h : DVASection19RegulationCompliant f)
    (hMade : f.regulationMade)
    (hExpenditure : f.regulationMayResultInStateExpenditure) :
    f.consultedCabinetMemberResponsibleForFinance :=
  (h hMade).2.2.2.1 hExpenditure

theorem dva_s19_publication_requires_prior_parliament_submission
    (f : DVASection19RegulationFacts)
    (h : DVASection19RegulationCompliant f)
    (hMade : f.regulationMade)
    (hPublished : f.regulationPublishedInGazette) :
    f.submittedToParliamentBeforeGazettePublication :=
  (h hMade).2.2.2.2.1 hPublished

theorem dva_s19_offence_penalty_is_fine_or_imprisonment_up_to_one_year
    (f : DVASection19RegulationFacts)
    (h : DVASection19RegulationCompliant f)
    (hMade : f.regulationMade)
    (hOffence : f.offenceProvisionIncluded) :
    ∃ penalty,
      f.offencePenalty = some penalty ∧
      DVASection19RegulationPenaltyCompliant penalty :=
  (h hMade).2.2.2.2.2 hOffence

private def s19Minister : DVASection1MinisterFacts :=
  { personIdentity := 19
    isCabinetMember := True
    responsibleForAdministrationOfJustice := True }

private def s19BasicFormsRegulation : DVASection19RegulationFacts :=
  { ministerFacts := s19Minister
    regulationMade := True
    subjects := [.prescribedForms]
    financialAssistanceForComplainantOrRespondentWithoutMeans := False
    financialAssistanceForWitnessAttendingProceedings := False
    legalAidFacts := none
    otherMatterIsRequiredToBePrescribed := False
    ministerDeemsOtherMatterNecessaryOrExpedientForObjects := False
    regulationMayResultInStateExpenditure := False
    consultedCabinetMemberResponsibleForFinance := False
    regulationPublishedInGazette := True
    submittedToParliamentBeforeGazettePublication := True
    offenceProvisionIncluded := False
    offencePenalty := none }

example : DVASection19RegulationCompliant s19BasicFormsRegulation := by
  simp [DVASection19RegulationCompliant,s19BasicFormsRegulation,
    DVASection1MinisterQualifies,s19Minister]

example : ¬ DVASection19RegulationCompliant
    { s19BasicFormsRegulation with
      regulationMayResultInStateExpenditure := True
      consultedCabinetMemberResponsibleForFinance := False } := by
  simp [DVASection19RegulationCompliant,s19BasicFormsRegulation,
    DVASection1MinisterQualifies,s19Minister]

example : ¬ DVASection19RegulationCompliant
    { s19BasicFormsRegulation with
      regulationPublishedInGazette := True
      submittedToParliamentBeforeGazettePublication := False } := by
  simp [DVASection19RegulationCompliant,s19BasicFormsRegulation,
    DVASection1MinisterQualifies,s19Minister]

example : ¬ DVASection19RegulationCompliant
    { s19BasicFormsRegulation with
      subjects := [.otherRequiredPrescribedMatter] } := by
  simp [DVASection19RegulationCompliant,s19BasicFormsRegulation,
    DVASection1MinisterQualifies,s19Minister]

example : DVASection19RegulationPenaltyCompliant (.imprisonmentMonths 12) := by
  simp [DVASection19RegulationPenaltyCompliant]

example : ¬ DVASection19RegulationPenaltyCompliant (.imprisonmentMonths 13) := by
  simp [DVASection19RegulationPenaltyCompliant]

example : DVASection19LegalAidProvisionCompliant
    { recipientCovered := fun recipient => recipient = .child
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True } := by
  simp [DVASection19LegalAidProvisionCompliant]

example : ¬ DVASection19LegalAidProvisionCompliant
    { recipientCovered := fun recipient => recipient = .child
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := False
      assistsWithApplicationForProtectionOrder := True } := by
  simp [DVASection19LegalAidProvisionCompliant]

example : DVASection19LegalAidChildRecipientQualifies
    { ageInYears := 17
      childRecipientCovered := True } := by
  exact ⟨by change 17 < 18; decide, True.intro⟩

example : ¬ DVASection19LegalAidChildRecipientQualifies
    { ageInYears := 18
      childRecipientCovered := True } := by
  simp [DVASection19LegalAidChildRecipientQualifies,
    DVASection1Child]

example : ¬ DVASection19LegalAidChildRecipientQualifies
    { ageInYears := 17
      childRecipientCovered := False } := by
  simp [DVASection19LegalAidChildRecipientQualifies,
    DVASection1Child]

end DomesticViolenceAct
