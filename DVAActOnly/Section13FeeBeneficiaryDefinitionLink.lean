import DVAActOnly.Section13ServiceAndFees
import DVAActOnly.RespondentComplainantLink

namespace DomesticViolenceAct

/-!
# DVA section 13(2) — respondent fee-beneficiary definition link

The section 13(2) fee-assistance scheme names the DVA-defined complainant
and respondent classes. The existing service-fee predicate already binds
the complainant branch to the DVA s 1 complainant definition. This bridge
adds the corresponding DVA s 1 respondent/complainant definition link for
the respondent branch, without importing external means-testing or service
rules.
-/

structure DVASection13FeeBeneficiaryDefinitionLinkFacts where
  scheme : DVASection13FinancialAssistanceSchemeFacts
  feeFacts : DVASection13ServiceFeeFacts
  actualServiceDocumentIdentity : Nat
  respondentLinkFacts : Option DVASection1RespondentComplainantDefinitionLinkFacts

def DVASection13FeeBeneficiaryDefinitionLinkedCompliant
    (f : DVASection13FeeBeneficiaryDefinitionLinkFacts) : Prop :=
  DVASection13ServiceFeeAssistanceCompliant f.scheme f.feeFacts ∧
  (f.feeFacts.serviceDocumentIdentity = f.actualServiceDocumentIdentity ∧
    (f.feeFacts.beneficiaryRole = .complainant ∨
      ((f.feeFacts.serviceIsUnderThisAct ∧
        f.feeFacts.feeForServiceIsPayable ∧
        f.feeFacts.courtDeterminedCaseAppropriate) →
        ∃ respondentLink,
          f.respondentLinkFacts = some respondentLink ∧
          DVASection1RespondentComplainantDefinitionLinkQualifies respondentLink ∧
          respondentLink.respondentFacts.respondentIdentity =
            f.feeFacts.respondentIdentity ∧
          respondentLink.respondentFacts.complainantIdentity =
            f.feeFacts.complainantIdentity)))

theorem dva_s13_2_respondent_fee_beneficiary_requires_DVA_respondent_link
    (f : DVASection13FeeBeneficiaryDefinitionLinkFacts)
    (h : DVASection13FeeBeneficiaryDefinitionLinkedCompliant f)
    (hRespondent : f.feeFacts.beneficiaryRole = .respondent)
    (hService : f.feeFacts.serviceIsUnderThisAct)
    (hFee : f.feeFacts.feeForServiceIsPayable)
    (hAppropriate : f.feeFacts.courtDeterminedCaseAppropriate) :
    ∃ respondentLink,
      f.respondentLinkFacts = some respondentLink ∧
      DVASection1RespondentComplainantDefinitionLinkQualifies respondentLink ∧
      respondentLink.respondentFacts.respondentIdentity =
        f.feeFacts.respondentIdentity ∧
      respondentLink.respondentFacts.complainantIdentity =
        f.feeFacts.complainantIdentity := by
  rcases h with ⟨_hServiceFee, ⟨_hDocument, hRoleOrConditionalLink⟩⟩
  rcases hRoleOrConditionalLink with hComplainant | hRespondentLink
  · exact False.elim (by rw [hRespondent] at hComplainant; contradiction)
  · exact hRespondentLink ⟨hService,hFee,hAppropriate⟩

theorem dva_s13_2_complainant_fee_beneficiary_uses_existing_DVA_complainant_link
    (f : DVASection13FeeBeneficiaryDefinitionLinkFacts)
    (h : DVASection13FeeBeneficiaryDefinitionLinkedCompliant f)
    (hComplainant : f.feeFacts.beneficiaryRole = .complainant)
    (hService : f.feeFacts.serviceIsUnderThisAct)
    (hFee : f.feeFacts.feeForServiceIsPayable)
    (hAppropriate : f.feeFacts.courtDeterminedCaseAppropriate) :
    DVASection1ComplainantQualifies f.feeFacts.complainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.feeFacts.complainantEvidence =
        f.feeFacts.complainantIdentity ∧
      f.feeFacts.beneficiaryIdentity = f.feeFacts.complainantIdentity :=
  by
    have hTriggered := dva_s13_2_triggered_fee_requires_scheme_coverage
      f.scheme f.feeFacts h.1 hService hFee hAppropriate
    rw [hComplainant] at hTriggered
    rcases hTriggered with ⟨hQualifies,hIdentity,hBeneficiary,_hScheme⟩
    exact ⟨hQualifies,hIdentity,hBeneficiary⟩

private def s13FeeRelationship (complainant respondent : Nat) :
    DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := complainant
    respondentIdentity := respondent
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def s13FeeDomesticViolence (complainant : Nat) :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := complainant
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := complainant
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def s13FeeComplainantEvidence (complainant respondent : Nat) :
    DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := complainant
    respondentIdentity := respondent
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := s13FeeRelationship complainant respondent
    domesticViolenceFacts := s13FeeDomesticViolence complainant }

private def s13FeeRespondentFacts (complainant respondent : Nat) :
    DVASection1RespondentFacts :=
  { respondentIdentity := respondent
    complainantIdentity := complainant
    domesticRelationshipEvidence := s13FeeRelationship complainant respondent
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    respondentUsedOrAllegedlyUsedThirdPartyActor := False
    thirdPartyActorEvidence := none }

private def s13FeeRespondentLink (complainant respondent : Nat) :
    DVASection1RespondentComplainantDefinitionLinkFacts :=
  { respondentFacts := s13FeeRespondentFacts complainant respondent
    complainantEvidence := s13FeeComplainantEvidence complainant respondent }

private def s13FeeScheme : DVASection13FinancialAssistanceSchemeFacts :=
  { complainantAppropriateCasesCovered := True
    respondentAppropriateCasesCovered := True }

private def s13FeeCourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }


private def s13RespondentFeeFacts : DVASection13ServiceFeeFacts :=
  { serviceDocumentIdentity := 31
    courtIdentity := 1
    courtFacts := s13FeeCourtFacts
    serviceIsUnderThisAct := True
    feeForServiceIsPayable := True
    complainantIdentity := 10
    complainantEvidence := s13FeeComplainantEvidence 10 20
    respondentIdentity := 20
    beneficiaryRole := .respondent
    beneficiaryIdentity := 20
    courtDeterminedCaseAppropriate := True }

private def s13RespondentFeeLink :
    DVASection13FeeBeneficiaryDefinitionLinkFacts :=
  { scheme := s13FeeScheme
    feeFacts := s13RespondentFeeFacts
    actualServiceDocumentIdentity := 31
    respondentLinkFacts := some (s13FeeRespondentLink 10 20) }

example : DVASection13FeeBeneficiaryDefinitionLinkedCompliant
    s13RespondentFeeLink := by
  simp [DVASection13FeeBeneficiaryDefinitionLinkedCompliant,
    DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    s13RespondentFeeLink,s13RespondentFeeFacts,s13FeeScheme,
    s13FeeRespondentLink,s13FeeRespondentFacts,
    s13FeeComplainantEvidence,s13FeeRelationship,s13FeeDomesticViolence]

example : ¬ DVASection13FeeBeneficiaryDefinitionLinkedCompliant
    { s13RespondentFeeLink with
      feeFacts := { s13RespondentFeeFacts with beneficiaryIdentity := 99 } } := by
  simp [DVASection13FeeBeneficiaryDefinitionLinkedCompliant,
    DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    s13RespondentFeeLink,s13RespondentFeeFacts,s13FeeScheme,
    s13FeeRespondentLink,s13FeeRespondentFacts,
    s13FeeComplainantEvidence,s13FeeRelationship,s13FeeDomesticViolence]

example : ¬ DVASection13FeeBeneficiaryDefinitionLinkedCompliant
    { s13RespondentFeeLink with
      respondentLinkFacts := none } := by
  simp [DVASection13FeeBeneficiaryDefinitionLinkedCompliant,
    DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    s13RespondentFeeLink,s13RespondentFeeFacts,s13FeeScheme,
    s13FeeRespondentLink,s13FeeRespondentFacts,
    s13FeeComplainantEvidence,s13FeeRelationship,s13FeeDomesticViolence]


example : ¬ DVASection13FeeBeneficiaryDefinitionLinkedCompliant
    { s13RespondentFeeLink with actualServiceDocumentIdentity := 32 } := by
  simp [DVASection13FeeBeneficiaryDefinitionLinkedCompliant,
    DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1RespondentComplainantDefinitionLinkQualifies,
    DVASection1RespondentQualifies,
    DVASection1RespondentDomesticRelationshipLinked,
    DVASection1DomesticRelationshipEstablished,
    DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1ComplainantPrimaryPersonIdentity,
    DVASection1ComplainantPrimaryRespondentIdentity,
    DVASection1ComplainantPrimaryRelationshipEvidence,
    s13RespondentFeeLink,s13RespondentFeeFacts,s13FeeScheme,
    s13FeeRespondentLink,s13FeeRespondentFacts,
    s13FeeComplainantEvidence,s13FeeRelationship,s13FeeDomesticViolence]


example : DVASection13FeeBeneficiaryDefinitionLinkedCompliant
    { s13RespondentFeeLink with
      feeFacts := {
        s13RespondentFeeFacts with
        courtDeterminedCaseAppropriate := False }
      respondentLinkFacts := none } := by
  simp [DVASection13FeeBeneficiaryDefinitionLinkedCompliant,
    DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    s13RespondentFeeLink,s13RespondentFeeFacts,s13FeeScheme]

end DomesticViolenceAct
