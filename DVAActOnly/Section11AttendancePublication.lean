import DVAActOnly.Court

namespace DomesticViolenceAct

/-!
# DVA section 11: attendance and publication

Section 11(1) is retained original text. Section 11(2) is versioned across
the substitution by Act 14 of 2021, s 17. Its commencement interval is
unresolved under the binding source mandate; external sources of other
in-camera/exclusion powers remain opaque.
-/

inductive DVASection11AttendanceClass
  | officerOfCourt
  | partyToProceedings
  | personApplyingOnBehalfOfComplainantUnderSection4_3
  | legalRepresentativeOfParty
  | witness
  | supportPersonForComplainant
  | supportPersonForRespondent
  | otherPerson
  deriving DecidableEq, Repr

structure DVASection11AttendanceFacts where
  attendanceClass : DVASection11AttendanceClass
  complainantSupportPersonsPresent : Nat
  respondentSupportPersonsPresent : Nat
  courtPermitsOtherPerson : Prop
  courtFacts : DVASection1CourtFacts
  courtExcludesPersonFromPart : Prop
  courtSatisfiedExclusionInInterestsOfJustice : Prop

/-- The permitted attendance classes and two independent party-specific
support-person limits. Court permission and exclusion consume the DVA
section 1 court definition. -/
def DVASection11AttendanceCompliant
    (f : DVASection11AttendanceFacts) : Prop :=
  (match f.attendanceClass with
   | .officerOfCourt => True
   | .partyToProceedings => True
   | .personApplyingOnBehalfOfComplainantUnderSection4_3 => True
   | .legalRepresentativeOfParty => True
   | .witness => True
   | .supportPersonForComplainant =>
       1 ≤ f.complainantSupportPersonsPresent ∧
         f.complainantSupportPersonsPresent ≤ 3
   | .supportPersonForRespondent =>
       1 ≤ f.respondentSupportPersonsPresent ∧
         f.respondentSupportPersonsPresent ≤ 3
   | .otherPerson =>
       f.courtPermitsOtherPerson ∧ DVASection1CourtQualifies f.courtFacts) ∧
  (f.courtExcludesPersonFromPart →
    (f.courtSatisfiedExclusionInInterestsOfJustice ∧
      DVASection1CourtQualifies f.courtFacts))

theorem dva_s11_support_for_complainant_is_limited_to_three
    (f : DVASection11AttendanceFacts)
    (h : DVASection11AttendanceCompliant f)
    (hSupport : f.attendanceClass = .supportPersonForComplainant) :
    f.complainantSupportPersonsPresent ≤ 3 := by
  unfold DVASection11AttendanceCompliant at h
  rcases h with ⟨hAllowed, _⟩
  rw [hSupport] at hAllowed
  exact hAllowed.2

theorem dva_s11_support_for_respondent_is_limited_to_three
    (f : DVASection11AttendanceFacts)
    (h : DVASection11AttendanceCompliant f)
    (hSupport : f.attendanceClass = .supportPersonForRespondent) :
    f.respondentSupportPersonsPresent ≤ 3 := by
  unfold DVASection11AttendanceCompliant at h
  rcases h with ⟨hAllowed, _⟩
  rw [hSupport] at hAllowed
  exact hAllowed.2

theorem dva_s11_other_attendee_requires_permission_from_DVA_court
    (f : DVASection11AttendanceFacts)
    (h : DVASection11AttendanceCompliant f)
    (hOther : f.attendanceClass = .otherPerson) :
    f.courtPermitsOtherPerson ∧ DVASection1CourtQualifies f.courtFacts := by
  unfold DVASection11AttendanceCompliant at h
  rcases h with ⟨hAllowed, _⟩
  rw [hOther] at hAllowed
  exact hAllowed

theorem dva_s11_exclusion_requires_interests_of_justice
    (f : DVASection11AttendanceFacts)
    (h : DVASection11AttendanceCompliant f)
    (hExcluded : f.courtExcludesPersonFromPart) :
    f.courtSatisfiedExclusionInInterestsOfJustice ∧
      DVASection1CourtQualifies f.courtFacts :=
  h.2 hExcluded

structure DVASection11IdentityPublicationFacts where
  publicationOccurs : Prop
  informationMightDirectlyRevealPartyIdentity : Prop
  informationMightIndirectlyRevealPartyIdentity : Prop

def DVASection11IdentityPublicationCompliant
    (f : DVASection11IdentityPublicationFacts) : Prop :=
  f.publicationOccurs →
    (¬ f.informationMightDirectlyRevealPartyIdentity ∧
     ¬ f.informationMightIndirectlyRevealPartyIdentity)

structure DVASection11CourtPublicationDirectionFacts where
  informationRelatesToDVAProceedings : Prop
  courtFacts : DVASection1CourtFacts
  courtDirectedNoPublication : Prop
  courtSatisfiedInterestsOfJustice : Prop
  publicationOccurs : Prop
  bonaFideLawReport : Prop
  lawReportMentionsPartyNames : Prop
  lawReportRevealsPartyIdentities : Prop
  lawReportRevealsWitnessIdentities : Prop

def DVASection11LawReportException
    (f : DVASection11CourtPublicationDirectionFacts) : Prop :=
  f.bonaFideLawReport ∧
    ¬ f.lawReportMentionsPartyNames ∧
    ¬ f.lawReportRevealsPartyIdentities ∧
    ¬ f.lawReportRevealsWitnessIdentities

/-- Current s 11(2)(b): a direction may concern any information relating
to proceedings under the Act; no "further to" identity-prohibition
qualification is imported. -/
def DVASection11CourtPublicationDirectionCompliant
    (f : DVASection11CourtPublicationDirectionFacts) : Prop :=
  f.courtDirectedNoPublication →
    (DVASection1CourtQualifies f.courtFacts ∧
      f.courtSatisfiedInterestsOfJustice ∧
      f.informationRelatesToDVAProceedings)

def DVASection11PublicationDirectionApplies
    (f : DVASection11CourtPublicationDirectionFacts) : Prop :=
  f.courtDirectedNoPublication ∧
    f.publicationOccurs ∧
    f.informationRelatesToDVAProceedings ∧
    ¬ DVASection11LawReportException f

theorem dva_s11_publication_direction_requires_interests_of_justice
    (f : DVASection11CourtPublicationDirectionFacts)
    (h : DVASection11CourtPublicationDirectionCompliant f)
    (hDirected : f.courtDirectedNoPublication) :
    DVASection1CourtQualifies f.courtFacts ∧
      f.courtSatisfiedInterestsOfJustice ∧
      f.informationRelatesToDVAProceedings :=
  h hDirected

structure DVASection11PublicationFacts where
  identityFacts : DVASection11IdentityPublicationFacts
  directionFacts : DVASection11CourtPublicationDirectionFacts

/-- Publication compliance keeps the identity prohibition independent and
prevents publication caught by a valid non-publication direction. -/
def DVASection11PublicationCompliant
    (f : DVASection11PublicationFacts) : Prop :=
  DVASection11IdentityPublicationCompliant f.identityFacts ∧
    DVASection11CourtPublicationDirectionCompliant f.directionFacts ∧
    ¬ DVASection11PublicationDirectionApplies f.directionFacts

private def s11CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 11
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s11NonQualifyingCourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 12
    magistratesCourtForDistrictContemplatedUnderReferencedAct := False }

private def s11ComplainantSupport : DVASection11AttendanceFacts :=
  { attendanceClass := .supportPersonForComplainant
    complainantSupportPersonsPresent := 3
    respondentSupportPersonsPresent := 0
    courtPermitsOtherPerson := False
    courtFacts := s11CourtFacts
    courtExcludesPersonFromPart := False
    courtSatisfiedExclusionInInterestsOfJustice := False }

private def s11RespondentSupport : DVASection11AttendanceFacts :=
  { attendanceClass := .supportPersonForRespondent
    complainantSupportPersonsPresent := 0
    respondentSupportPersonsPresent := 3
    courtPermitsOtherPerson := False
    courtFacts := s11CourtFacts
    courtExcludesPersonFromPart := False
    courtSatisfiedExclusionInInterestsOfJustice := False }

example : DVASection11AttendanceCompliant s11ComplainantSupport := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport]

example : DVASection11AttendanceCompliant s11RespondentSupport := by
  simp [DVASection11AttendanceCompliant,s11RespondentSupport]

example : ¬ DVASection11AttendanceCompliant
    { s11ComplainantSupport with complainantSupportPersonsPresent := 0 } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport]

example : ¬ DVASection11AttendanceCompliant
    { s11RespondentSupport with respondentSupportPersonsPresent := 4 } := by
  simp [DVASection11AttendanceCompliant,s11RespondentSupport]

example : DVASection11AttendanceCompliant
    { s11ComplainantSupport with
      attendanceClass := .otherPerson
      courtPermitsOtherPerson := True } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport,
    s11CourtFacts,DVASection1CourtQualifies,]

example : ¬ DVASection11AttendanceCompliant
    { s11ComplainantSupport with
      attendanceClass := .otherPerson
      courtPermitsOtherPerson := False } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport]

example : ¬ DVASection11AttendanceCompliant
    { s11ComplainantSupport with
      courtExcludesPersonFromPart := True
      courtSatisfiedExclusionInInterestsOfJustice := False } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport]

example : DVASection11AttendanceCompliant
    { s11ComplainantSupport with
      courtExcludesPersonFromPart := True
      courtSatisfiedExclusionInInterestsOfJustice := True } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport,
    s11CourtFacts,DVASection1CourtQualifies,
    ]

example : ¬ DVASection11AttendanceCompliant
    { s11ComplainantSupport with
      courtExcludesPersonFromPart := True
      courtSatisfiedExclusionInInterestsOfJustice := True
      courtFacts := s11NonQualifyingCourtFacts } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport,
    s11NonQualifyingCourtFacts,DVASection1CourtQualifies,
    ]

private def s11AnonymousBonaFideReport :
    DVASection11CourtPublicationDirectionFacts :=
  { informationRelatesToDVAProceedings := True
    courtFacts := s11CourtFacts
    courtDirectedNoPublication := True
    courtSatisfiedInterestsOfJustice := True
    publicationOccurs := True
    bonaFideLawReport := True
    lawReportMentionsPartyNames := False
    lawReportRevealsPartyIdentities := False
    lawReportRevealsWitnessIdentities := False }

example : DVASection11CourtPublicationDirectionCompliant
    s11AnonymousBonaFideReport := by
  simp [DVASection11CourtPublicationDirectionCompliant,
    s11AnonymousBonaFideReport,s11CourtFacts,
    DVASection1CourtQualifies,]

example : DVASection11LawReportException s11AnonymousBonaFideReport := by
  simp [DVASection11LawReportException,s11AnonymousBonaFideReport]

example : ¬ DVASection11PublicationDirectionApplies
    s11AnonymousBonaFideReport := by
  simp [DVASection11PublicationDirectionApplies,
    DVASection11LawReportException,s11AnonymousBonaFideReport]

example : ¬ DVASection11IdentityPublicationCompliant
    { publicationOccurs := True
      informationMightDirectlyRevealPartyIdentity := False
      informationMightIndirectlyRevealPartyIdentity := True } := by
  simp [DVASection11IdentityPublicationCompliant]

private def s11DirectedNonReportPublication : DVASection11CourtPublicationDirectionFacts :=
  { s11AnonymousBonaFideReport with bonaFideLawReport := False }

example : DVASection11PublicationCompliant
    { identityFacts :=
        { publicationOccurs := True
          informationMightDirectlyRevealPartyIdentity := False
          informationMightIndirectlyRevealPartyIdentity := False }
      directionFacts := s11AnonymousBonaFideReport } := by
  simp [DVASection11PublicationCompliant,
    DVASection11IdentityPublicationCompliant,
    DVASection11CourtPublicationDirectionCompliant,
    DVASection11PublicationDirectionApplies,
    DVASection11LawReportException,
    s11AnonymousBonaFideReport,s11CourtFacts,
    DVASection1CourtQualifies,]

example : ¬ DVASection11PublicationCompliant
    { identityFacts :=
        { publicationOccurs := True
          informationMightDirectlyRevealPartyIdentity := False
          informationMightIndirectlyRevealPartyIdentity := False }
      directionFacts := s11DirectedNonReportPublication } := by
  simp [DVASection11PublicationCompliant,
    DVASection11IdentityPublicationCompliant,
    DVASection11CourtPublicationDirectionCompliant,
    DVASection11PublicationDirectionApplies,
    DVASection11LawReportException,
    s11DirectedNonReportPublication,s11AnonymousBonaFideReport,
    s11CourtFacts,DVASection1CourtQualifies,]


example : ¬ DVASection11AttendanceCompliant
    { s11ComplainantSupport with
      attendanceClass := .otherPerson
      courtPermitsOtherPerson := True
      courtFacts := s11NonQualifyingCourtFacts } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport,
    s11NonQualifyingCourtFacts,DVASection1CourtQualifies,
    ]

example : ¬ DVASection11IdentityPublicationCompliant
    { publicationOccurs := True
      informationMightDirectlyRevealPartyIdentity := True
      informationMightIndirectlyRevealPartyIdentity := False } := by
  simp [DVASection11IdentityPublicationCompliant]

example : ¬ DVASection11LawReportException
    { s11AnonymousBonaFideReport with lawReportMentionsPartyNames := True } := by
  simp [DVASection11LawReportException,s11AnonymousBonaFideReport]

example : ¬ DVASection11LawReportException
    { s11AnonymousBonaFideReport with lawReportRevealsPartyIdentities := True } := by
  simp [DVASection11LawReportException,s11AnonymousBonaFideReport]

example : ¬ DVASection11LawReportException
    { s11AnonymousBonaFideReport with lawReportRevealsWitnessIdentities := True } := by
  simp [DVASection11LawReportException,s11AnonymousBonaFideReport]

example : ¬ DVASection11CourtPublicationDirectionCompliant
    { s11AnonymousBonaFideReport with
      courtSatisfiedInterestsOfJustice := False } := by
  simp [DVASection11CourtPublicationDirectionCompliant,
    s11AnonymousBonaFideReport,s11CourtFacts,
    DVASection1CourtQualifies,]

example : ¬ DVASection11CourtPublicationDirectionCompliant
    { s11AnonymousBonaFideReport with
      informationRelatesToDVAProceedings := False } := by
  simp [DVASection11CourtPublicationDirectionCompliant,
    s11AnonymousBonaFideReport,s11CourtFacts,
    DVASection1CourtQualifies,]


/-- With no s 11(2)(b) direction, the court-qualification and
interests-of-justice conditions are not imposed on an otherwise lawful
publication. The independent identity restriction remains operative. -/
theorem dva_s11_no_direction_does_not_require_qualified_court :
    DVASection11PublicationCompliant
      { identityFacts :=
          { publicationOccurs := True
            informationMightDirectlyRevealPartyIdentity := False
            informationMightIndirectlyRevealPartyIdentity := False }
        directionFacts :=
          { informationRelatesToDVAProceedings := True
            courtFacts := s11NonQualifyingCourtFacts
            courtDirectedNoPublication := False
            courtSatisfiedInterestsOfJustice := False
            publicationOccurs := True
            bonaFideLawReport := False
            lawReportMentionsPartyNames := False
            lawReportRevealsPartyIdentities := False
            lawReportRevealsWitnessIdentities := False } } := by
  simp [DVASection11PublicationCompliant,
    DVASection11IdentityPublicationCompliant,
    DVASection11CourtPublicationDirectionCompliant,
    DVASection11PublicationDirectionApplies,
    DVASection11LawReportException,
    s11NonQualifyingCourtFacts,DVASection1CourtQualifies]

/-- The identity-publication prohibition is conditional on publication:
potentially identifying information that is not published does not itself
breach s 11(2)(a). -/
theorem dva_s11_no_publication_does_not_trigger_identity_prohibition :
    DVASection11IdentityPublicationCompliant
      { publicationOccurs := False
        informationMightDirectlyRevealPartyIdentity := True
        informationMightIndirectlyRevealPartyIdentity := True } := by
  simp [DVASection11IdentityPublicationCompliant]

/-- The s 11(2)(a) identity prohibition remains independent of whether a
court has issued a discretionary s 11(2)(b) direction. -/
theorem dva_s11_identity_prohibition_applies_without_court_direction :
    ¬ DVASection11PublicationCompliant
      { identityFacts :=
          { publicationOccurs := True
            informationMightDirectlyRevealPartyIdentity := True
            informationMightIndirectlyRevealPartyIdentity := False }
        directionFacts :=
          { informationRelatesToDVAProceedings := False
            courtFacts := s11NonQualifyingCourtFacts
            courtDirectedNoPublication := False
            courtSatisfiedInterestsOfJustice := False
            publicationOccurs := True
            bonaFideLawReport := False
            lawReportMentionsPartyNames := False
            lawReportRevealsPartyIdentities := False
            lawReportRevealsWitnessIdentities := False } } := by
  simp [DVASection11PublicationCompliant,
    DVASection11IdentityPublicationCompliant,
    DVASection11CourtPublicationDirectionCompliant,
    DVASection11PublicationDirectionApplies,
    DVASection11LawReportException,
    s11NonQualifyingCourtFacts,DVASection1CourtQualifies]


end DomesticViolenceAct
