import DVAActOnly.Court
import DVAActOnly.ClerkConsumersSections7To13
import DVAActOnly.Section7SharedResidenceHousingPayments
import DVAActOnly.Section7AddressProtection
import DVAActOnly.Section7ChildSafeguards

namespace DomesticViolenceAct

/-!
# DVA section 7(4A)(a)–(d): substance-abuse enquiry referral

This module formalises only the DVA's referral, appearance, warrant,
prosecutor-report and contextual-application duties. The Prevention of and
Treatment for Substance Abuse Act 2008 is represented only by opaque
cross-reference predicates; none of its substantive rules are imported.

Section 7(4A)(e)'s clerk/transcriber certification alternatives are defined
in ClerkConsumersSections7To13.lean and composed here with the same hearing
record, section 7(5) protections and any paragraph (a) direction.
-/

/-- Section 7(4A)(a): the court may order appearance after the stated
section 6 hearing evidence and probability satisfaction. The specified
magistrate's court, jurisdiction, place, date, time and section 35 enquiry
purpose are retained as distinct facts. -/
structure DVASection7_4AAppearanceOrderFacts where
  protectionOrderIdentity : Nat
  complainantIdentity : Nat
  respondentIdentity : Nat
  section6HearingIdentity : Nat
  section6HearingRecordIdentity : Nat
  hearingCourtIdentity : Nat
  hearingCourtFacts : DVASection1CourtFacts
  evidenceAdducedAtSection6Hearing : Prop
  evidenceHearingIdentity : Nat
  evidenceProtectionOrderIdentity : Nat
  evidenceSubjectRespondentIdentity : Nat
  courtSatisfiedRespondentProbablyContemplatedByExternalSection33_1 : Prop
  specifiedMagistratesCourtIdentity : Nat
  specifiedMagistratesCourtFacts : DVASection1CourtFacts
  specifiedCourtHasJurisdiction : Prop
  specifiedPlaceIdentity : Option Nat
  specifiedDateIdentity : Option Nat
  specifiedTimeIdentity : Option Nat
  enquiryIsInConnectionWithExternalSection35 : Prop
  directionIssuedUnderParagraphA : Prop
  directionIdentity : Option Nat
  appearanceOrderIssued : Prop

def DVASection7_4AAppearanceOrderCompliant
    (f : DVASection7_4AAppearanceOrderFacts) : Prop :=
  f.appearanceOrderIssued →
    (f.hearingCourtFacts.courtIdentity = f.hearingCourtIdentity ∧
      DVASection1CourtQualifies f.hearingCourtFacts ∧
      f.evidenceAdducedAtSection6Hearing ∧
      f.evidenceHearingIdentity = f.section6HearingIdentity ∧
      f.evidenceProtectionOrderIdentity = f.protectionOrderIdentity ∧
      f.evidenceSubjectRespondentIdentity = f.respondentIdentity ∧
      f.courtSatisfiedRespondentProbablyContemplatedByExternalSection33_1 ∧
      f.specifiedMagistratesCourtFacts.courtIdentity =
        f.specifiedMagistratesCourtIdentity ∧
      DVASection1CourtQualifies f.specifiedMagistratesCourtFacts ∧
      f.specifiedMagistratesCourtFacts.magistratesCourtForDistrictContemplatedUnderReferencedAct ∧
      f.specifiedCourtHasJurisdiction ∧
      f.specifiedPlaceIdentity.isSome ∧
      f.specifiedDateIdentity.isSome ∧
      f.specifiedTimeIdentity.isSome ∧
      f.enquiryIsInConnectionWithExternalSection35 ∧
      (f.directionIssuedUnderParagraphA → f.directionIdentity.isSome))

theorem dva_s7_4a_a_appearance_order_requires_section6_evidence_and_probability_gateway
    (f : DVASection7_4AAppearanceOrderFacts)
    (h : DVASection7_4AAppearanceOrderCompliant f)
    (hOrder : f.appearanceOrderIssued) :
    f.evidenceAdducedAtSection6Hearing ∧
      f.courtSatisfiedRespondentProbablyContemplatedByExternalSection33_1 :=
  by
  rcases h hOrder with
    ⟨_,_,hEvidence,_,_,_,hProbability,_,_,_,_,_,_,_,_,_⟩
  exact ⟨hEvidence,hProbability⟩

theorem dva_s7_4a_a_evidence_binds_same_hearing_order_and_respondent
    (f : DVASection7_4AAppearanceOrderFacts)
    (h : DVASection7_4AAppearanceOrderCompliant f)
    (hOrder : f.appearanceOrderIssued) :
    f.evidenceHearingIdentity = f.section6HearingIdentity ∧
      f.evidenceProtectionOrderIdentity = f.protectionOrderIdentity ∧
      f.evidenceSubjectRespondentIdentity = f.respondentIdentity := by
  rcases h hOrder with
    ⟨_,_,_,hHearing,hOrderIdentity,hRespondent,_,_,_,_,_,_,_,_,_,_⟩
  exact ⟨hHearing,hOrderIdentity,hRespondent⟩

theorem dva_s7_4a_a_requires_specified_jurisdictional_court_and_appearance_details
    (f : DVASection7_4AAppearanceOrderFacts)
    (h : DVASection7_4AAppearanceOrderCompliant f)
    (hOrder : f.appearanceOrderIssued) :
    f.specifiedCourtHasJurisdiction ∧
      f.specifiedPlaceIdentity.isSome ∧
      f.specifiedDateIdentity.isSome ∧
      f.specifiedTimeIdentity.isSome :=
  by
    rcases h hOrder with
      ⟨_, _, _, _, _, _, _, _, _, _, hJurisdiction, hPlace, hDate, hTime, _, _⟩
    exact ⟨hJurisdiction,hPlace,hDate,hTime⟩

/-- Section 7(4A)(b): the warrant power is discretionary. If exercised,
the respondent must have failed to appear at the exact place/date/time
specified under paragraph (a), and a prosecutor attached to the relevant
court must have requested it. -/
structure DVASection7_4AWarrantFacts where
  appearanceOrderFacts : DVASection7_4AAppearanceOrderFacts
  respondentIdentity : Nat
  failurePlaceIdentity : Nat
  failureDateIdentity : Nat
  failureTimeIdentity : Nat
  respondentFailedToAppear : Prop
  magistrateBelongsToRelevantCourt : Prop
  magistrateCourtFacts : DVASection1CourtFacts
  prosecutorIdentity : Nat
  prosecutorAttachedToRelevantCourt : Prop
  prosecutorCourtIdentity : Nat
  warrantRequestedByProsecutor : Prop
  requestingProsecutorIdentity : Nat
  warrantIssued : Prop
  warrantReferenceUnderExternalSection33_3Satisfied : Prop
  warrantDirectsApprehensionAndProductionBeforeMagistrate : Prop

def DVASection7_4AWarrantCompliant
    (f : DVASection7_4AWarrantFacts) : Prop :=
  f.warrantIssued →
    (DVASection7_4AAppearanceOrderCompliant f.appearanceOrderFacts ∧
      f.appearanceOrderFacts.appearanceOrderIssued ∧
      f.respondentIdentity = f.appearanceOrderFacts.respondentIdentity ∧
      f.appearanceOrderFacts.specifiedPlaceIdentity =
        some f.failurePlaceIdentity ∧
      f.appearanceOrderFacts.specifiedDateIdentity =
        some f.failureDateIdentity ∧
      f.appearanceOrderFacts.specifiedTimeIdentity =
        some f.failureTimeIdentity ∧
      f.respondentFailedToAppear ∧
      f.magistrateCourtFacts.courtIdentity =
        f.appearanceOrderFacts.specifiedMagistratesCourtIdentity ∧
      DVASection1CourtQualifies f.magistrateCourtFacts ∧
      f.magistrateCourtFacts.magistratesCourtForDistrictContemplatedUnderReferencedAct ∧
      f.magistrateBelongsToRelevantCourt ∧
      f.prosecutorAttachedToRelevantCourt ∧
      f.prosecutorCourtIdentity =
        f.appearanceOrderFacts.specifiedMagistratesCourtIdentity ∧
      f.warrantRequestedByProsecutor ∧
      f.requestingProsecutorIdentity = f.prosecutorIdentity ∧
      f.warrantReferenceUnderExternalSection33_3Satisfied ∧
      f.warrantDirectsApprehensionAndProductionBeforeMagistrate)

theorem dva_s7_4a_b_warrant_requires_failure_at_same_appearance_place_and_time
    (f : DVASection7_4AWarrantFacts)
    (h : DVASection7_4AWarrantCompliant f)
    (hWarrant : f.warrantIssued) :
    f.respondentIdentity = f.appearanceOrderFacts.respondentIdentity ∧
      f.appearanceOrderFacts.specifiedPlaceIdentity =
        some f.failurePlaceIdentity ∧
      f.appearanceOrderFacts.specifiedDateIdentity =
        some f.failureDateIdentity ∧
      f.appearanceOrderFacts.specifiedTimeIdentity =
        some f.failureTimeIdentity ∧
      f.respondentFailedToAppear := by
  rcases h hWarrant with
    ⟨_, _, hRespondent, hPlace, hDate, hTime, hFailure, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hRespondent,hPlace,hDate,hTime,hFailure⟩

/-- Section 7(4A)(c): a prosecutor attached to the relevant court must
obtain the section 33(4) report once the paragraph (a) referral exists. -/
structure DVASection7_4AReportFacts where
  appearanceOrderFacts : DVASection7_4AAppearanceOrderFacts
  prosecutorIdentity : Nat
  prosecutorAttachedToRelevantCourt : Prop
  prosecutorCourtIdentity : Nat
  reportIdentity : Nat
  reportObtainedByProsecutorIdentity : Nat
  reportObtained : Prop
  reportReferenceUnderExternalSection33_4Satisfied : Prop

def DVASection7_4AReportDutySatisfied
    (f : DVASection7_4AReportFacts) : Prop :=
  f.appearanceOrderFacts.appearanceOrderIssued →
    (f.prosecutorAttachedToRelevantCourt ∧
      f.reportObtainedByProsecutorIdentity = f.prosecutorIdentity ∧
      f.prosecutorCourtIdentity =
        f.appearanceOrderFacts.specifiedMagistratesCourtIdentity ∧
      f.reportObtained ∧
      f.reportReferenceUnderExternalSection33_4Satisfied)

theorem dva_s7_4a_c_report_duty_requires_relevant_court_prosecutor_and_report
    (f : DVASection7_4AReportFacts)
    (h : DVASection7_4AReportDutySatisfied f)
    (hOrder : f.appearanceOrderFacts.appearanceOrderIssued) :
    f.prosecutorAttachedToRelevantCourt ∧
      f.reportObtainedByProsecutorIdentity = f.prosecutorIdentity ∧
      f.prosecutorCourtIdentity =
        f.appearanceOrderFacts.specifiedMagistratesCourtIdentity ∧
      f.reportObtained ∧
      f.reportReferenceUnderExternalSection33_4Satisfied :=
  h hOrder

/-- Section 7(4A)(d): the contextual application/deeming rules activate
when the respondent appears pursuant to the paragraph (a) order. The
report obtained under paragraph (c) is the same report treated as a
section 33(4) report. -/
structure DVASection7_4AContextualApplicationFacts where
  appearanceOrderFacts : DVASection7_4AAppearanceOrderFacts
  reportFacts : DVASection7_4AReportFacts
  respondentIdentity : Nat
  respondentAppearsPursuantToParagraphAOrder : Prop
  reportIdentityAppliedUnderParagraphD : Nat
  section35AppliesWithNecessaryContextualChanges : Prop
  respondentTreatedAsBroughtUnderExternalSection33 : Prop
  reportTreatedAsExternalSection33_4Report : Prop

def DVASection7_4AContextualApplicationSatisfied
    (f : DVASection7_4AContextualApplicationFacts) : Prop :=
  f.respondentAppearsPursuantToParagraphAOrder →
    (f.appearanceOrderFacts.appearanceOrderIssued ∧
      f.respondentIdentity = f.appearanceOrderFacts.respondentIdentity ∧
      DVASection7_4AReportDutySatisfied f.reportFacts ∧
      f.reportFacts.appearanceOrderFacts.appearanceOrderIssued ∧
      f.reportFacts.appearanceOrderFacts.protectionOrderIdentity =
        f.appearanceOrderFacts.protectionOrderIdentity ∧
      f.reportFacts.appearanceOrderFacts.respondentIdentity =
        f.appearanceOrderFacts.respondentIdentity ∧
      f.reportFacts.appearanceOrderFacts.specifiedMagistratesCourtIdentity =
        f.appearanceOrderFacts.specifiedMagistratesCourtIdentity ∧
      f.reportFacts.appearanceOrderFacts.section6HearingIdentity =
        f.appearanceOrderFacts.section6HearingIdentity ∧
      f.reportIdentityAppliedUnderParagraphD = f.reportFacts.reportIdentity ∧
      f.section35AppliesWithNecessaryContextualChanges ∧
      f.respondentTreatedAsBroughtUnderExternalSection33 ∧
      f.reportTreatedAsExternalSection33_4Report)

theorem dva_s7_4a_d_appearance_triggers_contextual_section35_application
    (f : DVASection7_4AContextualApplicationFacts)
    (h : DVASection7_4AContextualApplicationSatisfied f)
    (hAppeared : f.respondentAppearsPursuantToParagraphAOrder) :
    f.section35AppliesWithNecessaryContextualChanges ∧
      f.respondentTreatedAsBroughtUnderExternalSection33 ∧
      f.reportTreatedAsExternalSection33_4Report := by
  rcases h hAppeared with
    ⟨_, _, _, _, _, _, _, _, _, hS35, hRespondentDeemed, hReportDeemed⟩
  exact ⟨hS35,hRespondentDeemed,hReportDeemed⟩


/-- The child-specific s 7(5)(c) safeguard is carried alongside the
general s 7(5)(a)–(b) facts when the protected person is a child. -/

private def s7_4aDistrictCourtFacts (identity : Nat) : DVASection1CourtFacts :=
  { courtIdentity := identity
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s7_4aAppearanceOrder : DVASection7_4AAppearanceOrderFacts :=
  { protectionOrderIdentity := 70
    complainantIdentity := 2
    respondentIdentity := 3
    section6HearingIdentity := 10
    section6HearingRecordIdentity := 11
    hearingCourtIdentity := 1
    hearingCourtFacts := s7_4aDistrictCourtFacts 1
    evidenceAdducedAtSection6Hearing := True
    evidenceHearingIdentity := 10
    evidenceProtectionOrderIdentity := 70
    evidenceSubjectRespondentIdentity := 3
    courtSatisfiedRespondentProbablyContemplatedByExternalSection33_1 := True
    specifiedMagistratesCourtIdentity := 2
    specifiedMagistratesCourtFacts := s7_4aDistrictCourtFacts 2
    specifiedCourtHasJurisdiction := True
    specifiedPlaceIdentity := some 30
    specifiedDateIdentity := some 31
    specifiedTimeIdentity := some 32
    enquiryIsInConnectionWithExternalSection35 := True
    directionIssuedUnderParagraphA := True
    directionIdentity := some 33
    appearanceOrderIssued := True }

private def s7_4aWarrant : DVASection7_4AWarrantFacts :=
  { appearanceOrderFacts := s7_4aAppearanceOrder
    respondentIdentity := 3
    failurePlaceIdentity := 30
    failureDateIdentity := 31
    failureTimeIdentity := 32
    respondentFailedToAppear := True
    magistrateBelongsToRelevantCourt := True
    magistrateCourtFacts := s7_4aDistrictCourtFacts 2
    prosecutorIdentity := 5
    prosecutorAttachedToRelevantCourt := True
    prosecutorCourtIdentity := 2
    warrantRequestedByProsecutor := True
    requestingProsecutorIdentity := 5
    warrantIssued := True
    warrantReferenceUnderExternalSection33_3Satisfied := True
    warrantDirectsApprehensionAndProductionBeforeMagistrate := True }

private def s7_4aReport : DVASection7_4AReportFacts :=
  { appearanceOrderFacts := s7_4aAppearanceOrder
    prosecutorIdentity := 5
    prosecutorAttachedToRelevantCourt := True
    prosecutorCourtIdentity := 2
    reportIdentity := 40
    reportObtainedByProsecutorIdentity := 5
    reportObtained := True
    reportReferenceUnderExternalSection33_4Satisfied := True }

private def s7_4aContextualApplication : DVASection7_4AContextualApplicationFacts :=
  { appearanceOrderFacts := s7_4aAppearanceOrder
    reportFacts := s7_4aReport
    respondentIdentity := 3
    respondentAppearsPursuantToParagraphAOrder := True
    reportIdentityAppliedUnderParagraphD := 40
    section35AppliesWithNecessaryContextualChanges := True
    respondentTreatedAsBroughtUnderExternalSection33 := True
    reportTreatedAsExternalSection33_4Report := True }

example : DVASection7_4AAppearanceOrderCompliant s7_4aAppearanceOrder := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,
    s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with
      evidenceAdducedAtSection6Hearing := False } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,
    s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]


example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with evidenceSubjectRespondentIdentity := 99 } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,
    s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]


example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with evidenceHearingIdentity := 99 } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,
    s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with evidenceProtectionOrderIdentity := 99 } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,
    s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : DVASection7_4AWarrantCompliant s7_4aWarrant := by
  simp [DVASection7_4AWarrantCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,
    s7_4aWarrant,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AWarrantCompliant
    { s7_4aWarrant with failurePlaceIdentity := 99 } := by
  simp [DVASection7_4AWarrantCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,
    s7_4aWarrant,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : DVASection7_4AReportDutySatisfied s7_4aReport := by
  simp [DVASection7_4AReportDutySatisfied,
    s7_4aReport,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AReportDutySatisfied
    { s7_4aReport with reportObtained := False } := by
  simp [DVASection7_4AReportDutySatisfied,
    s7_4aReport,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]


example : ¬ DVASection7_4AReportDutySatisfied
    { s7_4aReport with reportObtainedByProsecutorIdentity := 6 } := by
  simp [DVASection7_4AReportDutySatisfied,
    s7_4aReport,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : DVASection7_4AContextualApplicationSatisfied
    s7_4aContextualApplication := by
  simp [DVASection7_4AContextualApplicationSatisfied,
    DVASection7_4AReportDutySatisfied,
    s7_4aContextualApplication,s7_4aReport,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AContextualApplicationSatisfied
    { s7_4aContextualApplication with
      reportIdentityAppliedUnderParagraphD := 99 } := by
  simp [DVASection7_4AContextualApplicationSatisfied,
    DVASection7_4AReportDutySatisfied,
    s7_4aContextualApplication,s7_4aReport,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]


structure DVASection7_4AChildAddressSafeguardFacts where
  protectionOrderIdentity : Nat
  facts : DVASection7ChildAddressNonDisclosureFacts

/-- Section 7(4A)(e): a certified or purportedly certified copy of the
same section 6 hearing record may be produced at the enquiry only subject
to all applicable s 7(5) protections and any direction issued under the
paragraph (a) appearance order. -/
structure DVASection7_4ARecordProductionFacts where
  appearanceOrderFacts : DVASection7_4AAppearanceOrderFacts
  certificationFacts : DVASection7_4ARecordCertificationFacts
  addressProtectionFacts : DVASection7_5AddressProtectionFacts
  protectedPersonAgeInYears : Nat
  childAddressProtectionRequired : Prop
  childAddressFacts : Option DVASection7_4AChildAddressSafeguardFacts
  recordProducedAsEvidenceAtEnquiry : Prop
  appearanceOrderDirectionIdentity : Option Nat
  recordProductionCompliesWithAppearanceOrderDirection : Prop

def DVASection7_4ARecordProductionCompliant
    (f : DVASection7_4ARecordProductionFacts) : Prop :=
  f.recordProducedAsEvidenceAtEnquiry →
    (DVASection7_4AAppearanceOrderCompliant f.appearanceOrderFacts ∧
      f.appearanceOrderFacts.appearanceOrderIssued ∧
      f.certificationFacts.hearingIdentity =
        f.appearanceOrderFacts.section6HearingIdentity ∧
      f.certificationFacts.recordIdentity =
        f.appearanceOrderFacts.section6HearingRecordIdentity ∧
      DVASection7_4ARecordCertificationQualifies f.certificationFacts ∧
      f.addressProtectionFacts.omissionFacts.protectedPerson.protectionOrderIdentity =
        f.appearanceOrderFacts.protectionOrderIdentity ∧
      f.addressProtectionFacts.omissionFacts.protectedPerson.complainantIdentity =
        f.appearanceOrderFacts.complainantIdentity ∧
      DVASection7_5AddressProtectionCompliant f.addressProtectionFacts ∧
      (DVASection1Child f.protectedPersonAgeInYears →
        f.childAddressProtectionRequired) ∧
      (f.childAddressProtectionRequired →
        ∃ childFacts,
          f.childAddressFacts = some childFacts ∧
          childFacts.protectionOrderIdentity =
            f.appearanceOrderFacts.protectionOrderIdentity ∧
          childFacts.facts.protectionOrderIdentity =
            childFacts.protectionOrderIdentity ∧
          childFacts.facts.childAgeInYears = f.protectedPersonAgeInYears ∧
          childFacts.facts.complainantIdentity =
            f.appearanceOrderFacts.complainantIdentity ∧
          childFacts.facts.protectedPersonIdentity =
            f.addressProtectionFacts.omissionFacts.protectedPerson.protectedPersonIdentity ∧
          DVASection7ChildAddressNonDisclosureCompliant childFacts.facts) ∧
      (f.appearanceOrderFacts.directionIssuedUnderParagraphA →
        (f.appearanceOrderDirectionIdentity =
            f.appearanceOrderFacts.directionIdentity ∧
          f.recordProductionCompliesWithAppearanceOrderDirection)))

theorem dva_s7_4a_e_record_production_requires_same_hearing_record_and_s7_5
    (f : DVASection7_4ARecordProductionFacts)
    (h : DVASection7_4ARecordProductionCompliant f)
    (hProduced : f.recordProducedAsEvidenceAtEnquiry) :
    f.certificationFacts.hearingIdentity =
        f.appearanceOrderFacts.section6HearingIdentity ∧
      f.certificationFacts.recordIdentity =
        f.appearanceOrderFacts.section6HearingRecordIdentity ∧
      DVASection7_5AddressProtectionCompliant f.addressProtectionFacts ∧
      (DVASection1Child f.protectedPersonAgeInYears →
        f.childAddressProtectionRequired) ∧
      (f.childAddressProtectionRequired →
        ∃ childFacts,
          f.childAddressFacts = some childFacts ∧
          childFacts.protectionOrderIdentity =
            f.appearanceOrderFacts.protectionOrderIdentity ∧
          childFacts.facts.protectionOrderIdentity =
            childFacts.protectionOrderIdentity ∧
          childFacts.facts.childAgeInYears = f.protectedPersonAgeInYears ∧
          childFacts.facts.complainantIdentity =
            f.appearanceOrderFacts.complainantIdentity ∧
          childFacts.facts.protectedPersonIdentity =
            f.addressProtectionFacts.omissionFacts.protectedPerson.protectedPersonIdentity ∧
          DVASection7ChildAddressNonDisclosureCompliant childFacts.facts) ∧
      (f.appearanceOrderFacts.directionIssuedUnderParagraphA →
        (f.appearanceOrderDirectionIdentity =
            f.appearanceOrderFacts.directionIdentity ∧
          f.recordProductionCompliesWithAppearanceOrderDirection)) := by
  rcases h hProduced with
    ⟨_, _, hHearing, hRecord, _, _, _, hAddressProtection,
      hChildStatus, hChildProtection, hDirection⟩
  exact ⟨hHearing,hRecord,hAddressProtection,hChildStatus,
    hChildProtection,hDirection⟩


private def s7_4aRecordCourtFacts (identity : Nat) : DVASection1CourtFacts :=
  { courtIdentity := identity
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s7_4aRecordAppearanceOrder : DVASection7_4AAppearanceOrderFacts :=
  { protectionOrderIdentity := 10
    complainantIdentity := 1
    respondentIdentity := 2
    section6HearingIdentity := 100
    section6HearingRecordIdentity := 101
    hearingCourtIdentity := 3
    hearingCourtFacts := s7_4aRecordCourtFacts 3
    evidenceAdducedAtSection6Hearing := True
    evidenceHearingIdentity := 100
    evidenceProtectionOrderIdentity := 10
    evidenceSubjectRespondentIdentity := 2
    courtSatisfiedRespondentProbablyContemplatedByExternalSection33_1 := True
    specifiedMagistratesCourtIdentity := 4
    specifiedMagistratesCourtFacts := s7_4aRecordCourtFacts 4
    specifiedCourtHasJurisdiction := True
    specifiedPlaceIdentity := some 5
    specifiedDateIdentity := some 6
    specifiedTimeIdentity := some 7
    enquiryIsInConnectionWithExternalSection35 := True
    directionIssuedUnderParagraphA := False
    directionIdentity := none
    appearanceOrderIssued := True }

private def s7_4aRecordCertification : DVASection7_4ARecordCertificationFacts :=
  { hearingIdentity := 100
    recordIdentity := 101
    route := .electronicTranscriber
    clerkIdentity := 0
    clerkFacts := none
    recordRecordedElectronically := True
    transcriberIdentity := 8
    personWhoTranscribedIdentity := 8
    certifiedAsTrueCopy := False
    purportsToBeCertifiedAsTrueCopy := True }

private def s7_4aRecordAddressProtection :
    DVASection7_5AddressProtectionFacts :=
  { omissionFacts :=
      { protectedPerson :=
          { protectionOrderIdentity := 10
            protectionOrderSource := .section6
            complainantIdentity := 1
            protectedPersonIdentity := 1
            role := .complainant
            relatedPersonEvidence := none }
        detailsIncluded := []
        detailsNecessitatedByOrderTerms := [] }
    safetyDirectionFacts :=
      { protectionOrderIdentity := 10
        complainantIdentity := 1
        protectedPersonIdentity := 1
        courtIdentity := 3
        courtFacts := s7_4aRecordCourtFacts 3
        directionIssued := False
        detailKindsProtected := []
        endangermentTypes := []
        directionPreventsDisclosureInEndangeringManner := False } }

private def s7_4aRecordProductionFixture :
    DVASection7_4ARecordProductionFacts :=
  { appearanceOrderFacts := s7_4aRecordAppearanceOrder
    certificationFacts := s7_4aRecordCertification
    addressProtectionFacts := s7_4aRecordAddressProtection
    protectedPersonAgeInYears := 30
    childAddressProtectionRequired := False
    childAddressFacts := none
    recordProducedAsEvidenceAtEnquiry := True
    appearanceOrderDirectionIdentity := none
    recordProductionCompliesWithAppearanceOrderDirection := False }

example : DVASection7_4ARecordProductionCompliant
    s7_4aRecordProductionFixture := by
  simp [DVASection7_4ARecordProductionCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection7_4ARecordCertificationQualifies,
    DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    DVASection1CourtQualifies,
    DVASection1Child,s7_4aRecordProductionFixture,
    s7_4aRecordAppearanceOrder,s7_4aRecordCertification,
    s7_4aRecordAddressProtection,s7_4aRecordCourtFacts]

example : ¬ DVASection7_4ARecordProductionCompliant
    { s7_4aRecordProductionFixture with
      certificationFacts :=
        { s7_4aRecordCertification with hearingIdentity := 999 } } := by
  simp [DVASection7_4ARecordProductionCompliant,
    s7_4aRecordProductionFixture,s7_4aRecordCertification,
    s7_4aRecordAppearanceOrder]

example : ¬ DVASection7_4ARecordProductionCompliant
    { s7_4aRecordProductionFixture with
      protectedPersonAgeInYears := 12 } := by
  simp [DVASection7_4ARecordProductionCompliant,
    DVASection1Child,s7_4aRecordProductionFixture]

example : ¬ DVASection7_4ARecordProductionCompliant
    { s7_4aRecordProductionFixture with
      appearanceOrderFacts :=
        { s7_4aRecordAppearanceOrder with
          directionIssuedUnderParagraphA := True
          directionIdentity := some 55 }
      appearanceOrderDirectionIdentity := some 55
      recordProductionCompliesWithAppearanceOrderDirection := False } := by
  simp [DVASection7_4ARecordProductionCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,
    s7_4aRecordProductionFixture,s7_4aRecordAppearanceOrder,
    s7_4aRecordCourtFacts]

example : DVASection7_4ARecordProductionCompliant
    { s7_4aRecordProductionFixture with
      recordProducedAsEvidenceAtEnquiry := False } := by
  simp [DVASection7_4ARecordProductionCompliant]


private def s7_4aRecordChildAddressFacts : DVASection7_4AChildAddressSafeguardFacts :=
  { protectionOrderIdentity := 10
    facts :=
      { protectionOrderIdentity := 10
        disclosureProtectionOrderIdentity := 10
        orderComplainantIdentity := 1
        orderProtectedPersonIdentity := 1
        complainantIdentity := 1
        protectedPersonIdentity := 1
        protectedPersonRole := .complainant
        relatedPersonEvidence := none
        childAgeInYears := 12
        physicalAddressDisclosed := False
        homeAddressDisclosed := False
        workAddressDisclosed := False
        childrenCourtInquiryHeld := False } }

example : ¬ DVASection7_4ARecordProductionCompliant
    { s7_4aRecordProductionFixture with
      protectedPersonAgeInYears := 12
      childAddressProtectionRequired := True
      childAddressFacts := some
        { s7_4aRecordChildAddressFacts with
          facts :=
            { s7_4aRecordChildAddressFacts.facts with
              protectionOrderIdentity := 99
              disclosureProtectionOrderIdentity := 99 } } } := by
  simp [DVASection7_4ARecordProductionCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection7_4ARecordCertificationQualifies,
    DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,
    DVASection1CourtQualifies,
    DVASection1Child,s7_4aRecordProductionFixture,
    s7_4aRecordAppearanceOrder,s7_4aRecordCertification,
    s7_4aRecordAddressProtection,s7_4aRecordCourtFacts,
    s7_4aRecordChildAddressFacts]

example : DVASection7_4ARecordProductionCompliant
    { s7_4aRecordProductionFixture with
      protectedPersonAgeInYears := 12
      childAddressProtectionRequired := True
      childAddressFacts := some s7_4aRecordChildAddressFacts } := by
  simp [DVASection7_4ARecordProductionCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection7_4ARecordCertificationQualifies,
    DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,
    DVASection1CourtQualifies,
    DVASection1Child,s7_4aRecordProductionFixture,
    s7_4aRecordAppearanceOrder,s7_4aRecordCertification,
    s7_4aRecordAddressProtection,s7_4aRecordCourtFacts,
    s7_4aRecordChildAddressFacts]

example : ¬ DVASection7_4ARecordProductionCompliant
    { s7_4aRecordProductionFixture with
      protectedPersonAgeInYears := 12
      childAddressProtectionRequired := True
      childAddressFacts := some
        { s7_4aRecordChildAddressFacts with
          facts :=
            { s7_4aRecordChildAddressFacts.facts with
              physicalAddressDisclosed := True } } } := by
  simp [DVASection7_4ARecordProductionCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection7_4ARecordCertificationQualifies,
    DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    DVASection7ChildAddressNonDisclosureCompliant,
    DVASection7ChildAddressProtectedPersonQualifies,
    DVASection1CourtQualifies,
    DVASection1Child,s7_4aRecordProductionFixture,
    s7_4aRecordAppearanceOrder,s7_4aRecordCertification,
    s7_4aRecordAddressProtection,s7_4aRecordCourtFacts,
    s7_4aRecordChildAddressFacts]


/-! Additional AR-052 boundary regressions: every paragraph's operative
trigger, actor, identity, and consequence is exercised independently. -/

example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with
      courtSatisfiedRespondentProbablyContemplatedByExternalSection33_1 := False } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with specifiedCourtHasJurisdiction := False } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with specifiedPlaceIdentity := none } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with specifiedDateIdentity := none } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with specifiedTimeIdentity := none } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with
      enquiryIsInConnectionWithExternalSection35 := False } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with directionIdentity := none } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with
      specifiedMagistratesCourtFacts :=
        { s7_4aDistrictCourtFacts 2 with
          magistratesCourtForDistrictContemplatedUnderReferencedAct := False } } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AWarrantCompliant
    { s7_4aWarrant with respondentFailedToAppear := False } := by
  simp [DVASection7_4AWarrantCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aWarrant,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AWarrantCompliant
    { s7_4aWarrant with failureDateIdentity := 99 } := by
  simp [DVASection7_4AWarrantCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aWarrant,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AWarrantCompliant
    { s7_4aWarrant with prosecutorAttachedToRelevantCourt := False } := by
  simp [DVASection7_4AWarrantCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aWarrant,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AWarrantCompliant
    { s7_4aWarrant with requestingProsecutorIdentity := 99 } := by
  simp [DVASection7_4AWarrantCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aWarrant,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AWarrantCompliant
    { s7_4aWarrant with
      warrantDirectsApprehensionAndProductionBeforeMagistrate := False } := by
  simp [DVASection7_4AWarrantCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aWarrant,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AReportDutySatisfied
    { s7_4aReport with prosecutorCourtIdentity := 99 } := by
  simp [DVASection7_4AReportDutySatisfied,
    s7_4aReport,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AReportDutySatisfied
    { s7_4aReport with
      reportReferenceUnderExternalSection33_4Satisfied := False } := by
  simp [DVASection7_4AReportDutySatisfied,
    s7_4aReport,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AContextualApplicationSatisfied
    { s7_4aContextualApplication with respondentIdentity := 99 } := by
  simp [DVASection7_4AContextualApplicationSatisfied,
    DVASection7_4AReportDutySatisfied,
    s7_4aContextualApplication,s7_4aReport,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AContextualApplicationSatisfied
    { s7_4aContextualApplication with
      section35AppliesWithNecessaryContextualChanges := False } := by
  simp [DVASection7_4AContextualApplicationSatisfied,
    DVASection7_4AReportDutySatisfied,
    s7_4aContextualApplication,s7_4aReport,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

private def s7_4aRecordClerkFacts : DVASection1ClerkOfCourtFacts :=
  { personIdentity := 9
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }

private def s7_4aRecordCertificationByClerk :
    DVASection7_4ARecordCertificationFacts :=
  { s7_4aRecordCertification with
    route := .clerk
    clerkIdentity := 9
    clerkFacts := some s7_4aRecordClerkFacts
    recordRecordedElectronically := False
    transcriberIdentity := 0
    personWhoTranscribedIdentity := 0
    certifiedAsTrueCopy := True
    purportsToBeCertifiedAsTrueCopy := False }

example : DVASection7_4ARecordCertificationQualifies
    s7_4aRecordCertificationByClerk := by
  simp [DVASection7_4ARecordCertificationQualifies,
    DVASection1ClerkOfCourtQualifies,s7_4aRecordCertificationByClerk,
    s7_4aRecordClerkFacts,s7_4aRecordCertification]

example : ¬ DVASection7_4ARecordCertificationQualifies
    { s7_4aRecordCertificationByClerk with clerkIdentity := 99 } := by
  simp [DVASection7_4ARecordCertificationQualifies,
    DVASection1ClerkOfCourtQualifies,s7_4aRecordCertificationByClerk,
    s7_4aRecordClerkFacts,s7_4aRecordCertification]

example : ¬ DVASection7_4ARecordCertificationQualifies
    { s7_4aRecordCertificationByClerk with
      clerkFacts := some
        { s7_4aRecordClerkFacts with
          appointedUnderReferencedMagistratesCourtsActSection13 := False } } := by
  simp [DVASection7_4ARecordCertificationQualifies,
    DVASection1ClerkOfCourtQualifies,s7_4aRecordCertificationByClerk,
    s7_4aRecordClerkFacts,s7_4aRecordCertification]

example : ¬ DVASection7_4ARecordCertificationQualifies
    { s7_4aRecordCertification with
      recordRecordedElectronically := True
      transcriberIdentity := 8
      personWhoTranscribedIdentity := 9
      certifiedAsTrueCopy := False
      purportsToBeCertifiedAsTrueCopy := False } := by
  simp [DVASection7_4ARecordCertificationQualifies,s7_4aRecordCertification]

example : DVASection7_4ARecordProductionCompliant
    { s7_4aRecordProductionFixture with
      certificationFacts := s7_4aRecordCertificationByClerk } := by
  simp [DVASection7_4ARecordProductionCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection7_4ARecordCertificationQualifies,
    DVASection1ClerkOfCourtQualifies,
    DVASection7_5AddressProtectionCompliant,
    DVASection7_5AddressOmissionCompliant,
    DVASection7_5ProtectedPersonQualifies,
    DVASection7_5SafetyDirectionCompliant,
    DVASection1CourtQualifies,
    DVASection1Child,s7_4aRecordProductionFixture,
    s7_4aRecordAppearanceOrder,s7_4aRecordCertificationByClerk,
    s7_4aRecordCertification,
    s7_4aRecordClerkFacts,s7_4aRecordAddressProtection,
    s7_4aRecordCourtFacts]

example : ¬ DVASection7_4ARecordProductionCompliant
    { s7_4aRecordProductionFixture with
      certificationFacts :=
        { s7_4aRecordCertification with recordIdentity := 999 } } := by
  intro h
  let f : DVASection7_4ARecordProductionFacts :=
    { s7_4aRecordProductionFixture with
      certificationFacts :=
        { s7_4aRecordCertification with recordIdentity := 999 } }
  have hProduced : f.recordProducedAsEvidenceAtEnquiry := by
    simp [f,s7_4aRecordProductionFixture]
  have hEvidence :=
    dva_s7_4a_e_record_production_requires_same_hearing_record_and_s7_5
      f h hProduced
  have hRecordIdentity :
      (999 : Nat) = s7_4aRecordAppearanceOrder.section6HearingRecordIdentity :=
    hEvidence.2.1
  have hMismatch :
      ¬ (999 : Nat) = s7_4aRecordAppearanceOrder.section6HearingRecordIdentity := by
    decide
  exact hMismatch hRecordIdentity

example : ¬ DVASection7_4ARecordProductionCompliant
    { s7_4aRecordProductionFixture with
      protectedPersonAgeInYears := 12
      childAddressProtectionRequired := True
      childAddressFacts := none } := by
  intro h
  let f : DVASection7_4ARecordProductionFacts :=
    { s7_4aRecordProductionFixture with
      protectedPersonAgeInYears := 12
      childAddressProtectionRequired := True
      childAddressFacts := none }
  have hProduced : f.recordProducedAsEvidenceAtEnquiry := by
    simp [f,s7_4aRecordProductionFixture]
  have hEvidence :=
    dva_s7_4a_e_record_production_requires_same_hearing_record_and_s7_5
      f h hProduced
  have hChildFacts := hEvidence.2.2.2.2.1 (by decide)
  simp [f,s7_4aRecordProductionFixture] at hChildFacts


example : ¬ DVASection7_4AWarrantCompliant
    { s7_4aWarrant with magistrateBelongsToRelevantCourt := False } := by
  simp [DVASection7_4AWarrantCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aWarrant,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AWarrantCompliant
    { s7_4aWarrant with prosecutorCourtIdentity := 99 } := by
  simp [DVASection7_4AWarrantCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aWarrant,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AWarrantCompliant
    { s7_4aWarrant with
      warrantReferenceUnderExternalSection33_3Satisfied := False } := by
  simp [DVASection7_4AWarrantCompliant,
    DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aWarrant,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AReportDutySatisfied
    { s7_4aReport with reportObtained := False } := by
  simp [DVASection7_4AReportDutySatisfied,
    s7_4aReport,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AReportDutySatisfied
    { s7_4aReport with reportObtainedByProsecutorIdentity := 99 } := by
  simp [DVASection7_4AReportDutySatisfied,
    s7_4aReport,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AContextualApplicationSatisfied
    { s7_4aContextualApplication with
      respondentTreatedAsBroughtUnderExternalSection33 := False } := by
  simp [DVASection7_4AContextualApplicationSatisfied,
    DVASection7_4AReportDutySatisfied,
    s7_4aContextualApplication,s7_4aReport,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AContextualApplicationSatisfied
    { s7_4aContextualApplication with
      reportTreatedAsExternalSection33_4Report := False } := by
  simp [DVASection7_4AContextualApplicationSatisfied,
    DVASection7_4AReportDutySatisfied,
    s7_4aContextualApplication,s7_4aReport,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]

example : ¬ DVASection7_4AContextualApplicationSatisfied
    { s7_4aContextualApplication with
      reportFacts :=
        { s7_4aReport with
          appearanceOrderFacts :=
            { s7_4aAppearanceOrder with section6HearingIdentity := 999 } } } := by
  simp [DVASection7_4AContextualApplicationSatisfied,
    DVASection7_4AReportDutySatisfied,
    s7_4aContextualApplication,s7_4aReport,s7_4aAppearanceOrder,
    s7_4aDistrictCourtFacts]


/- Conditional statutory routes remain dormant when their triggering event
has not occurred. These boundary examples prevent the model from turning
discretionary follow-on duties into unconditional duties. -/

example : DVASection7_4AAppearanceOrderCompliant
    { s7_4aAppearanceOrder with
      directionIssuedUnderParagraphA := False
      directionIdentity := none } := by
  simp [DVASection7_4AAppearanceOrderCompliant,
    DVASection1CourtQualifies,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : DVASection7_4AWarrantCompliant
    { s7_4aWarrant with warrantIssued := False } := by
  simp [DVASection7_4AWarrantCompliant,s7_4aWarrant]

example : DVASection7_4AReportDutySatisfied
    { s7_4aReport with
      appearanceOrderFacts :=
        { s7_4aAppearanceOrder with appearanceOrderIssued := False }
      reportObtained := False } := by
  simp [DVASection7_4AReportDutySatisfied,
    s7_4aReport,s7_4aAppearanceOrder,s7_4aDistrictCourtFacts]

example : DVASection7_4AContextualApplicationSatisfied
    { s7_4aContextualApplication with
      respondentAppearsPursuantToParagraphAOrder := False } := by
  simp [DVASection7_4AContextualApplicationSatisfied,
    s7_4aContextualApplication]

end DomesticViolenceAct
