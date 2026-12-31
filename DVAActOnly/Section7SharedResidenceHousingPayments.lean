import DVAActOnly.Court
import DVAActOnly.Complainant

namespace DomesticViolenceAct

/-!
# DVA sections 7(1)(c) and 7(3): shared-residence prohibition and housing payments

Section 7(1)(c) permits a protection-order prohibition against entering a
residence shared by the complainant and respondent only where the court
considers it to be in the complainant's best interests. The order source is
limited to a section 5 or section 6 protection order. Direct complainant
evidence must name the same respondent as the prohibition facts; the
child-in-care extension has no invented respondent field. Section 7(3)
permits rent, mortgage or both payment obligations only in that same
shared-residence prohibition setting, with the respondent as payer and
regard to both parties' financial needs and resources.

The shared-residence fact itself is retained as an opaque DVA factual input.
No external property, housing, family or financial law is imported.
-/

inductive DVASection7ProtectionOrderSource
  | section5
  | section6
  deriving DecidableEq, Repr

/-- Direct complainant evidence must identify the respondent named in the
section 7(1)(c) prohibition. The child-in-care extension carries no separate
respondent identity, so its application-level respondent remains explicit. -/
def DVASection7_1_CComplainantRespondentIdentityLinked
    (evidence : DVASection1ComplainantEvidence)
    (respondentIdentity : Nat) : Prop :=
  match evidence with
  | .direct facts => facts.respondentIdentity = respondentIdentity
  | .childInCare _ => True

/-- Section 7(1)(c): the court's discretionary shared-residence entry
prohibition. The prohibition is available only through a protection order
under section 5 or 6 and only on the complainant's best-interests basis. -/
structure DVASection7_1_CSharedResidenceProhibitionFacts where
  protectionOrderIdentity : Nat
  protectionOrderSource : DVASection7ProtectionOrderSource
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  complainantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  respondentIdentity : Nat
  sharedResidenceIdentity : Nat
  sharedByComplainantAndRespondent : Prop
  courtSatisfiedBestInterestsOfComplainant : Prop
  prohibitionImposed : Prop

def DVASection7_1_CSharedResidenceProhibitionPermitted
    (f : DVASection7_1_CSharedResidenceProhibitionFacts) : Prop :=
  f.prohibitionImposed →
    (f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts ∧
      DVASection1ComplainantQualifies f.complainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.complainantEvidence =
        f.complainantIdentity ∧
      DVASection7_1_CComplainantRespondentIdentityLinked
        f.complainantEvidence f.respondentIdentity ∧
      f.sharedByComplainantAndRespondent ∧
      f.courtSatisfiedBestInterestsOfComplainant)

theorem dva_s7_1_c_shared_residence_prohibition_requires_DVA_court_and_best_interests
    (f : DVASection7_1_CSharedResidenceProhibitionFacts)
    (h : DVASection7_1_CSharedResidenceProhibitionPermitted f)
    (hImposed : f.prohibitionImposed) :
    f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts ∧
      DVASection1ComplainantQualifies f.complainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.complainantEvidence =
        f.complainantIdentity ∧
      DVASection7_1_CComplainantRespondentIdentityLinked
        f.complainantEvidence f.respondentIdentity ∧
      f.sharedByComplainantAndRespondent ∧
      f.courtSatisfiedBestInterestsOfComplainant :=
  h hImposed

/-- The payment categories expressly named in section 7(3). -/
inductive DVASection7_3HousingPaymentKind
  | rent
  | mortgage
  deriving DecidableEq, Repr

def dvaSection7_3HousingPaymentKinds : List DVASection7_3HousingPaymentKind :=
  [.rent,.mortgage]

theorem dva_s7_3_has_two_named_housing_payment_kinds :
    dvaSection7_3HousingPaymentKinds.length = 2 := by decide

/-- Section 7(3): any rent/mortgage obligation imposed on the respondent
must attach to the same section 7(1)(c) prohibition, protection order,
parties and shared residence, and the court must have regard to the
financial needs and resources of both parties. The list permits either or
both named payment kinds. -/
structure DVASection7_3HousingPaymentFacts where
  protectionOrderIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  paymentResidenceIdentity : Nat
  obligationBearerIdentity : Nat
  prohibitionFacts : DVASection7_1_CSharedResidenceProhibitionFacts
  paymentKinds : List DVASection7_3HousingPaymentKind
  obligationImposed : Prop
  courtHadRegardToComplainantFinancialNeedsAndResources : Prop
  courtHadRegardToRespondentFinancialNeedsAndResources : Prop

def DVASection7_3HousingPaymentPermitted
    (f : DVASection7_3HousingPaymentFacts) : Prop :=
  f.obligationImposed →
    (f.protectionOrderIdentity =
        f.prohibitionFacts.protectionOrderIdentity ∧
      f.complainantIdentity =
        f.prohibitionFacts.complainantIdentity ∧
      f.respondentIdentity =
        f.prohibitionFacts.respondentIdentity ∧
      f.paymentResidenceIdentity =
        f.prohibitionFacts.sharedResidenceIdentity ∧
      f.obligationBearerIdentity = f.prohibitionFacts.respondentIdentity ∧
      f.prohibitionFacts.prohibitionImposed ∧
      DVASection7_1_CSharedResidenceProhibitionPermitted f.prohibitionFacts ∧
      f.paymentKinds ≠ [] ∧
      f.courtHadRegardToComplainantFinancialNeedsAndResources ∧
      f.courtHadRegardToRespondentFinancialNeedsAndResources)

theorem dva_s7_3_housing_payment_requires_shared_residence_prohibition_and_both_party_finances
    (f : DVASection7_3HousingPaymentFacts)
    (h : DVASection7_3HousingPaymentPermitted f)
    (hImposed : f.obligationImposed) :
    f.prohibitionFacts.prohibitionImposed ∧
      DVASection7_1_CSharedResidenceProhibitionPermitted f.prohibitionFacts ∧
      f.paymentKinds ≠ [] ∧
      f.courtHadRegardToComplainantFinancialNeedsAndResources ∧
      f.courtHadRegardToRespondentFinancialNeedsAndResources := by
  rcases h hImposed with
    ⟨_, _, _, _, _, hProhibition, hProhibitionPermitted,
      hPaymentKinds, hComplainantFinances, hRespondentFinances⟩
  exact ⟨hProhibition,hProhibitionPermitted,hPaymentKinds,
    hComplainantFinances,hRespondentFinances⟩

private def s7_1_cComplainantEvidence (respondent : Nat) : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 2
    respondentIdentity := respondent
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := {
      complainantIdentity := 2
      respondentIdentity := 3
      route := .familyConsanguinityAffinityOrAdoption
      marriedUnderLawCustomOrReligion := False
      cohabitedInNatureOfMarriage := False
      parentOrHadParentalResponsibility := False
      familyRelatedByConsanguinityAffinityOrAdoption := True
      engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
      closeRelationshipAssessment := none
      sharedOrFormerlySharedResidence := False }
    domesticViolenceFacts := {
      complainantIdentity := 2
      form := .physicalAbuse
      evidence := .physicalAbuse {
        complainantIdentity := 2
        mechanism := .physicalViolence
        directedAtComplainant := True
        substanceClass := none
        substanceAdministrationWithoutConsent := False } } }

private def s7_1_cFixture : DVASection7_1_CSharedResidenceProhibitionFacts :=
  { protectionOrderIdentity := 10
    protectionOrderSource := .section6
    courtIdentity := 1
    courtFacts :=
      { courtIdentity := 1
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
    complainantIdentity := 2
    complainantEvidence := s7_1_cComplainantEvidence 3
    respondentIdentity := 3
    sharedResidenceIdentity := 4
    sharedByComplainantAndRespondent := True
    courtSatisfiedBestInterestsOfComplainant := True
    prohibitionImposed := True }

private def s7_3Fixture : DVASection7_3HousingPaymentFacts :=
  { protectionOrderIdentity := 10
    complainantIdentity := 2
    respondentIdentity := 3
    paymentResidenceIdentity := 4
    obligationBearerIdentity := 3
    prohibitionFacts := s7_1_cFixture
    paymentKinds := [.rent,.mortgage]
    obligationImposed := True
    courtHadRegardToComplainantFinancialNeedsAndResources := True
    courtHadRegardToRespondentFinancialNeedsAndResources := True }

example : DVASection7_1_CSharedResidenceProhibitionPermitted s7_1_cFixture := by
  simp [DVASection7_1_CSharedResidenceProhibitionPermitted,s7_1_cFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1_cComplainantEvidence,DVASection7_1_CComplainantRespondentIdentityLinked]


example : DVASection7_1_CSharedResidenceProhibitionPermitted
    { s7_1_cFixture with protectionOrderSource := .section5 } := by
  simp [DVASection7_1_CSharedResidenceProhibitionPermitted,
    DVASection7_1_CComplainantRespondentIdentityLinked,s7_1_cFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1_cComplainantEvidence]

example : ¬ DVASection7_1_CSharedResidenceProhibitionPermitted
    { s7_1_cFixture with complainantIdentity := 9 } := by
  simp [DVASection7_1_CSharedResidenceProhibitionPermitted,s7_1_cFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1_cComplainantEvidence,DVASection7_1_CComplainantRespondentIdentityLinked]


example : ¬ DVASection7_1_CSharedResidenceProhibitionPermitted
    { s7_1_cFixture with
      complainantEvidence := s7_1_cComplainantEvidence 99 } := by
  simp [DVASection7_1_CSharedResidenceProhibitionPermitted,
    DVASection7_1_CComplainantRespondentIdentityLinked,s7_1_cFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1_cComplainantEvidence]

example : ¬ DVASection7_1_CSharedResidenceProhibitionPermitted
    { s7_1_cFixture with courtSatisfiedBestInterestsOfComplainant := False } := by
  simp [DVASection7_1_CSharedResidenceProhibitionPermitted,
    DVASection7_1_CComplainantRespondentIdentityLinked,s7_1_cFixture,
    s7_1_cComplainantEvidence]

example : DVASection7_1_CSharedResidenceProhibitionPermitted
    { s7_1_cFixture with prohibitionImposed := False } := by
  simp [DVASection7_1_CSharedResidenceProhibitionPermitted]

example : DVASection7_3HousingPaymentPermitted s7_3Fixture := by
  simp [DVASection7_3HousingPaymentPermitted,s7_3Fixture,
    DVASection7_1_CSharedResidenceProhibitionPermitted,s7_1_cFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1_cComplainantEvidence,
    DVASection7_1_CComplainantRespondentIdentityLinked]


example : DVASection7_3HousingPaymentPermitted
    { s7_3Fixture with paymentKinds := [.rent] } := by
  simp [DVASection7_3HousingPaymentPermitted,s7_3Fixture,
    DVASection7_1_CSharedResidenceProhibitionPermitted,
    DVASection7_1_CComplainantRespondentIdentityLinked,s7_1_cFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1_cComplainantEvidence]

example : DVASection7_3HousingPaymentPermitted
    { s7_3Fixture with paymentKinds := [.mortgage] } := by
  simp [DVASection7_3HousingPaymentPermitted,s7_3Fixture,
    DVASection7_1_CSharedResidenceProhibitionPermitted,
    DVASection7_1_CComplainantRespondentIdentityLinked,s7_1_cFixture,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s7_1_cComplainantEvidence]

example : ¬ DVASection7_3HousingPaymentPermitted
    { s7_3Fixture with respondentIdentity := 99 } := by
  simp [DVASection7_3HousingPaymentPermitted,s7_3Fixture,
    s7_1_cFixture]


example : ¬ DVASection7_3HousingPaymentPermitted
    { s7_3Fixture with obligationBearerIdentity := 99 } := by
  simp [DVASection7_3HousingPaymentPermitted,s7_3Fixture,s7_1_cFixture]

example : ¬ DVASection7_3HousingPaymentPermitted
    { s7_3Fixture with paymentResidenceIdentity := 99 } := by
  simp [DVASection7_3HousingPaymentPermitted,s7_3Fixture,s7_1_cFixture]

example : ¬ DVASection7_3HousingPaymentPermitted
    { s7_3Fixture with paymentKinds := [] } := by
  simp [DVASection7_3HousingPaymentPermitted,s7_3Fixture]

example : ¬ DVASection7_3HousingPaymentPermitted
    { s7_3Fixture with
      courtHadRegardToRespondentFinancialNeedsAndResources := False } := by
  simp [DVASection7_3HousingPaymentPermitted,s7_3Fixture]


example : ¬ DVASection7_3HousingPaymentPermitted
    { s7_3Fixture with
      courtHadRegardToComplainantFinancialNeedsAndResources := False } := by
  simp [DVASection7_3HousingPaymentPermitted,s7_3Fixture]

example : DVASection7_3HousingPaymentPermitted
    { s7_3Fixture with obligationImposed := False } := by
  simp [DVASection7_3HousingPaymentPermitted]

end DomesticViolenceAct
