import DVAActOnly.Section12Jurisdiction
import DVAActOnly.Complainant

namespace DomesticViolenceAct

/-!
# Current Act section 12 — complainant territorial-connection link

Each current complainant-side territorial connection must concern the same
person who qualifies under the DVA section 1 complainant definition. This
module contains no superseded section 12 basis or text-version selector.
-/

inductive DVASection12ComplainantConnectionBasis
  | permanentResidence
  | temporaryResidence
  | study
  | business
  | employment
  deriving DecidableEq, Repr

def DVASection12ComplainantConnectionMapsToJurisdictionBasis
    (basis : DVASection12ComplainantConnectionBasis) :
    DVASection12JurisdictionBasis :=
  match basis with
  | .permanentResidence => .complainantPermanentResidence
  | .temporaryResidence => .complainantTemporaryResidence
  | .study => .complainantStudy
  | .business => .complainantBusiness
  | .employment => .complainantEmployment

structure DVASection12ComplainantConnectionFacts where
  jurisdictionFacts : DVASection12JurisdictionFacts
  complainantEvidence : DVASection1ComplainantEvidence
  complainantIdentity : Nat
  connectionBasis : DVASection12ComplainantConnectionBasis

def DVASection12ComplainantConnectionQualifies
    (f : DVASection12ComplainantConnectionFacts) : Prop :=
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.complainantEvidence =
    f.complainantIdentity ∧
  DVASection12BasisAllowed
    (DVASection12ComplainantConnectionMapsToJurisdictionBasis
      f.connectionBasis) ∧
  f.jurisdictionFacts.connectingBasisMatchesCourtArea
    (DVASection12ComplainantConnectionMapsToJurisdictionBasis
      f.connectionBasis) ∧
  DVASection1CourtQualifies f.jurisdictionFacts.courtFacts

theorem dva_s12_complainant_connection_requires_DVA_defined_complainant
    (f : DVASection12ComplainantConnectionFacts)
    (h : DVASection12ComplainantConnectionQualifies f) :
    DVASection1ComplainantQualifies f.complainantEvidence :=
  h.1

theorem dva_s12_complainant_connection_binds_same_person
    (f : DVASection12ComplainantConnectionFacts)
    (h : DVASection12ComplainantConnectionQualifies f) :
    DVASection1ComplainantPersonIdentity f.complainantEvidence =
      f.complainantIdentity :=
  h.2.1

theorem dva_s12_complainant_connection_requires_matching_court_area
    (f : DVASection12ComplainantConnectionFacts)
    (h : DVASection12ComplainantConnectionQualifies f) :
    f.jurisdictionFacts.connectingBasisMatchesCourtArea
      (DVASection12ComplainantConnectionMapsToJurisdictionBasis
        f.connectionBasis) :=
  h.2.2.2.1

private def s12LinkedCourt : DVASection1CourtFacts :=
  { courtIdentity := 12
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s12LinkedRelationship (person respondent : Nat) :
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

private def s12LinkedDomesticViolence (person : Nat) :
    DVASection1DomesticViolenceFacts :=
  { complainantIdentity := person
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := person
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def s12LinkedComplainant (person respondent : Nat) :
    DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := person
    respondentIdentity := respondent
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := s12LinkedRelationship person respondent
    domesticViolenceFacts := s12LinkedDomesticViolence person }

private def s12LinkedComplainantConnectionFor
    (basis : DVASection12ComplainantConnectionBasis) :
    DVASection12ComplainantConnectionFacts :=
  { jurisdictionFacts :=
      { courtFacts := s12LinkedCourt
        connectingBasisMatchesCourtArea := fun candidate =>
          candidate = DVASection12ComplainantConnectionMapsToJurisdictionBasis basis }
    complainantEvidence := s12LinkedComplainant 10 20
    complainantIdentity := 10
    connectionBasis := basis }

private theorem s12LinkedComplainantEvidenceQualifies :
    DVASection1ComplainantQualifies (s12LinkedComplainant 10 20) := by
  simp [DVASection1ComplainantQualifies,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    s12LinkedComplainant,s12LinkedRelationship,s12LinkedDomesticViolence]

private theorem s12LinkedComplainantConnectionQualifies
    (basis : DVASection12ComplainantConnectionBasis) :
    DVASection12ComplainantConnectionQualifies
      (s12LinkedComplainantConnectionFor basis) := by
  refine ⟨s12LinkedComplainantEvidenceQualifies, ?_, ?_, ?_, ?_⟩
  · simp [DVASection1ComplainantPersonIdentity,
      s12LinkedComplainantConnectionFor,s12LinkedComplainant]
  · cases basis <;> simp [DVASection12BasisAllowed,
      DVASection12ComplainantConnectionMapsToJurisdictionBasis,
      dvaSection12JurisdictionBases]
  · rfl
  · simp [DVASection1CourtQualifies,
      DVASection1CourtQualifiesForVersion,s12LinkedCourt]

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .permanentResidence) :=
  s12LinkedComplainantConnectionQualifies .permanentResidence

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .temporaryResidence) :=
  s12LinkedComplainantConnectionQualifies .temporaryResidence

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .study) :=
  s12LinkedComplainantConnectionQualifies .study

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .business) :=
  s12LinkedComplainantConnectionQualifies .business

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .employment) :=
  s12LinkedComplainantConnectionQualifies .employment

example : ¬ DVASection12ComplainantConnectionQualifies
    { s12LinkedComplainantConnectionFor .temporaryResidence with
      complainantIdentity := 99 } := by
  simp [DVASection12ComplainantConnectionQualifies,
    s12LinkedComplainantConnectionFor,s12LinkedComplainant,
    DVASection1ComplainantQualifies,DVASection1ComplainantPersonIdentity,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s12LinkedRelationship,
    s12LinkedDomesticViolence,s12LinkedCourt,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12ComplainantConnectionQualifies
    { s12LinkedComplainantConnectionFor .temporaryResidence with
      jurisdictionFacts := {
        courtFacts := s12LinkedCourt
        connectingBasisMatchesCourtArea := fun _ => False } } := by
  simp [DVASection12ComplainantConnectionQualifies,
    s12LinkedComplainantConnectionFor,s12LinkedComplainant,
    DVASection12ComplainantConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,dvaSection12JurisdictionBases,
    DVASection1ComplainantQualifies,DVASection1ComplainantPersonIdentity,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s12LinkedRelationship,
    s12LinkedDomesticViolence,s12LinkedCourt,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12ComplainantConnectionQualifies
    { s12LinkedComplainantConnectionFor .temporaryResidence with
      jurisdictionFacts := {
        courtFacts := {
          courtIdentity := 12
          anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
          familyCourtEstablishedInTermsOfAnActOfParliament := True
          magistratesCourtForDistrictContemplatedUnderReferencedAct := False }
        connectingBasisMatchesCourtArea := fun _ => True } } := by
  simp [DVASection12ComplainantConnectionQualifies,
    s12LinkedComplainantConnectionFor,s12LinkedComplainant,
    DVASection12ComplainantConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,dvaSection12JurisdictionBases,
    DVASection1ComplainantQualifies,DVASection1ComplainantPersonIdentity,
    DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,s12LinkedRelationship,
    s12LinkedDomesticViolence,s12LinkedCourt,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

end DomesticViolenceAct
