import DVAActOnly.Court

namespace DomesticViolenceAct

/-!
# DVA section 11: attendance and publication

This module models only the prohibitions, exceptions and court powers stated
in section 11 of Act 116 of 1998, including subsection (2) as substituted by
Act 14 of 2021 section 17. It does not model court rules, publication policy,
or any external enactment.
-/

/-- The express classes permitted to attend under section 11(1)(a). -/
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

/-- Attendance is limited to the statutory classes, with a court-permission
route for another person and a maximum of three support persons for each
party. The court's exclusion power is conditional on its interests-of-justice
satisfaction. -/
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
  rcases h with ⟨hAllowed, _⟩
  have hCount : 1 ≤ f.complainantSupportPersonsPresent ∧
      f.complainantSupportPersonsPresent ≤ 3 := by
    simpa [DVASection11AttendanceCompliant, hSupport] using hAllowed
  exact hCount.2

theorem dva_s11_support_for_respondent_is_limited_to_three
    (f : DVASection11AttendanceFacts)
    (h : DVASection11AttendanceCompliant f)
    (hSupport : f.attendanceClass = .supportPersonForRespondent) :
    f.respondentSupportPersonsPresent ≤ 3 := by
  rcases h with ⟨hAllowed, _⟩
  have hCount : 1 ≤ f.respondentSupportPersonsPresent ∧
      f.respondentSupportPersonsPresent ≤ 3 := by
    simpa [DVASection11AttendanceCompliant, hSupport] using hAllowed
  exact hCount.2

theorem dva_s11_other_attendee_requires_permission_from_DVA_court
    (f : DVASection11AttendanceFacts)
    (h : DVASection11AttendanceCompliant f)
    (hOther : f.attendanceClass = .otherPerson) :
    f.courtPermitsOtherPerson ∧ DVASection1CourtQualifies f.courtFacts := by
  rcases h with ⟨hAllowed, _⟩
  simpa [DVASection11AttendanceCompliant, hOther] using hAllowed

theorem dva_s11_exclusion_requires_interests_of_justice
    (f : DVASection11AttendanceFacts)
    (h : DVASection11AttendanceCompliant f)
    (hExcluded : f.courtExcludesPersonFromPart) :
    f.courtSatisfiedExclusionInInterestsOfJustice ∧
      DVASection1CourtQualifies f.courtFacts :=
  h.2 hExcluded

/-- Section 11(2)(a): publication is prohibited where the information might
directly or indirectly reveal the identity of a party. -/
structure DVASection11IdentityPublicationFacts where
  publicationOccurs : Prop
  informationMightDirectlyRevealPartyIdentity : Prop
  informationMightIndirectlyRevealPartyIdentity : Prop

def DVASection11IdentityPublicationCompliant
    (f : DVASection11IdentityPublicationFacts) : Prop :=
  f.publicationOccurs →
    (¬ f.informationMightDirectlyRevealPartyIdentity ∧
     ¬ f.informationMightIndirectlyRevealPartyIdentity)

/-- Section 11(2)(b): a court direction is available only on its interests-
of-justice satisfaction. A bona fide law report is outside that direction
only if it neither mentions names nor reveals identities of any party or
witness. This exception does not displace subsection (2)(a). -/
structure DVASection11CourtPublicationDirectionFacts where
  publicationDateYYYYMMDD : Nat
  informationRelatesToDVAProceedings : Prop
  informationIsFurtherToIdentityProhibition : Prop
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

def DVASection11CourtPublicationDirectionCompliant
    (f : DVASection11CourtPublicationDirectionFacts) : Prop :=
  f.courtDirectedNoPublication →
    (DVASection1CourtQualifies f.courtFacts ∧
      f.courtSatisfiedInterestsOfJustice ∧
      f.informationRelatesToDVAProceedings ∧
      (f.publicationDateYYYYMMDD ≥ 20230414 ∨
        f.informationIsFurtherToIdentityProhibition))

/-- The direction applies to a publication of information relating to DVA
proceedings, except for a bona fide law report meeting every statutory
non-identification condition. -/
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
      f.informationRelatesToDVAProceedings ∧
      (f.publicationDateYYYYMMDD ≥ 20230414 ∨
        f.informationIsFurtherToIdentityProhibition) :=
  h hDirected

/-- Full publication compliance keeps the general party-identity prohibition
independent of the court's additional subsection (2)(b) direction. -/
structure DVASection11PublicationFacts where
  identityFacts : DVASection11IdentityPublicationFacts
  directionFacts : DVASection11CourtPublicationDirectionFacts

def DVASection11PublicationCompliant
    (f : DVASection11PublicationFacts) : Prop :=
  DVASection11IdentityPublicationCompliant f.identityFacts ∧
  DVASection11CourtPublicationDirectionCompliant f.directionFacts ∧
  ¬ DVASection11PublicationDirectionApplies f.directionFacts

private def s11ComplainantSupport : DVASection11AttendanceFacts :=
  { attendanceClass := .supportPersonForComplainant
    complainantSupportPersonsPresent := 3
    respondentSupportPersonsPresent := 0
    courtPermitsOtherPerson := False
    courtFacts := { courtIdentity := 11
      anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
      familyCourtEstablishedInTermsOfAnActOfParliament := False
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
    courtExcludesPersonFromPart := False
    courtSatisfiedExclusionInInterestsOfJustice := False }

private def s11RespondentSupport : DVASection11AttendanceFacts :=
  { attendanceClass := .supportPersonForRespondent
    complainantSupportPersonsPresent := 0
    respondentSupportPersonsPresent := 4
    courtPermitsOtherPerson := False
    courtFacts := { courtIdentity := 11
      anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
      familyCourtEstablishedInTermsOfAnActOfParliament := False
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
    courtExcludesPersonFromPart := False
    courtSatisfiedExclusionInInterestsOfJustice := False }


example : ¬ DVASection11AttendanceCompliant
    { s11ComplainantSupport with
      complainantSupportPersonsPresent := 0 } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport]

example : DVASection11AttendanceCompliant s11ComplainantSupport := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport]

example : ¬ DVASection11AttendanceCompliant s11RespondentSupport := by
  simp [DVASection11AttendanceCompliant,s11RespondentSupport]


example : DVASection11AttendanceCompliant
    { s11RespondentSupport with
      respondentSupportPersonsPresent := 3 } := by
  simp [DVASection11AttendanceCompliant,s11RespondentSupport]

example : DVASection11AttendanceCompliant
    { s11ComplainantSupport with
      attendanceClass := .otherPerson
      courtPermitsOtherPerson := True } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport,
      courtFacts := { courtIdentity := 11

example : ¬ DVASection11AttendanceCompliant
    { s11ComplainantSupport with
      courtExcludesPersonFromPart := True
      courtSatisfiedExclusionInInterestsOfJustice := True
      courtFacts := { courtIdentity := 11
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := False } } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport,
      courtFacts := { courtIdentity := 11
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      attendanceClass := .otherPerson
      courtPermitsOtherPerson := False
 } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport]

example : ¬ DVASection11AttendanceCompliant
    { s11ComplainantSupport with
      courtFacts := { courtIdentity := 11
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      familyCourtEstablishedInTermsOfAnActOfParliament := False
      magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
 } := by
  simp [DVASection11AttendanceCompliant,s11ComplainantSupport]

private def s11CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
    familyCourtEstablishedInTermsOfAnActOfParliament := False
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s11AnonymousBonaFideReport :
    DVASection11CourtPublicationDirectionFacts :=
  { publicationDateYYYYMMDD := 20230414
    informationRelatesToDVAProceedings := True
    informationIsFurtherToIdentityProhibition := False
    courtFacts := s11CourtFacts
    courtDirectedNoPublication := True
    courtSatisfiedInterestsOfJustice := True
    publicationOccurs := True
    bonaFideLawReport := True
    lawReportMentionsPartyNames := False
    lawReportRevealsPartyIdentities := False
    lawReportRevealsWitnessIdentities := False }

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

/-- The original paragraph (b), before the 14 April 2023 substitution,
requires the information to be "further" to the identity prohibition. -/
example : ¬ DVASection11CourtPublicationDirectionCompliant
    { s11AnonymousBonaFideReport with
      publicationDateYYYYMMDD := 20230413
      informationIsFurtherToIdentityProhibition := False } := by
  simp [DVASection11CourtPublicationDirectionCompliant,
    s11AnonymousBonaFideReport,s11CourtFacts,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

/-- The substituted paragraph (b) applies from 14 April 2023 without the
former "further information" limitation. -/
example : DVASection11CourtPublicationDirectionCompliant
    { s11AnonymousBonaFideReport with
      informationIsFurtherToIdentityProhibition := False } := by
  simp [DVASection11CourtPublicationDirectionCompliant,
    s11AnonymousBonaFideReport,s11CourtFacts,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

private def s11DirectedNonReportPublication : DVASection11CourtPublicationDirectionFacts :=
  { s11AnonymousBonaFideReport with
    bonaFideLawReport := False }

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
    s11CourtFacts,DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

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
    s11AnonymousBonaFideReport,
    s11CourtFacts,DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]


end DomesticViolenceAct
