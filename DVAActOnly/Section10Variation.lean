import DVAActOnly.Court
import DVAActOnly.Complainant
import DVAActOnly.ClerkOfCourt
import DVAActOnly.ClerkConsumersSections7To13

namespace DomesticViolenceAct

/-!
# DVA section 10(1)–(3): variation or setting aside of a final order

Subsections (1) and (2) are modelled from the whole amended wording in Act
14 of 2021 s 16. Subsection (3) composes with the existing clerk notice
forwarding duty. Prescribed application and notice manners remain opaque.
-/

inductive DVASection10ApplicantRole
  | complainant
  | respondent
  deriving DecidableEq, Repr

structure DVASection10VariationApplicationFacts where
  protectionOrderIdentity : Nat
  protectionOrderIssuedUnderSection6 : Prop
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  complainantIdentity : Nat
  complainantEvidence : DVASection1ComplainantEvidence
  respondentIdentity : Nat
  applicantIdentity : Nat
  applicantRole : DVASection10ApplicantRole
  otherPartyIdentity : Nat
  applicationNoticeIdentity : Nat
  applicationMade : Prop
  writtenNoticeGivenToOtherParty : Prop
  writtenNoticeGivenToCourt : Prop
  applicationInPrescribedManner : Prop

def DVASection10ExpectedOtherPartyIdentity
    (f : DVASection10VariationApplicationFacts) : Nat :=
  match f.applicantRole with
  | .complainant => f.respondentIdentity
  | .respondent => f.complainantIdentity

def DVASection10ApplicantIdentityMatches
    (f : DVASection10VariationApplicationFacts) : Prop :=
  match f.applicantRole with
  | .complainant => f.applicantIdentity = f.complainantIdentity
  | .respondent => f.applicantIdentity = f.respondentIdentity

/-- Section 10(1)(a): either party may apply to vary or set aside a final
s 6 order, on written notice to the other party and the court and in the
prescribed manner. -/
def DVASection10VariationApplicationCompliant
    (f : DVASection10VariationApplicationFacts) : Prop :=
  f.applicationMade →
    (f.protectionOrderIssuedUnderSection6 ∧
      f.courtFacts.courtIdentity = f.courtIdentity ∧
      DVASection1CourtQualifies f.courtFacts ∧
      DVASection1ComplainantQualifies f.complainantEvidence ∧
      DVASection1ComplainantPersonIdentity f.complainantEvidence =
        f.complainantIdentity ∧
      DVASection10ApplicantIdentityMatches f ∧
      f.otherPartyIdentity = DVASection10ExpectedOtherPartyIdentity f ∧
      f.writtenNoticeGivenToOtherParty ∧
      f.writtenNoticeGivenToCourt ∧
      f.applicationInPrescribedManner)

structure DVASection10OppositionFacts where
  applicationNoticeServedOnOtherParty : Prop
  applicationNoticeServiceDate : Nat
  oppositionNoticeDate : Nat
  otherPartyOpposes : Prop
  opposingPartyIdentity : Nat
  recipientApplicantIdentity : Nat
  protectionOrderIdentity : Nat
  courtIdentity : Nat
  applicationNoticeIdentity : Nat
  oppositionNoticeWritten : Prop
  oppositionNoticeGivenToApplicant : Prop
  oppositionNoticeGivenToCourt : Prop
  oppositionGroundsAndFactsSpecified : Prop

/-- Section 10(1)(b): if the other party opposes, their written notice to
the applicant and court must state grounds and facts and be given within
10 days after service of the application notice. -/
def DVASection10OppositionCompliant
    (application : DVASection10VariationApplicationFacts)
    (f : DVASection10OppositionFacts) : Prop :=
  f.otherPartyOpposes →
    (f.applicationNoticeServedOnOtherParty ∧
      f.oppositionNoticeDate ≥ f.applicationNoticeServiceDate ∧
      f.oppositionNoticeDate ≤ f.applicationNoticeServiceDate + 10 ∧
      f.opposingPartyIdentity = application.otherPartyIdentity ∧
      f.recipientApplicantIdentity = application.applicantIdentity ∧
      f.protectionOrderIdentity = application.protectionOrderIdentity ∧
      f.courtIdentity = application.courtIdentity ∧
      f.applicationNoticeIdentity = application.applicationNoticeIdentity ∧
      f.oppositionNoticeWritten ∧
      f.oppositionNoticeGivenToApplicant ∧
      f.oppositionNoticeGivenToCourt ∧
      f.oppositionGroundsAndFactsSpecified)

structure DVASection10VariationProceedingsFacts where
  applicationFacts : DVASection10VariationApplicationFacts
  oppositionFacts : DVASection10OppositionFacts

def DVASection10VariationProceedingsCompliant
    (f : DVASection10VariationProceedingsFacts) : Prop :=
  DVASection10VariationApplicationCompliant f.applicationFacts ∧
    DVASection10OppositionCompliant f.applicationFacts f.oppositionFacts

/-- Section 10(2): a court may vary or set aside the s 6 order only if it
is satisfied as to material change, good cause and proper service on the
respondent. A complainant's application must additionally be freely and
voluntarily made. The court's power remains discretionary. -/
structure DVASection10CourtDecisionFacts where
  proceedingsFacts : DVASection10VariationProceedingsFacts
  courtSatisfiedMaterialChangeSinceOriginalOrder : Prop
  courtSatisfiedGoodCause : Prop
  courtSatisfiedProperServiceOnRespondent : Prop
  complainantApplicationMadeFreelyAndVoluntarily : Prop
  /-- Whether the court issued the variation/set-aside order. This is
  the common outcome trigger consumed by retained s 10(3). -/
  courtOrderIssued : Prop
  /-- Court making the variation/set-aside decision. -/
  courtDecisionCourtIdentity : Nat
  courtOrderProtectionOrderIdentity : Nat
  courtOrderApplicantIdentity : Nat

def DVASection10CourtDecisionCompliant
    (f : DVASection10CourtDecisionFacts) : Prop :=
  DVASection10VariationProceedingsCompliant f.proceedingsFacts ∧
    (f.courtOrderIssued →
      (f.proceedingsFacts.applicationFacts.applicationMade ∧
        f.courtDecisionCourtIdentity =
          f.proceedingsFacts.applicationFacts.courtIdentity ∧
        f.courtSatisfiedMaterialChangeSinceOriginalOrder ∧
        f.courtSatisfiedGoodCause ∧
        f.courtSatisfiedProperServiceOnRespondent ∧
        f.courtOrderProtectionOrderIdentity =
          f.proceedingsFacts.applicationFacts.protectionOrderIdentity ∧
        f.courtOrderApplicantIdentity =
          f.proceedingsFacts.applicationFacts.applicantIdentity ∧
        (match f.proceedingsFacts.applicationFacts.applicantRole with
         | .complainant =>
             f.complainantApplicationMadeFreelyAndVoluntarily
         | .respondent => True)))

theorem dva_s10_1_b_opposition_is_within_ten_days
    (application : DVASection10VariationApplicationFacts)
    (f : DVASection10OppositionFacts)
    (h : DVASection10OppositionCompliant application f)
    (hOpposes : f.otherPartyOpposes) :
    f.oppositionNoticeDate ≤ f.applicationNoticeServiceDate + 10 :=
  (h hOpposes).2.2.1

theorem dva_s10_2_court_order_requires_application
    (f : DVASection10CourtDecisionFacts)
    (h : DVASection10CourtDecisionCompliant f)
    (hOrder : f.courtOrderIssued) :
    f.proceedingsFacts.applicationFacts.applicationMade :=
  (h.2 hOrder).1

theorem dva_s10_2_court_order_is_made_by_application_court
    (f : DVASection10CourtDecisionFacts)
    (h : DVASection10CourtDecisionCompliant f)
    (hOrder : f.courtOrderIssued) :
    f.courtDecisionCourtIdentity =
      f.proceedingsFacts.applicationFacts.courtIdentity :=
  (h.2 hOrder).2.1

theorem dva_s10_2_rejects_order_issued_by_different_application_court
    (f : DVASection10CourtDecisionFacts)
    (hOrder : f.courtOrderIssued)
    (hWrong :
      f.courtDecisionCourtIdentity ≠
        f.proceedingsFacts.applicationFacts.courtIdentity) :
    ¬ DVASection10CourtDecisionCompliant f := by
  intro h
  exact hWrong
    (dva_s10_2_court_order_is_made_by_application_court f h hOrder)

theorem dva_s10_2_court_order_requires_all_statutory_satisfaction_findings
    (f : DVASection10CourtDecisionFacts)
    (h : DVASection10CourtDecisionCompliant f)
    (hOrder : f.courtOrderIssued) :
    f.courtSatisfiedMaterialChangeSinceOriginalOrder ∧
      f.courtSatisfiedGoodCause ∧
      f.courtSatisfiedProperServiceOnRespondent := by
  rcases h.2 hOrder with
    ⟨_,_,hChange,hCause,hService,_,_,_⟩
  exact ⟨hChange,hCause,hService⟩

theorem dva_s10_2_complainant_application_requires_free_voluntary_choice
    (f : DVASection10CourtDecisionFacts)
    (h : DVASection10CourtDecisionCompliant f)
    (hOrder : f.courtOrderIssued)
    (hApplicant : f.proceedingsFacts.applicationFacts.applicantRole =
      .complainant) :
    f.complainantApplicationMadeFreelyAndVoluntarily := by
  have hFree := (h.2 hOrder).2.2.2.2.2.2.2
  simp [hApplicant] at hFree
  exact hFree

/-- Section 10(3): extend the existing qualified-clerk forwarding duty
with the same s 6 order, court, complainant and respondent identities. -/
structure DVASection10ClerkNoticeIdentityFacts where
  decisionFacts : DVASection10CourtDecisionFacts
  baseFacts : DVASection10ClerkNoticeForwardingFacts
  clerkCourtIdentity : Nat
  clerkAttachedToProtectionOrderCourt : Prop
  noticeProtectionOrderIdentity : Nat
  noticeComplainantIdentity : Nat
  noticeRespondentIdentity : Nat

def DVASection10ClerkNoticeIdentityCompliant
    (f : DVASection10ClerkNoticeIdentityFacts) : Prop :=
  DVASection10CourtDecisionCompliant f.decisionFacts ∧
    DVASection10ClerkNoticeForwardingSatisfied f.baseFacts ∧
    (f.baseFacts.protectionOrderVariedOrSetAside ↔
      f.decisionFacts.courtOrderIssued) ∧
    (f.baseFacts.protectionOrderVariedOrSetAside →
      (f.clerkCourtIdentity =
          f.decisionFacts.proceedingsFacts.applicationFacts.courtIdentity ∧
        f.clerkAttachedToProtectionOrderCourt ∧
        f.noticeProtectionOrderIdentity =
          f.decisionFacts.proceedingsFacts.applicationFacts.protectionOrderIdentity ∧
        f.noticeComplainantIdentity =
          f.decisionFacts.proceedingsFacts.applicationFacts.complainantIdentity ∧
        f.noticeRespondentIdentity =
          f.decisionFacts.proceedingsFacts.applicationFacts.respondentIdentity))


/-- The retained s 10(3) notice trigger is exactly the court's
variation/set-aside order outcome; the two forms of relief share this
notification condition. -/
theorem dva_s10_3_notice_trigger_matches_court_order_issuance
    (f : DVASection10ClerkNoticeIdentityFacts)
    (h : DVASection10ClerkNoticeIdentityCompliant f) :
    f.baseFacts.protectionOrderVariedOrSetAside ↔
      f.decisionFacts.courtOrderIssued :=
  h.2.2.1

theorem dva_s10_3_notice_rejects_unissued_variation_or_setaside
    (f : DVASection10ClerkNoticeIdentityFacts)
    (hWrong :
      f.baseFacts.protectionOrderVariedOrSetAside ∧
      ¬ f.decisionFacts.courtOrderIssued) :
    ¬ DVASection10ClerkNoticeIdentityCompliant f := by
  intro h
  exact hWrong.2
    ((dva_s10_3_notice_trigger_matches_court_order_issuance f h).mp
      hWrong.1)


theorem dva_s10_3_clerk_notice_is_for_same_order_and_both_parties
    (f : DVASection10ClerkNoticeIdentityFacts)
    (h : DVASection10ClerkNoticeIdentityCompliant f)
    (hVariedOrSetAside : f.baseFacts.protectionOrderVariedOrSetAside) :
    f.clerkCourtIdentity =
        f.decisionFacts.proceedingsFacts.applicationFacts.courtIdentity ∧
      f.noticeProtectionOrderIdentity =
        f.decisionFacts.proceedingsFacts.applicationFacts.protectionOrderIdentity ∧
      f.noticeComplainantIdentity =
        f.decisionFacts.proceedingsFacts.applicationFacts.complainantIdentity ∧
      f.noticeRespondentIdentity =
        f.decisionFacts.proceedingsFacts.applicationFacts.respondentIdentity := by
  rcases h.2.2.2 hVariedOrSetAside with
    ⟨hCourt, _, hOrder, hComplainant, hRespondent⟩
  exact ⟨hCourt,hOrder,hComplainant,hRespondent⟩

private def s10CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s10ComplainantEvidence : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 2
    respondentIdentity := 3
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

private def s10Application : DVASection10VariationApplicationFacts :=
  { protectionOrderIdentity := 10
    protectionOrderIssuedUnderSection6 := True
    courtIdentity := 1
    courtFacts := s10CourtFacts
    complainantIdentity := 2
    complainantEvidence := s10ComplainantEvidence
    respondentIdentity := 3
    applicantIdentity := 2
    applicantRole := .complainant
    otherPartyIdentity := 3
    applicationNoticeIdentity := 20
    applicationMade := True
    writtenNoticeGivenToOtherParty := True
    writtenNoticeGivenToCourt := True
    applicationInPrescribedManner := True }

private def s10Opposition : DVASection10OppositionFacts :=
  { applicationNoticeServedOnOtherParty := True
    applicationNoticeServiceDate := 100
    oppositionNoticeDate := 108
    otherPartyOpposes := True
    opposingPartyIdentity := 3
    recipientApplicantIdentity := 2
    protectionOrderIdentity := 10
    courtIdentity := 1
    applicationNoticeIdentity := 20
    oppositionNoticeWritten := True
    oppositionNoticeGivenToApplicant := True
    oppositionNoticeGivenToCourt := True
    oppositionGroundsAndFactsSpecified := True }

private def s10Proceedings : DVASection10VariationProceedingsFacts :=
  { applicationFacts := s10Application
    oppositionFacts := s10Opposition }

private def s10Decision : DVASection10CourtDecisionFacts :=
  { proceedingsFacts := s10Proceedings
    courtSatisfiedMaterialChangeSinceOriginalOrder := True
    courtSatisfiedGoodCause := True
    courtSatisfiedProperServiceOnRespondent := True
    complainantApplicationMadeFreelyAndVoluntarily := True
    courtOrderIssued := True
    courtDecisionCourtIdentity := 1
    courtOrderProtectionOrderIdentity := 10
    courtOrderApplicantIdentity := 2
  }

example : DVASection10VariationApplicationCompliant s10Application := by
  simp [DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Application,s10CourtFacts]

example : ¬ DVASection10VariationApplicationCompliant
    { s10Application with complainantIdentity := 9 } := by
  simp [DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s10Application,s10CourtFacts,s10ComplainantEvidence]

example : DVASection10OppositionCompliant s10Application s10Opposition := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]

example : DVASection10VariationProceedingsCompliant s10Proceedings := by
  simp [DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Proceedings,s10Application,s10Opposition,s10CourtFacts]

example : DVASection10CourtDecisionCompliant s10Decision := by
  simp [DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Decision,s10Proceedings,s10Application,s10Opposition,s10CourtFacts]


example : ¬ DVASection10CourtDecisionCompliant
    { s10Decision with
      proceedingsFacts :=
        { s10Proceedings with
          applicationFacts :=
            { s10Application with applicationMade := False } } } := by
  simp [DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Decision,s10Proceedings,s10Application,s10Opposition,s10CourtFacts]

example : ¬ DVASection10CourtDecisionCompliant
    { s10Decision with
      complainantApplicationMadeFreelyAndVoluntarily := False } := by
  simp [DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Decision,s10Proceedings,s10Application,s10Opposition,s10CourtFacts]


example : ¬ DVASection10CourtDecisionCompliant
    { s10Decision with
      courtSatisfiedMaterialChangeSinceOriginalOrder := False } := by
  simp [DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Decision,s10Proceedings,s10Application,s10Opposition,s10CourtFacts]

example : ¬ DVASection10CourtDecisionCompliant
    { s10Decision with courtSatisfiedGoodCause := False } := by
  simp [DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Decision,s10Proceedings,s10Application,s10Opposition,s10CourtFacts]

example : ¬ DVASection10CourtDecisionCompliant
    { s10Decision with courtSatisfiedProperServiceOnRespondent := False } := by
  simp [DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Decision,s10Proceedings,s10Application,s10Opposition,s10CourtFacts]

example : ¬ DVASection10CourtDecisionCompliant
    { s10Decision with courtOrderProtectionOrderIdentity := 99 } := by
  simp [DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Decision,s10Proceedings,s10Application,s10Opposition,s10CourtFacts]

example : ¬ DVASection10CourtDecisionCompliant
    { s10Decision with courtOrderApplicantIdentity := 99 } := by
  simp [DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Decision,s10Proceedings,s10Application,s10Opposition,s10CourtFacts]


example : DVASection10CourtDecisionCompliant
    { s10Decision with
      courtOrderIssued := False
      courtSatisfiedMaterialChangeSinceOriginalOrder := False
      courtSatisfiedGoodCause := False
      courtSatisfiedProperServiceOnRespondent := False
      complainantApplicationMadeFreelyAndVoluntarily := False } := by
  simp [DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Decision,s10Proceedings,s10Application,s10Opposition,s10CourtFacts]

example : ¬ DVASection10OppositionCompliant s10Application
    { s10Opposition with oppositionNoticeDate := 111 } := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]


example : ¬ DVASection10VariationApplicationCompliant
    { s10Application with protectionOrderIssuedUnderSection6 := False } := by
  simp [DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s10Application,s10CourtFacts,s10ComplainantEvidence]

example : ¬ DVASection10VariationApplicationCompliant
    { s10Application with writtenNoticeGivenToOtherParty := False } := by
  simp [DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s10Application,s10CourtFacts,s10ComplainantEvidence]

example : ¬ DVASection10VariationApplicationCompliant
    { s10Application with writtenNoticeGivenToCourt := False } := by
  simp [DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s10Application,s10CourtFacts,s10ComplainantEvidence]

example : ¬ DVASection10VariationApplicationCompliant
    { s10Application with applicationInPrescribedManner := False } := by
  simp [DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s10Application,s10CourtFacts,s10ComplainantEvidence]

example : ¬ DVASection10VariationApplicationCompliant
    { s10Application with otherPartyIdentity := 99 } := by
  simp [DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s10Application,s10CourtFacts,s10ComplainantEvidence]

example : ¬ DVASection10VariationApplicationCompliant
    { s10Application with courtIdentity := 99 } := by
  simp [DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s10Application,s10CourtFacts,s10ComplainantEvidence]

example : ¬ DVASection10OppositionCompliant s10Application
    { s10Opposition with applicationNoticeServedOnOtherParty := False } := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]

example : ¬ DVASection10OppositionCompliant s10Application
    { s10Opposition with oppositionNoticeDate := 99 } := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]

example : ¬ DVASection10OppositionCompliant s10Application
    { s10Opposition with opposingPartyIdentity := 99 } := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]

example : ¬ DVASection10OppositionCompliant s10Application
    { s10Opposition with recipientApplicantIdentity := 99 } := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]

example : ¬ DVASection10OppositionCompliant s10Application
    { s10Opposition with protectionOrderIdentity := 99 } := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]

example : ¬ DVASection10OppositionCompliant s10Application
    { s10Opposition with courtIdentity := 99 } := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]

example : ¬ DVASection10OppositionCompliant s10Application
    { s10Opposition with oppositionNoticeWritten := False } := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]

example : ¬ DVASection10OppositionCompliant s10Application
    { s10Opposition with oppositionNoticeGivenToApplicant := False } := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]

example : ¬ DVASection10OppositionCompliant s10Application
    { s10Opposition with oppositionNoticeGivenToCourt := False } := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]

example : ¬ DVASection10OppositionCompliant s10Application
    { s10Opposition with oppositionGroundsAndFactsSpecified := False } := by
  simp [DVASection10OppositionCompliant,s10Application,s10Opposition]

private def s10ClerkFacts : DVASection1ClerkOfCourtFacts :=
  { personIdentity := 30
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }

private def s10ClerkNotice : DVASection10ClerkNoticeIdentityFacts :=
  { decisionFacts := s10Decision
    baseFacts :=
      { clerkIdentity := 30
        clerkFacts := s10ClerkFacts
        noticeIdentity := 70
        protectionOrderVariedOrSetAside := True
        noticeForwardedToComplainant := True
        noticeForwardedToRespondent := True
        forwardingInPrescribedManner := True }
    clerkCourtIdentity := 1
    clerkAttachedToProtectionOrderCourt := True
    noticeProtectionOrderIdentity := 10
    noticeComplainantIdentity := 2
    noticeRespondentIdentity := 3 }

example : ¬ DVASection10ClerkNoticeIdentityCompliant
    { s10ClerkNotice with
      baseFacts :=
        { s10ClerkNotice.baseFacts with
          noticeForwardedToComplainant := False } } := by
  simp [DVASection10ClerkNoticeIdentityCompliant,
    DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection10ClerkNoticeForwardingSatisfied,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    DVASection1ClerkOfCourtQualifies,
    s10ClerkNotice,s10Decision,s10Proceedings,s10Application,
    s10Opposition,s10CourtFacts,s10ClerkFacts]

example : ¬ DVASection10ClerkNoticeIdentityCompliant
    { s10ClerkNotice with
      baseFacts :=
        { s10ClerkNotice.baseFacts with
          noticeForwardedToRespondent := False } } := by
  simp [DVASection10ClerkNoticeIdentityCompliant,
    DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection10ClerkNoticeForwardingSatisfied,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    DVASection1ClerkOfCourtQualifies,
    s10ClerkNotice,s10Decision,s10Proceedings,s10Application,
    s10Opposition,s10CourtFacts,s10ClerkFacts]

example : ¬ DVASection10ClerkNoticeIdentityCompliant
    { s10ClerkNotice with
      baseFacts :=
        { s10ClerkNotice.baseFacts with
          forwardingInPrescribedManner := False } } := by
  simp [DVASection10ClerkNoticeIdentityCompliant,
    DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection10ClerkNoticeForwardingSatisfied,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    DVASection1ClerkOfCourtQualifies,
    s10ClerkNotice,s10Decision,s10Proceedings,s10Application,
    s10Opposition,s10CourtFacts,s10ClerkFacts]

example : DVASection10ClerkNoticeIdentityCompliant s10ClerkNotice := by
  simp [DVASection10ClerkNoticeIdentityCompliant,
    DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection10ClerkNoticeForwardingSatisfied,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    DVASection1ClerkOfCourtQualifies,
    s10ClerkNotice,s10Decision,s10Proceedings,s10Application,
    s10Opposition,s10CourtFacts,s10ClerkFacts]

example : ¬ DVASection10ClerkNoticeIdentityCompliant
    { s10ClerkNotice with noticeRespondentIdentity := 99 } := by
  simp [DVASection10ClerkNoticeIdentityCompliant,
    DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection10ClerkNoticeForwardingSatisfied,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    DVASection1ClerkOfCourtQualifies,
    s10ClerkNotice,s10Decision,s10Proceedings,s10Application,
    s10Opposition,s10CourtFacts,s10ClerkFacts]

example : DVASection10CourtDecisionCompliant
    { s10Decision with
      proceedingsFacts :=
        { s10Proceedings with
          applicationFacts :=
            { s10Application with
              applicantIdentity := 3
              applicantRole := .respondent
              otherPartyIdentity := 2
              writtenNoticeGivenToOtherParty := True
              writtenNoticeGivenToCourt := True }
          oppositionFacts :=
            { s10Opposition with
              opposingPartyIdentity := 2
              recipientApplicantIdentity := 3 } }
      complainantApplicationMadeFreelyAndVoluntarily := False
      courtOrderApplicantIdentity := 3 } := by
  simp [DVASection10CourtDecisionCompliant,
    DVASection10VariationProceedingsCompliant,
    DVASection10VariationApplicationCompliant,
    DVASection10ApplicantIdentityMatches,
    DVASection10ExpectedOtherPartyIdentity,
    DVASection10OppositionCompliant,
    DVASection1CourtQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1ComplainantPersonIdentity,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s10ComplainantEvidence,
    s10Decision,s10Proceedings,s10Application,s10Opposition,s10CourtFacts]

end DomesticViolenceAct
