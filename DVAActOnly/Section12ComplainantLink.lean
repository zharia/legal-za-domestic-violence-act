import DVAActOnly.Section12Jurisdiction
import DVAActOnly.Complainant

namespace DomesticViolenceAct

/-!
# DVA section 12 — complainant-definition consumer link

The complainant residence/study/business/employment connections in s 12(1)
use the DVA-defined complainant class. This bridge binds the geographic
connection to the same qualified complainant identity. Respondent and
cause-of-action connections remain separate routes; this bridge does not
silently impose complainant qualification on those alternatives.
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

/-- A complainant-based territorial connection is valid only for the same
person who qualifies under the DVA s 1 complainant definition, and only
where that person's selected statutory connection matches the court area
under the selected s 12 text version. -/
def DVASection12ComplainantConnectionQualifies
    (f : DVASection12ComplainantConnectionFacts) : Prop :=
  DVASection1ComplainantQualifies f.complainantEvidence ∧
  DVASection1ComplainantPersonIdentity f.complainantEvidence =
    f.complainantIdentity ∧
  DVASection12BasisAllowed f.jurisdictionFacts.textVersion
    (DVASection12ComplainantConnectionMapsToJurisdictionBasis
      f.connectionBasis) ∧
  f.jurisdictionFacts.connectingBasisMatchesCourtArea
    (DVASection12ComplainantConnectionMapsToJurisdictionBasis
      f.connectionBasis) ∧
  DVASection1CourtQualifiesForVersion f.jurisdictionFacts.courtTextVersion
    f.jurisdictionFacts.courtFacts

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

private def s12LinkedComplainantConnection :
    DVASection12ComplainantConnectionFacts :=
  { jurisdictionFacts :=
      { textVersion := .substitutedByAct14Of2021
        courtTextVersion := .act14Of2021Section2
        courtFacts := s12LinkedCourt
        connectingBasisMatchesCourtArea := fun basis =>
          basis = .complainantTemporaryResidence }
    complainantEvidence := s12LinkedComplainant 10 20
    complainantIdentity := 10
    connectionBasis := .temporaryResidence }

example : DVASection12ComplainantConnectionQualifies
    s12LinkedComplainantConnection := by
  simp [DVASection12ComplainantConnectionQualifies,
    DVASection12ComplainantConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,DVASection1ComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12LinkedComplainantConnection,s12LinkedComplainant,
    s12LinkedRelationship,s12LinkedDomesticViolence,s12LinkedCourt]

example : ¬ DVASection12ComplainantConnectionQualifies
    { s12LinkedComplainantConnection with complainantIdentity := 99 } := by
  simp [DVASection12ComplainantConnectionQualifies,
    DVASection12ComplainantConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,DVASection1ComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12LinkedComplainantConnection,s12LinkedComplainant,
    s12LinkedRelationship,s12LinkedDomesticViolence,s12LinkedCourt]

example : ¬ DVASection12ComplainantConnectionQualifies
    { s12LinkedComplainantConnection with
      jurisdictionFacts :=
        { s12LinkedComplainantConnection.jurisdictionFacts with
          connectingBasisMatchesCourtArea := fun _ => False } } := by
  simp [DVASection12ComplainantConnectionQualifies,
    DVASection12ComplainantConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,DVASection1ComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12LinkedComplainantConnection,s12LinkedComplainant,
    s12LinkedRelationship,s12LinkedDomesticViolence,s12LinkedCourt]


example : DVASection12ComplainantConnectionQualifies
    { s12LinkedComplainantConnection with
      complainantEvidence := .childInCare {
        childIdentity := 30
        childAgeInYears := 12
        primaryComplainantFacts := {
          personIdentity := 10
          respondentIdentity := 20
          isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
          domesticRelationshipEvidence := s12LinkedRelationship 10 20
          domesticViolenceFacts := s12LinkedDomesticViolence 10 }
        childInCareOfPrimaryComplainant := True }
      complainantIdentity := 30 } := by
  simp [DVASection12ComplainantConnectionQualifies,
    DVASection12ComplainantConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,DVASection1ComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12LinkedComplainantConnection,s12LinkedRelationship,
    s12LinkedDomesticViolence,s12LinkedCourt]

example : ¬ DVASection12ComplainantConnectionQualifies
    { s12LinkedComplainantConnection with
      complainantEvidence := .childInCare {
        childIdentity := 30
        childAgeInYears := 18
        primaryComplainantFacts := {
          personIdentity := 10
          respondentIdentity := 20
          isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
          domesticRelationshipEvidence := s12LinkedRelationship 10 20
          domesticViolenceFacts := s12LinkedDomesticViolence 10 }
        childInCareOfPrimaryComplainant := True }
      complainantIdentity := 30 } := by
  simp [DVASection12ComplainantConnectionQualifies,
    DVASection12ComplainantConnectionMapsToJurisdictionBasis,
    DVASection12BasisAllowed,DVASection1ComplainantQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,DVASection1Child,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12LinkedComplainantConnection,s12LinkedRelationship,
    s12LinkedDomesticViolence,s12LinkedCourt]


private def s12LinkedComplainantConnectionFor
    (version : DVASection12TextVersion)
    (courtVersion : DVASection1CourtTextVersion)
    (basis : DVASection12ComplainantConnectionBasis) :
    DVASection12ComplainantConnectionFacts :=
  { jurisdictionFacts :=
      { textVersion := version
        courtTextVersion := courtVersion
        courtFacts := s12LinkedCourt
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

private theorem s12LinkedComplainantConnectionQualifiesOfAllowed
    (version : DVASection12TextVersion)
    (courtVersion : DVASection1CourtTextVersion)
    (basis : DVASection12ComplainantConnectionBasis)
    (hAllowed :
      DVASection12BasisAllowed version
        (DVASection12ComplainantConnectionMapsToJurisdictionBasis basis))
    (hCourt : DVASection1CourtQualifiesForVersion courtVersion s12LinkedCourt) :
    DVASection12ComplainantConnectionQualifies
      (s12LinkedComplainantConnectionFor version courtVersion basis) := by
  refine ⟨s12LinkedComplainantEvidenceQualifies, ?_, hAllowed, ?_, hCourt⟩
  · simp [DVASection1ComplainantPersonIdentity,s12LinkedComplainantConnectionFor,s12LinkedComplainant]
  · rfl

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .originalAct116 .act31Of2008Schedule1Item1 .permanentResidence) := by
  apply s12LinkedComplainantConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12ComplainantConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12LinkedCourt]

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .originalAct116 .act31Of2008Schedule1Item1 .temporaryResidence) := by
  apply s12LinkedComplainantConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12ComplainantConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12LinkedCourt]

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .originalAct116 .act31Of2008Schedule1Item1 .business) := by
  apply s12LinkedComplainantConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12ComplainantConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12LinkedCourt]

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .originalAct116 .act31Of2008Schedule1Item1 .employment) := by
  apply s12LinkedComplainantConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12ComplainantConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12LinkedCourt]

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .substitutedByAct14Of2021 .act14Of2021Section2 .permanentResidence) := by
  apply s12LinkedComplainantConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12ComplainantConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12LinkedCourt]

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .substitutedByAct14Of2021 .act14Of2021Section2 .temporaryResidence) := by
  apply s12LinkedComplainantConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12ComplainantConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12LinkedCourt]

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .substitutedByAct14Of2021 .act14Of2021Section2 .study) := by
  apply s12LinkedComplainantConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12ComplainantConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12LinkedCourt]

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .substitutedByAct14Of2021 .act14Of2021Section2 .business) := by
  apply s12LinkedComplainantConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12ComplainantConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12LinkedCourt]

example : DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .substitutedByAct14Of2021 .act14Of2021Section2 .employment) := by
  apply s12LinkedComplainantConnectionQualifiesOfAllowed
  · simp [DVASection12BasisAllowed,DVASection12ComplainantConnectionMapsToJurisdictionBasis]
  · simp [DVASection1CourtQualifiesForVersion,s12LinkedCourt]

example : ¬ DVASection12ComplainantConnectionQualifies
    (s12LinkedComplainantConnectionFor .originalAct116 .act31Of2008Schedule1Item1 .study) := by
  intro h
  have hAllowed := h.2.2.1
  simp [DVASection12BasisAllowed,DVASection12ComplainantConnectionMapsToJurisdictionBasis,
    s12LinkedComplainantConnectionFor] at hAllowed

end DomesticViolenceAct
