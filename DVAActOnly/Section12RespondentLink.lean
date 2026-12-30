import DVAActOnly.Section12Jurisdiction
import DVAActOnly.RespondentComplainantLink

namespace DomesticViolenceAct

/-!
# DVA section 12 — respondent territorial-connection link

The respondent connections in s 12(1)(b) use the DVA-defined respondent
class. This bridge binds the selected location to the same respondent who
qualifies under s 1, while retaining the complainant/relationship identity
links required by the respondent definition. It models only the respondent
side of s 12(1): the original residence, business and employment connections
are kept distinct from the substituted permanent/temporary-residence, study,
business and employment alternatives. The complainant and cause-of-action
connections are modelled separately in Section12Jurisdiction.lean.
-/

inductive DVASection12RespondentConnectionBasis
  | originalResidence
  | permanentResidence
  | temporaryResidence
  | study
  | business
  | employment
  deriving DecidableEq, Repr

def DVASection12RespondentConnectionMapsToJurisdictionBasis
    (basis : DVASection12RespondentConnectionBasis) :
    DVASection12JurisdictionBasis :=
  match basis with
  | .originalResidence => .respondentResidence
  | .permanentResidence => .respondentPermanentResidence
  | .temporaryResidence => .respondentTemporaryResidence
  | .study => .respondentStudy
  | .business => .respondentBusiness
  | .employment => .respondentEmployment

structure DVASection12RespondentConnectionFacts where
  jurisdictionFacts : DVASection12JurisdictionFacts
  respondentLinkFacts : DVASection1RespondentComplainantDefinitionLinkFacts
  respondentIdentity : Nat
  connectionBasis : DVASection12RespondentConnectionBasis

/-- A respondent-based territorial connection must be supported by the
same DVA-defined respondent and its linked DVA complainant/relationship
facts, with the selected statutory connection matching the court area. -/
def DVASection12RespondentConnectionQualifies
    (f : DVASection12RespondentConnectionFacts) : Prop :=
  DVASection1RespondentComplainantDefinitionLinkQualifies
    f.respondentLinkFacts ∧
  f.respondentLinkFacts.respondentFacts.respondentIdentity =
    f.respondentIdentity ∧
  DVASection12BasisAllowed f.jurisdictionFacts.textVersion
    (DVASection12RespondentConnectionMapsToJurisdictionBasis
      f.connectionBasis) ∧
  f.jurisdictionFacts.connectingBasisMatchesCourtArea
    (DVASection12RespondentConnectionMapsToJurisdictionBasis
      f.connectionBasis) ∧
  DVASection1CourtQualifiesForVersion f.jurisdictionFacts.courtTextVersion
    f.jurisdictionFacts.courtFacts

theorem dva_s12_respondent_connection_requires_DVA_defined_respondent
    (f : DVASection12RespondentConnectionFacts)
    (h : DVASection12RespondentConnectionQualifies f) :
    DVASection1RespondentQualifies f.respondentLinkFacts.respondentFacts :=
  h.1.1

theorem dva_s12_respondent_connection_binds_same_person
    (f : DVASection12RespondentConnectionFacts)
    (h : DVASection12RespondentConnectionQualifies f) :
    f.respondentLinkFacts.respondentFacts.respondentIdentity =
      f.respondentIdentity :=
  h.2.1

theorem dva_s12_respondent_connection_requires_matching_court_area
    (f : DVASection12RespondentConnectionFacts)
    (h : DVASection12RespondentConnectionQualifies f) :
    f.jurisdictionFacts.connectingBasisMatchesCourtArea
      (DVASection12RespondentConnectionMapsToJurisdictionBasis
        f.connectionBasis) :=
  h.2.2.2.1

private def s12RespondentCourt : DVASection1CourtFacts :=
  { courtIdentity := 12
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s12RespondentRelationship (complainant respondent : Nat) :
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

private def s12RespondentDomesticViolence (complainant : Nat) :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := complainant
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := complainant
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def s12RespondentComplainantEvidence (complainant respondent : Nat) :
    DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := complainant
    respondentIdentity := respondent
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := s12RespondentRelationship complainant respondent
    domesticViolenceFacts := s12RespondentDomesticViolence complainant }

private def s12RespondentFacts (complainant respondent : Nat) :
    DVASection1RespondentFacts :=
  { respondentIdentity := respondent
    complainantIdentity := complainant
    domesticRelationshipEvidence := s12RespondentRelationship complainant respondent
    respondentCommittedOrAllegedlyCommittedActOfDomesticViolenceAgainstComplainant := True
    respondentUsedOrAllegedlyUsedThirdPartyActor := False
    thirdPartyActorEvidence := none }

private def s12RespondentConnection :
    DVASection12RespondentConnectionFacts :=
  { jurisdictionFacts :=
      { textVersion := .substitutedByAct14Of2021
        courtTextVersion := .act14Of2021Section2
        courtFacts := s12RespondentCourt
        connectingBasisMatchesCourtArea := fun basis =>
          basis = .respondentTemporaryResidence }
    respondentLinkFacts :=
      { respondentFacts := s12RespondentFacts 10 20
        complainantEvidence := s12RespondentComplainantEvidence 10 20 }
    respondentIdentity := 20
    connectionBasis := .temporaryResidence }

example : DVASection12RespondentConnectionQualifies
    s12RespondentConnection := by
  simp [DVASection12RespondentConnectionQualifies,
    DVASection12RespondentConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,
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
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12RespondentConnection,s12RespondentFacts,
    s12RespondentComplainantEvidence,s12RespondentRelationship,
    s12RespondentDomesticViolence,s12RespondentCourt]

example : ¬ DVASection12RespondentConnectionQualifies
    { s12RespondentConnection with respondentIdentity := 99 } := by
  simp [DVASection12RespondentConnectionQualifies,
    DVASection12RespondentConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,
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
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12RespondentConnection,s12RespondentFacts,
    s12RespondentComplainantEvidence,s12RespondentRelationship,
    s12RespondentDomesticViolence,s12RespondentCourt]

example : ¬ DVASection12RespondentConnectionQualifies
    { s12RespondentConnection with
      jurisdictionFacts :=
        { s12RespondentConnection.jurisdictionFacts with
          connectingBasisMatchesCourtArea := fun _ => False } } := by
  simp [DVASection12RespondentConnectionQualifies,
    DVASection12RespondentConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,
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
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12RespondentConnection,s12RespondentFacts,
    s12RespondentComplainantEvidence,s12RespondentRelationship,
    s12RespondentDomesticViolence,s12RespondentCourt]


example : DVASection12RespondentConnectionQualifies
    { s12RespondentConnection with
      jurisdictionFacts :=
        { s12RespondentConnection.jurisdictionFacts with
          textVersion := .originalAct116
          connectingBasisMatchesCourtArea := fun basis =>
            basis = .respondentResidence }
      connectionBasis := .originalResidence } := by
  simp [DVASection12RespondentConnectionQualifies,
    DVASection12RespondentConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,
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
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12RespondentConnection,s12RespondentFacts,
    s12RespondentComplainantEvidence,s12RespondentRelationship,
    s12RespondentDomesticViolence,s12RespondentCourt]

example : ¬ DVASection12RespondentConnectionQualifies
    { s12RespondentConnection with
      jurisdictionFacts :=
        { s12RespondentConnection.jurisdictionFacts with
          textVersion := .originalAct116 }
      connectionBasis := .temporaryResidence } := by
  simp [DVASection12RespondentConnectionQualifies,
    DVASection12RespondentConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,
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
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12RespondentConnection,s12RespondentFacts,
    s12RespondentComplainantEvidence,s12RespondentRelationship,
    s12RespondentDomesticViolence,s12RespondentCourt]


private def s12RespondentConnectionFor
    (version : DVASection12TextVersion)
    (courtVersion : DVASection1CourtTextVersion)
    (basis : DVASection12RespondentConnectionBasis) :
    DVASection12RespondentConnectionFacts :=
  { jurisdictionFacts :=
      { textVersion := version
        courtTextVersion := courtVersion
        courtFacts := s12RespondentCourt
        connectingBasisMatchesCourtArea := fun candidate =>
          candidate = DVASection12RespondentConnectionMapsToJurisdictionBasis basis }
    respondentLinkFacts :=
      { respondentFacts := s12RespondentFacts 10 20
        complainantEvidence := s12RespondentComplainantEvidence 10 20 }
    respondentIdentity := 20
    connectionBasis := basis }

private theorem s12RespondentLinkQualifies :
    DVASection1RespondentComplainantDefinitionLinkQualifies
      { respondentFacts := s12RespondentFacts 10 20
        complainantEvidence := s12RespondentComplainantEvidence 10 20 } := by
  simp [DVASection1RespondentComplainantDefinitionLinkQualifies,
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
    s12RespondentFacts,s12RespondentComplainantEvidence,
    s12RespondentRelationship,s12RespondentDomesticViolence]

private theorem s12RespondentConnectionQualifiesOfAllowed
    (version : DVASection12TextVersion)
    (courtVersion : DVASection1CourtTextVersion)
    (basis : DVASection12RespondentConnectionBasis)
    (hAllowed :
      DVASection12BasisAllowed version
        (DVASection12RespondentConnectionMapsToJurisdictionBasis basis))
    (hCourt : DVASection1CourtQualifiesForVersion courtVersion s12RespondentCourt) :
    DVASection12RespondentConnectionQualifies
      (s12RespondentConnectionFor version courtVersion basis) := by
  refine ⟨s12RespondentLinkQualifies, ?_, hAllowed, ?_, hCourt⟩
  · simp [DVASection1ComplainantPersonIdentity,s12RespondentConnectionFor,s12LinkedComplainant]
  · rfl

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .originalAct116 .act31Of2008Schedule1Item1 .originalResidence) := by
  apply s12RespondentConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12RespondentConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12RespondentCourt]

example : ¬ DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .substitutedByAct14Of2021 .act14Of2021Section2 .originalResidence) := by
  intro h
  have hAllowed := h.2.2.1
  simp [DVASection12BasisAllowed,DVASection12RespondentConnectionMapsToJurisdictionBasis,
    s12RespondentConnectionFor] at hAllowed

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .originalAct116 .act31Of2008Schedule1Item1 .business) := by
  apply s12RespondentConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12RespondentConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12RespondentCourt]

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .originalAct116 .act31Of2008Schedule1Item1 .employment) := by
  apply s12RespondentConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12RespondentConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12RespondentCourt]

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .substitutedByAct14Of2021 .act14Of2021Section2 .permanentResidence) := by
  apply s12RespondentConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12RespondentConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12RespondentCourt]

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .substitutedByAct14Of2021 .act14Of2021Section2 .study) := by
  apply s12RespondentConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12RespondentConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12RespondentCourt]

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .substitutedByAct14Of2021 .act14Of2021Section2 .business) := by
  apply s12RespondentConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12RespondentConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12RespondentCourt]

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .substitutedByAct14Of2021 .act14Of2021Section2 .employment) := by
  apply s12RespondentConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12RespondentConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12RespondentCourt]

example : ¬ DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .originalAct116 .act31Of2008Schedule1Item1 .study) := by
  intro h
  have hAllowed := h.2.2.1
  simp [DVASection12BasisAllowed,DVASection12RespondentConnectionMapsToJurisdictionBasis,
    s12RespondentConnectionFor] at hAllowed

end DomesticViolenceAct
