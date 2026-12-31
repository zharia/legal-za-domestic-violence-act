import DVAActOnly.Court

namespace DomesticViolenceAct

/-!
# Current amended Act section 12: jurisdiction and nationwide enforceability

This module formalises only the current amended section 12 text. It does not
retain superseded territorial bases or date-selected statutory versions.
Court qualification is consumed through the current DVA section 1 definition;
the referenced external Act remains opaque.
-/

/-- The eleven current geographic connecting factors in section 12(1). -/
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

def DVASection12BasisAllowed
    (basis : DVASection12JurisdictionBasis) : Prop :=
  basis ∈ dvaSection12JurisdictionBases

structure DVASection12JurisdictionFacts where
  courtFacts : DVASection1CourtFacts
  connectingBasisMatchesCourtArea :
    DVASection12JurisdictionBasis → Prop

/-- A current DVA-qualified court has s 12(1) jurisdiction where its area
matches at least one of the eleven current statutory connections. -/
def DVASection12CourtHasJurisdiction
    (f : DVASection12JurisdictionFacts) : Prop :=
  DVASection1CourtQualifies f.courtFacts ∧
    ∃ basis, f.connectingBasisMatchesCourtArea basis ∧
      DVASection12BasisAllowed basis

theorem dva_s12_has_eleven_current_jurisdiction_bases :
    dvaSection12JurisdictionBases.length = 11 := by decide

theorem dva_s12_current_basis_list_has_no_duplicates :
    dvaSection12JurisdictionBases.Nodup := by decide

/-- The current catalogue is exact: all and only the eleven current bases. -/
theorem dva_s12_current_basis_list_exact :
    ∀ basis,
      basis ∈ dvaSection12JurisdictionBases ↔
        DVASection12BasisAllowed basis := by
  intro basis
  rfl

inductive DVASection12ConnectedParty
  | complainant
  | respondent
  deriving DecidableEq, Repr

/-- Current s 12(2) removes any specific minimum residence-period threshold
for every complainant-side and respondent-side connection in s 12(1)(a)
and (b). The cause-of-action connection in paragraph (c) is not a
residence-duration route. -/
def DVASection12NoMinimumPeriodRuleApplies
    (party : DVASection12ConnectedParty)
    (basis : DVASection12JurisdictionBasis) : Prop :=
  match party, basis with
  | .complainant, .complainantPermanentResidence => True
  | .complainant, .complainantTemporaryResidence => True
  | .complainant, .complainantStudy => True
  | .complainant, .complainantBusiness => True
  | .complainant, .complainantEmployment => True
  | .respondent, .respondentPermanentResidence => True
  | .respondent, .respondentTemporaryResidence => True
  | .respondent, .respondentStudy => True
  | .respondent, .respondentBusiness => True
  | .respondent, .respondentEmployment => True
  | _, _ => False

theorem dva_s12_jurisdiction_requires_DVA_defined_court
    (f : DVASection12JurisdictionFacts)
    (h : DVASection12CourtHasJurisdiction f) :
    DVASection1CourtQualifies f.courtFacts :=
  h.1

theorem dva_s12_jurisdiction_requires_at_least_one_geographic_basis
    (f : DVASection12JurisdictionFacts)
    (h : DVASection12CourtHasJurisdiction f) :
    ∃ basis, f.connectingBasisMatchesCourtArea basis := by
  rcases h.2 with ⟨basis,hMatches,_⟩
  exact ⟨basis,hMatches⟩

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

private def s12Connection
    (basis : DVASection12JurisdictionBasis) :
    DVASection12JurisdictionFacts :=
  { courtFacts := s12Court
    connectingBasisMatchesCourtArea := fun candidate => candidate = basis }

private def s12FamilyCourtOnly : DVASection1CourtFacts :=
  { courtIdentity := 120
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := True
    magistratesCourtForDistrictContemplatedUnderReferencedAct := False }

example : DVASection12CourtHasJurisdiction
    (s12Connection .complainantPermanentResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .complainantTemporaryResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .complainantStudy) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .complainantBusiness) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .complainantEmployment) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .respondentPermanentResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .respondentTemporaryResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .respondentStudy) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .respondentBusiness) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .respondentEmployment) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .causeOfAction) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12CourtHasJurisdiction
    { (s12Connection .causeOfAction) with
      connectingBasisMatchesCourtArea := fun _ => False } := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12CourtHasJurisdiction
    { courtFacts := s12FamilyCourtOnly
      connectingBasisMatchesCourtArea := fun _ => True } := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12FamilyCourtOnly,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12NoMinimumPeriodRuleApplies
    .complainant .complainantStudy := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .respondent .respondentTemporaryResidence := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : ¬ DVASection12NoMinimumPeriodRuleApplies
    .complainant .causeOfAction := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : ¬ DVASection12NoMinimumPeriodRuleApplies
    .respondent .complainantStudy := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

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
