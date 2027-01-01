import DVAActOnly.Minister
import DVAActOnly.Complainant
import DVAActOnly.Definitions
import DVAActOnly.RespondentComplainantLink

namespace DomesticViolenceAct

/-!
# DVA section 19: regulation-making power and conditions

Section 19 is the substituted text under Act 14 of 2021, s 25. Its
commencement interval is unresolved under the binding source mandate. This
module formalises only the subject-matter options and conditions in the DVA;
it does not import or reproduce regulations.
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

structure DVASection19LegalAidProvisionFacts where
  recipientCovered : DVASection19LegalAidRecipient → Prop
  appropriateCasesOnly : Prop
  consultedLegalAidSouthAfrica : Prop
  assistsWithApplicationForProtectionOrder : Prop

theorem dva_s19_1_c_has_five_legal_aid_recipient_classes :
    dvaSection19LegalAidRecipients.length = 5 := by decide

theorem dva_s19_1_c_legal_aid_recipient_classes_are_duplicate_free :
    dvaSection19LegalAidRecipients.Nodup := by decide

def DVASection19LegalAidRecipientCoverageComplete
    (f : DVASection19LegalAidProvisionFacts) : Prop :=
  ∀ recipient, recipient ∈ dvaSection19LegalAidRecipients →
    f.recipientCovered recipient

structure DVASection19LegalAidChildRecipientEvidence where
  ageInYears : Nat
  recipientIdentity : Nat
  ageEvidenceRecipientIdentity : Nat

def DVASection19LegalAidChildRecipientQualifies
    (f : DVASection19LegalAidProvisionFacts)
    (e : DVASection19LegalAidChildRecipientEvidence) : Prop :=
  f.recipientCovered .child ∧
  DVASection1Child e.ageInYears ∧
  e.ageEvidenceRecipientIdentity = e.recipientIdentity

theorem dva_s19_1_c_child_recipient_uses_DVA_child_definition_and_same_identity
    (f : DVASection19LegalAidProvisionFacts)
    (e : DVASection19LegalAidChildRecipientEvidence)
    (h : DVASection19LegalAidChildRecipientQualifies f e) :
    DVASection1Child e.ageInYears ∧
      e.ageEvidenceRecipientIdentity = e.recipientIdentity := by
  rcases h with ⟨hCovered,hChild,hEvidence⟩
  exact ⟨hChild,hEvidence⟩

structure DVASection19LegalAidDisabilityRecipientEvidence where
  recipientIdentity : Nat
  disabilityEvidenceRecipientIdentity : Nat
  disabilityFacts : DVASection1DisabilityFacts

def DVASection19LegalAidDisabilityRecipientQualifies
    (f : DVASection19LegalAidProvisionFacts)
    (e : DVASection19LegalAidDisabilityRecipientEvidence) : Prop :=
  f.recipientCovered .personWithDisability ∧
  e.disabilityEvidenceRecipientIdentity = e.recipientIdentity ∧
  DVASection1DisabilityQualifies e.disabilityFacts

theorem dva_s19_1_c_disability_recipient_uses_DVA_definition_and_same_identity
    (f : DVASection19LegalAidProvisionFacts)
    (e : DVASection19LegalAidDisabilityRecipientEvidence)
    (h : DVASection19LegalAidDisabilityRecipientQualifies f e) :
    DVASection1DisabilityQualifies e.disabilityFacts ∧
      e.disabilityEvidenceRecipientIdentity = e.recipientIdentity := by
  rcases h with ⟨hCovered,hEvidence,hDisability⟩
  exact ⟨hDisability,hEvidence⟩

structure DVASection19LegalAidComplainantRecipientEvidence where
  recipientIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence

def DVASection19LegalAidComplainantRecipientQualifies
    (f : DVASection19LegalAidProvisionFacts)
    (e : DVASection19LegalAidComplainantRecipientEvidence) : Prop :=
  f.recipientCovered .complainant ∧
    DVASection1ComplainantQualifies e.complainantEvidence ∧
    DVASection1ComplainantPersonIdentity e.complainantEvidence =
      e.recipientIdentity

theorem dva_s19_1_c_complainant_recipient_uses_DVA_definition_and_same_identity
    (f : DVASection19LegalAidProvisionFacts)
    (e : DVASection19LegalAidComplainantRecipientEvidence)
    (h : DVASection19LegalAidComplainantRecipientQualifies f e) :
    DVASection1ComplainantQualifies e.complainantEvidence ∧
      DVASection1ComplainantPersonIdentity e.complainantEvidence =
        e.recipientIdentity :=
  ⟨h.2.1,h.2.2⟩

structure DVASection19LegalAidRespondentRecipientEvidence where
  recipientIdentity : Nat
  respondentComplainantLink : DVASection1RespondentComplainantDefinitionLinkFacts

def DVASection19LegalAidRespondentRecipientQualifies
    (f : DVASection19LegalAidProvisionFacts)
    (e : DVASection19LegalAidRespondentRecipientEvidence) : Prop :=
  f.recipientCovered .respondent ∧
    DVASection1RespondentComplainantDefinitionLinkQualifies
      e.respondentComplainantLink ∧
    e.respondentComplainantLink.respondentFacts.respondentIdentity =
      e.recipientIdentity

theorem dva_s19_1_c_respondent_recipient_uses_DVA_definition_and_same_identity
    (f : DVASection19LegalAidProvisionFacts)
    (e : DVASection19LegalAidRespondentRecipientEvidence)
    (h : DVASection19LegalAidRespondentRecipientQualifies f e) :
    DVASection1RespondentComplainantDefinitionLinkQualifies
        e.respondentComplainantLink ∧
      e.respondentComplainantLink.respondentFacts.respondentIdentity =
        e.recipientIdentity :=
  ⟨h.2.1,h.2.2⟩

structure DVASection19LegalAidOlderPersonRecipientEvidence where
  recipientIdentity : Nat
  qualificationEvidenceRecipientIdentity : Nat
  qualificationUnderReferencedDefinition : Prop

def DVASection19LegalAidOlderPersonRecipientQualifies
    (f : DVASection19LegalAidProvisionFacts)
    (e : DVASection19LegalAidOlderPersonRecipientEvidence) : Prop :=
  f.recipientCovered .olderPerson ∧
    e.qualificationUnderReferencedDefinition ∧
    e.qualificationEvidenceRecipientIdentity = e.recipientIdentity

theorem dva_s19_1_c_older_person_recipient_keeps_external_qualification_opaque
    (f : DVASection19LegalAidProvisionFacts)
    (e : DVASection19LegalAidOlderPersonRecipientEvidence)
    (h : DVASection19LegalAidOlderPersonRecipientQualifies f e) :
    e.qualificationUnderReferencedDefinition ∧
      e.qualificationEvidenceRecipientIdentity = e.recipientIdentity :=
  ⟨h.2.1,h.2.2⟩

theorem dva_s19_1_c_requires_all_five_legal_aid_recipient_classes
    (f : DVASection19LegalAidProvisionFacts)
    (h : DVASection19LegalAidRecipientCoverageComplete f) :
    ∀ recipient, recipient ∈ dvaSection19LegalAidRecipients →
      f.recipientCovered recipient := h

private def s19ComplainantEvidence : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 71
    respondentIdentity := 72
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := {
      complainantIdentity := 71
      respondentIdentity := 72
      route := .familyConsanguinityAffinityOrAdoption
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := True
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False }
    domesticViolenceFacts := {
      complainantIdentity := 71
      form := .physicalAbuse
      evidence := .physicalAbuse {
        complainantIdentity := 71
        mechanism := .physicalViolence
        directedAtComplainant := True
        substanceClass := none
        substanceAdministrationWithoutConsent := False } } }

example : DVASection19LegalAidDisabilityRecipientQualifies
    { recipientCovered := fun recipient => recipient = .personWithDisability
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    { recipientIdentity := 71
      disabilityEvidenceRecipientIdentity := 71
      disabilityFacts := {
        impairment := .sensory
        limitationSeverity := .moderate
        limitationOfFunctionOrDailyActivities := True
        impairmentCausesLimitationOfFunctionOrDailyActivities := True } } := by
  simp [DVASection19LegalAidDisabilityRecipientQualifies,
    DVASection1DisabilityQualifies]

example : ¬ DVASection19LegalAidDisabilityRecipientQualifies
    { recipientCovered := fun recipient => recipient = .personWithDisability
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    { recipientIdentity := 71
      disabilityEvidenceRecipientIdentity := 72
      disabilityFacts := {
        impairment := .sensory
        limitationSeverity := .moderate
        limitationOfFunctionOrDailyActivities := True
        impairmentCausesLimitationOfFunctionOrDailyActivities := True } } := by
  simp [DVASection19LegalAidDisabilityRecipientQualifies]



def DVASection19LegalAidComplainantRecipientQualifies
    (f : DVASection19LegalAidProvisionFacts) : Prop :=
  f.recipientCovered .complainant →
    ∃ evidence, f.complainantEvidence = some evidence ∧
      DVASection1ComplainantQualifies evidence ∧
      DVASection1ComplainantPersonIdentity evidence = f.recipientIdentity

theorem dva_s19_1_c_complainant_recipient_uses_DVA_definition_and_same_identity
    (f : DVASection19LegalAidProvisionFacts)
    (h : DVASection19LegalAidComplainantRecipientQualifies f)
    (hCovered : f.recipientCovered .complainant) :
    ∃ evidence, f.complainantEvidence = some evidence ∧
      DVASection1ComplainantQualifies evidence ∧
      DVASection1ComplainantPersonIdentity evidence = f.recipientIdentity :=
  h hCovered

def DVASection19LegalAidProvisionCompliant
    (f : DVASection19LegalAidProvisionFacts) : Prop :=
  (∃ recipient, f.recipientCovered recipient) ∧
    DVASection19LegalAidComplainantRecipientQualifies f ∧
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
  financialAssistanceForComplainantWithoutMeans : Prop
  financialAssistanceForRespondentWithoutMeans : Prop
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
            f.financialAssistanceForComplainantWithoutMeans ∧
              f.financialAssistanceForRespondentWithoutMeans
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

theorem dva_s19_1_b_i_requires_financial_assistance_for_both_party_classes
    (f : DVASection19RegulationFacts)
    (h : DVASection19RegulationCompliant f)
    (hMade : f.regulationMade)
    (hSubject : DVASection19RegulationSubject.financialAssistanceComplainantOrRespondent
      ∈ f.subjects) :
    f.financialAssistanceForComplainantWithoutMeans ∧
      f.financialAssistanceForRespondentWithoutMeans :=
  (h hMade).2.2.1
    DVASection19RegulationSubject.financialAssistanceComplainantOrRespondent
    hSubject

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
    financialAssistanceForComplainantWithoutMeans := False
    financialAssistanceForRespondentWithoutMeans := False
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

example : DVASection19RegulationCompliant
    { s19BasicFormsRegulation with
      subjects := [.financialAssistanceComplainantOrRespondent]
      financialAssistanceForComplainantWithoutMeans := True
      financialAssistanceForRespondentWithoutMeans := True } := by
  simp [DVASection19RegulationCompliant,s19BasicFormsRegulation,
    DVASection1MinisterQualifies,s19Minister]

example : ¬ DVASection19RegulationCompliant
    { s19BasicFormsRegulation with
      subjects := [.financialAssistanceComplainantOrRespondent]
      financialAssistanceForComplainantWithoutMeans := True
      financialAssistanceForRespondentWithoutMeans := False } := by
  simp [DVASection19RegulationCompliant,s19BasicFormsRegulation,
    DVASection1MinisterQualifies,s19Minister]

example : ¬ DVASection19RegulationCompliant
    { s19BasicFormsRegulation with
      subjects := [.financialAssistanceComplainantOrRespondent]
      financialAssistanceForComplainantWithoutMeans := False
      financialAssistanceForRespondentWithoutMeans := True } := by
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

private def s19AllLegalAidRecipients : DVASection19LegalAidProvisionFacts :=
  { recipientCovered := fun _ => True
    appropriateCasesOnly := True
    consultedLegalAidSouthAfrica := True
    assistsWithApplicationForProtectionOrder := True }

private def s19LegalAidRegulation : DVASection19RegulationFacts :=
  { s19BasicFormsRegulation with
    subjects := [.legalAidAtStateExpense]
    legalAidFacts := some s19AllLegalAidRecipients }

example : DVASection19RegulationCompliant s19LegalAidRegulation := by
  simp [DVASection19RegulationCompliant,s19LegalAidRegulation,
    DVASection1MinisterQualifies,s19Minister,
    DVASection19LegalAidProvisionCompliant,
    DVASection19LegalAidRecipientCoverageComplete,
    s19AllLegalAidRecipients,dvaSection19LegalAidRecipients]

example : ¬ DVASection19RegulationCompliant
    { s19LegalAidRegulation with
      legalAidFacts := some
        { s19AllLegalAidRecipients with
          recipientCovered := fun recipient => recipient != .olderPerson } } := by
  simp [DVASection19RegulationCompliant,s19LegalAidRegulation,
    DVASection1MinisterQualifies,s19Minister,
    DVASection19LegalAidProvisionCompliant,
    DVASection19LegalAidRecipientCoverageComplete,
    s19AllLegalAidRecipients,dvaSection19LegalAidRecipients]

example : ¬ DVASection19RegulationCompliant
    { s19BasicFormsRegulation with
      subjects := [.legalAidAtStateExpense]
      legalAidFacts := none } := by
  simp [DVASection19RegulationCompliant,s19BasicFormsRegulation,
    DVASection1MinisterQualifies,s19Minister]

example : DVASection19LegalAidProvisionCompliant s19AllLegalAidRecipients := by
  simp [DVASection19LegalAidProvisionCompliant,
    DVASection19LegalAidRecipientCoverageComplete,
    s19AllLegalAidRecipients,dvaSection19LegalAidRecipients]

example : ¬ DVASection19LegalAidProvisionCompliant
    { s19AllLegalAidRecipients with
      recipientCovered := fun recipient => recipient != .olderPerson } := by
  simp [DVASection19LegalAidProvisionCompliant,
    DVASection19LegalAidRecipientCoverageComplete,
    s19AllLegalAidRecipients,dvaSection19LegalAidRecipients]

example : DVASection19LegalAidChildRecipientQualifies
    { recipientCovered := fun recipient => recipient = .child
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    { ageInYears := 17
      recipientIdentity := 71
      ageEvidenceRecipientIdentity := 71 } := by
  simp [DVASection19LegalAidChildRecipientQualifies,DVASection1Child]

example : ¬ DVASection19LegalAidChildRecipientQualifies
    { recipientCovered := fun recipient => recipient = .child
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    { ageInYears := 18
      recipientIdentity := 71
      ageEvidenceRecipientIdentity := 71 } := by
  simp [DVASection19LegalAidChildRecipientQualifies,DVASection1Child]

example : ¬ DVASection19LegalAidChildRecipientQualifies
    { recipientCovered := fun recipient => recipient = .child
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    { ageInYears := 17
      recipientIdentity := 71
      ageEvidenceRecipientIdentity := 72 } := by
  simp [DVASection19LegalAidChildRecipientQualifies,DVASection1Child]

example : ¬ DVASection19LegalAidChildRecipientQualifies
    { recipientCovered := fun _ => False
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    { ageInYears := 17
      recipientIdentity := 71
      ageEvidenceRecipientIdentity := 71 } := by
  simp [DVASection19LegalAidChildRecipientQualifies,DVASection1Child]

private def s19ComplainantRecipientFacts : DVASection19LegalAidComplainantRecipientEvidence :=
  { recipientIdentity := 3
    complainantEvidence := s19ComplainantEvidence }

example : DVASection19LegalAidComplainantRecipientQualifies
    { recipientCovered := fun recipient => recipient = .complainant
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    s19ComplainantRecipientFacts := by
  simp [DVASection19LegalAidComplainantRecipientQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s19ComplainantEvidence,
    s19ComplainantRecipientFacts]

example : ¬ DVASection19LegalAidComplainantRecipientQualifies
    { recipientCovered := fun recipient => recipient = .complainant
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    { recipientIdentity := 73
      complainantEvidence := s19ComplainantEvidence } := by
  simp [DVASection19LegalAidComplainantRecipientQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s19ComplainantEvidence]

private def s19RespondentFacts : DVASection1RespondentFacts :=
  { respondentIdentity := 2
    complainantIdentity := 3
    domesticRelationshipEvidence :=
      DVASection1ComplainantPrimaryRelationshipEvidence s19ComplainantEvidence
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    respondentUsedOrAllegedlyUsedThirdPartyActor := False
    thirdPartyActorEvidence := none }

private def s19RespondentLink : DVASection1RespondentComplainantDefinitionLinkFacts :=
  { respondentFacts := s19RespondentFacts
    complainantEvidence := s19ComplainantEvidence }

private def s19RespondentRecipientFacts : DVASection19LegalAidRespondentRecipientEvidence :=
  { recipientIdentity := 2
    respondentComplainantLink := s19RespondentLink }

example : DVASection19LegalAidRespondentRecipientQualifies
    { recipientCovered := fun recipient => recipient = .respondent
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    s19RespondentRecipientFacts := by
  simp [DVASection19LegalAidRespondentRecipientQualifies,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s19ComplainantEvidence,
    s19RespondentFacts,s19RespondentLink,s19RespondentRecipientFacts]

example : ¬ DVASection19LegalAidRespondentRecipientQualifies
    { recipientCovered := fun recipient => recipient = .respondent
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    { recipientIdentity := 99
      respondentComplainantLink := s19RespondentLink } := by
  simp [DVASection19LegalAidRespondentRecipientQualifies,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,DVASection1RespondentDomesticRelationshipLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s19ComplainantEvidence,
    s19RespondentFacts,s19RespondentLink]

example : DVASection19LegalAidOlderPersonRecipientQualifies
    { recipientCovered := fun recipient => recipient = .olderPerson
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    { recipientIdentity := 81
      qualificationEvidenceRecipientIdentity := 81
      qualificationUnderReferencedDefinition := True } := by
  simp [DVASection19LegalAidOlderPersonRecipientQualifies]

example : ¬ DVASection19LegalAidOlderPersonRecipientQualifies
    { recipientCovered := fun recipient => recipient = .olderPerson
      appropriateCasesOnly := True
      consultedLegalAidSouthAfrica := True
      assistsWithApplicationForProtectionOrder := True }
    { recipientIdentity := 81
      qualificationEvidenceRecipientIdentity := 82
      qualificationUnderReferencedDefinition := True } := by
  simp [DVASection19LegalAidOlderPersonRecipientQualifies]

end DomesticViolenceAct
