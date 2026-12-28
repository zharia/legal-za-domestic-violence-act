import DVAActOnly.Court

namespace DomesticViolenceAct

/-!
# DVA section 12: jurisdiction and nationwide enforceability

Subsections (1) and (2) are modelled in the text substituted by Act 14 of
2021 section 18. Subsection (3) is retained from Act 116 of 1998. The
institutional qualification of a court is consumed only through the DVA's
section 1 definition; the referenced external Act remains opaque.
-/

/-- The eleven geographic connecting factors stated in section 12(1). -/
inductive DVASection12JurisdictionBasis
  | complainantPermanentResidence
  | complainantTemporaryResidence
  | complainantStudy
  | complainantBusiness
  | complainantEmployment
  | respondentPermanentResidence
  | respondentTemporaryResidence
  | respondentStudy
  | respondentBusiness
  | respondentEmployment
  | causeOfAction
  deriving DecidableEq, Repr

def dvaSection12JurisdictionBases : List DVASection12JurisdictionBasis :=
  [ .complainantPermanentResidence
  , .complainantTemporaryResidence
  , .complainantStudy
  , .complainantBusiness
  , .complainantEmployment
  , .respondentPermanentResidence
  , .respondentTemporaryResidence
  , .respondentStudy
  , .respondentBusiness
  , .respondentEmployment
  , .causeOfAction ]

structure DVASection12JurisdictionFacts where
  courtFacts : DVASection1CourtFacts
  connectingBasisMatchesCourtArea :
    DVASection12JurisdictionBasis → Prop
  complainantResidenceDurationDays : Nat
  respondentResidenceDurationDays : Nat

/-- A DVA-defined court has section 12 jurisdiction where its area matches
at least one of the complainant's five, respondent's five, or cause-of-action
connecting factors. Residence duration is intentionally not a jurisdiction
gate under substituted subsection (2). -/
def DVASection12CourtHasJurisdiction
    (f : DVASection12JurisdictionFacts) : Prop :=
  DVASection1CourtQualifies f.courtFacts ∧
    ∃ basis, f.connectingBasisMatchesCourtArea basis

theorem dva_s12_has_eleven_jurisdiction_bases :
    dvaSection12JurisdictionBases.length = 11 := by decide

theorem dva_s12_jurisdiction_requires_DVA_defined_court
    (f : DVASection12JurisdictionFacts)
    (h : DVASection12CourtHasJurisdiction f) :
    DVASection1CourtQualifies f.courtFacts :=
  h.1

theorem dva_s12_jurisdiction_requires_at_least_one_geographic_basis
    (f : DVASection12JurisdictionFacts)
    (h : DVASection12CourtHasJurisdiction f) :
    ∃ basis, f.connectingBasisMatchesCourtArea basis :=
  h.2

/-- Changing either party's residence duration, including to zero days,
does not change section 12 jurisdiction where a subsection (1) connecting
factor otherwise exists. -/
theorem dva_s12_no_specific_minimum_residence_period
    (f : DVASection12JurisdictionFacts)
    (h : DVASection12CourtHasJurisdiction f)
    (complainantDays respondentDays : Nat) :
    DVASection12CourtHasJurisdiction
      { f with
        complainantResidenceDurationDays := complainantDays
        respondentResidenceDurationDays := respondentDays } := by
  exact h

/-- Section 12(3): every protection order made under the DVA is enforceable
throughout the Republic, not merely within the issuing court's area. -/
structure DVASection12EnforceabilityFacts where
  protectionOrderIssuedUnderThisAct : Prop
  enforceableThroughoutRepublic : Prop

def DVASection12EnforceabilityCompliant
    (f : DVASection12EnforceabilityFacts) : Prop :=
  f.protectionOrderIssuedUnderThisAct →
    f.enforceableThroughoutRepublic

theorem dva_s12_3_DVA_protection_order_enforceable_throughout_republic
    (f : DVASection12EnforceabilityFacts)
    (h : DVASection12EnforceabilityCompliant f)
    (hOrder : f.protectionOrderIssuedUnderThisAct) :
    f.enforceableThroughoutRepublic :=
  h hOrder

private def s12Court : DVASection1CourtFacts :=
  { courtIdentity := 12
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s12ComplainantTemporaryResidence :
    DVASection12JurisdictionFacts :=
  { courtFacts := s12Court
    connectingBasisMatchesCourtArea := fun basis =>
      basis = .complainantTemporaryResidence
    complainantResidenceDurationDays := 0
    respondentResidenceDurationDays := 0 }

example : DVASection12CourtHasJurisdiction
    s12ComplainantTemporaryResidence := by
  simp [DVASection12CourtHasJurisdiction,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12ComplainantTemporaryResidence,s12Court]
  exact ⟨.complainantTemporaryResidence,rfl⟩

example : ¬ DVASection12CourtHasJurisdiction
    { s12ComplainantTemporaryResidence with
      connectingBasisMatchesCourtArea := fun _ => False } := by
  simp [DVASection12CourtHasJurisdiction,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
    s12ComplainantTemporaryResidence,s12Court]

example : DVASection12EnforceabilityCompliant
    { protectionOrderIssuedUnderThisAct := True
      enforceableThroughoutRepublic := True } := by
  exact fun _ => True.intro

example : ¬ DVASection12EnforceabilityCompliant
    { protectionOrderIssuedUnderThisAct := True
      enforceableThroughoutRepublic := False } := by
  intro h
  exact h True.intro

end DomesticViolenceAct
