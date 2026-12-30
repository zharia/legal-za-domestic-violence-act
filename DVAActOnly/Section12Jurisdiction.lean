import DVAActOnly.Court

namespace DomesticViolenceAct

/-!
# DVA section 12: jurisdiction and nationwide enforceability

Subsections (1) and (2) are modelled separately for the original Act
116 of 1998 text and the substitution made by Act 14 of 2021 section 18.
Subsection (3) is retained from Act 116 of 1998. The institutional
qualification of a court is consumed only through the DVA's section 1
definition; the referenced external Act remains opaque.
-/

/-- The eleven geographic connecting factors stated in section 12(1). -/
inductive DVASection12JurisdictionBasis
  | complainantPermanentResidence
  | complainantTemporaryResidence
  | complainantStudy
  | complainantBusiness
  | complainantEmployment
  | respondentResidence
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

inductive DVASection12TextVersion
  | originalAct116
  | substitutedByAct14Of2021
  deriving DecidableEq, Repr

structure DVASection12JurisdictionFacts where
  textVersion : DVASection12TextVersion
  /-- The court definition has its own amendment history; it is not inferred
  from the section 12 territorial-text version. -/
  courtTextVersion : DVASection1CourtTextVersion
  courtFacts : DVASection1CourtFacts
  connectingBasisMatchesCourtArea :
    DVASection12JurisdictionBasis → Prop

/-- Study and the permanent/temporary respondent-residence alternatives are
part of the substituted s 12(1) text. The original text has one respondent
residence connection alongside its complainant residence/business/employment,
respondent business/employment and cause-of-action connections. Version is
explicit because the permitted source corpus does not establish the
proclamation-dependent commencement interval. -/
def DVASection12BasisAllowed
    (version : DVASection12TextVersion)
    (basis : DVASection12JurisdictionBasis) : Prop :=
  match version, basis with
  | .originalAct116, .complainantPermanentResidence => True
  | .originalAct116, .complainantTemporaryResidence => True
  | .originalAct116, .complainantBusiness => True
  | .originalAct116, .complainantEmployment => True
  | .originalAct116, .respondentResidence => True
  | .originalAct116, .respondentBusiness => True
  | .originalAct116, .respondentEmployment => True
  | .originalAct116, .causeOfAction => True
  | .originalAct116, _ => False
  | .substitutedByAct14Of2021, .respondentResidence => False
  | .substitutedByAct14Of2021, _ => True

inductive DVASection12ConnectedParty
  | complainant
  | respondent
  deriving DecidableEq, Repr

/-- A DVA-defined court has section 12 jurisdiction where its area matches
at least one connection allowed by the applicable text version. Residence
duration is not a threshold for the connections to which s 12(2) applies. -/
def DVASection12CourtHasJurisdiction
    (f : DVASection12JurisdictionFacts) : Prop :=
  DVASection1CourtQualifiesForVersion f.courtTextVersion f.courtFacts ∧
    ∃ basis, f.connectingBasisMatchesCourtArea basis ∧
      DVASection12BasisAllowed f.textVersion basis

theorem dva_s12_has_eleven_current_jurisdiction_bases :
    dvaSection12JurisdictionBases.length = 11 := by decide

def dvaSection12OriginalJurisdictionBases :
    List DVASection12JurisdictionBasis :=
  [ .complainantPermanentResidence
  , .complainantTemporaryResidence
  , .complainantBusiness
  , .complainantEmployment
  , .respondentResidence
  , .respondentBusiness
  , .respondentEmployment
  , .causeOfAction ]

theorem dva_s12_has_eight_original_jurisdiction_bases :
    dvaSection12OriginalJurisdictionBases.length = 8 := by decide

theorem dva_s12_original_basis_list_has_no_duplicates :
    dvaSection12OriginalJurisdictionBases.Nodup := by
  decide

/-- The original catalogue is extensionally exact: every original s 12(1)
connection is represented and no substituted-only connection is admitted. -/
theorem dva_s12_original_basis_list_exact :
    ∀ basis,
      basis ∈ dvaSection12OriginalJurisdictionBases ↔
        DVASection12BasisAllowed .originalAct116 basis := by
  intro basis
  cases basis <;> simp [dvaSection12OriginalJurisdictionBases,
    DVASection12BasisAllowed]

def dvaSection12OriginalOnlyJurisdictionBases :
    List DVASection12JurisdictionBasis :=
  [.respondentResidence]

theorem dva_s12_has_one_original_only_respondent_residence_basis :
    dvaSection12OriginalOnlyJurisdictionBases.length = 1 := by decide

theorem dva_s12_current_basis_list_has_no_duplicates :
    dvaSection12JurisdictionBases.Nodup := by
  decide

/-- The current basis catalogue is extensionally exact: it contains every
connection admitted by substituted s 12(1), and excludes the superseded
single respondent-residence constructor. -/
theorem dva_s12_current_basis_list_exact :
    ∀ basis,
      basis ∈ dvaSection12JurisdictionBases ↔
        DVASection12BasisAllowed .substitutedByAct14Of2021 basis := by
  classical
  intro basis
  cases basis <;> simp [dvaSection12JurisdictionBases, DVASection12BasisAllowed]

/-- The original-only catalogue contains exactly the undifferentiated
respondent-residence constructor. -/
theorem dva_s12_original_only_basis_list_exact :
    ∀ basis,
      basis ∈ dvaSection12OriginalOnlyJurisdictionBases ↔
        basis = .respondentResidence := by
  classical
  intro basis
  cases basis <;> simp [dvaSection12OriginalOnlyJurisdictionBases]

theorem dva_s12_respondent_residence_is_original_only :
    DVASection12BasisAllowed .originalAct116 .respondentResidence ∧
      ¬ DVASection12BasisAllowed .substitutedByAct14Of2021 .respondentResidence := by
  simp [DVASection12BasisAllowed]

/-- The no-specific-minimum-period rule is connection-specific: original
s 12(2) applies only to complainant paragraph (a) connections; substituted
s 12(2) applies to complainant paragraph (a) and respondent paragraph (b)
connections. The cause-of-action paragraph (c) is not a residence-duration
gateway and is not represented as receiving this rule. -/
def DVASection12NoMinimumPeriodRuleApplies
    (version : DVASection12TextVersion)
    (party : DVASection12ConnectedParty)
    (basis : DVASection12JurisdictionBasis) : Prop :=
  match version, party, basis with
  | .originalAct116, .complainant, .complainantPermanentResidence => True
  | .originalAct116, .complainant, .complainantTemporaryResidence => True
  | .originalAct116, .complainant, .complainantBusiness => True
  | .originalAct116, .complainant, .complainantEmployment => True
  | .substitutedByAct14Of2021, .complainant, .complainantPermanentResidence => True
  | .substitutedByAct14Of2021, .complainant, .complainantTemporaryResidence => True
  | .substitutedByAct14Of2021, .complainant, .complainantStudy => True
  | .substitutedByAct14Of2021, .complainant, .complainantBusiness => True
  | .substitutedByAct14Of2021, .complainant, .complainantEmployment => True
  | .substitutedByAct14Of2021, .respondent, .respondentPermanentResidence => True
  | .substitutedByAct14Of2021, .respondent, .respondentTemporaryResidence => True
  | .substitutedByAct14Of2021, .respondent, .respondentStudy => True
  | .substitutedByAct14Of2021, .respondent, .respondentBusiness => True
  | .substitutedByAct14Of2021, .respondent, .respondentEmployment => True
  | _, _, _ => False



theorem dva_s12_jurisdiction_requires_DVA_defined_court
    (f : DVASection12JurisdictionFacts)
    (h : DVASection12CourtHasJurisdiction f) :
    DVASection1CourtQualifiesForVersion f.courtTextVersion f.courtFacts :=
  h.1

theorem dva_s12_jurisdiction_requires_at_least_one_geographic_basis
    (f : DVASection12JurisdictionFacts)
    (h : DVASection12CourtHasJurisdiction f) :
    ∃ basis, f.connectingBasisMatchesCourtArea basis := by
  rcases h.2 with ⟨basis, hMatches, _⟩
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

private def s12ComplainantTemporaryResidence :
    DVASection12JurisdictionFacts :=
  { textVersion := .substitutedByAct14Of2021
    courtTextVersion := .act14Of2021Section2
    courtFacts := s12Court
    connectingBasisMatchesCourtArea := fun basis =>
      basis = .complainantTemporaryResidence
 }

private def s12StudyConnection (version : DVASection12TextVersion) : DVASection12JurisdictionFacts :=
  { textVersion := version
    courtTextVersion :=
      match version with
      | .originalAct116 => .act31Of2008Schedule1Item1
      | .substitutedByAct14Of2021 => .act14Of2021Section2
    courtFacts := s12Court
    connectingBasisMatchesCourtArea := fun basis => basis = .complainantStudy
 }

private def s12Connection
    (version : DVASection12TextVersion)
    (basis : DVASection12JurisdictionBasis) :
    DVASection12JurisdictionFacts :=
  { textVersion := version
    courtTextVersion :=
      match version with
      | .originalAct116 => .act31Of2008Schedule1Item1
      | .substitutedByAct14Of2021 => .act14Of2021Section2
    courtFacts := s12Court
    connectingBasisMatchesCourtArea := fun candidate => candidate = basis }


private def s12ConnectionWithCourtVersion
    (version : DVASection12TextVersion)
    (courtVersion : DVASection1CourtTextVersion)
    (court : DVASection1CourtFacts)
    (basis : DVASection12JurisdictionBasis) :
    DVASection12JurisdictionFacts :=
  { textVersion := version
    courtTextVersion := courtVersion
    courtFacts := court
    connectingBasisMatchesCourtArea := fun candidate => candidate = basis }

private def s12OriginalFamilyCourtOnly : DVASection1CourtFacts :=
  { courtIdentity := 120
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := True
    magistratesCourtForDistrictContemplatedUnderReferencedAct := False }

private def s12DistrictMagistratesCourt : DVASection1CourtFacts :=
  { courtIdentity := 121
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

example : DVASection12CourtHasJurisdiction
    (s12ConnectionWithCourtVersion .originalAct116 .originalAct116
      s12OriginalFamilyCourtOnly .complainantPermanentResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12ConnectionWithCourtVersion,s12OriginalFamilyCourtOnly,
    DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12CourtHasJurisdiction
    (s12ConnectionWithCourtVersion .originalAct116
      .act31Of2008Schedule1Item1 s12OriginalFamilyCourtOnly
      .complainantPermanentResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12ConnectionWithCourtVersion,s12OriginalFamilyCourtOnly,
    DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12CourtHasJurisdiction
    (s12ConnectionWithCourtVersion .originalAct116
      .act14Of2021Section2 s12OriginalFamilyCourtOnly
      .complainantPermanentResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12ConnectionWithCourtVersion,s12OriginalFamilyCourtOnly,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12ConnectionWithCourtVersion .originalAct116
      .act31Of2008Schedule1Item1 s12DistrictMagistratesCourt
      .complainantPermanentResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12ConnectionWithCourtVersion,s12DistrictMagistratesCourt,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12ConnectionWithCourtVersion .substitutedByAct14Of2021
      .act14Of2021Section2 s12DistrictMagistratesCourt
      .complainantPermanentResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12ConnectionWithCourtVersion,s12DistrictMagistratesCourt,
    DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12CourtHasJurisdiction (s12StudyConnection .originalAct116) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12StudyConnection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction (s12StudyConnection .substitutedByAct14Of2021) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12StudyConnection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

private def s12HistoricalRespondentResidence :
    DVASection12JurisdictionFacts :=
  { textVersion := .originalAct116
    courtTextVersion := .act31Of2008Schedule1Item1
    courtFacts := s12Court
    connectingBasisMatchesCourtArea := fun basis =>
      basis = .respondentResidence }

example : DVASection12CourtHasJurisdiction
    s12HistoricalRespondentResidence := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12HistoricalRespondentResidence,s12Court,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12CourtHasJurisdiction
    { s12HistoricalRespondentResidence with
      textVersion := .substitutedByAct14Of2021 } := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12HistoricalRespondentResidence,s12Court,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

example : DVASection12NoMinimumPeriodRuleApplies
    .originalAct116 .complainant .complainantPermanentResidence := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .originalAct116 .complainant .complainantBusiness := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : ¬ DVASection12NoMinimumPeriodRuleApplies
    .originalAct116 .respondent .respondentResidence := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : ¬ DVASection12NoMinimumPeriodRuleApplies
    .originalAct116 .complainant .complainantStudy := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : ¬ DVASection12NoMinimumPeriodRuleApplies
    .originalAct116 .complainant .causeOfAction := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .respondent .respondentStudy := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .complainant .complainantStudy := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : ¬ DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .complainant .causeOfAction := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : ¬ DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .respondent .respondentResidence := by
  simp [DVASection12NoMinimumPeriodRuleApplies]


example : DVASection12NoMinimumPeriodRuleApplies
    .originalAct116 .complainant .complainantTemporaryResidence := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .originalAct116 .complainant .complainantEmployment := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .complainant .complainantTemporaryResidence := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .complainant .complainantBusiness := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .complainant .complainantEmployment := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .respondent .respondentPermanentResidence := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .respondent .respondentTemporaryResidence := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .respondent .respondentBusiness := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .respondent .respondentEmployment := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : ¬ DVASection12NoMinimumPeriodRuleApplies
    .originalAct116 .respondent .respondentBusiness := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : ¬ DVASection12NoMinimumPeriodRuleApplies
    .originalAct116 .respondent .respondentEmployment := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : ¬ DVASection12NoMinimumPeriodRuleApplies
    .substitutedByAct14Of2021 .respondent .causeOfAction := by
  simp [DVASection12NoMinimumPeriodRuleApplies]

example : DVASection12CourtHasJurisdiction
    s12ComplainantTemporaryResidence := by
  constructor
  · simp [DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion,
      s12ComplainantTemporaryResidence,s12Court]
  · refine ⟨.complainantTemporaryResidence, rfl, ?_⟩
    change True
    exact True.intro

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


private def s12CauseOfActionConnection :
    DVASection12JurisdictionFacts :=
  { textVersion := .substitutedByAct14Of2021
    courtTextVersion := .act14Of2021Section2
    courtFacts := s12Court
    connectingBasisMatchesCourtArea := fun basis =>
      basis = .causeOfAction }

example : DVASection12CourtHasJurisdiction
    s12CauseOfActionConnection := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12CauseOfActionConnection,s12Court,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12CourtHasJurisdiction
    { s12CauseOfActionConnection with
      connectingBasisMatchesCourtArea := fun _ => False } := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12CauseOfActionConnection,s12Court,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]




example : DVASection12CourtHasJurisdiction
    (s12Connection .substitutedByAct14Of2021 .complainantPermanentResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .substitutedByAct14Of2021 .complainantBusiness) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .substitutedByAct14Of2021 .complainantEmployment) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .substitutedByAct14Of2021 .respondentPermanentResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .substitutedByAct14Of2021 .respondentTemporaryResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .substitutedByAct14Of2021 .respondentStudy) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .substitutedByAct14Of2021 .respondentBusiness) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .substitutedByAct14Of2021 .respondentEmployment) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .originalAct116 .complainantPermanentResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .originalAct116 .complainantTemporaryResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .originalAct116 .complainantBusiness) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .originalAct116 .complainantEmployment) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .originalAct116 .respondentBusiness) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .originalAct116 .respondentEmployment) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .originalAct116 .causeOfAction) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12CourtHasJurisdiction
    (s12Connection .originalAct116 .respondentStudy) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12CourtHasJurisdiction
    (s12Connection .originalAct116 .respondentPermanentResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : ¬ DVASection12CourtHasJurisdiction
    (s12Connection .originalAct116 .respondentTemporaryResidence) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

example : DVASection12CourtHasJurisdiction
    (s12Connection .substitutedByAct14Of2021 .causeOfAction) := by
  simp [DVASection12CourtHasJurisdiction,DVASection12BasisAllowed,
    s12Connection,s12Court,DVASection1CourtQualifies,
    DVASection1CourtQualifiesForVersion]

end DomesticViolenceAct
