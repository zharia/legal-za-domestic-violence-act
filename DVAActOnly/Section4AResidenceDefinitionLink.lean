import DVAActOnly.Complainant
import DVAActOnly.ResidenceDefinition
import DVAActOnly.Court

namespace DomesticViolenceAct

/-!
# DVA section 4A(1), (5)–(6): joint-residence definition consumer

This is a focused definition-to-consumer bridge, not a substitute for the
full section 4A lifecycle. It binds the DVA-defined complainant, respondent
and one qualifying section 1 residence. The separate reasonable-grounds
thresholds in subsection (6) remain conjunctive, and issuance remains
discretionary. No prescribed form, notice content or monitoring instrument
is formalised.
-/

structure DVASection4AJointResidenceApplicationLinkFacts where
  complainantEvidence : DVASection1ComplainantEvidence
  respondentIdentity : Nat
  applicationMade : Prop
  applicationWindowSatisfied : Prop
  residenceEvidence : DVASection1ResidenceFacts
  relationFacts : DVASection1ResidenceRelationFacts

def DVASection4AJointResidenceApplicationLinked
    (f : DVASection4AJointResidenceApplicationLinkFacts) : Prop :=
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  f.relationFacts.complainantIdentity =
    DVASection1ComplainantPersonIdentity f.complainantEvidence ∧
  f.relationFacts.respondentIdentity = f.respondentIdentity ∧
  DVASection1ResidenceQualifies f.residenceEvidence ∧
  f.relationFacts.residenceIdentity = f.residenceEvidence.residenceIdentity ∧
  f.relationFacts.sharedByComplainantAndRespondent ∧
  f.applicationMade ∧
  f.applicationWindowSatisfied

structure DVASection4AJointResidenceNoticeThresholdFacts where
  applicationLink : DVASection4AJointResidenceApplicationLinkFacts
  courtFacts : DVASection1CourtFacts
  informationOnOathOrAffirmationInApplication : Prop
  reasonableGroundsForBelievingJointResidence : Prop
  reasonableGroundsToSuspectThreatToComplainantPersonalSafety : Prop
  noticeIssued : Prop
  /-- Identity of the s 4A(6)(b) monitoring notice. -/
  noticeIdentity : Nat := 0

 /- The s 4A(5) power to consider additional evidence is discretionary. Any evidence actually considered must be included in the record under the s 4A(5) model, but s 4A(6) does not require the court to take additional evidence where the sworn application itself establishes the statutory grounds. -/

def DVASection4AJointResidenceNoticeThresholdLinked
    (f : DVASection4AJointResidenceNoticeThresholdFacts) : Prop :=
  DVASection4AJointResidenceApplicationLinked f.applicationLink ∧
  (f.noticeIssued →
    (DVASection1CourtQualifies f.courtFacts ∧
      f.informationOnOathOrAffirmationInApplication ∧
      f.reasonableGroundsForBelievingJointResidence ∧
      f.reasonableGroundsToSuspectThreatToComplainantPersonalSafety ∧
      0 < f.noticeIdentity))

theorem dva_s4a_1_application_requires_same_DVA_complainant_respondent_and_residence
    (f : DVASection4AJointResidenceApplicationLinkFacts)
    (h : DVASection4AJointResidenceApplicationLinked f) :
    DVASection1ComplainantQualifies f.complainantEvidence ∧
    f.relationFacts.complainantIdentity =
      DVASection1ComplainantPersonIdentity f.complainantEvidence ∧
    f.relationFacts.respondentIdentity = f.respondentIdentity ∧
    DVASection1ResidenceQualifies f.residenceEvidence ∧
    f.relationFacts.residenceIdentity = f.residenceEvidence.residenceIdentity ∧
    f.relationFacts.sharedByComplainantAndRespondent :=
  ⟨h.1,h.2.1,h.2.2.1,h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1⟩


theorem dva_s4a_6_issued_notice_requires_positive_identity
    (f : DVASection4AJointResidenceNoticeThresholdFacts)
    (h : DVASection4AJointResidenceNoticeThresholdLinked f)
    (hIssued : f.noticeIssued) :
    0 < f.noticeIdentity := by
  rcases h.2 hIssued with ⟨_,_,_,_,hPositive⟩
  exact hPositive

theorem dva_s4a_6_rejects_zero_notice_identity
    (f : DVASection4AJointResidenceNoticeThresholdFacts)
    (hIssued : f.noticeIssued)
    (hZero : f.noticeIdentity = 0) :
    ¬ DVASection4AJointResidenceNoticeThresholdLinked f := by
  intro h
  have hPositive := dva_s4a_6_issued_notice_requires_positive_identity f h hIssued
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s4a_6_notice_issuance_requires_both_reasonable_grounds
    (f : DVASection4AJointResidenceNoticeThresholdFacts)
    (h : DVASection4AJointResidenceNoticeThresholdLinked f)
    (hIssued : f.noticeIssued) :
    DVASection1CourtQualifies f.courtFacts ∧
    f.informationOnOathOrAffirmationInApplication ∧
    f.reasonableGroundsForBelievingJointResidence ∧
    f.reasonableGroundsToSuspectThreatToComplainantPersonalSafety := by
  rcases h.2 hIssued with ⟨hCourt,hOath,hJoint,hThreat,_hPositiveIdentity⟩
  exact ⟨hCourt,hOath,hJoint,hThreat⟩

private def s4aComplainantRelationship (person respondent : Nat) :
    DVASection1DomesticRelationshipEvidence :=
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

private def s4aComplainantViolence (person : Nat) :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := person
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := person
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def s4aComplainantEvidence : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 71
    respondentIdentity := 72
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := s4aComplainantRelationship 71 72
    domesticViolenceFacts := s4aComplainantViolence 71 }

private def s4aResidenceApplication :
    DVASection4AJointResidenceApplicationLinkFacts :=
  { complainantEvidence := s4aComplainantEvidence
    respondentIdentity := 72
    applicationMade := True
    applicationWindowSatisfied := True
    residenceEvidence := {
      residenceIdentity := 73
      kind := .house
      usedAsPlaceOfResidenceByNaturalPerson := True
      otherPersonsAlsoOccupy := True }
    relationFacts := {
      residenceIdentity := 73
      complainantIdentity := 71
      respondentIdentity := 72
      sharedByComplainantAndRespondent := True
      complainantUsesResidence := True
      complainantOrdinarilyLivesOrLivedInResidence := True } }

private def s4aCourt : DVASection1CourtFacts :=
  { courtIdentity := 74
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s4aNoticeThreshold :
    DVASection4AJointResidenceNoticeThresholdFacts :=
  { applicationLink := s4aResidenceApplication
    courtFacts := s4aCourt
    informationOnOathOrAffirmationInApplication := True
    reasonableGroundsForBelievingJointResidence := True
    reasonableGroundsToSuspectThreatToComplainantPersonalSafety := True
    noticeIdentity := 90
    noticeIssued := True }

example : DVASection4AJointResidenceApplicationLinked
    s4aResidenceApplication := by
  simp [DVASection4AJointResidenceApplicationLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,DVASection1ResidenceQualifies,
    DVASection1ComplainantPersonIdentity,s4aResidenceApplication,
    s4aComplainantEvidence,s4aComplainantRelationship,
    s4aComplainantViolence]

example : DVASection4AJointResidenceNoticeThresholdLinked
    s4aNoticeThreshold := by
  simp [DVASection4AJointResidenceNoticeThresholdLinked,
    DVASection4AJointResidenceApplicationLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,DVASection1ResidenceQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1CourtQualifies,
    s4aNoticeThreshold,
    s4aResidenceApplication,s4aComplainantEvidence,
    s4aComplainantRelationship,s4aComplainantViolence,s4aCourt]

example : ¬ DVASection4AJointResidenceApplicationLinked
    { s4aResidenceApplication with
      relationFacts := {
        s4aResidenceApplication.relationFacts with
        respondentIdentity := 99 } } := by
  simp [DVASection4AJointResidenceApplicationLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,DVASection1ResidenceQualifies,
    DVASection1ComplainantPersonIdentity,s4aResidenceApplication,
    s4aComplainantEvidence,s4aComplainantRelationship,
    s4aComplainantViolence]

example : ¬ DVASection4AJointResidenceApplicationLinked
    { s4aResidenceApplication with
      residenceEvidence := {
        s4aResidenceApplication.residenceEvidence with
        usedAsPlaceOfResidenceByNaturalPerson := False } } := by
  simp [DVASection4AJointResidenceApplicationLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,DVASection1ResidenceQualifies,
    DVASection1ComplainantPersonIdentity,s4aResidenceApplication,
    s4aComplainantEvidence,s4aComplainantRelationship,
    s4aComplainantViolence]

example : ¬ DVASection4AJointResidenceNoticeThresholdLinked
    { s4aNoticeThreshold with
      reasonableGroundsToSuspectThreatToComplainantPersonalSafety := False } := by
  simp [DVASection4AJointResidenceNoticeThresholdLinked,
    DVASection4AJointResidenceApplicationLinked,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,DVASection1ResidenceQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1CourtQualifies,
    s4aNoticeThreshold,
    s4aResidenceApplication,s4aComplainantEvidence,
    s4aComplainantRelationship,s4aComplainantViolence,s4aCourt]

end DomesticViolenceAct
