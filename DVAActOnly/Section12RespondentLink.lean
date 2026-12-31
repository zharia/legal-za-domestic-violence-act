import DVAActOnly.Section12Jurisdiction
import DVAActOnly.RespondentComplainantLink

namespace DomesticViolenceAct

/-!
# Current Act section 12 — respondent territorial-connection link

Each current respondent-side territorial connection must concern the same
person who qualifies under the DVA section 1 respondent definition, with its
complainant and relationship links preserved. No superseded residence basis
or text-version selector is represented.
-/

inductive DVASection12RespondentConnectionBasis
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

def DVASection12RespondentConnectionQualifies
    (f : DVASection12RespondentConnectionFacts) : Prop :=
  DVASection1RespondentComplainantDefinitionLinkQualifies
    f.respondentLinkFacts ∧
  f.respondentLinkFacts.respondentFacts.respondentIdentity =
    f.respondentIdentity ∧
  DVASection12BasisAllowed
    (DVASection12RespondentConnectionMapsToJurisdictionBasis
      f.connectionBasis) ∧
  f.jurisdictionFacts.connectingBasisMatchesCourtArea
    (DVASection12RespondentConnectionMapsToJurisdictionBasis
      f.connectionBasis) ∧
  DVASection1CourtQualifies f.jurisdictionFacts.courtFacts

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

private def s12RespondentConnectionFor
    (basis : DVASection12RespondentConnectionBasis) :
    DVASection12RespondentConnectionFacts :=
  { jurisdictionFacts :=
      { courtFacts := s12RespondentCourt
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

private theorem s12RespondentConnectionQualifies
    (basis : DVASection12RespondentConnectionBasis) :
    DVASection12RespondentConnectionQualifies
      (s12RespondentConnectionFor basis) := by
  refine ⟨s12RespondentLinkQualifies, rfl, ?_, rfl, ?_⟩
  · cases basis <;> simp [DVASection12BasisAllowed,
      DVASection12RespondentConnectionMapsToJurisdictionBasis,
      dvaSection12JurisdictionBases]
  · simp [DVASection1CourtQualifies,
      DVASection1CourtQualifiesForVersion,s12RespondentCourt]

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .permanentResidence) :=
  s12RespondentConnectionQualifies .permanentResidence

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .temporaryResidence) :=
  s12RespondentConnectionQualifies .temporaryResidence

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .study) :=
  s12RespondentConnectionQualifies .study

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .business) :=
  s12RespondentConnectionQualifies .business

example : DVASection12RespondentConnectionQualifies
    (s12RespondentConnectionFor .employment) :=
  s12RespondentConnectionQualifies .employment

example : ¬ DVASection12RespondentConnectionQualifies
    { s12RespondentConnectionFor .temporaryResidence with
      respondentIdentity := 99 } := by
  simp [DVASection12RespondentConnectionQualifies,
    s12RespondentConnectionFor,s12RespondentFacts,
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
    s12RespondentComplainantEvidence,s12RespondentRelationship,
    s12RespondentDomesticViolence,s12RespondentCourt,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12RespondentConnectionQualifies
    { s12RespondentConnectionFor .temporaryResidence with
      jurisdictionFacts := {
        courtFacts := s12RespondentCourt
        connectingBasisMatchesCourtArea := fun _ => False } } := by
  simp [DVASection12RespondentConnectionQualifies,
    s12RespondentConnectionFor,s12RespondentFacts,
    DVASection12RespondentConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,dvaSection12JurisdictionBases,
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
    s12RespondentComplainantEvidence,s12RespondentRelationship,
    s12RespondentDomesticViolence,s12RespondentCourt,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12RespondentConnectionQualifies
    { s12RespondentConnectionFor .temporaryResidence with
      jurisdictionFacts := {
        courtFacts := {
          courtIdentity := 12
          anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
          familyCourtEstablishedInTermsOfAnActOfParliament := True
          magistratesCourtForDistrictContemplatedUnderReferencedAct := False }
        connectingBasisMatchesCourtArea := fun _ => True } } := by
  simp [DVASection12RespondentConnectionQualifies,
    s12RespondentConnectionFor,s12RespondentFacts,
    DVASection12RespondentConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,dvaSection12JurisdictionBases,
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
    s12RespondentComplainantEvidence,s12RespondentRelationship,
    s12RespondentDomesticViolence,s12RespondentCourt,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

end DomesticViolenceAct
