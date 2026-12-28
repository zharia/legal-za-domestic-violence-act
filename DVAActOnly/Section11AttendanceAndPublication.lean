import DVAActOnly.Court

namespace DomesticViolenceAct

/-!
# DVA section 11(1)–(2): attendance, exclusion and publication

Section 11(1) is retained original text. Section 11(2) is versioned across
the substitution by Act 14 of 2021, s 17, effective 14 April 2023.
External sources of other in-camera/exclusion powers remain opaque.
-/

inductive DVASection11SupportParty
  | complainant
  | respondent
  deriving DecidableEq, Repr

inductive DVASection11AttendanceClass
  | courtOfficer
  | party
  | personApplyingForComplainantUnderSection4_3
  | legalRepresentative
  | witness
  deriving DecidableEq, Repr

structure DVASection11AttendanceFacts where
  attendeeIdentity : Nat
  proceedingsIdentity : Nat
  attendanceClass : Option DVASection11AttendanceClass
  supportParty : Option DVASection11SupportParty
  complainantSupportCount : Nat
  respondentSupportCount : Nat
  otherPersonPermittedByCourt : Prop
  courtFacts : DVASection1CourtFacts
  exclusionOrderedByCourt : Prop
  exclusionInterestsOfJusticeSatisfied : Prop

def DVASection11SupportAttendancePermitted
    (f : DVASection11AttendanceFacts) : Prop :=
  match f.supportParty with
  | some .complainant =>
      1 ≤ f.complainantSupportCount ∧ f.complainantSupportCount ≤ 3
  | some .respondent =>
      1 ≤ f.respondentSupportCount ∧ f.respondentSupportCount ≤ 3
  | none => False

/-- Section 11(1)(a): attendance is confined to the enumerated classes,
the separately capped support-person classes, or a person whom the court
permits. The interests-of-justice proviso can exclude any person from any
part of the proceedings. -/
def DVASection11AttendancePermitted
    (f : DVASection11AttendanceFacts) : Prop :=
  (f.attendanceClass.isSome ∨
    DVASection11SupportAttendancePermitted f ∨
    (f.otherPersonPermittedByCourt ∧
      DVASection1CourtQualifies f.courtFacts)) ∧
  (f.exclusionOrderedByCourt →
    (f.exclusionInterestsOfJusticeSatisfied ∧
      DVASection1CourtQualifies f.courtFacts)) ∧
  ¬ f.exclusionOrderedByCourt

/-- Section 11(1)(b) preserves, but does not create or define, other
court powers to hear proceedings in camera or exclude persons. -/
structure DVASection11OtherPowerFacts where
  otherPowerExists : Prop
  powerIsToHearInCameraOrExcludePerson : Prop

def DVASection11OtherCourtPowerPreserved
    (f : DVASection11OtherPowerFacts) : Prop :=
  f.otherPowerExists ∧ f.powerIsToHearInCameraOrExcludePerson

/-- Section 11(2)(a) is an independent prohibition: publication in any
manner of information which might directly or indirectly reveal a party's
identity. The law-report proviso in paragraph (b) does not qualify it. -/
structure DVASection11IdentityPublicationFacts where
  publicationOccurs : Prop
  informationMightDirectlyOrIndirectlyRevealPartyIdentity : Prop

def DVASection11IdentityPublicationProhibited
    (f : DVASection11IdentityPublicationFacts) : Prop :=
  f.publicationOccurs →
    ¬ f.informationMightDirectlyOrIndirectlyRevealPartyIdentity

/-- Section 11(2)(b): the court's discretionary non-publication direction.
Before 14 April 2023, the information had to be "further" information;
the substituted paragraph removes that limitation. -/
structure DVASection11PublicationDirectionFacts where
  publicationDateYYYYMMDD : Nat
  directionMade : Prop
  courtFacts : DVASection1CourtFacts
  interestsOfJusticeSatisfied : Prop
  informationRelatesToProceedingsUnderAct : Prop
  informationIsFurtherToIdentityInformation : Prop
  publicationOccurs : Prop
  bonaFideLawReport : Prop
  lawReportMentionsPartyNames : Prop
  lawReportRevealsPartyOrWitnessIdentity : Prop

def DVASection11PublicationDirectionCompliant
    (f : DVASection11PublicationDirectionFacts) : Prop :=
  f.directionMade →
    (DVASection1CourtQualifies f.courtFacts ∧
      f.interestsOfJusticeSatisfied ∧
      f.informationRelatesToProceedingsUnderAct ∧
      (f.publicationDateYYYYMMDD ≥ 20230414 ∨
        f.informationIsFurtherToIdentityInformation))

def DVASection11PublicationDirectionApplies
    (f : DVASection11PublicationDirectionFacts) : Prop :=
  f.directionMade ∧ f.publicationOccurs ∧
    ¬ (f.bonaFideLawReport ∧
      ¬ f.lawReportMentionsPartyNames ∧
      ¬ f.lawReportRevealsPartyOrWitnessIdentity)

theorem dva_s11_1_support_person_cap_is_party_specific
    (f : DVASection11AttendanceFacts)
    (h : DVASection11SupportAttendancePermitted f)
    (hComplainant : f.supportParty = some .complainant) :
    f.complainantSupportCount ≤ 3 := by
  simp [DVASection11SupportAttendancePermitted,hComplainant] at h
  exact h.2

theorem dva_s11_2_b_direction_requires_interests_and_defined_court
    (f : DVASection11PublicationDirectionFacts)
    (h : DVASection11PublicationDirectionCompliant f)
    (hDirection : f.directionMade) :
    DVASection1CourtQualifies f.courtFacts ∧
      f.interestsOfJusticeSatisfied ∧
      f.informationRelatesToProceedingsUnderAct :=
  h hDirection |>.1 |>.1 |>.1

example : DVASection11SupportAttendancePermitted
    { attendeeIdentity := 1
      proceedingsIdentity := 2
      attendanceClass := none
      supportParty := some .complainant
      complainantSupportCount := 3
      respondentSupportCount := 4
      otherPersonPermittedByCourt := False
      courtFacts := { courtIdentity := 5
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      exclusionOrderedByCourt := False
      exclusionInterestsOfJusticeSatisfied := False } := by
  simp [DVASection11SupportAttendancePermitted]

example : ¬ DVASection11SupportAttendancePermitted
    { attendeeIdentity := 1
      proceedingsIdentity := 2
      attendanceClass := none
      supportParty := some .complainant
      complainantSupportCount := 4
      respondentSupportCount := 0
      otherPersonPermittedByCourt := False
      courtFacts := { courtIdentity := 5
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      exclusionOrderedByCourt := False
      exclusionInterestsOfJusticeSatisfied := False } := by
  simp [DVASection11SupportAttendancePermitted]

example : DVASection11PublicationDirectionCompliant
    { publicationDateYYYYMMDD := 20230414
      directionMade := True
      courtFacts := { courtIdentity := 1
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      interestsOfJusticeSatisfied := True
      informationRelatesToProceedingsUnderAct := True
      informationIsFurtherToIdentityInformation := False
      publicationOccurs := True
      bonaFideLawReport := False
      lawReportMentionsPartyNames := False
      lawReportRevealsPartyOrWitnessIdentity := False } := by
  simp [DVASection11PublicationDirectionCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

example : ¬ DVASection11PublicationDirectionCompliant
    { publicationDateYYYYMMDD := 20230413
      directionMade := True
      courtFacts := { courtIdentity := 1
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      interestsOfJusticeSatisfied := True
      informationRelatesToProceedingsUnderAct := True
      informationIsFurtherToIdentityInformation := False
      publicationOccurs := True
      bonaFideLawReport := False
      lawReportMentionsPartyNames := False
      lawReportRevealsPartyOrWitnessIdentity := False } := by
  simp [DVASection11PublicationDirectionCompliant,
    DVASection1CourtQualifies,DVASection1CourtQualifiesForVersion]

example : DVASection11PublicationDirectionApplies
    { publicationDateYYYYMMDD := 20230414
      directionMade := True
      courtFacts := { courtIdentity := 1
        anyCourtContemplatedUnderReferencedMagistratesCourtsAct := False
        familyCourtEstablishedInTermsOfAnActOfParliament := False
        magistratesCourtForDistrictContemplatedUnderReferencedAct := True }
      interestsOfJusticeSatisfied := True
      informationRelatesToProceedingsUnderAct := True
      informationIsFurtherToIdentityInformation := False
      publicationOccurs := True
      bonaFideLawReport := True
      lawReportMentionsPartyNames := False
      lawReportRevealsPartyOrWitnessIdentity := False } := by
  simp [DVASection11PublicationDirectionApplies]

end DomesticViolenceAct
