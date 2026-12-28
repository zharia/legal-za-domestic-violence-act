import DVAActOnly.Court
import DVAActOnly.Section7SharedResidenceHousingPayments

namespace DomesticViolenceAct

/-!
# DVA section 7(4A)(a)–(d): substance-abuse enquiry referral

This module formalises only the DVA's referral, appearance, warrant,
prosecutor-report and contextual-application duties. The Prevention of and
Treatment for Substance Abuse Act 2008 is represented only by opaque
cross-reference predicates; none of its substantive rules are imported.

Section 7(4A)(e)'s clerk/transcriber certification routes remain in
ClerkConsumersSections7To13.lean.
-/

/-- Section 7(4A)(a): the court may order appearance after the stated
section 6 hearing evidence and probability satisfaction. The specified
magistrate's court, jurisdiction, place, date, time and section 35 enquiry
purpose are retained as distinct facts. -/
structure DVASection7_4AAppearanceOrderFacts where
  protectionOrderIdentity : Nat
  respondentIdentity : Nat
  section6HearingIdentity : Nat
  hearingCourtIdentity : Nat
  hearingCourtFacts : DVASection1CourtFacts
  evidenceAdducedAtSection6Hearing : Prop
  courtSatisfiedRespondentProbablyContemplatedByExternalSection33_1 : Prop
  specifiedMagistratesCourtIdentity : Nat
  specifiedMagistratesCourtFacts : DVASection1CourtFacts
  specifiedCourtHasJurisdiction : Prop
  specifiedPlaceIdentity : Option Nat
  specifiedDateIdentity : Option Nat
  specifiedTimeIdentity : Option Nat
  enquiryIsInConnectionWithExternalSection35 : Prop
  appearanceOrderIssued : Prop

def DVASection7_4AAppearanceOrderCompliant
    (f : DVASection7_4AAppearanceOrderFacts) : Prop :=
  f.appearanceOrderIssued →
    (f.hearingCourtFacts.courtIdentity = f.hearingCourtIdentity ∧
      DVASection1CourtQualifies f.hearingCourtFacts ∧
      f.evidenceAdducedAtSection6Hearing ∧
      f.courtSatisfiedRespondentProbablyContemplatedByExternalSection33_1 ∧
      f.specifiedMagistratesCourtFacts.courtIdentity =
        f.specifiedMagistratesCourtIdentity ∧
      DVASection1CourtQualifies f.specifiedMagistratesCourtFacts ∧
      f.specifiedMagistratesCourtFacts.magistratesCourtForDistrictContemplatedUnderReferencedAct ∧
      f.specifiedCourtHasJurisdiction ∧
      f.specifiedPlaceIdentity.isSome ∧
      f.specifiedDateIdentity.isSome ∧
      f.specifiedTimeIdentity.isSome ∧
      f.enquiryIsInConnectionWithExternalSection35)

theorem dva_s7_4a_a_appearance_order_requires_section6_evidence_and_probability_gateway
    (f : DVASection7_4AAppearanceOrderFacts)
    (h : DVASection7_4AAppearanceOrderCompliant f)
    (hOrder : f.appearanceOrderIssued) :
    f.evidenceAdducedAtSection6Hearing ∧
      f.courtSatisfiedRespondentProbablyContemplatedByExternalSection33_1 :=
  ⟨(h hOrder).2.2.1,(h hOrder).2.2.2.1⟩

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
      ⟨_, _, _, _, _, _, _, hJurisdiction, hPlace, hDate, hTime, _⟩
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
  magistrateIdentity : Nat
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
  reportObtained : Prop
  reportReferenceUnderExternalSection33_4Satisfied : Prop

def DVASection7_4AReportDutySatisfied
    (f : DVASection7_4AReportFacts) : Prop :=
  f.appearanceOrderFacts.appearanceOrderIssued →
    (f.prosecutorAttachedToRelevantCourt ∧
      f.prosecutorCourtIdentity =
        f.appearanceOrderFacts.specifiedMagistratesCourtIdentity ∧
      f.reportObtained ∧
      f.reportReferenceUnderExternalSection33_4Satisfied)

theorem dva_s7_4a_c_report_duty_requires_relevant_court_prosecutor_and_report
    (f : DVASection7_4AReportFacts)
    (h : DVASection7_4AReportDutySatisfied f)
    (hOrder : f.appearanceOrderFacts.appearanceOrderIssued) :
    f.prosecutorAttachedToRelevantCourt ∧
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
    ⟨_, _, _, _, _, _, _, _, hS35, hRespondentDeemed, hReportDeemed⟩
  exact ⟨hS35,hRespondentDeemed,hReportDeemed⟩

end DomesticViolenceAct
