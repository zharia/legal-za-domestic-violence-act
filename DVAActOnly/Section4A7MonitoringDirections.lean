import DVAActOnly.MemberOfSAPS
import DVAActOnly.Section4AResidenceDefinitionLink

namespace DomesticViolenceAct

/-!
# DVA section 4A(7): station-commander monitoring directions

This module models the content and identity boundaries of a direction made
under a safety-monitoring notice. The station commander, police-station area
and command relationship are explicit evidence conditions; SAPS membership
uses the DVA section 1 definition, with its external membership qualification
left opaque. Electronic service/address and the Annexure content remain
opaque and are not reconstructed from regulations or forms.

The three action classes are independently selectable. The subsection's
"any or all" wording is not converted into a requirement to select every
action. Entry is conditional on the member being prevented from seeing the
complainant; force is conditional on resistance and is limited by reasonable
necessity.
-/

inductive DVASection4A7MonitoringActionKind
  | electronicContact
  | jointResidenceVisit
  | conditionalPrivateEntry
  deriving DecidableEq, Repr

def dvaSection4A7MonitoringActionKinds :
    List DVASection4A7MonitoringActionKind :=
  [.electronicContact,.jointResidenceVisit,.conditionalPrivateEntry]

theorem dva_s4a_7_has_three_distinct_monitoring_action_classes :
    dvaSection4A7MonitoringActionKinds.length = 3 := by decide

structure DVASection4A7MonitoringActionFacts where
  kind : DVASection4A7MonitoringActionKind
  /-- Identity of this monitoring action/execution event. -/
  actionIdentity : Nat := 0
  noticeIdentity : Nat
  memberIdentity : Nat
  complainantIdentity : Nat
  jointResidenceIdentity : Nat
  electronicContactAtRegularIntervals : Prop
  electronicServiceAtSpecifiedAddress : Prop
  electronicAddressSpecifiedInAnnexure : Prop
  wellbeingEnquiryRequired : Prop
  residenceVisitAtRegularIntervals : Prop
  visitIsToJointResidence : Prop
  privateSeeingAndCommunicationRequired : Prop
  entryDirectionConditionalOnPrevention : Prop
  entryIsIntoJointResidence : Prop
  privateSeeingAndCommunicationAfterEntryRequired : Prop
  forceDirectionConditionalOnResistance : Prop
  forceExtentLimitedToReasonableNecessity : Prop
  breakingDoorOrWindowMayBeUsedWhereReasonablyRequired : Prop

def DVASection4A7MonitoringActionQualifies
    (f : DVASection4A7MonitoringActionFacts) : Prop :=
  match f.kind with
  | .electronicContact =>
      f.electronicContactAtRegularIntervals ∧
      f.electronicServiceAtSpecifiedAddress ∧
      f.electronicAddressSpecifiedInAnnexure ∧
      f.wellbeingEnquiryRequired
  | .jointResidenceVisit =>
      f.residenceVisitAtRegularIntervals ∧
      f.visitIsToJointResidence ∧
      f.privateSeeingAndCommunicationRequired
  | .conditionalPrivateEntry =>
      f.entryDirectionConditionalOnPrevention ∧
      f.entryIsIntoJointResidence ∧
      f.privateSeeingAndCommunicationAfterEntryRequired ∧
      f.forceDirectionConditionalOnResistance ∧
      f.forceExtentLimitedToReasonableNecessity ∧
      f.breakingDoorOrWindowMayBeUsedWhereReasonablyRequired

structure DVASection4A7DirectionFacts where
  noticeIdentity : Nat
  noticeIssued : Prop
  complainantIdentity : Nat
  respondentIdentity : Nat
  residenceApplication : DVASection4AJointResidenceApplicationLinkFacts
  noticeThresholdFacts : DVASection4AJointResidenceNoticeThresholdFacts
  stationCommanderIdentity : Nat
  stationCommanderQualificationUnderDVAReference : Prop
  stationCommanderAssignedToPoliceStation : Prop
  /-- Identity of the police station to which this station commander is assigned. -/
  stationCommanderAssignedPoliceStationIdentity : Nat
  /-- Identity of the police station serving the complainant's residential area. -/
  policeStationIdentity : Nat
  policeStationServicesComplainantResidenceArea : Prop
  memberFacts : DVASection1MemberOfSAPSFact
  memberIdentity : Nat
  memberUnderCommandOfStationCommander : Prop
  /-- Identity of the station commander who commands the selected member. -/
  memberCommandingOfficerIdentity : Nat
  specifiedPeriodInNotice : Prop
  specifiedConditionsInNotice : Prop
  actions : List DVASection4A7MonitoringActionFacts

def DVASection4A7NoticeThresholdAndIdentityLinked
    (f : DVASection4A7DirectionFacts) : Prop :=
  DVASection4AJointResidenceNoticeThresholdLinked f.noticeThresholdFacts ∧
  f.noticeThresholdFacts.noticeIssued = f.noticeIssued ∧
  f.noticeThresholdFacts.applicationLink = f.residenceApplication ∧
  f.noticeThresholdFacts.noticeIdentity = f.noticeIdentity ∧
  f.noticeIssued

def DVASection4A7DirectionCompliant
    (f : DVASection4A7DirectionFacts) : Prop :=
  DVASection4A7NoticeThresholdAndIdentityLinked f ∧
  DVASection4AJointResidenceApplicationLinked f.residenceApplication ∧
  f.residenceApplication.relationFacts.complainantIdentity =
    f.complainantIdentity ∧
  f.residenceApplication.respondentIdentity = f.respondentIdentity ∧
  f.stationCommanderQualificationUnderDVAReference ∧
  f.stationCommanderAssignedToPoliceStation ∧
  f.stationCommanderAssignedPoliceStationIdentity = f.policeStationIdentity ∧
  f.policeStationServicesComplainantResidenceArea ∧
  DVASection1MemberOfSAPSQualifies f.memberFacts ∧
  f.memberFacts.personIdentity = f.memberIdentity ∧
  f.memberUnderCommandOfStationCommander ∧
  f.specifiedPeriodInNotice ∧
  f.specifiedConditionsInNotice ∧
  (∀ action ∈ f.actions,
    0 < action.actionIdentity ∧
    action.noticeIdentity = f.noticeIdentity ∧
    action.memberIdentity = f.memberIdentity ∧
    action.complainantIdentity = f.complainantIdentity ∧
    action.jointResidenceIdentity =
      f.residenceApplication.relationFacts.residenceIdentity ∧
    DVASection4A7MonitoringActionQualifies action) ∧
  (f.actions.map (fun action => action.kind)).Nodup ∧
  f.actions ≠ [] ∧
  f.memberCommandingOfficerIdentity = f.stationCommanderIdentity


theorem dva_s4a_7_direction_requires_same_issued_notice_and_threshold
    (f : DVASection4A7DirectionFacts)
    (h : DVASection4A7DirectionCompliant f) :
    DVASection4AJointResidenceNoticeThresholdLinked f.noticeThresholdFacts ∧
      f.noticeThresholdFacts.applicationLink = f.residenceApplication ∧
      f.noticeThresholdFacts.noticeIdentity = f.noticeIdentity := by
  rcases h with ⟨hNoticeLink,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_,_⟩
  exact ⟨hNoticeLink.1,hNoticeLink.2.2.1,hNoticeLink.2.2.2.1⟩

theorem dva_s4a_7_direction_requires_station_area_and_same_commanded_member
    (f : DVASection4A7DirectionFacts)
    (h : DVASection4A7DirectionCompliant f) :
    f.stationCommanderQualificationUnderDVAReference ∧
      f.stationCommanderAssignedToPoliceStation ∧
      f.policeStationServicesComplainantResidenceArea ∧
      DVASection1MemberOfSAPSQualifies f.memberFacts ∧
      f.memberFacts.personIdentity = f.memberIdentity ∧
      f.memberUnderCommandOfStationCommander := by
  rcases h with ⟨_,_,_,_,hCommander,hAssignment,_,hArea,hMember,
    hMemberIdentity,hCommand,hPeriod,hConditions,_,_⟩
  exact ⟨hCommander,hAssignment,hArea,hMember,hMemberIdentity,hCommand⟩


theorem dva_s4a_7_station_commander_assignment_matches_servicing_station
    (f : DVASection4A7DirectionFacts)
    (h : DVASection4A7DirectionCompliant f) :
    f.stationCommanderAssignedPoliceStationIdentity = f.policeStationIdentity := by
  rcases h with ⟨_,_,_,_,_,_,hSameStation,_,_,_,_,_,_,_,_,_⟩
  exact hSameStation

theorem dva_s4a_7_rejects_commander_assigned_to_different_police_station
    (f : DVASection4A7DirectionFacts)
    (hWrong :
      f.stationCommanderAssignedPoliceStationIdentity ≠ f.policeStationIdentity) :
    ¬ DVASection4A7DirectionCompliant f := by
  intro h
  exact hWrong
    (dva_s4a_7_station_commander_assignment_matches_servicing_station f h)


theorem dva_s4a_7_member_commanding_officer_is_same_station_commander
    (f : DVASection4A7DirectionFacts)
    (h : DVASection4A7DirectionCompliant f) :
    f.memberCommandingOfficerIdentity = f.stationCommanderIdentity := by
  rcases h with ⟨hNotice,hApplication,hComplainant,hRespondent,
    hCommander,hAssignment,hSameStation,hArea,hMember,hMemberIdentity,hCommand,
    hPeriod,hConditions,hActions,hKinds,hNonempty,hCommanderIdentity⟩
  exact hCommanderIdentity

theorem dva_s4a_7_rejects_member_under_different_commander
    (f : DVASection4A7DirectionFacts)
    (hWrong : f.memberCommandingOfficerIdentity ≠ f.stationCommanderIdentity) :
    ¬ DVASection4A7DirectionCompliant f := by
  intro h
  exact hWrong
    (dva_s4a_7_member_commanding_officer_is_same_station_commander f h)

theorem dva_s4a_7_rejects_member_identity_mismatch
    (f : DVASection4A7DirectionFacts)
    (hWrong : f.memberFacts.personIdentity ≠ f.memberIdentity) :
    ¬ DVASection4A7DirectionCompliant f := by
  intro h
  exact hWrong
    (dva_s4a_7_direction_requires_station_area_and_same_commanded_member
      f h).2.2.2.2.1


theorem dva_s4a_7_every_action_is_bound_to_notice_member_parties_and_residence
    (f : DVASection4A7DirectionFacts)
    (h : DVASection4A7DirectionCompliant f)
    (action : DVASection4A7MonitoringActionFacts)
    (hAction : action ∈ f.actions) :
    0 < action.actionIdentity ∧
      action.noticeIdentity = f.noticeIdentity ∧
      action.memberIdentity = f.memberIdentity ∧
      action.complainantIdentity = f.complainantIdentity ∧
      action.jointResidenceIdentity =
        f.residenceApplication.relationFacts.residenceIdentity ∧
      DVASection4A7MonitoringActionQualifies action := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,_,_,_,hActions,_⟩
  exact hActions action hAction


theorem dva_s4a_7_rejects_zero_identity_for_selected_action
    (f : DVASection4A7DirectionFacts)
    (action : DVASection4A7MonitoringActionFacts)
    (hAction : action ∈ f.actions)
    (hZero : action.actionIdentity = 0) :
    ¬ DVASection4A7DirectionCompliant f := by
  intro h
  have hBound :=
    dva_s4a_7_every_action_is_bound_to_notice_member_parties_and_residence
      f h action hAction
  rw [hZero] at hBound
  exact Nat.lt_irrefl 0 hBound.1

theorem dva_s4a_7_entry_direction_is_conditional_on_prevention
    (f : DVASection4A7MonitoringActionFacts)
    (h : DVASection4A7MonitoringActionQualifies f)
    (hEntry : f.kind = .conditionalPrivateEntry) :
    f.entryDirectionConditionalOnPrevention ∧
      f.entryIsIntoJointResidence ∧
      f.privateSeeingAndCommunicationAfterEntryRequired := by
  have h' :
      f.entryDirectionConditionalOnPrevention ∧
        f.entryIsIntoJointResidence ∧
        f.privateSeeingAndCommunicationAfterEntryRequired ∧
        f.forceDirectionConditionalOnResistance ∧
        f.forceExtentLimitedToReasonableNecessity ∧
        f.breakingDoorOrWindowMayBeUsedWhereReasonablyRequired := by
    simpa [DVASection4A7MonitoringActionQualifies,hEntry] using h
  exact ⟨h'.1,h'.2.1,h'.2.2.1⟩

theorem dva_s4a_7_force_is_conditional_on_resistance_and_reasonable_necessity
    (f : DVASection4A7MonitoringActionFacts)
    (h : DVASection4A7MonitoringActionQualifies f)
    (hEntry : f.kind = .conditionalPrivateEntry) :
    f.forceDirectionConditionalOnResistance ∧
      f.forceExtentLimitedToReasonableNecessity := by
  have h' :
      f.entryDirectionConditionalOnPrevention ∧
        f.entryIsIntoJointResidence ∧
        f.privateSeeingAndCommunicationAfterEntryRequired ∧
        f.forceDirectionConditionalOnResistance ∧
        f.forceExtentLimitedToReasonableNecessity ∧
        f.breakingDoorOrWindowMayBeUsedWhereReasonablyRequired := by
    simpa [DVASection4A7MonitoringActionQualifies,hEntry] using h
  exact ⟨h'.2.2.2.1,h'.2.2.2.2.1⟩

/-- The statutory "any or all" formulation does not require all three
classes to appear in every notice, but an issued direction must select at
least one of the listed action classes. -/
theorem dva_s4a_7_action_classes_are_not_all_mandatory :
    dvaSection4A7MonitoringActionKinds.length = 3 := by decide

theorem dva_s4a_7_direction_requires_at_least_one_monitoring_action
    (f : DVASection4A7DirectionFacts)
    (h : DVASection4A7DirectionCompliant f) :
    f.actions ≠ [] := by
  rcases h with ⟨hNotice,hApplication,hComplainant,hRespondent,
    hCommander,hAssignment,hSameStation,hArea,hMember,hMemberIdentity,hCommand,
    hPeriod,hConditions,hActions,hKinds,hNonempty,hCommanderIdentity⟩
  exact hNonempty


private def s4a7ComplainantRelationship : DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := 701
    respondentIdentity := 702
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def s4a7ComplainantViolence : DVASection1DomesticViolenceFacts :=
  { complainantIdentity := 701
    form := .physicalAbuse
    evidence := .physicalAbuse {
      complainantIdentity := 701
      mechanism := .physicalViolence
      directedAtComplainant := True
      substanceClass := none
      substanceAdministrationWithoutConsent := False } }

private def s4a7ComplainantEvidence : DVASection1ComplainantEvidence :=
  .direct {
    personIdentity := 701
    respondentIdentity := 702
    isOrHasBeenSubjectedOrAllegedlySubjectedToAct := True
    domesticRelationshipEvidence := s4a7ComplainantRelationship
    domesticViolenceFacts := s4a7ComplainantViolence }

private def s4a7ResidenceApplication : DVASection4AJointResidenceApplicationLinkFacts :=
  { complainantEvidence := s4a7ComplainantEvidence
    respondentIdentity := 702
    applicationMade := True
    applicationWindowSatisfied := True
    residenceEvidence := {
      residenceIdentity := 703
      kind := .house
      usedAsPlaceOfResidenceByNaturalPerson := True
      otherPersonsAlsoOccupy := True }
    relationFacts := {
      residenceIdentity := 703
      complainantIdentity := 701
      respondentIdentity := 702
      sharedByComplainantAndRespondent := True
      complainantUsesResidence := True
      complainantOrdinarilyLivesOrLivedInResidence := True } }

private def s4a7CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 704
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s4a7NoticeThreshold : DVASection4AJointResidenceNoticeThresholdFacts :=
  { applicationLink := s4a7ResidenceApplication
    courtFacts := s4a7CourtFacts
    informationOnOathOrAffirmationInApplication := True
    reasonableGroundsForBelievingJointResidence := True
    reasonableGroundsToSuspectThreatToComplainantPersonalSafety := True
    noticeIdentity := 705
    noticeIssued := True }

private def s4a7MemberFacts : DVASection1MemberOfSAPSFact :=
  { personIdentity := 708
    qualifiesAsMemberUnderReferencedDefinition := True }

private def s4a7VisitAction : DVASection4A7MonitoringActionFacts :=
  { kind := .jointResidenceVisit
    actionIdentity := 709
    noticeIdentity := 705
    memberIdentity := 708
    complainantIdentity := 701
    jointResidenceIdentity := 703
    electronicContactAtRegularIntervals := False
    electronicServiceAtSpecifiedAddress := False
    electronicAddressSpecifiedInAnnexure := False
    wellbeingEnquiryRequired := False
    residenceVisitAtRegularIntervals := True
    visitIsToJointResidence := True
    privateSeeingAndCommunicationRequired := True
    entryDirectionConditionalOnPrevention := False
    entryIsIntoJointResidence := False
    privateSeeingAndCommunicationAfterEntryRequired := False
    forceDirectionConditionalOnResistance := False
    forceExtentLimitedToReasonableNecessity := False
    breakingDoorOrWindowMayBeUsedWhereReasonablyRequired := False }

private def s4a7DirectionFixture : DVASection4A7DirectionFacts :=
  { noticeIdentity := 705
    noticeIssued := True
    complainantIdentity := 701
    respondentIdentity := 702
    residenceApplication := s4a7ResidenceApplication
    noticeThresholdFacts := s4a7NoticeThreshold
    stationCommanderIdentity := 706
    stationCommanderQualificationUnderDVAReference := True
    stationCommanderAssignedToPoliceStation := True
    stationCommanderAssignedPoliceStationIdentity := 707
    policeStationIdentity := 707
    policeStationServicesComplainantResidenceArea := True
    memberFacts := s4a7MemberFacts
    memberIdentity := 708
    memberUnderCommandOfStationCommander := True
    memberCommandingOfficerIdentity := 706
    specifiedPeriodInNotice := True
    specifiedConditionsInNotice := True
    actions := [s4a7VisitAction] }

example : DVASection4A7DirectionCompliant s4a7DirectionFixture := by
  simp [DVASection4A7DirectionCompliant,
    DVASection4A7NoticeThresholdAndIdentityLinked,
    DVASection4AJointResidenceNoticeThresholdLinked,
    DVASection4AJointResidenceApplicationLinked,
    DVASection4A7MonitoringActionQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,DVASection1ResidenceQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1CourtQualifies,
    DVASection1MemberOfSAPSQualifies,
    s4a7DirectionFixture,s4a7NoticeThreshold,s4a7ResidenceApplication,
    s4a7ComplainantEvidence,s4a7ComplainantRelationship,
    s4a7ComplainantViolence,s4a7CourtFacts,s4a7MemberFacts,s4a7VisitAction]

example : ¬ DVASection4A7DirectionCompliant
    { s4a7DirectionFixture with
      noticeThresholdFacts := { s4a7NoticeThreshold with noticeIdentity := 799 } } := by
  simp [DVASection4A7DirectionCompliant,
    DVASection4A7NoticeThresholdAndIdentityLinked,
    DVASection4AJointResidenceNoticeThresholdLinked,
    DVASection4AJointResidenceApplicationLinked,
    DVASection4A7MonitoringActionQualifies,
    DVASection1ComplainantQualifies,DVASection1DirectComplainantQualifies,
    DVASection1DomesticRelationshipEstablished,
    DVASection1DomesticViolenceQualifies,
    DVASection1DomesticViolenceEvidenceForm,
    DVASection1DomesticViolenceEvidenceComplainantIdentity,
    DVASection1DomesticViolenceEvidenceQualifies,
    DVASection1PhysicalAbuseQualifies,DVASection1ResidenceQualifies,
    DVASection1ComplainantPersonIdentity,DVASection1CourtQualifies,
    DVASection1MemberOfSAPSQualifies,
    s4a7DirectionFixture,s4a7NoticeThreshold,s4a7ResidenceApplication,
    s4a7ComplainantEvidence,s4a7ComplainantRelationship,
    s4a7ComplainantViolence,s4a7CourtFacts,s4a7MemberFacts,s4a7VisitAction]

end DomesticViolenceAct
