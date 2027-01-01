import DVAActOnly.ClerkConsumersSections7To13
import DVAActOnly.Court
import DVAActOnly.Complainant
import DVAActOnly.PeaceOfficer

namespace DomesticViolenceAct

/-!
# DVA section 13(1)(a)–(b), (2): service identity and fee assistance

This module closes the affected-recipient and DVA-defined peace-officer
identity links for ordinary service, and models the retained subsection (2)
scheme duty. Prescribed manner and any external sheriff qualification remain
opaque; no regulations or external enactments are imported.
-/

/-- The section 13 service actor's peace-officer route consumes the DVA's
section 1 definition and binds the status evidence to the actual actor. -/
structure DVASection13ServiceActorDefinitionLink where
  actorFacts : DVASection13ServiceActorFacts
  peaceOfficerFacts : Option DVASection1PeaceOfficerFacts

def DVASection13ServiceActorDefinitionLinkedQualifies
    (f : DVASection13ServiceActorDefinitionLink) : Prop :=
  DVASection13ServiceActorQualifies f.actorFacts ∧
    (f.actorFacts.route = .peaceOfficer →
      ∃ peaceFacts,
        f.peaceOfficerFacts = some peaceFacts ∧
        peaceFacts.personIdentity = f.actorFacts.actorIdentity ∧
        DVASection1PeaceOfficerQualifies peaceFacts)

/-- Section 13(1)(a): the person actually served must be the person affected
by the particular document. -/
structure DVASection13AffectedRecipientFacts where
  serviceFacts : DVASection13ServiceFacts
  peaceOfficerFacts : Option DVASection1PeaceOfficerFacts
  servedPersonIdentity : Option Nat

def DVASection13AffectedRecipientCompliant
    (f : DVASection13AffectedRecipientFacts) : Prop :=
  DVASection13ServiceActorDefinitionLinkedQualifies
    { actorFacts := f.serviceFacts.serviceActorFacts
      peaceOfficerFacts := f.peaceOfficerFacts } ∧
    f.serviceFacts.serviceEffectedImmediately ∧
    f.serviceFacts.serviceInPrescribedManner ∧
    f.servedPersonIdentity = some f.serviceFacts.personAffectedIdentity

/-- Shared-residence hand service also binds a peace-officer route to
the DVA section 1 peace-officer definition. Clerk qualification remains
handled by the base shared-residence service predicate; sheriff qualification
remains opaque. -/
structure DVASection13SharedResidenceActorDefinitionLink where
  serviceFacts : DVASection13SharedResidencePersonalServiceFacts
  peaceOfficerFacts : Option DVASection1PeaceOfficerFacts

def DVASection13SharedResidenceServiceDefinitionLinkedCompliant
    (f : DVASection13SharedResidenceActorDefinitionLink) : Prop :=
  DVASection13SharedResidencePersonalServiceCompliant f.serviceFacts ∧
    (f.serviceFacts.serviceActorFacts.route = .peaceOfficer →
      ∃ peaceFacts,
        f.peaceOfficerFacts = some peaceFacts ∧
        peaceFacts.personIdentity = f.serviceFacts.serviceActorFacts.actorIdentity ∧
        DVASection1PeaceOfficerQualifies peaceFacts)

theorem dva_s13_1_b_shared_residence_peace_officer_requires_DVA_definition_link
    (f : DVASection13SharedResidenceActorDefinitionLink)
    (h : DVASection13SharedResidenceServiceDefinitionLinkedCompliant f)
    (hPeaceOfficer :
      f.serviceFacts.serviceActorFacts.route = .peaceOfficer) :
    ∃ peaceFacts,
      f.peaceOfficerFacts = some peaceFacts ∧
      peaceFacts.personIdentity = f.serviceFacts.serviceActorFacts.actorIdentity ∧
      DVASection1PeaceOfficerQualifies peaceFacts :=
  h.2 hPeaceOfficer

/-- The retained section 13(2) duty requires the court, in appropriate cases, to make available assistance to the complainant or respondent to defray service costs. The Act does not define 'appropriate cases' as a means test; the model therefore preserves the court's appropriateness determination as an explicit fact and does not formalise regulations or create a direct individual payment order. -/
structure DVASection13FinancialAssistanceSchemeFacts where
  complainantAppropriateCasesCovered : Prop
  respondentAppropriateCasesCovered : Prop

def DVASection13FinancialAssistanceSchemeCompliant
    (f : DVASection13FinancialAssistanceSchemeFacts) : Prop :=
  f.complainantAppropriateCasesCovered ∧ f.respondentAppropriateCasesCovered

inductive DVASection13FeeBeneficiary
  | complainant
  | respondent
  deriving DecidableEq, Repr

structure DVASection13ServiceFeeFacts where
  serviceDocumentIdentity : Nat
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  courtDeterminedCaseAppropriate : Prop
  serviceIsUnderThisAct : Prop
  feeForServiceIsPayable : Prop
  complainantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  respondentIdentity : Nat
  beneficiaryRole : DVASection13FeeBeneficiary
  beneficiaryIdentity : Nat

def DVASection13ServiceFeeAssistanceCompliant
    (scheme : DVASection13FinancialAssistanceSchemeFacts)
    (f : DVASection13ServiceFeeFacts) : Prop :=
  DVASection13FinancialAssistanceSchemeCompliant scheme ∧
    (f.serviceIsUnderThisAct ∧
      f.feeForServiceIsPayable ∧
      f.courtDeterminedCaseAppropriate →
      (f.courtFacts.courtIdentity = f.courtIdentity ∧
        DVASection1CourtQualifies f.courtFacts ∧
        (match f.beneficiaryRole with
         | .complainant =>
             DVASection1ComplainantQualifies f.complainantEvidence ∧
               DVASection1ComplainantPersonIdentity f.complainantEvidence =
                 f.complainantIdentity ∧
               f.beneficiaryIdentity = f.complainantIdentity ∧
               scheme.complainantAppropriateCasesCovered
         | .respondent =>
             f.beneficiaryIdentity = f.respondentIdentity ∧
               scheme.respondentAppropriateCasesCovered)))

theorem dva_s13_1_a_requires_same_affected_recipient
    (f : DVASection13AffectedRecipientFacts)
    (h : DVASection13AffectedRecipientCompliant f) :
    f.servedPersonIdentity = some f.serviceFacts.personAffectedIdentity :=
  h.2.2.2

theorem dva_s13_2_requires_both_party_classes_in_assistance_scheme
    (f : DVASection13FinancialAssistanceSchemeFacts)
    (h : DVASection13FinancialAssistanceSchemeCompliant f) :
    f.complainantAppropriateCasesCovered ∧ f.respondentAppropriateCasesCovered :=
  h

theorem dva_s13_2_triggered_fee_requires_scheme_coverage
    (scheme : DVASection13FinancialAssistanceSchemeFacts)
    (f : DVASection13ServiceFeeFacts)
    (h : DVASection13ServiceFeeAssistanceCompliant scheme f)
    (hService : f.serviceIsUnderThisAct)
    (hFee : f.feeForServiceIsPayable)
    (hAppropriate : f.courtDeterminedCaseAppropriate) :
    f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts ∧
      (match f.beneficiaryRole with
       | .complainant =>
           DVASection1ComplainantQualifies f.complainantEvidence ∧
             DVASection1ComplainantPersonIdentity f.complainantEvidence =
               f.complainantIdentity ∧
             f.beneficiaryIdentity = f.complainantIdentity ∧
             scheme.complainantAppropriateCasesCovered
       | .respondent =>
           f.beneficiaryIdentity = f.respondentIdentity ∧
             scheme.respondentAppropriateCasesCovered) :=
  h.2 ⟨hService,hFee,hAppropriate⟩

private def s13Clerk : DVASection1ClerkOfCourtFacts :=
  { personIdentity := 13
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }

private def s13FeeCourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }


private def s13OrdinaryService : DVASection13ServiceFacts :=
  { serviceActorFacts :=
      { route := .clerk
        actorIdentity := 13
        clerkFacts := some s13Clerk
        sheriffFacts := none
        peaceOfficerFacts := none }
    personAffectedIdentity := 21
    documentIdentity := 31
    serviceLocation := .residence
    serviceEffectedImmediately := True
    serviceInPrescribedManner := True }

example : DVASection13AffectedRecipientCompliant
    { serviceFacts := s13OrdinaryService
      peaceOfficerFacts := none
      servedPersonIdentity := some 21 } := by
  simp [DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    s13OrdinaryService,s13Clerk,DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection13AffectedRecipientCompliant
    { serviceFacts := s13OrdinaryService
      peaceOfficerFacts := none
      servedPersonIdentity := some 22 } := by
  simp [DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,
    s13OrdinaryService,s13Clerk,DVASection1ClerkOfCourtQualifies]

example : DVASection13ServiceActorDefinitionLinkedQualifies
    { actorFacts :=
        { route := .peaceOfficer
          actorIdentity := 40
          clerkFacts := none
          sheriffFacts := none
          peaceOfficerFacts := some {
            personIdentity := 40
            qualifiesAsPeaceOfficerUnderReferencedSection1 := True } }
      peaceOfficerFacts := some
        { personIdentity := 40
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True } } := by
  simp [DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,DVASection1PeaceOfficerQualifies]

example : ¬ DVASection13ServiceActorDefinitionLinkedQualifies
    { actorFacts :=
        { route := .peaceOfficer
          actorIdentity := 40
          clerkFacts := none
          sheriffFacts := none
          peaceOfficerFacts := some {
            personIdentity := 40
            qualifiesAsPeaceOfficerUnderReferencedSection1 := True } }
      peaceOfficerFacts := some
        { personIdentity := 41
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True } } := by
  simp [DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,DVASection1PeaceOfficerQualifies]


private def s13PeaceOfficerService : DVASection13ServiceFacts :=
  { serviceActorFacts :=
      { route := .peaceOfficer
        actorIdentity := 40
        clerkFacts := none
        sheriffFacts := none
        peaceOfficerFacts := some {
          personIdentity := 40
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True } }
    personAffectedIdentity := 21
    documentIdentity := 32
    serviceLocation := .employment
    serviceEffectedImmediately := True
    serviceInPrescribedManner := True }

example : DVASection13AffectedRecipientCompliant
    { serviceFacts := s13PeaceOfficerService
      peaceOfficerFacts := some
        { personIdentity := 40
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
      servedPersonIdentity := some 21 } := by
  simp [DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,s13PeaceOfficerService,
    DVASection1PeaceOfficerQualifies]

example : ¬ DVASection13AffectedRecipientCompliant
    { serviceFacts := s13PeaceOfficerService
      peaceOfficerFacts := some
        { personIdentity := 41
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
      servedPersonIdentity := some 21 } := by
  simp [DVASection13AffectedRecipientCompliant,
    DVASection13ServiceActorDefinitionLinkedQualifies,
    DVASection13ServiceActorQualifies,s13PeaceOfficerService,
    DVASection1PeaceOfficerQualifies]

private def s13SharedPeaceOfficerService :
    DVASection13SharedResidencePersonalServiceFacts :=
  { serviceActorFacts :=
      { route := .peaceOfficer
        actorIdentity := 50
        clerkFacts := none
        sheriffFacts := none
        peaceOfficerFacts := some {
          personIdentity := 50
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True } }
    complainantIdentity := 21
    respondentIdentity := 22
    complainantAndRespondentShareSameResidence := True
    documentIdentity := 71
    documentGroup := .documentsUnderSection5_3aOr5_4Or6_5a
    recipientIdentity := 22
    serviceEffectedByHand := True
    recipientPersonallyServed := True }

example : DVASection13SharedResidenceServiceDefinitionLinkedCompliant
    { serviceFacts := s13SharedPeaceOfficerService
      peaceOfficerFacts := some
        { personIdentity := 50
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True } } := by
  simp [DVASection13SharedResidenceServiceDefinitionLinkedCompliant,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,s13SharedPeaceOfficerService,
    DVASection1PeaceOfficerQualifies]

example : ¬ DVASection13SharedResidenceServiceDefinitionLinkedCompliant
    { serviceFacts := s13SharedPeaceOfficerService
      peaceOfficerFacts := some
        { personIdentity := 51
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True } } := by
  simp [DVASection13SharedResidenceServiceDefinitionLinkedCompliant,
    DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,s13SharedPeaceOfficerService,
    DVASection1PeaceOfficerQualifies]

private def s13ComplainantEvidence : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 3
    respondentIdentity := 2
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := {
      complainantIdentity := 3
      respondentIdentity := 2
      route := .familyConsanguinityAffinityOrAdoption
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := True
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False }
    domesticViolenceFacts := {
      complainantIdentity := 3
      form := .physicalAbuse
      evidence := .physicalAbuse {
        complainantIdentity := 3
        mechanism := .physicalViolence
        directedAtComplainant := True
        substanceClass := none
        substanceAdministrationWithoutConsent := False } } }

example : DVASection13ServiceFeeAssistanceCompliant
    { complainantAppropriateCasesCovered := True
      respondentAppropriateCasesCovered := True }
    { serviceDocumentIdentity := 1
      courtIdentity := 1
      courtFacts := s13FeeCourtFacts
      serviceIsUnderThisAct := True
      feeForServiceIsPayable := True
      complainantIdentity := 3
      complainantEvidence := s13ComplainantEvidence
      respondentIdentity := 2
      beneficiaryRole := .respondent
      beneficiaryIdentity := 2
      courtDeterminedCaseAppropriate := True } := by
  simp [DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1CourtQualifies, s13FeeCourtFacts]

example : ¬ DVASection13ServiceFeeAssistanceCompliant
    { complainantAppropriateCasesCovered := True
      respondentAppropriateCasesCovered := False }
    { serviceDocumentIdentity := 1
      courtIdentity := 1
      courtFacts := s13FeeCourtFacts
      serviceIsUnderThisAct := True
      feeForServiceIsPayable := True
      complainantIdentity := 3
      complainantEvidence := s13ComplainantEvidence
      respondentIdentity := 2
      beneficiaryRole := .respondent
      beneficiaryIdentity := 2
      courtDeterminedCaseAppropriate := True } := by
  simp [DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1CourtQualifies, s13FeeCourtFacts]

example : ¬ DVASection13ServiceFeeAssistanceCompliant
    { complainantAppropriateCasesCovered := True
      respondentAppropriateCasesCovered := True }
    { serviceDocumentIdentity := 1
      courtIdentity := 1
      courtFacts := s13FeeCourtFacts
      serviceIsUnderThisAct := True
      feeForServiceIsPayable := True
      complainantIdentity := 3
      complainantEvidence := s13ComplainantEvidence
      respondentIdentity := 2
      beneficiaryRole := .respondent
      beneficiaryIdentity := 99
      courtDeterminedCaseAppropriate := True } := by
  simp [DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1CourtQualifies, s13FeeCourtFacts]


example : DVASection13ServiceFeeAssistanceCompliant
    { complainantAppropriateCasesCovered := True
      respondentAppropriateCasesCovered := True }
    { serviceDocumentIdentity := 1
      courtIdentity := 1
      courtFacts := s13FeeCourtFacts
      serviceIsUnderThisAct := True
      feeForServiceIsPayable := True
      complainantIdentity := 3
      complainantEvidence := s13ComplainantEvidence
      respondentIdentity := 2
      beneficiaryRole := .complainant
      beneficiaryIdentity := 3
      courtDeterminedCaseAppropriate := True } := by
  simp [DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s13ComplainantEvidence]

example : ¬ DVASection13ServiceFeeAssistanceCompliant
    { complainantAppropriateCasesCovered := True
      respondentAppropriateCasesCovered := True }
    { serviceDocumentIdentity := 1
      courtIdentity := 1
      courtFacts := s13FeeCourtFacts
      serviceIsUnderThisAct := True
      feeForServiceIsPayable := True
      complainantIdentity := 3
      complainantEvidence := s13ComplainantEvidence
      respondentIdentity := 2
      beneficiaryRole := .complainant
      beneficiaryIdentity := 99
      courtDeterminedCaseAppropriate := True } := by
  simp [DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s13ComplainantEvidence]

example : ¬ DVASection13ServiceFeeAssistanceCompliant
    { complainantAppropriateCasesCovered := True
      respondentAppropriateCasesCovered := True }
    { serviceDocumentIdentity := 1
      courtIdentity := 1
      courtFacts := { s13FeeCourtFacts with courtIdentity := 2 }
      serviceIsUnderThisAct := True
      feeForServiceIsPayable := True
      complainantIdentity := 3
      complainantEvidence := s13ComplainantEvidence
      respondentIdentity := 2
      beneficiaryRole := .respondent
      beneficiaryIdentity := 2
      courtDeterminedCaseAppropriate := True } := by
  simp [DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1CourtQualifies,s13FeeCourtFacts]

example : ¬ DVASection13ServiceFeeAssistanceCompliant
    { complainantAppropriateCasesCovered := True
      respondentAppropriateCasesCovered := True }
    { serviceDocumentIdentity := 1
      courtIdentity := 1
      courtFacts := { s13FeeCourtFacts with
        magistratesCourtForDistrictContemplatedUnderReferencedAct := False }
      serviceIsUnderThisAct := True
      feeForServiceIsPayable := True
      complainantIdentity := 3
      complainantEvidence := s13ComplainantEvidence
      respondentIdentity := 2
      beneficiaryRole := .respondent
      beneficiaryIdentity := 2
      courtDeterminedCaseAppropriate := True } := by
  simp [DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1CourtQualifies,s13FeeCourtFacts]

example : DVASection13ServiceFeeAssistanceCompliant
    { complainantAppropriateCasesCovered := True
      respondentAppropriateCasesCovered := True }
    { serviceDocumentIdentity := 1
      courtIdentity := 1
      courtFacts := { s13FeeCourtFacts with courtIdentity := 2 }
      serviceIsUnderThisAct := True
      feeForServiceIsPayable := True
      complainantIdentity := 3
      complainantEvidence := s13ComplainantEvidence
      respondentIdentity := 2
      beneficiaryRole := .respondent
      beneficiaryIdentity := 99
      courtDeterminedCaseAppropriate := False } := by
  simp [DVASection13ServiceFeeAssistanceCompliant,
    DVASection13FinancialAssistanceSchemeCompliant,
    DVASection1CourtQualifies, s13FeeCourtFacts]

end DomesticViolenceAct
