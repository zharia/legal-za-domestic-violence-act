import DomesticViolence.Reporting
import DomesticViolence.Repository

namespace DomesticViolenceAct

/-- National Instruction 7/1999 V04.00, topic 6: station-commanders must
coordinate local support organisations and maintain an actionable directory. -/
structure NIStationCommanderSupportDirectory where
  liaisesWithSocialDevelopmentAndCommunityPoliceForum : Prop
  identifiesRelevantLocalSupportOrganisations : Prop
  servicesAndAfterHoursAvailabilityRecorded : Prop
  feeStatusAndContactParticularsRecorded : Prop
  directoryCompiledAndKeptAvailableAtStation : Prop

def NIStationCommanderSupportDirectoryCompliant
    (f : NIStationCommanderSupportDirectory) : Prop :=
  f.liaisesWithSocialDevelopmentAndCommunityPoliceForum ∧
    f.identifiesRelevantLocalSupportOrganisations ∧
    f.servicesAndAfterHoursAvailabilityRecorded ∧
    f.feeStatusAndContactParticularsRecorded ∧
    f.directoryCompiledAndKeptAvailableAtStation

/-- Topics 7–9: complaints must be treated seriously, received and acted
upon; members may not turn a complainant away or divert a criminal charge
to counselling/conciliation instead of registering a docket. -/
structure NIComplaintReceptionFacts where
  reportReceivedByCSCOrMember : Prop
  reportTreatedSeriously : Prop
  noComplainantTurnedAway : Prop
  actionTakenUnderParagraph8 : Prop

def NIComplaintReceptionCompliant (f : NIComplaintReceptionFacts) : Prop :=
  f.reportReceivedByCSCOrMember ∧ f.reportTreatedSeriously ∧
    f.noComplainantTurnedAway ∧ f.actionTakenUnderParagraph8

/-- Topic 10(2)(a)–(b): the no-warrant private-residence entry power
has two cumulative gateways: information that an offence containing an
element of violence was committed against the complainant, and the SAPS
member's reasonable suspicion that a person who may furnish information
about that offence is in the private residence. Exercise remains permissive.
An entry under this paragraph is confined to interrogation/obtaining a
statement and requires an audible demand and notice of purpose. -/
structure NIPrivatePremisesEntryFacts where
  informationOfViolentOffenceAgainstComplainant : Prop
  reasonableSuspicionAssessment : ReasonableSuspicionAssessment
  personWhoMayFurnishInformationInPrivateResidence : Prop
  entryWithoutWarrantUnderParagraph10_2 : Prop
  entryForInterrogationAndStatementOnly : Prop
  audibleDemandForAdmission : Prop
  purposeOfEntryAnnounced : Prop
  occupierRefusesAdmission : Prop
  forceUsed : Prop
  forceNecessityAssessment : NecessityAssessment

def NIParagraph10_2EntryPowerAvailable
    (f : NIPrivatePremisesEntryFacts) : Prop :=
  f.informationOfViolentOffenceAgainstComplainant ∧
    f.reasonableSuspicionAssessment.SAPSMemberDetermined ∧
    f.personWhoMayFurnishInformationInPrivateResidence

def NIPrivatePremisesEntryCompliant (f : NIPrivatePremisesEntryFacts) : Prop :=
  (f.entryWithoutWarrantUnderParagraph10_2 →
    (NIParagraph10_2EntryPowerAvailable f ∧
      f.entryForInterrogationAndStatementOnly ∧
      f.audibleDemandForAdmission ∧ f.purposeOfEntryAnnounced)) ∧
  (f.forceUsed →
    (f.entryWithoutWarrantUnderParagraph10_2 ∧
      f.occupierRefusesAdmission ∧
      f.forceNecessityAssessment.Determined ∧
      f.forceNecessityAssessment.decisionMaker = .sapsMember))


/-! ## Topics 9–10 — member attendance and scene security -/

/-- Topic 9(1)–(2): the attending member assesses danger, takes reasonable
steps to secure the scene and protect the complainant, then performs the
post-security assistance, Form 1, shelter/medical and investigation duties. -/
structure NIMemberSceneAttendanceFacts where
  memberAttendsScene : Prop
  dangerAssessmentMade : Prop
  reasonableStepsToSecureScene : Prop
  reasonableStepsToProtectComplainant : Prop
  sceneSecured : Prop
  reasonableAssistanceRendered : Prop
  form1ReasonablyPossible : Prop
  form1HandedAndExplained : Prop
  shelterAssistanceOrArrangements : Prop
  medicalTreatmentAssistanceOrArrangements : Prop
  incidentInvestigated : Prop
  allAvailableEvidenceForAnyOffenceGathered : Prop

def NIMemberSceneAttendanceCompliant
    (f : NIMemberSceneAttendanceFacts) : Prop :=
  f.memberAttendsScene →
    (f.dangerAssessmentMade ∧
      f.reasonableStepsToSecureScene ∧
      f.reasonableStepsToProtectComplainant ∧
      (f.sceneSecured →
        (f.reasonableAssistanceRendered ∧
          (f.form1ReasonablyPossible → f.form1HandedAndExplained) ∧
          f.shelterAssistanceOrArrangements ∧
          f.medicalTreatmentAssistanceOrArrangements ∧
          f.incidentInvestigated ∧
          f.allAvailableEvidenceForAnyOffenceGathered)))

/-- Topic 10(1)(a): "should, whenever reasonably possible, not go alone"
is retained as a recommended practice, not silently upgraded to an
unqualified mandatory duty. -/
structure NISoloAttendanceRecommendationFacts where
  reasonablyPossibleToHaveSecondMember : Prop
  anotherMemberAttends : Prop

def NIShouldNotAttendAloneWhenReasonablyPossible
    (f : NISoloAttendanceRecommendationFacts) : Prop :=
  ¬ f.reasonablyPossibleToHaveSecondMember ∨ f.anotherMemberAttends

/-- Topic 10(1)(b)–(d): the member locates the complainant and determines
danger; outside a building the complainant is interviewed about immediate
danger; inside a building the member determines suspicion of an offence,
and if the threshold is met obtains a statement, opens a docket and acts
under paragraph 10(3). -/
structure NISceneSafetyAssessmentFacts where
  memberArrivedAtScene : Prop
  complainantLocationSearchAttempted : Prop
  dangerAssessmentMade : Prop
  complainantOutsideBuilding : Prop
  outsideComplainantInterviewed : Prop
  immediateDangerOutside : Prop
  paragraph9_2StepsFollowedWhereNoImmediateDanger : Prop
  necessarySafetyStepsTakenWhereDanger : Prop
  complainantInsideBuilding : Prop
  insideOffenceSuspicionAssessmentCompleted : Prop
  insideAssessmentDecisionMaker : OpenTexturedDecisionMaker
  reasonableGroundsToSuspectOffenceFound : Prop
  complainantOrWitnessStatementObtained : Prop
  docketOpened : Prop
  paragraph10_3ActionTaken : Prop

def NISceneSafetyAssessmentCompliant
    (f : NISceneSafetyAssessmentFacts) : Prop :=
  f.memberArrivedAtScene →
    (f.complainantLocationSearchAttempted ∧
      f.dangerAssessmentMade ∧
      (f.complainantOutsideBuilding →
        (f.outsideComplainantInterviewed ∧
          (¬ f.immediateDangerOutside →
            f.paragraph9_2StepsFollowedWhereNoImmediateDanger) ∧
          (f.immediateDangerOutside →
            f.necessarySafetyStepsTakenWhereDanger))) ∧
      (f.complainantInsideBuilding →
        (f.insideOffenceSuspicionAssessmentCompleted ∧
          f.insideAssessmentDecisionMaker = .sapsMember ∧
          (f.reasonableGroundsToSuspectOffenceFound →
            (f.complainantOrWitnessStatementObtained ∧
              f.docketOpened ∧ f.paragraph10_3ActionTaken)))))

/-- Topic 10(2)(c): after private-premises entry the member records
observations, information received and persons interrogated in SAPS 206;
where no person is believed to be in danger the member withdraws and
records reasons, otherwise the paragraph 10(3) response follows. -/
structure NIPrivatePremisesEntryRecordFacts where
  entryOccurred : Prop
  observationsAndInjuriesRecorded : Prop
  informationConveyedToMemberRecorded : Prop
  PersonsInterrogatedParticularsRecorded : Prop
  noReasonableGroundsToBelieveAnyoneInDanger : Prop
  memberWithdraws : Prop
  reasonsForWithdrawalRecorded : Prop
  anyPersonInDanger : Prop
  paragraph10_3ActionTaken : Prop

def NIPrivatePremisesEntryRecordCompliant
    (f : NIPrivatePremisesEntryRecordFacts) : Prop :=
  (f.entryOccurred →
    (f.observationsAndInjuriesRecorded ∧
      f.informationConveyedToMemberRecorded ∧
      f.PersonsInterrogatedParticularsRecorded)) ∧
  (f.noReasonableGroundsToBelieveAnyoneInDanger →
    (f.memberWithdraws ∧ f.reasonsForWithdrawalRecorded)) ∧
  (f.anyPersonInDanger → f.paragraph10_3ActionTaken)

/-- Topic 10(3)(b)–(c): the Instruction records discretionary arrest for
any suspected offence against a complainant by a person in a domestic
relationship, and mandatory arrest for its stated violence-element
threshold. These are SAPS-member suspicion predicates, kept distinct from
the Act's separately modelled peace-officer reasonable-grounds belief. -/
structure NIArrestAtSceneFacts where
  personIsOrWasInDomesticRelationship : Prop
  offenceAgainstComplainant : Prop
  respondentAtScene : Prop
  reasonableSuspicionAssessment : ReasonableSuspicionAssessment
  offenceContainsElementOfViolence : Prop
  moreThanOneRespondentSuspected : Prop
  respondentArrestedWithoutWarrant : Prop
  allSuspectedRespondentsArrested : Prop
  sceneSecured : Prop
  separationNecessary : Prop
  complainantAndRespondentSeparated : Prop

def NIParagraph10_3bDiscretionaryArrestAvailable
    (f : NIArrestAtSceneFacts) : Prop :=
  f.personIsOrWasInDomesticRelationship ∧
    f.offenceAgainstComplainant ∧
    f.reasonableSuspicionAssessment.SAPSMemberDetermined

def NIParagraph10_3cMandatoryArrestRequired
    (f : NIArrestAtSceneFacts) : Prop :=
  f.personIsOrWasInDomesticRelationship ∧
    f.offenceAgainstComplainant ∧
    f.respondentAtScene ∧
    f.offenceContainsElementOfViolence ∧
    f.reasonableSuspicionAssessment.SAPSMemberDetermined

def NIArrestAtSceneCompliant (f : NIArrestAtSceneFacts) : Prop :=
  f.sceneSecured ∧
    (f.separationNecessary → f.complainantAndRespondentSeparated) ∧
    (f.respondentArrestedWithoutWarrant →
      NIParagraph10_3bDiscretionaryArrestAvailable f ∨
        NIParagraph10_3cMandatoryArrestRequired f) ∧
    (NIParagraph10_3cMandatoryArrestRequired f →
      (f.respondentArrestedWithoutWarrant ∧
        (f.moreThanOneRespondentSuspected →
          f.allSuspectedRespondentsArrested)))

/-- Topic 10(4): the Instruction's Firearms Control Act s 110(1) seizure
power is conditional on one of its two stated reason-to-believe grounds.
The subsequent firearm-licence and charge-recording duties are separate. -/
structure NIIncidentWeaponSeizureFacts where
  decisionMaker : OpenTexturedDecisionMaker
  memberHasReasonToBelieve : Prop
  threatOrIntentionToKillOrInjureWithWeapon : Prop
  personPossessesFirearm : Prop
  possessionNotInPersonOrOthersInterest : Prop
  physicalOrMentalCondition : Prop
  inclinationToViolence : Prop
  dependenceOnIntoxicatingLiquorOrNarcoticDrug : Prop
  searchWithoutWarrant : Prop
  seizureWithoutWarrant : Prop
  seizureForFirearmsControlAct102Purposes : Prop
  armOrAmmunitionSeized : Prop
  firearmSeized : Prop
  firearmLicenceChecked : Prop
  firearmUnlicensed : Prop
  relevantChargeRecorded : Prop

def NIWeaponSeizurePowerAvailable
    (f : NIIncidentWeaponSeizureFacts) : Prop :=
  f.decisionMaker = .sapsMember ∧ f.memberHasReasonToBelieve ∧
    (f.threatOrIntentionToKillOrInjureWithWeapon ∨
      (f.personPossessesFirearm ∧
        f.possessionNotInPersonOrOthersInterest ∧
        (f.physicalOrMentalCondition ∨ f.inclinationToViolence ∨
          f.dependenceOnIntoxicatingLiquorOrNarcoticDrug)))

def NIIncidentWeaponSeizureCompliant
    (f : NIIncidentWeaponSeizureFacts) : Prop :=
  ((f.searchWithoutWarrant ∨ f.seizureWithoutWarrant) →
    (NIWeaponSeizurePowerAvailable f ∧
      f.seizureForFirearmsControlAct102Purposes)) ∧
  (f.seizureWithoutWarrant → f.armOrAmmunitionSeized) ∧
  (f.firearmSeized →
    (f.armOrAmmunitionSeized ∧ f.firearmLicenceChecked ∧
      (f.firearmUnlicensed → f.relevantChargeRecorded)))

theorem ni_topic10_3c_multiple_respondents_all_arrested
    (f : NIArrestAtSceneFacts)
    (h : NIArrestAtSceneCompliant f)
    (hMandatory : NIParagraph10_3cMandatoryArrestRequired f)
    (hMultiple : f.moreThanOneRespondentSuspected) :
    f.allSuspectedRespondentsArrested :=
  h.2.2.2 hMandatory |>.2 hMultiple

theorem ni_topic10_4_search_or_seizure_requires_reason_to_believe
    (f : NIIncidentWeaponSeizureFacts)
    (h : NIIncidentWeaponSeizureCompliant f)
    (hSearchOrSeizure : f.searchWithoutWarrant ∨ f.seizureWithoutWarrant) :
    NIWeaponSeizurePowerAvailable f :=
  (h.1 hSearchOrSeizure).1

/-- Topics 11–14: assistance includes docket registration where a charge is
laid, shelter and medical assistance/arrangements, and Form 1 provision and
explanation in the complainant's chosen language where reasonably possible. -/
structure NIAssistanceFacts where
  shelterAssistanceOrArrangements : Prop
  medicalTreatmentAssistanceOrArrangements : Prop
  complainantAskedAboutMedicalTreatment : Prop
  form1Provided : Prop
  form1ExplainedInChosenLanguageWhereReasonablyPossible : Prop
  interpretationOrReasonableLanguageStepsTaken : Prop

def NIAssistanceCompliant (f : NIAssistanceFacts) : Prop :=
  f.shelterAssistanceOrArrangements ∧
    f.complainantAskedAboutMedicalTreatment ∧
    f.medicalTreatmentAssistanceOrArrangements ∧
    f.form1Provided ∧
    f.form1ExplainedInChosenLanguageWhereReasonablyPossible ∧
    f.interpretationOrReasonableLanguageStepsTaken


/-! ## Topic 14 — Form 1 language, explanation and acknowledgement -/

inductive NIForm1LanguageRoute
  | officialLanguageMemberSpeaks
  | officialLanguageInterpreterAvailable
  | officialLanguageInterpreterFoundAfterSearch
  | officialLanguageNoInterpreterFound
  | nonOfficialLanguageMemberCommunicates
  | nonOfficialLanguageCommunicatorAvailable
  | nonOfficialLanguageCommunicatorFoundAfterSearch
  | nonOfficialLanguageNoCommunicatorFound
  deriving DecidableEq, Repr

/-- Topic 14(3)–(4): the complainant's language is ascertained; official
languages use the prescribed translation and an available speaker or
reasonable search, while a non-official language uses direct communication
or an available/located communicator. -/
structure NIForm1LanguageFacts where
  form1ReasonablyPossibleToProvide : Prop
  form1HandedToComplainant : Prop
  complainantLanguageAscertained : Prop
  memberCanExplainOfficialLanguage : Prop
  interpreterAvailable : Prop
  memberCanCommunicateNonOfficialLanguage : Prop
  communicatorAvailable : Prop
  route : NIForm1LanguageRoute
  officialLanguageTranslationUsed : Prop
  form1HandedInChosenOfficialLanguage : Prop
  contentsExplainedByMember : Prop
  interpreterRequestedToExplain : Prop
  interpreterExplainedContents : Prop
  reasonableStepsToFindInterpreter : Prop
  interpreterFound : Prop
  contentsConveyedByMemberInNonOfficialLanguage : Prop
  communicatorRequestedToConvey : Prop
  communicatorConveyedContents : Prop
  reasonableStepsToFindCommunicator : Prop
  communicatorFound : Prop

def NIForm1LanguageRouteCompliant (f : NIForm1LanguageFacts) : Prop :=
  match f.route with
  | .officialLanguageMemberSpeaks =>
      f.memberCanExplainOfficialLanguage ∧
        f.officialLanguageTranslationUsed ∧
        f.form1HandedInChosenOfficialLanguage ∧
        f.contentsExplainedByMember
  | .officialLanguageInterpreterAvailable =>
      ¬ f.memberCanExplainOfficialLanguage ∧ f.interpreterAvailable ∧
        f.officialLanguageTranslationUsed ∧
        f.interpreterRequestedToExplain ∧ f.interpreterExplainedContents
  | .officialLanguageInterpreterFoundAfterSearch =>
      ¬ f.memberCanExplainOfficialLanguage ∧
        f.officialLanguageTranslationUsed ∧
        f.reasonableStepsToFindInterpreter ∧ f.interpreterFound ∧
        f.interpreterRequestedToExplain ∧ f.interpreterExplainedContents
  | .officialLanguageNoInterpreterFound =>
      ¬ f.memberCanExplainOfficialLanguage ∧
        f.officialLanguageTranslationUsed ∧
        f.reasonableStepsToFindInterpreter ∧ ¬ f.interpreterFound
  | .nonOfficialLanguageMemberCommunicates =>
      f.memberCanCommunicateNonOfficialLanguage ∧
        f.contentsConveyedByMemberInNonOfficialLanguage
  | .nonOfficialLanguageCommunicatorAvailable =>
      ¬ f.memberCanCommunicateNonOfficialLanguage ∧
        f.communicatorAvailable ∧ f.communicatorRequestedToConvey ∧ f.communicatorConveyedContents
  | .nonOfficialLanguageCommunicatorFoundAfterSearch =>
      ¬ f.memberCanCommunicateNonOfficialLanguage ∧
        f.reasonableStepsToFindCommunicator ∧ f.communicatorFound ∧
        f.communicatorRequestedToConvey ∧ f.communicatorConveyedContents
  | .nonOfficialLanguageNoCommunicatorFound =>
      ¬ f.memberCanCommunicateNonOfficialLanguage ∧
        f.reasonableStepsToFindCommunicator ∧ ¬ f.communicatorFound

def NIForm1LanguageCompliant (f : NIForm1LanguageFacts) : Prop :=
  f.form1ReasonablyPossibleToProvide →
    (f.form1HandedToComplainant ∧
      f.complainantLanguageAscertained ∧ NIForm1LanguageRouteCompliant f)

/-- Topic 14(4)(c)–(6): reasonable steps to find language assistance are
recorded in the Occurrence Book at a CSC (with CAS number where a docket is
opened) or in SAPS 206 elsewhere. The complainant is asked to sign; where
unable/refusing, a witnessing third person is asked to certify. The same
procedure applies to a person acting on the complainant's behalf. -/
inductive NIForm1RecordingPlace
  | communityServiceCentre
  | otherLocation
  deriving DecidableEq, Repr

structure NIForm1AcknowledgementFacts where
  recordingPlace : NIForm1RecordingPlace
  caseDocketOpened : Prop
  languageSearchStepsTaken : Prop
  recordedInOccurrenceBook : Prop
  occurrenceBookIncludesCASNumber : Prop
  recordedInPocketBook : Prop
  complainantAskedToSign : Prop
  complainantSigned : Prop
  complainantRefusedOrUnableToSign : Prop
  thirdPersonWitnessedExplanation : Prop
  thirdPersonAskedToSign : Prop
  thirdPersonSigned : Prop
  personActingOnBehalf : Prop
  sameProcedureAppliedToRepresentative : Prop

def NIForm1AcknowledgementCompliant
    (f : NIForm1AcknowledgementFacts) : Prop :=
  (f.languageSearchStepsTaken →
    (match f.recordingPlace with
      | .communityServiceCentre =>
          f.recordedInOccurrenceBook ∧
            (f.caseDocketOpened → f.occurrenceBookIncludesCASNumber)
      | .otherLocation => f.recordedInPocketBook)) ∧
  (f.languageSearchStepsTaken →
    (f.complainantAskedToSign ∧
      (f.complainantRefusedOrUnableToSign →
        (f.thirdPersonWitnessedExplanation ∧
          f.thirdPersonAskedToSign ∧ f.thirdPersonSigned)))) ∧
  (f.personActingOnBehalf → f.sameProcedureAppliedToRepresentative)

def NIForm1ProcedureCompliant
    (language : NIForm1LanguageFacts)
    (acknowledgement : NIForm1AcknowledgementFacts) : Prop :=
  NIForm1LanguageCompliant language ∧
    NIForm1AcknowledgementCompliant acknowledgement

/-- Topic 15(1): safety-monitoring notices are served within 24 hours; after
service the complainant is contacted, observations are recorded, and the
expiry report is submitted within 48 hours. -/
structure NISafetyMonitoringExecutionFacts where
  noticeReceivedForService : Prop
  noticeServedWithin24Hours : Prop
  complainantContactedImmediatelyAfterRespondentService : Prop
  visitsOrContactsConductedAsDirected : Prop
  observationsAndConversationsRecorded : Prop
  expiryReportCompleted : Prop
  expiryReportSubmittedWithin48Hours : Prop

def NISafetyMonitoringExecutionCompliant
    (f : NISafetyMonitoringExecutionFacts) : Prop :=
  f.noticeReceivedForService →
    (f.noticeServedWithin24Hours ∧
      f.complainantContactedImmediatelyAfterRespondentService ∧
      f.visitsOrContactsConductedAsDirected ∧
      f.observationsAndConversationsRecorded ∧
      f.expiryReportCompleted ∧ f.expiryReportSubmittedWithin48Hours)


/-- Topic 15(1)(a)–(d): court-directed monitoring assignment, initial
danger contact, respondent service/explanation, failure-to-serve assistance,
timed returns and action records. The court's selected contact/visit modes
remain conditional rather than being imposed as universal visits. -/
structure NISafetyMonitoringAssignmentFacts where
  noticeReceivedByStationCommander : Prop
  memberAssignedImmediately : Prop
  monitoringPeriodSpecified : Prop
  regularElectronicContactOrdered : Prop
  contactIntervalsFollowed : Prop
  regularJointResidenceVisitsOrdered : Prop
  visitsAndPrivateCommunicationFollowed : Prop
  memberContactsComplainantAsSoonAsPossible : Prop
  initialContactDetailsRecorded : Prop
  complainantIndicatesDanger : Prop
  memberRespondsOrDispatchesImmediately : Prop
  anyPersonInDangerAtScene : Prop
  paragraph10_3ActionTaken : Prop
  respondentServed : Prop
  respondentServedWithin24Hours : Prop
  respondentCopyExcludesAnnexure : Prop
  serviceByHandOrElectronically : Prop
  explanationModeAppropriate : Prop
  respondentInformedOfContactAndVisitAuthority : Prop
  respondentInformedOfEntryAndMinimumForceAuthority : Prop
  respondentInformedOfRecordingAndActionDuties : Prop
  respondentInformedOfCourtReportingDuty : Prop
  complainantContactedImmediatelyAfterService : Prop
  unableToServeWithin24Hours : Prop
  complainantContactedForWhereaboutsAssistance : Prop
  whereaboutsResponseRecordedInPocketBook : Prop
  complainantContactedInPersonForWhereabouts : Prop
  complainantAskedToSignWhereaboutsEntry : Prop
  unableDespiteComplainantAssistance : Prop
  nonServiceReturnFiledWithin12HoursOfInability : Prop
  nonServiceReasonsRecorded : Prop
  locatingStepsAndOutcomeRecorded : Prop
  serviceReturnFiledWithin12Hours : Prop
  actionsRecordedInPocketBookOrOccurrenceBook : Prop
  complainantPresentDuringAssistance : Prop
  complainantAskedToSignActionEntry : Prop

def NISafetyMonitoringAssignmentCompliant
    (f : NISafetyMonitoringAssignmentFacts) : Prop :=
  f.noticeReceivedByStationCommander →
    (f.memberAssignedImmediately ∧
      f.monitoringPeriodSpecified ∧
      (f.regularElectronicContactOrdered → f.contactIntervalsFollowed) ∧
      (f.regularJointResidenceVisitsOrdered →
        f.visitsAndPrivateCommunicationFollowed) ∧
      f.memberContactsComplainantAsSoonAsPossible ∧
      f.initialContactDetailsRecorded ∧
      (f.complainantIndicatesDanger →
        (f.memberRespondsOrDispatchesImmediately ∧
          (f.anyPersonInDangerAtScene → f.paragraph10_3ActionTaken))) ∧
      (f.respondentServed →
        (f.respondentServedWithin24Hours ∧
          f.respondentCopyExcludesAnnexure ∧
          f.serviceByHandOrElectronically ∧
          f.explanationModeAppropriate ∧
          f.respondentInformedOfContactAndVisitAuthority ∧
          f.respondentInformedOfEntryAndMinimumForceAuthority ∧
          f.respondentInformedOfRecordingAndActionDuties ∧
          f.respondentInformedOfCourtReportingDuty ∧
          f.complainantContactedImmediatelyAfterService ∧
          f.serviceReturnFiledWithin12Hours)) ∧
      (f.unableToServeWithin24Hours →
        (f.complainantContactedForWhereaboutsAssistance ∧
          f.whereaboutsResponseRecordedInPocketBook ∧
          (f.complainantContactedInPersonForWhereabouts →
            f.complainantAskedToSignWhereaboutsEntry))) ∧
      (f.unableDespiteComplainantAssistance →
        (f.nonServiceReturnFiledWithin12HoursOfInability ∧
          f.nonServiceReasonsRecorded ∧
          f.locatingStepsAndOutcomeRecorded)) ∧
      (f.actionsRecordedInPocketBookOrOccurrenceBook ∧
        (f.complainantPresentDuringAssistance →
          f.complainantAskedToSignActionEntry)))

/-- Topic 15(1)(f)–(h): every interaction asks about harm to the complainant
or related person, property damage and affected animals; responses and
date/time are recorded. Required medical/shelter/charge referrals follow
the relevant topic. Email contacts are entered in the Occurrence Book;
visits are entered in SAPS 206 and the complainant is asked to sign. -/
structure NISafetyMonitoringInteractionFacts where
  interactionOccurred : Prop
  harmOrThreatToComplainantOrRelatedPersonEnquired : Prop
  propertyDamageOrThreatEnquired : Prop
  animalHarmOrThreatEnquired : Prop
  responsesRecorded : Prop
  interactionDateAndTimeRecorded : Prop
  medicalAssistanceRequired : Prop
  paragraph13MedicalProcedureFollowed : Prop
  shelterReferralRequired : Prop
  paragraph12ShelterProcedureFollowed : Prop
  respondentConductConstitutesOffence : Prop
  complainantAdvisedOfRightToCriminalComplaint : Prop
  contactByEmail : Prop
  occurrenceBookEntryMade : Prop
  visitToJointResidence : Prop
  pocketBookEntryMade : Prop
  observationsAndComplainantCommunicationRecorded : Prop
  complainantAskedToSignAfterVisit : Prop

def NISafetyMonitoringInteractionCompliant
    (f : NISafetyMonitoringInteractionFacts) : Prop :=
  f.interactionOccurred →
    (f.harmOrThreatToComplainantOrRelatedPersonEnquired ∧
      f.propertyDamageOrThreatEnquired ∧
      f.animalHarmOrThreatEnquired ∧
      f.responsesRecorded ∧ f.interactionDateAndTimeRecorded ∧
      (f.medicalAssistanceRequired → f.paragraph13MedicalProcedureFollowed) ∧
      (f.shelterReferralRequired → f.paragraph12ShelterProcedureFollowed) ∧
      (f.respondentConductConstitutesOffence →
        f.complainantAdvisedOfRightToCriminalComplaint) ∧
      (f.contactByEmail → f.occurrenceBookEntryMade) ∧
      (f.visitToJointResidence →
        (f.pocketBookEntryMade ∧
          f.observationsAndComplainantCommunicationRecorded ∧
          f.complainantAskedToSignAfterVisit)))

/-- Topic 15(1)(i)–(j): the single Form 11 expiry report is submitted within
48 hours; a separate monthly file under reference 39/4/2/3 holds all notices
received during that month and proof that the clerk received the report. -/
structure NISafetyMonitoringFileControlFacts where
  monitoringPeriodExpired : Prop
  singleForm11Completed : Prop
  form11SubmittedWithin48Hours : Prop
  monthlySeparateFileOpened : Prop
  monthlyFileReferenceCorrect : Prop
  allMonthlyNoticesFiled : Prop
  proofOfClerkReceiptFiled : Prop

def NISafetyMonitoringFileControlCompliant
    (f : NISafetyMonitoringFileControlFacts) : Prop :=
  f.monitoringPeriodExpired →
    (f.singleForm11Completed ∧ f.form11SubmittedWithin48Hours ∧
      f.monthlySeparateFileOpened ∧ f.monthlyFileReferenceCorrect ∧
      f.allMonthlyNoticesFiled ∧ f.proofOfClerkReceiptFiled)

/-- Topic 15(2): where a firearm is seized under the Firearms Control Act
power, the member checks its licence and records the relevant charge if
unlicensed. -/
structure NISeizedFirearmFacts where
  firearmSeized : Prop
  licenceChecked : Prop
  firearmUnlicensed : Prop
  relevantChargeRecorded : Prop

def NISeizedFirearmCompliant (f : NISeizedFirearmFacts) : Prop :=
  f.firearmSeized →
    (f.licenceChecked ∧
      (f.firearmUnlicensed → f.relevantChargeRecorded))


/-- Topic 15(2)'s category wording is preserved verbatim. In particular,
the source text says "initiation firearm"; it is not silently normalised to
the FCA term "imitation firearm". The textual discrepancy is tracked
separately pending authoritative clarification. -/
inductive NIParagraph15_2WeaponCategory
  | airgun
  | ammunition
  | initiationFirearmAsPrinted
  | muzzleLoadingFirearm
  | handgun
  | otherWeapon
  deriving DecidableEq, Repr

def NIParagraph15_2RequiresFCA102or103
    (category : NIParagraph15_2WeaponCategory) : Prop :=
  category = .airgun ∨ category = .ammunition ∨
    category = .initiationFirearmAsPrinted ∨
    category = .muzzleLoadingFirearm ∨ category = .handgun

/-- Topic 15(2): court-ordered weapon seizure, station custody, SAPS 13
tagging, court-controlled retention/return/disposal, exhibit procedures,
and the post-final-order firearm-fitness inquiry. -/
structure NICourtOrderedWeaponSeizureFacts where
  courtOrdersSeizure : Prop
  weaponInRespondentPossessionOrControl : Prop
  weaponSeized : Prop
  weaponCategory : NIParagraph15_2WeaponCategory
  handedInAtPoliceStation : Prop
  SAPS13TagAttached : Prop
  retainedForCourtDeterminedPeriod : Prop
  FCASection102Or103ProcedureFollowed : Prop
  NationalInstruction8Of2017ProcedureFollowed : Prop
  StandingOrderGeneral336Followed : Prop
  weaponDisposedOf : Prop
  disposalAuthorisedByCourtOrder : Prop
  weaponReturned : Prop
  courtOrderAuthorisesReturn : Prop
  respondentIsWeaponOwner : Prop
  returnedToRespondent : Prop
  returnedToOwner : Prop
  returnConditionsSetByCourt : Prop
  finalProtectionOrderIssued : Prop
  clerkNotifiedStationCommanderAndDivisionalCommissioner : Prop
  stationCommanderDeterminedFirearmAuthorisations : Prop
  stationCommanderInstitutedSection102FitnessInquiry : Prop
  fitnessDecisionCommunicatedToDivisionalCommissioner : Prop

def NICourtOrderedWeaponSeizureCompliant
    (f : NICourtOrderedWeaponSeizureFacts) : Prop :=
  ((f.courtOrdersSeizure ∧ f.weaponInRespondentPossessionOrControl) →
    f.weaponSeized) ∧
  (f.weaponSeized →
    (f.handedInAtPoliceStation ∧ f.SAPS13TagAttached ∧
      f.retainedForCourtDeterminedPeriod ∧
      (NIParagraph15_2RequiresFCA102or103 f.weaponCategory →
        f.FCASection102Or103ProcedureFollowed) ∧
      f.NationalInstruction8Of2017ProcedureFollowed ∧
      f.StandingOrderGeneral336Followed ∧
      (f.weaponDisposedOf → f.disposalAuthorisedByCourtOrder))) ∧
  (f.weaponReturned →
    (f.weaponSeized ∧ f.courtOrderAuthorisesReturn ∧
      f.returnConditionsSetByCourt ∧
      (f.respondentIsWeaponOwner → f.returnedToRespondent) ∧
      (¬ f.respondentIsWeaponOwner → f.returnedToOwner))) ∧
  (f.finalProtectionOrderIssued →
    (f.clerkNotifiedStationCommanderAndDivisionalCommissioner ∧
      f.stationCommanderDeterminedFirearmAuthorisations ∧
      f.stationCommanderInstitutedSection102FitnessInquiry ∧
      f.fitnessDecisionCommunicatedToDivisionalCommissioner))

/-- Topic 15(3): the breach response uses the four statutory factors. If
the respondent is so intoxicated that a notice cannot be handed over, the
instruction requires arrest rather than the notice fallback. -/
structure NIBreachResponseFacts where
  riskToSafetyHealthWellbeingOrPropertyConsidered : Prop
  seriousnessOfAllegedBreachConsidered : Prop
  timeSinceAllegedBreachConsidered : Prop
  priorHarmInDomesticRelationshipConsidered : Prop
  respondentTooIntoxicatedToReceiveNotice : Prop
  respondentArrested : Prop
  noticeFallbackUsed : Prop

def NIBreachResponseCompliant (f : NIBreachResponseFacts) : Prop :=
  f.riskToSafetyHealthWellbeingOrPropertyConsidered ∧
    f.seriousnessOfAllegedBreachConsidered ∧
    f.timeSinceAllegedBreachConsidered ∧
    f.priorHarmInDomesticRelationshipConsidered ∧
    (f.respondentTooIntoxicatedToReceiveNotice →
      (f.respondentArrested ∧ ¬ f.noticeFallbackUsed))

/-- Topic 15(4): electronic service requires delivery evidence attached to
the return of service; inability to effect personal service after reasonable
steps requires a return of non-service and Pocket Book record. -/
structure NIDocumentServiceFacts where
  electronicServiceUsed : Prop
  deliveryReportOrScreenshotObtained : Prop
  proofAttachedToReturnOfService : Prop
  proofFiledWithReturnOfService : Prop
  unableToServeAfterReasonableSteps : Prop
  returnOfNonServiceFiledWithClerk : Prop
  locatingStepsRecordedInPocketBook : Prop

def NIDocumentServiceCompliant (f : NIDocumentServiceFacts) : Prop :=
  (f.electronicServiceUsed →
    (f.deliveryReportOrScreenshotObtained ∧
      f.proofAttachedToReturnOfService ∧ f.proofFiledWithReturnOfService)) ∧
  (f.unableToServeAfterReasonableSteps →
    (f.returnOfNonServiceFiledWithClerk ∧
      f.locatingStepsRecordedInPocketBook))

/-- Topic 15(3)(a)–(f): warrant-and-affidavit receipt, electronic
uncertified documents, the member's harm-suspicion arrest duty, the Form 36
fallback, docket/court timing and advice about a simultaneous criminal
charge are modelled as separate routes. -/
structure NIWarrantBreachExecutionFacts where
  complainantHandsWarrantAndAffidavitToMember : Prop
  documentsInElectronicForm : Prop
  certificationRequired : Prop
  memberSuspicionAssessment : ReasonableSuspicionAssessment
  harmAssessment : NIBreachResponseFacts
  respondentArrestedImmediatelyOnWarrant : Prop
  memberConsidersGroundsInsufficientForArrest : Prop
  form36NoticeHandedImmediately : Prop
  firstCourtDayInsertedAsAppearanceDate : Prop
  form36CertificateCompleted : Prop
  contraventionDocketOpened : Prop
  duplicateOriginalNoticeIncludedInDocket : Prop
  docketTakenToCourtOnFirstCourtDay : Prop
  complainantInformedOfRightToLaySimultaneousCharge : Prop
  complainantToldHowToLayCharge : Prop
  simultaneousChargeApplicable : Prop

def NIWarrantBreachExecutionCompliant
    (f : NIWarrantBreachExecutionFacts) : Prop :=
  f.complainantHandsWarrantAndAffidavitToMember ∧
  (f.documentsInElectronicForm → ¬ f.certificationRequired) ∧
  NIBreachResponseCompliant f.harmAssessment ∧
  (f.memberSuspicionAssessment.SAPSMemberDetermined →
    (f.respondentArrestedImmediatelyOnWarrant ∧
      f.harmAssessment.respondentArrested ∧
      ¬ f.harmAssessment.noticeFallbackUsed)) ∧
  (f.memberConsidersGroundsInsufficientForArrest →
    (f.harmAssessment.respondentTooIntoxicatedToReceiveNotice →
      f.respondentArrestedImmediatelyOnWarrant)) ∧
  (f.memberConsidersGroundsInsufficientForArrest →
    (¬ f.harmAssessment.respondentTooIntoxicatedToReceiveNotice →
      (f.form36NoticeHandedImmediately ∧
       f.harmAssessment.noticeFallbackUsed ∧
       f.firstCourtDayInsertedAsAppearanceDate ∧
       f.form36CertificateCompleted ∧
       f.contraventionDocketOpened ∧
       f.duplicateOriginalNoticeIncludedInDocket ∧
       f.docketTakenToCourtOnFirstCourtDay))) ∧
  (f.simultaneousChargeApplicable →
    (f.complainantInformedOfRightToLaySimultaneousCharge ∧
      f.complainantToldHowToLayCharge))

/-- Topic 15(4): the interim/final and shared/non-shared residence routes
have different personal-service, document, and deadline requirements. -/
structure NIProtectionOrderServiceFacts where
  courtOrderedMemberToServe : Prop
  complainantAndRespondentShareResidence : Prop
  interimProtectionOrderToServe : Prop
  finalProtectionOrderToServe : Prop
  servedPersonallyOnRespondent : Prop
  servedByHandOrElectronicallyOnRespondent : Prop
  interimApplicationAffidavitAndEvidenceIncluded : Prop
  serviceAsSoonAsPossible : Prop
  serviceAsSoonAsReasonablyPossible : Prop
  interimServedWithin24Hours : Prop
  finalServedWithin48Hours : Prop
  serviceOrAttemptOccurred : Prop
  form40ReturnCompleted : Prop
  form40FiledWithClerkWithin24Hours : Prop
  complainantCopyAndOriginalWarrantRequired : Prop
  complainantCopyAndWarrantServedByHand : Prop
  complainantCopyAndWarrantServedByHandOrElectronically : Prop
  electronicServiceUsed : Prop
  deliveryReportOrScreenshotObtained : Prop
  electronicProofAttachedToReturn : Prop
  electronicProofFiledWithReturn : Prop
  unableToServeByHandAfterReasonableSteps : Prop
  returnOfNonServiceFiledWithClerk : Prop
  locatingStepsRecordedInPocketBook : Prop
  SAPS5DiaryCopyAttached : Prop
  serviceStepsRecordedInSAPS5 : Prop
  SAPS5Inspected : Prop
  PocketBookEntryMade : Prop
  OccurrenceBookEntryMade : Prop

def NIProtectionOrderServiceCompliant
    (f : NIProtectionOrderServiceFacts) : Prop :=
  (f.courtOrderedMemberToServe →
    ((f.complainantAndRespondentShareResidence →
      ((f.interimProtectionOrderToServe →
        (f.servedPersonallyOnRespondent ∧
         f.interimApplicationAffidavitAndEvidenceIncluded ∧
         f.serviceAsSoonAsPossible ∧ f.interimServedWithin24Hours)) ∧
       (f.finalProtectionOrderToServe →
        (f.servedPersonallyOnRespondent ∧
         f.serviceAsSoonAsReasonablyPossible ∧ f.finalServedWithin48Hours)))) ∧
     ((¬ f.complainantAndRespondentShareResidence) →
      ((f.interimProtectionOrderToServe →
        (f.servedByHandOrElectronicallyOnRespondent ∧
         f.interimApplicationAffidavitAndEvidenceIncluded ∧
         f.serviceAsSoonAsPossible ∧ f.interimServedWithin24Hours)) ∧
       (f.finalProtectionOrderToServe →
        (f.servedByHandOrElectronicallyOnRespondent ∧
         f.serviceAsSoonAsReasonablyPossible ∧ f.finalServedWithin48Hours)))))) ∧
  (f.serviceOrAttemptOccurred →
    (f.form40ReturnCompleted ∧ f.form40FiledWithClerkWithin24Hours)) ∧
  (f.complainantCopyAndOriginalWarrantRequired →
    ((f.complainantAndRespondentShareResidence →
        f.complainantCopyAndWarrantServedByHand) ∧
      (¬ f.complainantAndRespondentShareResidence →
        f.complainantCopyAndWarrantServedByHandOrElectronically))) ∧
  (f.electronicServiceUsed →
    (f.deliveryReportOrScreenshotObtained ∧
      f.electronicProofAttachedToReturn ∧ f.electronicProofFiledWithReturn)) ∧
  (f.unableToServeByHandAfterReasonableSteps →
    (f.returnOfNonServiceFiledWithClerk ∧
      f.locatingStepsRecordedInPocketBook)) ∧
  (f.courtOrderedMemberToServe →
    (f.SAPS5DiaryCopyAttached ∧ f.serviceStepsRecordedInSAPS5 ∧
      f.SAPS5Inspected ∧ f.PocketBookEntryMade ∧ f.OccurrenceBookEntryMade))

/-- Topic 16(3)–(4): a member's response to an incident is documented
on SAPS 508(a) regardless of whether an offence occurred. Where the member
attends the scene and neither charge nor arrest follows, reasons are recorded
in both the Pocket Book and Occurrence Book. -/
structure NIIncidentRecordFacts where
  memberAttendedToIncident : Prop
  incidentRecordedOnSAPS508a : Prop
  recordedRegardlessOfCriminalOffence : Prop
  memberAttendedScene : Prop
  noChargesLaid : Prop
  noArrestsMade : Prop
  reasonsForNoChargeOrArrestRecordedInPocketBook : Prop
  reasonsForNoChargeOrArrestRecordedInOccurrenceBook : Prop

def NIIncidentRecordCompliant (f : NIIncidentRecordFacts) : Prop :=
  (f.memberAttendedToIncident →
    (f.incidentRecordedOnSAPS508a ∧
      f.recordedRegardlessOfCriminalOffence)) ∧
  (f.memberAttendedScene ∧ f.noChargesLaid ∧ f.noArrestsMade →
    (f.reasonsForNoChargeOrArrestRecordedInPocketBook ∧
      f.reasonsForNoChargeOrArrestRecordedInOccurrenceBook))

/-- Topic 16(1) and 16(8): the register trigger is not conflated with the
SAPS 508(a) response record. Each event type has its own entry and completeness
condition; attended complainants and reported contraventions create fresh
entries even if a prior entry exists. -/
structure NIDomesticViolenceRegisterFacts where
  incidentReportedToPoliceStation : Prop
  stationCommanderEnsuresAccurateRegister : Prop
  reportedIncidentEnteredInSAPS508b : Prop
  complainantAttendedTo : Prop
  SAPS508aCompleted : Prop
  attendedIncidentEnteredInSAPS508b : Prop
  attendedEntryAllColumnsCompleted : Prop
  protectionOrderReceivedAtStation : Prop
  newEntryForProtectionOrder : Prop
  protectionOrderEntryAllColumnsCompleted : Prop
  contraventionReported : Prop
  newEntryForContravention : Prop
  contraventionEntryAllColumnsCompleted : Prop

def NIDomesticViolenceRegisterCompliant
    (f : NIDomesticViolenceRegisterFacts) : Prop :=
  (f.incidentReportedToPoliceStation →
    (f.stationCommanderEnsuresAccurateRegister ∧
      f.reportedIncidentEnteredInSAPS508b)) ∧
  (f.complainantAttendedTo →
    (f.SAPS508aCompleted ∧ f.attendedIncidentEnteredInSAPS508b ∧
      f.attendedEntryAllColumnsCompleted)) ∧
  (f.protectionOrderReceivedAtStation →
    (f.newEntryForProtectionOrder ∧
      f.protectionOrderEntryAllColumnsCompleted)) ∧
  (f.contraventionReported →
    (f.newEntryForContravention ∧
      f.contraventionEntryAllColumnsCompleted))

/-- Topic 16(2): a complainant who arrives to lay a charge arising from an
incident first reported to a municipal police service triggers a transfer
reconciliation. The municipal SAPS 508(a) copy is obtained, its source
register serial is entered in SAPS 508(b) Column 6 in red ink, and a CAS
docket is opened. -/
structure NIMunicipalPoliceIncidentTransferFacts where
  complainantArrivesToLayCharge : Prop
  chargeResultsFromDomesticViolenceIncident : Prop
  incidentFirstReportedToMunicipalPoliceService : Prop
  complainantHasMunicipalSAPS508aCopy : Prop
  memberRequestsCopyFromComplainant : Prop
  memberContactsMunicipalOfficeForCopy : Prop
  municipalSAPS508aCopyObtained : Prop
  redInkRegisterEntryMade : Prop
  municipalRegisterMonthlySerialRecordedInColumn6 : Prop
  docketOpenedAndRegisteredOnCAS : Prop

def NIMunicipalPoliceIncidentTransferCompliant
    (f : NIMunicipalPoliceIncidentTransferFacts) : Prop :=
  (f.complainantArrivesToLayCharge ∧
    f.chargeResultsFromDomesticViolenceIncident ∧
    f.incidentFirstReportedToMunicipalPoliceService →
      ((f.memberRequestsCopyFromComplainant ∧
          (¬ f.complainantHasMunicipalSAPS508aCopy →
            (f.memberContactsMunicipalOfficeForCopy ∧
              f.municipalSAPS508aCopyObtained))) ∧
        (f.complainantHasMunicipalSAPS508aCopy →
          f.municipalSAPS508aCopyObtained) ∧
        f.redInkRegisterEntryMade ∧
        f.municipalRegisterMonthlySerialRecordedInColumn6 ∧
        f.docketOpenedAndRegisteredOnCAS))

/-- Topic 16(5)–(7): clerk routing, process-register entry and monthly file
control are distinct from incident register entries. The external Record
Classification System and Standing Order (General) 307 remain referenced
dependencies rather than invented internal procedures. -/
structure NIProtectionOrderRecordControlFacts where
  certifiedProtectionOrderAndWarrantReceivedByClerk : Prop
  forwardedToCSCOfComplainantChoice : Prop
  protectionOrderOrMonitoringNoticeReceivedAtStation : Prop
  SAPS264ProcessRegisterEntryMade : Prop
  entryMadeBeforeFiling : Prop
  StandingOrderGeneral307ProcedureFollowed : Prop
  protectionOrderMonitoringNoticeAndWarrantCopyReceived : Prop
  separateFile39_4_3_1Opened : Prop
  fileCaseNumberAllocated : Prop
  fileAccessibleAfterHours : Prop
  RegistrationAndRecordControlProcedureFollowed : Prop

def NIProtectionOrderRecordControlCompliant
    (f : NIProtectionOrderRecordControlFacts) : Prop :=
  (f.certifiedProtectionOrderAndWarrantReceivedByClerk →
    f.forwardedToCSCOfComplainantChoice) ∧
  (f.protectionOrderOrMonitoringNoticeReceivedAtStation →
    (f.SAPS264ProcessRegisterEntryMade ∧ f.entryMadeBeforeFiling ∧
      f.StandingOrderGeneral307ProcedureFollowed)) ∧
  (f.protectionOrderMonitoringNoticeAndWarrantCopyReceived →
    (f.separateFile39_4_3_1Opened ∧ f.fileCaseNumberAllocated ∧
      f.fileAccessibleAfterHours ∧
      f.RegistrationAndRecordControlProcedureFollowed))

/-- Topic 16(9)–(10): inspection and disposal remain governed by the
existing SAPS inspection prescripts and approved disposal authorisation. -/
structure NIIncidentRecordGovernanceFacts where
  domesticViolenceRecordsExist : Prop
  recordsInspected : Prop
  inspectionPrescriptsFollowed : Prop
  recordsDisposed : Prop
  approvedDisposalAuthorisationFollowed : Prop

def NIIncidentRecordGovernanceCompliant
    (f : NIIncidentRecordGovernanceFacts) : Prop :=
  (f.domesticViolenceRecordsExist →
    (f.recordsInspected ∧ f.inspectionPrescriptsFollowed)) ∧
  (f.recordsDisposed → f.approvedDisposalAuthorisationFollowed)

/-- Topics 17–18: monthly misconduct returns follow the instruction's
third/seventh/tenth working-day chain; disciplinary outcomes are reported
within 48 hours after the commander becomes aware. -/
structure NIMisconductReportingFacts where
  monthlyStationReturnSubmittedByThirdWorkingDay : Prop
  districtConsolidatedReturnBySeventhWorkingDay : Prop
  provincialConsolidatedReturnByTenthWorkingDay : Prop
  disciplinaryOutcomeReportedWithin48HoursOfAwareness : Prop

def NIMisconductReportingCompliant (f : NIMisconductReportingFacts) : Prop :=
  f.monthlyStationReturnSubmittedByThirdWorkingDay ∧
    f.districtConsolidatedReturnBySeventhWorkingDay ∧
    f.provincialConsolidatedReturnByTenthWorkingDay ∧
    f.disciplinaryOutcomeReportedWithin48HoursOfAwareness


/-! ## Topic 19 — complete monthly incident return content and consolidation -/

/-- Topic 19(1)(f): the s 102 inquiry category records both the count
and the status of each inquiry. -/
structure NISection102InquiryMonthlyStatus where
  inquiryCount : Nat
  inquiryStatuses : List String

/-- Topic 19(1) enumerates fourteen station-level incident/reporting
categories. Options preserve the distinction between a reported zero and
an omitted category. -/
structure NIIncidentMonthlyReturnFacts where
  domesticViolenceIncidentsReported : Option Nat
  municipalPoliceReferrals : Option Nat
  membersTrainedInDomesticViolenceHandling : Option Nat
  docketsOpenedAndRegisteredOnCAS : Option Nat
  armsAndDangerousWeaponsSeizedAndKeptInSAPS13Store : Option Nat
  section102FitnessInquiriesAndStatus : Option NISection102InquiryMonthlyStatus
  section103UnfitDeclarations : Option Nat
  finalProtectionOrdersServed : Option Nat
  interimProtectionOrdersServed : Option Nat
  membersAllegedAsPerpetrators : Option Nat
  membersAllegedNonCompliance : Option Nat
  incidentsWithMemberAsComplainant : Option Nat
  membersKilledByDomesticRelationshipPartner : Option Nat
  membersSuspectedOfKillingDomesticRelationshipPartner : Option Nat
  stationReturnSubmittedBeforeThirdWorkingDay : Prop
  supportingDocumentsIncluded : Prop
  districtReturnConsolidatesAllStations : Prop
  districtReturnSubmittedBeforeSeventhWorkingDay : Prop
  provincialReturnConsolidatesAllAreas : Prop
  provincialReturnSubmittedBeforeTenthWorkingDay : Prop

def NIIncidentMonthlyReturnHasAllCategories
    (f : NIIncidentMonthlyReturnFacts) : Prop :=
  f.domesticViolenceIncidentsReported.isSome ∧
    f.municipalPoliceReferrals.isSome ∧
    f.membersTrainedInDomesticViolenceHandling.isSome ∧
    f.docketsOpenedAndRegisteredOnCAS.isSome ∧
    f.armsAndDangerousWeaponsSeizedAndKeptInSAPS13Store.isSome ∧
    (match f.section102FitnessInquiriesAndStatus with
      | some status => status.inquiryStatuses.length = status.inquiryCount
      | none => False) ∧
    f.section103UnfitDeclarations.isSome ∧
    f.finalProtectionOrdersServed.isSome ∧
    f.interimProtectionOrdersServed.isSome ∧
    f.membersAllegedAsPerpetrators.isSome ∧
    f.membersAllegedNonCompliance.isSome ∧
    f.incidentsWithMemberAsComplainant.isSome ∧
    f.membersKilledByDomesticRelationshipPartner.isSome ∧
    f.membersSuspectedOfKillingDomesticRelationshipPartner.isSome

def NIIncidentMonthlyReturnCompliant
    (f : NIIncidentMonthlyReturnFacts) : Prop :=
  NIIncidentMonthlyReturnHasAllCategories f ∧
    f.stationReturnSubmittedBeforeThirdWorkingDay ∧
    f.supportingDocumentsIncluded ∧
    f.districtReturnConsolidatesAllStations ∧
    f.districtReturnSubmittedBeforeSeventhWorkingDay ∧
    f.provincialReturnConsolidatesAllAreas ∧
    f.provincialReturnSubmittedBeforeTenthWorkingDay

/-- Topic 20: a member involved in an incident, whether complainant or
respondent, is treated as any other member of the public; an involved
respondent is recorded and reported to the member's commander. -/
structure NIMemberInvolvedIncidentFacts where
  memberIsPartyToIncident : Prop
  treatedAsAnyOtherMemberOfPublic : Prop
  memberAllegedRespondent : Prop
  pocketBookEntryMade : Prop
  reportedToCommander : Prop

def NIMemberInvolvedIncidentCompliant
    (f : NIMemberInvolvedIncidentFacts) : Prop :=
  f.memberIsPartyToIncident →
    (f.treatedAsAnyOtherMemberOfPublic ∧
      (f.memberAllegedRespondent →
        (f.pocketBookEntryMade ∧ f.reportedToCommander)))

/-! ## Topic 20 — incidents involving a SAPS member -/

/-- Topics 20(2)–(4): the attending member records and reports an alleged
member-respondent incident; the attending member's commander ensures SAPS
508(c) reaches the respondent member's commander within 48 hours; that
commander then circulates it to the four prescribed offices within 48 hours
of receipt. -/
structure NI508cMemberRespondentReportingFacts where
  anotherMemberAllegedRespondent : Prop
  attendingMemberPocketBookEntryMade : Prop
  attendingMemberReportedToCommander : Prop
  attendingMemberCommanderInformed : Prop
  SAPS508cCompleted : Prop
  SAPS508cForwardedToRespondentMemberCommander : Prop
  SAPS508cForwardedWithin48HoursOfBeingInformed : Prop
  respondentMemberCommanderReceived508c : Prop
  copiesForwardedWithin48HoursOfReceipt : Prop
  copyToProvincialHeadVisiblePolicing : Prop
  copyToProvincialHeadDisciplineManagement : Prop
  copyToProvincialHeadHealthAndWellness : Prop
  copyToRelevantDistrictCommissioner : Prop

def NI508cMemberRespondentReportingCompliant
    (f : NI508cMemberRespondentReportingFacts) : Prop :=
  (f.anotherMemberAllegedRespondent →
    (f.attendingMemberPocketBookEntryMade ∧
      f.attendingMemberReportedToCommander)) ∧
  (f.attendingMemberCommanderInformed →
    (f.SAPS508cCompleted ∧
      f.SAPS508cForwardedToRespondentMemberCommander ∧
      f.SAPS508cForwardedWithin48HoursOfBeingInformed)) ∧
  (f.respondentMemberCommanderReceived508c →
    (f.copiesForwardedWithin48HoursOfReceipt ∧
      f.copyToProvincialHeadVisiblePolicing ∧
      f.copyToProvincialHeadDisciplineManagement ∧
      f.copyToProvincialHeadHealthAndWellness ∧
      f.copyToRelevantDistrictCommissioner))

/-- Topic 20(5): a member subject to a protection order or domestic-violence
charge must report it to the commander. The commander considers placement,
firearm authorisation and records/reports the decision; statutory
disqualification bars issue of a firearm. -/
structure NIMemberRespondentFirearmControlFacts where
  protectionOrderIssuedAgainstMember : Prop
  domesticViolenceChargeLaidAgainstMember : Prop
  memberReportedToCommander : Prop
  copyOfOrderOrChargeDetailsProvided : Prop
  commanderConsideredPlacementAwayFromDVComplainants : Prop
  commanderInvestigatedOfficialFirearmAuthorisation : Prop
  decisionAndMotivationRecorded : Prop
  decisionReportedToDistrictCommissioner : Prop
  decisionReportedToProvincialCommissioner : Prop
  NI4Of2016FirearmPermitProcedureFollowed : Prop
  NI3Of2019FirearmFitnessProcedureFollowed : Prop
  memberDisqualifiedUnderFCASection9_2_d_to_pOr102Or103 : Prop
  firearmIssuedToMember : Prop

def NIMemberRespondentFirearmControlCompliant
    (f : NIMemberRespondentFirearmControlFacts) : Prop :=
  ((f.protectionOrderIssuedAgainstMember ∨
    f.domesticViolenceChargeLaidAgainstMember) →
      (f.memberReportedToCommander ∧
       f.copyOfOrderOrChargeDetailsProvided ∧
       f.commanderConsideredPlacementAwayFromDVComplainants ∧
       f.commanderInvestigatedOfficialFirearmAuthorisation ∧
       f.decisionAndMotivationRecorded ∧
       f.decisionReportedToDistrictCommissioner ∧
       f.decisionReportedToProvincialCommissioner ∧
       f.NI4Of2016FirearmPermitProcedureFollowed ∧
       f.NI3Of2019FirearmFitnessProcedureFollowed)) ∧
  (f.memberDisqualifiedUnderFCASection9_2_d_to_pOr102Or103 →
    ¬ f.firearmIssuedToMember)

/-- Topic 20(6): a sworn statement alleging unfitness, or the commander's
independent awareness of unfitness, triggers precautionary dispossession
of both official and private firearms pending the section 102 inquiry. -/
structure NICommanderPrecautionaryFirearmDispossessionFacts where
  swornStatementAllegesMemberUnfitUnderFCASection102_1 : Prop
  commanderOtherwiseAwareMemberUnfit : Prop
  officialFirearmTakenFromMember : Prop
  privateFirearmsTakenFromMember : Prop
  dispossessionPendingSection102Inquiry : Prop

def NICommanderPrecautionaryFirearmDispossessionCompliant
    (f : NICommanderPrecautionaryFirearmDispossessionFacts) : Prop :=
  ((f.swornStatementAllegesMemberUnfitUnderFCASection102_1 ∨
    f.commanderOtherwiseAwareMemberUnfit) →
      (f.officialFirearmTakenFromMember ∧
       f.privateFirearmsTakenFromMember ∧
       f.dispossessionPendingSection102Inquiry))

/-- Topic 20(7): where the complainant is a member, the attending member
completes SAPS 508(d) and sends it to the three prescribed offices. -/
structure NI508dMemberComplainantReportingFacts where
  complainantIsSAPSMember : Prop
  SAPS508dCompleted : Prop
  sentToProvincialHeadVisiblePolicing : Prop
  sentToProvincialHeadDisciplineManagement : Prop
  sentToRelevantDistrictCommissioner : Prop

def NI508dMemberComplainantReportingCompliant
    (f : NI508dMemberComplainantReportingFacts) : Prop :=
  f.complainantIsSAPSMember →
    (f.SAPS508dCompleted ∧
      f.sentToProvincialHeadVisiblePolicing ∧
      f.sentToProvincialHeadDisciplineManagement ∧
      f.sentToRelevantDistrictCommissioner)

/-- Topic 20(8)–(9): the complainant-member's commander identifies available
support services and encourages their use; SAPS 508(c)/(d) are confidential. -/
structure NIMemberComplainantSupportAndConfidentialityFacts where
  memberIsComplainant : Prop
  commanderInformedMemberOfAvailableSupportServices : Prop
  commanderEncouragedSupportServiceUse : Prop
  SAPS508cOr508dCompleted : Prop
  SAPS508cOr508dTreatedConfidentially : Prop

def NIMemberComplainantSupportAndConfidentialityCompliant
    (f : NIMemberComplainantSupportAndConfidentialityFacts) : Prop :=
  (f.memberIsComplainant →
    (f.commanderInformedMemberOfAvailableSupportServices ∧
      f.commanderEncouragedSupportServiceUse)) ∧
  (f.SAPS508cOr508dCompleted →
    f.SAPS508cOr508dTreatedConfidentially)

/-- Topic 21: implementation requires station-level dissemination and
member capability/training; these are operational conditions, not Act
commencement conditions. -/
structure NIImplementationFacts where
  instructionMadeAvailableToMembers : Prop
  stationCommanderEnsuresImplementation : Prop
  membersInformedOfResponsibilities : Prop

def NIImplementationCompliant (f : NIImplementationFacts) : Prop :=
  f.instructionMadeAvailableToMembers ∧
    f.stationCommanderEnsuresImplementation ∧
    f.membersInformedOfResponsibilities



/-! ## Topic 21 — provincial implementation oversight and Divisional Commissioner powers -/

/-- Topic 21(1): the Provincial Commissioner monitors compliance and,
where a member contravenes the Act or Instruction, ensures disciplinary
steps and criminal charges where applicable. -/
structure NIProvincialImplementationOversightFacts where
  provincialCommissionerMonitorsCompliance : Prop
  memberContraventionIdentified : Prop
  commanderInstitutedDisciplinarySteps : Prop
  criminalChargeApplicable : Prop
  criminalChargeInstituted : Prop

def NIProvincialImplementationOversightCompliant
    (f : NIProvincialImplementationOversightFacts) : Prop :=
  f.provincialCommissionerMonitorsCompliance ∧
    (f.memberContraventionIdentified →
      (f.commanderInstitutedDisciplinarySteps ∧
        (f.criminalChargeApplicable → f.criminalChargeInstituted)))

/-- Topic 21(2) confers permissive powers, not a duty to issue an SOP or
create a measure in every case. Any such SOP/monitoring/evaluation measure
must be an act of the Divisional Commissioner. -/
structure NIDivisionalCommissionerImplementationAuthorityFacts where
  SOPIssued : Prop
  SOPIssuedByDivisionalCommissioner : Prop
  SOPRelatesToAnAspectOfInstruction : Prop
  monitoringMeasuresDeveloped : Prop
  monitoringMeasuresDevelopedByDivisionalCommissioner : Prop
  evaluationMeasuresImplemented : Prop
  evaluationMeasuresImplementedByDivisionalCommissioner : Prop

def NIDivisionalCommissionerImplementationActionWithinAuthority
    (f : NIDivisionalCommissionerImplementationAuthorityFacts) : Prop :=
  (f.SOPIssued →
    (f.SOPIssuedByDivisionalCommissioner ∧
      f.SOPRelatesToAnAspectOfInstruction)) ∧
  (f.monitoringMeasuresDeveloped →
    f.monitoringMeasuresDevelopedByDivisionalCommissioner) ∧
  (f.evaluationMeasuresImplemented →
    f.evaluationMeasuresImplementedByDivisionalCommissioner)

/-- Topic 6 additional station-command implementation controls: periodic
directory maintenance, operational availability and member capability. -/
structure NIStationCommanderOperationalControls where
  supportDirectoryReviewedAtLeastEverySixMonths : Prop
  directoryCopiesAvailableInCSCAndPatrolVehicles : Prop
  localStationOrdersIssued : Prop
  radioControlRoomGivenRelevantContactDetails : Prop
  membersReceiveRegularDomesticViolenceTraining : Prop

def NIStationCommanderOperationalControlsCompliant
    (f : NIStationCommanderOperationalControls) : Prop :=
  f.supportDirectoryReviewedAtLeastEverySixMonths ∧
  f.directoryCopiesAvailableInCSCAndPatrolVehicles ∧
  f.localStationOrdersIssued ∧
  f.radioControlRoomGivenRelevantContactDetails ∧
  f.membersReceiveRegularDomesticViolenceTraining

/-- Topic 8(4)–(5)(a): reports may be submitted by hand or electronically
to a social worker or a police official. The closed sum type makes any
other channel/destination combination unrepresentable. -/
inductive NIReportingSubmissionRoute
  | handToSocialWorker
  | handToPoliceOfficial
  | electronicallyToSocialWorker
  | electronicallyToPoliceOfficial
  deriving DecidableEq, Repr

def NIReportingSubmissionRoutes : List NIReportingSubmissionRoute :=
  [ NIReportingSubmissionRoute.handToSocialWorker,
    NIReportingSubmissionRoute.handToPoliceOfficial,
    NIReportingSubmissionRoute.electronicallyToSocialWorker,
    NIReportingSubmissionRoute.electronicallyToPoliceOfficial ]

theorem ni_reporting_submission_routes_complete :
    NIReportingSubmissionRoutes.length = 4 := by decide

/-- Topic 8(4): the National Instruction's Form 2 functionary route is
cross-linked to the Act's section 2A model. The statutory trigger and
submission requirements remain defined once in Reporting.lean; this wrapper
adds the Instruction's prescribed Form 2 requirement. -/
structure NISection2AForm2ImplementationFacts where
  statutoryReport : Section2AReportFacts
  Form2Completed : Prop
  submissionRoute : NIReportingSubmissionRoute

/-- Every Form 2 implementation record is constrained to one of the
four hand/electronic and social-worker/police-official routes. -/
theorem ni_form2_route_is_permitted
    (f : NISection2AForm2ImplementationFacts) :
    f.submissionRoute ∈ NIReportingSubmissionRoutes := by
  cases f.submissionRoute <;> simp [NIReportingSubmissionRoutes]

def NISection2AForm2ImplementationCompliant
    (f : NISection2AForm2ImplementationFacts) : Prop :=
  Section2ACompliant f.statutoryReport ∧ f.Form2Completed

/-- Topic 8(5): the adult Form 3 route reuses the Act's section 2B model,
adds the prescribed affidavit and keeps the reporter's identity confidential. -/
structure NISection2BForm3ImplementationFacts where
  statutoryReport : Section2BReportFacts
  Form3AffidavitCompleted : Prop
  submissionRoute : NIReportingSubmissionRoute
  adultReporterIdentityKeptConfidential : Prop

/-- The Form 3 affidavit uses the same four permitted transmission
routes; no alternative destination or channel is representable. -/
theorem ni_form3_route_is_permitted
    (f : NISection2BForm3ImplementationFacts) :
    f.submissionRoute ∈ NIReportingSubmissionRoutes := by
  cases f.submissionRoute <;> simp [NIReportingSubmissionRoutes]

def NISection2BForm3ImplementationCompliant
    (f : NISection2BForm3ImplementationFacts) : Prop :=
  Section2BCompliant f.statutoryReport ∧
    f.Form3AffidavitCompleted ∧
    f.adultReporterIdentityKeptConfidential

/-! ## Topics 6–8 — station readiness and complaint intake -/

/-- Topic 6(1)–(4): the station commander identifies willing/able local
support organisations, liaises to establish the services, access times,
fees and contacts, adds health/ambulance resources, and maintains the
directory at least every six months. -/
structure NIStationSupportDirectoryFacts where
  liaisedWithDepartmentOfSocialDevelopment : Prop
  liaisedWithCommunityPoliceForum : Prop
  liaisedWithOtherRelevantLocalInstitutions : Prop
  willingAndAbleSupportOrganisationsIdentified : Prop
  servicesRenderedByEachOrganisationRecorded : Prop
  afterHoursWeekendHolidayAvailabilityRecorded : Prop
  freeOrFeeBasisRecorded : Prop
  organisationContactParticularsRecorded : Prop
  hospitalsAmbulanceServicesAndMedicalPractitionersIncluded : Prop
  directoryCompiled : Prop
  originalDirectoryKeptByStationCommander : Prop
  directoryUpdatedAtLeastEverySixMonths : Prop

def NIStationSupportDirectoryCompliant
    (f : NIStationSupportDirectoryFacts) : Prop :=
  (f.liaisedWithDepartmentOfSocialDevelopment ∧
    f.liaisedWithCommunityPoliceForum ∧
    f.liaisedWithOtherRelevantLocalInstitutions ∧
    f.willingAndAbleSupportOrganisationsIdentified) ∧
  (f.willingAndAbleSupportOrganisationsIdentified →
    (f.servicesRenderedByEachOrganisationRecorded ∧
     f.afterHoursWeekendHolidayAvailabilityRecorded ∧
     f.freeOrFeeBasisRecorded ∧
     f.organisationContactParticularsRecorded ∧
     f.hospitalsAmbulanceServicesAndMedicalPractitionersIncluded ∧
     f.directoryCompiled ∧
     f.originalDirectoryKeptByStationCommander ∧
     f.directoryUpdatedAtLeastEverySixMonths))

/-- Topic 6(5)–(6): station copies are an always-available CSC control;
the list, Form 1 and SAPS 508(a) are also available in every vehicle used
to attend domestic-violence complaints. -/
structure NIStationDocumentAvailabilityFacts where
  ActAvailableInCSC : Prop
  RegulationsAvailableInCSC : Prop
  NationalInstructionAvailableInCSC : Prop
  StationOrdersAvailableInCSC : Prop
  SupportDirectoryAvailableInCSC : Prop
  SupportDirectoryAvailableInEveryAttendingPoliceVehicle : Prop
  Form1AvailableInEveryAttendingPoliceVehicle : Prop
  SAPS508aAvailableInEveryAttendingPoliceVehicle : Prop

def NIStationDocumentAvailabilityCompliant
    (f : NIStationDocumentAvailabilityFacts) : Prop :=
  f.ActAvailableInCSC ∧ f.RegulationsAvailableInCSC ∧
    f.NationalInstructionAvailableInCSC ∧ f.StationOrdersAvailableInCSC ∧
    f.SupportDirectoryAvailableInCSC ∧
    f.SupportDirectoryAvailableInEveryAttendingPoliceVehicle ∧
    f.Form1AvailableInEveryAttendingPoliceVehicle ∧
    f.SAPS508aAvailableInEveryAttendingPoliceVehicle

/-- Topic 6(7): station orders tell members how to inform complainants of
available services and how to help them access services/treatment when
requested, while allowing station-specific instructions for special needs. -/
structure NIStationOrdersFacts where
  stationOrdersIssued : Prop
  complainantMustBeInformedOfListedServices : Prop
  methodOfInformingComplainantSpecified : Prop
  assistanceStepsOnRequestSpecified : Prop
  medicalTreatmentAccessStepsSpecified : Prop
  stationSpecificSpecialNeedsInstructionsIncluded : Prop

def NIStationOrdersCompliant (f : NIStationOrdersFacts) : Prop :=
  f.stationOrdersIssued ∧
    f.complainantMustBeInformedOfListedServices ∧
    f.methodOfInformingComplainantSpecified ∧
    f.assistanceStepsOnRequestSpecified ∧
    f.medicalTreatmentAccessStepsSpecified ∧
    f.stationSpecificSpecialNeedsInstructionsIncluded

/-- Topic 6(8): in a multi-station radio-control area, the commander sends
the current directory and station orders, and sends each updated version. -/
structure NIRadioControlDirectoryDistributionFacts where
  multiStationRadioControlAreaExists : Prop
  originalDirectorySentToRadioControlCommander : Prop
  stationOrdersSentToRadioControlCommander : Prop
  updatedDirectorySentWhenChanged : Prop
  amendedStationOrdersSentWhenChanged : Prop

def NIRadioControlDirectoryDistributionCompliant
    (f : NIRadioControlDirectoryDistributionFacts) : Prop :=
  f.multiStationRadioControlAreaExists →
    (f.originalDirectorySentToRadioControlCommander ∧
      f.stationOrdersSentToRadioControlCommander ∧
      f.updatedDirectorySentWhenChanged ∧
      f.amendedStationOrdersSentWhenChanged)

/-- Topic 6(9): regular training is a station-commander duty. -/
structure NIStationDomesticViolenceTrainingFacts where
  membersUndergoRegularDomesticViolenceTraining : Prop

def NIStationDomesticViolenceTrainingCompliant
    (f : NIStationDomesticViolenceTrainingFacts) : Prop :=
  f.membersUndergoRegularDomesticViolenceTraining

/-- Topics 7(2)–(3) and 8(8)–(9): sufficient intake information and
dispatch without unreasonable delay; the attending crew is told about
violence/threat, complainant identity and respondent firearm possession. -/
structure NIComplaintIntakeDispatchFacts where
  telephoneReportByComplainantOrOtherPerson : Prop
  inPersonReportByOtherThanComplainantAtCSC : Prop
  reasonableEndeavourToObtainSufficientIncidentInformation : Prop
  vehicleDispatchedWithoutUnreasonableDelay : Prop
  appropriateRadioControlUnitOrStationUsed : Prop
  crewInformedOfViolenceOrThreat : Prop
  crewInformedOfComplainantIdentity : Prop
  crewInformedWhetherRespondentHasFirearm : Prop
  complainantReportsInPersonAtCSC : Prop
  paragraph9_2_a_to_dStepsTaken : Prop
  reportMadeToMember : Prop
  personTreatedProfessionally : Prop
  personReassuredReportTakenSeriouslyAndInvestigated : Prop
  personTurnedAway : Prop
  actionTakenUnderParagraph8 : Prop

def NIComplaintIntakeDispatchCompliant
    (f : NIComplaintIntakeDispatchFacts) : Prop :=
  ((f.telephoneReportByComplainantOrOtherPerson ∨
    f.inPersonReportByOtherThanComplainantAtCSC) →
      (f.reasonableEndeavourToObtainSufficientIncidentInformation ∧
       f.vehicleDispatchedWithoutUnreasonableDelay ∧
       f.appropriateRadioControlUnitOrStationUsed ∧
       f.crewInformedOfViolenceOrThreat ∧
       f.crewInformedOfComplainantIdentity ∧
       f.crewInformedWhetherRespondentHasFirearm)) ∧
  (f.complainantReportsInPersonAtCSC →
    f.paragraph9_2_a_to_dStepsTaken) ∧
  (f.reportMadeToMember →
    (f.personTreatedProfessionally ∧
      f.personReassuredReportTakenSeriouslyAndInvestigated ∧
      ¬ f.personTurnedAway ∧ f.actionTakenUnderParagraph8))

/-- Topic 8(5)(c): the identity of an adult reporter is confidential. -/
structure NIAdultReporterConfidentialityFacts where
  adultReportMade : Prop
  reporterIdentityKeptConfidential : Prop

def NIAdultReporterConfidentialityCompliant
    (f : NIAdultReporterConfidentialityFacts) : Prop :=
  f.adultReportMade → f.reporterIdentityKeptConfidential

/-- Topics 11–13 expanded assistance: transport/shelter and medical
documentation are conditional on the complainant's identified needs. -/
structure NIAssistanceDocumentationFacts where
  shelterNeeded : Prop
  suitableShelterIdentified : Prop
  transportNeeded : Prop
  transportToShelterArranged : Prop
  medicalTreatmentNeeded : Prop
  medicalFacilityContactedOrReferralMade : Prop
  J88Relevant : Prop
  J88Requested : Prop
  SAPS308Relevant : Prop
  SAPS308Completed : Prop
  complainantInformedOfMedicalAndShelterOptions : Prop

def NIAssistanceDocumentationCompliant
    (f : NIAssistanceDocumentationFacts) : Prop :=
  (f.shelterNeeded → f.suitableShelterIdentified) ∧
  (f.transportNeeded → f.transportToShelterArranged) ∧
  (f.medicalTreatmentNeeded → f.medicalFacilityContactedOrReferralMade) ∧
  (f.J88Relevant → f.J88Requested) ∧
  (f.SAPS308Relevant → f.SAPS308Completed) ∧
  f.complainantInformedOfMedicalAndShelterOptions



/-! ## Topic 11 — general assistance, criminal docket and referral -/

/-- Topic 11(1)–(5): a member receiving a criminal charge must open and
register a docket for investigation and may not divert the complainant to
counselling/conciliation instead. Reasonably required assistance is
rendered, the external NI 2/2012 victim-empowerment procedure is followed,
and any family/friend support contact is limited to reasonable cases. -/
structure NIGeneralAssistanceFacts where
  assistanceReasonablyRequired : Prop
  assistanceRendered : Prop
  assistanceRequiredByStationOrders : Prop
  stationOrderAssistanceRendered : Prop
  criminalChargeLaidByComplainant : Prop
  docketOpenedAndRegisteredForInvestigation : Prop
  complainantDivertedToCounsellingOrConciliationInsteadOfDocket : Prop
  familyOrFriendContactedForSupport : Prop
  familyOrFriendContactReasonable : Prop
  memberAttendedToComplainant : Prop
  nationalInstruction2Of2012VictimEmpowermentProcedureFollowed : Prop

def NIGeneralAssistanceCompliant (f : NIGeneralAssistanceFacts) : Prop :=
  (f.assistanceReasonablyRequired → f.assistanceRendered) ∧
    (f.assistanceRequiredByStationOrders → f.stationOrderAssistanceRendered) ∧
    (f.criminalChargeLaidByComplainant →
      (f.docketOpenedAndRegisteredForInvestigation ∧
        ¬ f.complainantDivertedToCounsellingOrConciliationInsteadOfDocket)) ∧
    (f.familyOrFriendContactedForSupport →
      f.familyOrFriendContactReasonable) ∧
    (f.memberAttendedToComplainant →
      f.nationalInstruction2Of2012VictimEmpowermentProcedureFollowed)

/-! ## Topics 12–13 — shelter, medical treatment and assistance records -/

/-- Topic 12(2): shelter support includes supplying local provider particulars,
contacting an organisation on request where reasonably possible, and
assisting with transport on request. Police-vehicle transport is last resort
only, where a vehicle is available and no other transport exists, with the
complainant informed of the risk. -/
structure NIShelterAssistanceFacts where
  stationOrdersCompliedWith : Prop
  shelterAssistanceRenderedOrArranged : Prop
  suitableShelterProviderParticularsGiven : Prop
  complainantRequestedOrganisationContact : Prop
  reasonablyPossibleToContactOrganisation : Prop
  organisationContactedOnComplainantBehalf : Prop
  complainantRequestedTransportAssistance : Prop
  transportArrangementsAssistanceProvided : Prop
  policeVehicleUsedForShelterTransport : Prop
  policeVehicleAvailable : Prop
  noOtherMeansOfTransport : Prop
  policeVehicleUsedOnlyAsLastResort : Prop
  complainantInformedOfOwnRisk : Prop

def NIShelterAssistanceCompliant (f : NIShelterAssistanceFacts) : Prop :=
  f.stationOrdersCompliedWith ∧ f.shelterAssistanceRenderedOrArranged ∧
    f.suitableShelterProviderParticularsGiven ∧
      (f.complainantRequestedOrganisationContact ∧
        f.reasonablyPossibleToContactOrganisation →
          f.organisationContactedOnComplainantBehalf) ∧
      (f.complainantRequestedTransportAssistance →
        f.transportArrangementsAssistanceProvided) ∧
      (f.policeVehicleUsedForShelterTransport →
        (f.policeVehicleAvailable ∧ f.noOtherMeansOfTransport ∧
          f.policeVehicleUsedOnlyAsLastResort ∧ f.complainantInformedOfOwnRisk))

/-- Topic 13(2): the member asks whether treatment is required; if so,
assists or arranges it. A criminal charge triggers J88 and SAPS 308 for
completion by a registered practitioner. Police transport is constrained
to the stated last-resort conditions and own-risk warning. -/
structure NIMedicalTreatmentAssistanceFacts where
  stationOrdersCompliedWith : Prop
  memberAskedWhetherTreatmentRequired : Prop
  medicalTreatmentRequired : Prop
  treatmentAssistanceOrArrangementsProvided : Prop
  criminalChargeLaid : Prop
  J88IssuedForRegisteredPractitionerCompletion : Prop
  SAPS308IssuedForRegisteredPractitionerCompletion : Prop
  transportToRegisteredPractitionerPossible : Prop
  transportAvailable : Prop
  transportArranged : Prop
  policeVehicleUsedForMedicalTransport : Prop
  noOtherMeansOfTransport : Prop
  policeVehicleUsedOnlyAsLastResort : Prop
  complainantInformedOfOwnRisk : Prop

def NIMedicalTreatmentAssistanceCompliant
    (f : NIMedicalTreatmentAssistanceFacts) : Prop :=
  f.stationOrdersCompliedWith ∧
    f.memberAskedWhetherTreatmentRequired ∧
    (f.medicalTreatmentRequired →
      f.treatmentAssistanceOrArrangementsProvided) ∧
    (f.criminalChargeLaid →
      (f.J88IssuedForRegisteredPractitionerCompletion ∧
        f.SAPS308IssuedForRegisteredPractitionerCompletion)) ∧
    (f.transportToRegisteredPractitionerPossible ∧ f.transportAvailable →
      f.transportArranged) ∧
    (f.policeVehicleUsedForMedicalTransport →
      (f.transportAvailable ∧ f.noOtherMeansOfTransport ∧
        f.policeVehicleUsedOnlyAsLastResort ∧ f.complainantInformedOfOwnRisk))

inductive NIAssistanceRecordingPlace
  | communityServiceCentre
  | otherLocation
  deriving DecidableEq, Repr

/-- Topics 11(4), 12(3) and 13(3): assistance is recorded in the Occurrence
Book at the CSC (with a CAS number if a docket is opened) or in the member's
Pocket Book elsewhere. Medical-assistance records additionally describe
injuries observed by the member. -/
structure NIAssistanceRecordingFacts where
  place : NIAssistanceRecordingPlace
  caseDocketOpened : Prop
  assistanceRendered : Prop
  medicalAssistanceRecord : Prop
  occurrenceBookEntryMade : Prop
  occurrenceBookIncludesCASNumber : Prop
  occurrenceBookIncludesObservedInjuries : Prop
  pocketBookEntryMade : Prop
  pocketBookIncludesObservedInjuries : Prop

def NIAssistanceRecordingCompliant
    (f : NIAssistanceRecordingFacts) : Prop :=
  f.assistanceRendered →
    (match f.place with
      | .communityServiceCentre =>
          (f.occurrenceBookEntryMade ∧
            (f.caseDocketOpened → f.occurrenceBookIncludesCASNumber) ∧
            (f.medicalAssistanceRecord →
              f.occurrenceBookIncludesObservedInjuries))
      | .otherLocation =>
          (f.pocketBookEntryMade ∧
            (f.medicalAssistanceRecord →
              f.pocketBookIncludesObservedInjuries)))

/-- Topic 15(1) separates the member's service return from the expiry report:
the return is filed within 12 hours; the expiry report within 48 hours. -/
structure NISafetyMonitoringReturnFacts where
  noticeReceivedForService : Prop
  complainantContactedAsSoonAsPossibleAfterAssignment : Prop
  respondentServed : Prop
  respondentServedWithin24Hours : Prop
  unableToServeWithin24Hours : Prop
  complainantContactedForWhereaboutsAssistance : Prop
  unableDespiteComplainantAssistance : Prop
  complainantContactedImmediatelyAfterService : Prop
  serviceReturnFiledWithin12Hours : Prop
  nonServiceReturnFiledWithin12HoursOfInability : Prop
  expiryReportFiledWithin48Hours : Prop

def NISafetyMonitoringReturnCompliant
    (f : NISafetyMonitoringReturnFacts) : Prop :=
  f.noticeReceivedForService →
    (f.complainantContactedAsSoonAsPossibleAfterAssignment ∧
     (f.respondentServedWithin24Hours → f.respondentServed) ∧
     (f.unableToServeWithin24Hours →
       f.complainantContactedForWhereaboutsAssistance) ∧
     (f.respondentServed →
       (f.complainantContactedImmediatelyAfterService ∧
        f.serviceReturnFiledWithin12Hours)) ∧
     (f.unableDespiteComplainantAssistance →
       f.nonServiceReturnFiledWithin12HoursOfInability) ∧
     f.expiryReportFiledWithin48Hours)

/-- Topic 16 record-keeping extends beyond the initial SAPS 508(a) incident
report to the prescribed register and process/file-control records. -/
structure NIIncidentRecordControls where
  incidentOccurred : Prop
  SAPS508aCompleted : Prop
  SAPS508bRequired : Prop
  SAPS508bCompleted : Prop
  domesticViolenceRegisterUpdated : Prop
  docketAndProcessFileControlMaintained : Prop

def NIIncidentRecordControlsCompliant (f : NIIncidentRecordControls) : Prop :=
  f.incidentOccurred →
    (f.SAPS508aCompleted ∧
     (f.SAPS508bRequired → f.SAPS508bCompleted) ∧
     f.domesticViolenceRegisterUpdated ∧
     f.docketAndProcessFileControlMaintained)


/-! ## Topic 16 — incident registers, municipal transfer and file control -/

/-- Topic 16(1), (8): every reported incident creates a SAPS 508(b) entry
under station-commander accuracy oversight. Every attended complainant
also requires a completed SAPS 508(a) and a new, fully completed 508(b)
entry even where a previous entry exists. Protection-order receipt and
reported breach each create a new fully completed register entry. -/
structure NIIncidentRegisterEntryFacts where
  incidentReportedToPoliceStation : Prop
  stationCommanderEnsuresRegisterAccuracy : Prop
  SAPS508bEntryMade : Prop
  complainantAttendedTo : Prop
  SAPS508aCompleted : Prop
  priorEntryExists : Prop
  newSAPS508bEntryMadeForAttendance : Prop
  allColumnsCompletedForAttendance : Prop
  protectionOrderReceived : Prop
  newSAPS508bEntryMadeForProtectionOrder : Prop
  allColumnsCompletedForProtectionOrder : Prop
  breachReported : Prop
  newSAPS508bEntryMadeForBreach : Prop
  allColumnsCompletedForBreach : Prop
  safetyMonitoringNoticeReceived : Prop
  SAPS264ProcessRegisterEntryMadeBeforeFiling : Prop
  StandingOrderGeneral307ProcedureFollowed : Prop

def NIIncidentRegisterEntryCompliant
    (f : NIIncidentRegisterEntryFacts) : Prop :=
  (f.incidentReportedToPoliceStation →
    (f.SAPS508bEntryMade ∧ f.stationCommanderEnsuresRegisterAccuracy)) ∧
  (f.complainantAttendedTo →
    (f.SAPS508aCompleted ∧ f.newSAPS508bEntryMadeForAttendance ∧
      f.allColumnsCompletedForAttendance)) ∧
  (f.complainantAttendedTo ∧ f.priorEntryExists →
    f.newSAPS508bEntryMadeForAttendance) ∧
  (f.protectionOrderReceived →
    (f.newSAPS508bEntryMadeForProtectionOrder ∧
      f.allColumnsCompletedForProtectionOrder)) ∧
  (f.breachReported →
    (f.newSAPS508bEntryMadeForBreach ∧
      f.allColumnsCompletedForBreach)) ∧
  (f.safetyMonitoringNoticeReceived →
    (f.SAPS264ProcessRegisterEntryMadeBeforeFiling ∧
      f.StandingOrderGeneral307ProcedureFollowed))

/-- Topic 16(2): a municipal-police first report is transferred into the
SAPS register in red ink, with the municipal monthly serial in column 6,
and a docket registered on CAS. If the complainant has no SAPS 508(a) copy,
the member contacts the municipal office for one. -/
structure NIMunicipalPoliceIncidentTransferFacts where
  complainantLaysChargeAfterMunicipalPoliceReport : Prop
  copyRequestedFromComplainant : Prop
  municipalSAPS508aCopyAvailable : Prop
  copyObtained : Prop
  municipalOfficeContactedForCopy : Prop
  incidentEnteredInRedInk : Prop
  municipalMonthlySerialRecordedInColumn6 : Prop
  docketOpenedAndRegisteredOnCAS : Prop

def NIMunicipalPoliceIncidentTransferCompliant
    (f : NIMunicipalPoliceIncidentTransferFacts) : Prop :=
  f.complainantLaysChargeAfterMunicipalPoliceReport →
    (f.copyRequestedFromComplainant ∧
      (f.municipalSAPS508aCopyAvailable →
        f.copyObtained) ∧
      (¬ f.municipalSAPS508aCopyAvailable →
        f.municipalOfficeContactedForCopy) ∧
      f.incidentEnteredInRedInk ∧
      f.municipalMonthlySerialRecordedInColumn6 ∧
      f.docketOpenedAndRegisteredOnCAS)

/-- Topic 16(3)–(7), (9)–(10): monthly 39/4/2/3 incident files, reasons
where no charge/arrest follows attendance, protection-order/notice/warrant
files under 39/4/3/1, SAPS 264 registration, after-hours accessibility,
inspection and approved disposal. -/
structure NIIncidentFileControlFacts where
  incidentDocumentedOnSAPS508a : Prop
  monthlyIncidentFileOpened : Prop
  monthlyIncidentFileReferenceCorrect : Prop
  monthRecordedInFileReference : Prop
  allMonthlySAPS508aFormsFiled : Prop
  noChargeOrArrestAfterSceneAttendance : Prop
  reasonsRecordedInPocketBook : Prop
  reasonsRecordedInOccurrenceBook : Prop
  protectionOrderOrNoticeOrWarrantReceived : Prop
  protectionOrderOrSafetyMonitoringNoticeReceived : Prop
  protectionOrderReceivedForService : Prop
  separateProtectionOrderFileOpened : Prop
  protectionOrderFileReferenceCorrect : Prop
  caseNumberAllocatedToProtectionOrderFile : Prop
  protectionOrderFileAccessibleAfterHours : Prop
  SAPS264ProcessRegisterEntryMadeBeforeFiling : Prop
  SAPS5DiaryCopyAttachedToProtectionOrdersReceivedForService : Prop
  serviceStepsRecordedAndInspected : Prop
  recordInspectionsPerformedUnderApplicablePrescripts : Prop
  filesDisposed : Prop
  disposalAuthorisedByApprovedSchedule : Prop

def NIIncidentFileControlCompliant
    (f : NIIncidentFileControlFacts) : Prop :=
  (f.incidentDocumentedOnSAPS508a →
    (f.monthlyIncidentFileOpened ∧
      f.monthlyIncidentFileReferenceCorrect ∧
      f.monthRecordedInFileReference ∧
      f.allMonthlySAPS508aFormsFiled)) ∧
  (f.noChargeOrArrestAfterSceneAttendance →
    (f.reasonsRecordedInPocketBook ∧ f.reasonsRecordedInOccurrenceBook)) ∧
  (f.protectionOrderOrNoticeOrWarrantReceived →
    (f.separateProtectionOrderFileOpened ∧
      f.protectionOrderFileReferenceCorrect ∧
      f.caseNumberAllocatedToProtectionOrderFile ∧
      f.protectionOrderFileAccessibleAfterHours)) ∧
  (f.protectionOrderOrSafetyMonitoringNoticeReceived →
    f.SAPS264ProcessRegisterEntryMadeBeforeFiling) ∧
  (f.protectionOrderReceivedForService →
    (f.SAPS5DiaryCopyAttachedToProtectionOrdersReceivedForService ∧
      f.serviceStepsRecordedAndInspected)) ∧
  f.recordInspectionsPerformedUnderApplicablePrescripts ∧
  (f.filesDisposed → f.disposalAuthorisedByApprovedSchedule)

/-- Topic 16(5): certified protection orders and warrants issued under
the Act are sent by the clerk to the complainant's chosen CSC. -/
structure NIClerkCertifiedCopyDistributionFacts where
  certifiedProtectionOrderIssued : Prop
  certifiedWarrantOfArrestIssued : Prop
  complainantChoiceOfCommunityServiceCentreKnown : Prop
  certifiedCopiesForwardedToChosenCommunityServiceCentre : Prop

def NIClerkCertifiedCopyDistributionCompliant
    (f : NIClerkCertifiedCopyDistributionFacts) : Prop :=
  (f.certifiedProtectionOrderIssued ∨ f.certifiedWarrantOfArrestIssued) →
    (f.complainantChoiceOfCommunityServiceCentreKnown ∧
      f.certifiedCopiesForwardedToChosenCommunityServiceCentre)

/-- Topic 16(9): record inspections are distinct levels with their own
prescripts. The source references are registered explicitly; this does
not pretend to formalise the contents of those external instruments. -/
structure NIIncidentRecordInspectionFacts where
  domesticViolenceRecordsExist : Prop
  firstLevelInspectionConducted : Prop
  StandingOrderGeneral301Followed : Prop
  StandingOrderGeneral256Followed : Prop
  secondLevelInspectionConducted : Prop
  NationalInstruction2Of2015Followed : Prop
  NationalInstruction13Of2016Followed : Prop
  provincialInspectionConducted : Prop
  StandingOrderGeneral225Followed : Prop

def NIIncidentRecordInspectionCompliant
    (f : NIIncidentRecordInspectionFacts) : Prop :=
  f.domesticViolenceRecordsExist →
    (f.firstLevelInspectionConducted ∧
      f.StandingOrderGeneral301Followed ∧
      f.StandingOrderGeneral256Followed ∧
      f.secondLevelInspectionConducted ∧
      f.NationalInstruction2Of2015Followed ∧
      f.NationalInstruction13Of2016Followed ∧
      f.provincialInspectionConducted ∧
      f.StandingOrderGeneral225Followed)

theorem ni_topic16_inspection_prescripts_are_distinct :
    (∀ f : NIIncidentRecordInspectionFacts,
      NIIncidentRecordInspectionCompliant f →
      f.domesticViolenceRecordsExist →
      f.StandingOrderGeneral301Followed ∧
      f.StandingOrderGeneral256Followed) ∧
    (∀ f : NIIncidentRecordInspectionFacts,
      NIIncidentRecordInspectionCompliant f →
      f.domesticViolenceRecordsExist →
      f.NationalInstruction2Of2015Followed ∧
      f.NationalInstruction13Of2016Followed) ∧
    (∀ f : NIIncidentRecordInspectionFacts,
      NIIncidentRecordInspectionCompliant f →
      f.domesticViolenceRecordsExist →
      f.StandingOrderGeneral225Followed) := by
  constructor
  · intro f h hRecords
    rcases h hRecords with
      ⟨_first, so301, so256, _second, _ni2, _ni13, _provincial, _so225⟩
    exact ⟨so301, so256⟩
  constructor
  · intro f h hRecords
    rcases h hRecords with
      ⟨_first, _so301, _so256, _second, ni2, ni13, _provincial, _so225⟩
    exact ⟨ni2, ni13⟩
  · intro f h hRecords
    rcases h hRecords with
      ⟨_first, _so301, _so256, _second, _ni2, _ni13, _provincial, so225⟩
    exact so225

/-- Topic 19: monthly incident reports are distinct from the misconduct
returns in topics 17–18. -/
structure NIIncidentMonthlyReportingFacts where
  monthlyIncidentReturnSubmitted : Prop
  stationCountsAndParticularsIncluded : Prop
  districtConsolidationSubmitted : Prop
  provincialConsolidationSubmitted : Prop

def NIIncidentMonthlyReportingCompliant
    (f : NIIncidentMonthlyReportingFacts) : Prop :=
  f.monthlyIncidentReturnSubmitted ∧
  f.stationCountsAndParticularsIncluded ∧
  f.districtConsolidationSubmitted ∧
  f.provincialConsolidationSubmitted

/-- Topic 21 provincial implementation controls remain operational duties
and do not change the statutory commencement date. -/
structure NIProvincialImplementationFacts where
  provincialMonitoringConducted : Prop
  implementationProblemsEscalated : Prop
  nonComplianceFound : Prop
  nonComplianceAddressedThroughDisciplineOrCriminalProcess : Prop
  stationAndMemberImplementationConfirmed : Prop

def NIProvincialImplementationCompliant
    (f : NIProvincialImplementationFacts) : Prop :=
  f.provincialMonitoringConducted ∧
  f.implementationProblemsEscalated ∧
  (f.nonComplianceFound →
    f.nonComplianceAddressedThroughDisciplineOrCriminalProcess) ∧
  f.stationAndMemberImplementationConfirmed



/-! ## Topics 17–18 — member non-compliance, discipline and reporting

These duties are modelled separately from topic 19 incident statistics.
A misconduct allegation, its investigation, an exemption request, a
disciplinary outcome and the recurring returns are distinct events. -/

/-- Topic 17(1)–(3): non-compliance is misconduct; allegations are to be
investigated/finalised as soon as possible and the member's commander
institutes disciplinary proceedings. -/
structure NIMisconductDisciplineFacts where
  memberFailedActOrInstructionObligation : Prop
  misconductAllegationMade : Prop
  allegationInvestigatedAndFinalisedAsSoonAsPossible : Prop
  memberCommanderInstitutedDisciplinaryProceedings : Prop

def NIMisconductDisciplineCompliant (f : NIMisconductDisciplineFacts) : Prop :=
  (f.memberFailedActOrInstructionObligation →
    f.memberCommanderInstitutedDisciplinaryProceedings) ∧
  (f.misconductAllegationMade →
    f.allegationInvestigatedAndFinalisedAsSoonAsPossible)

/-- Topic 17(4)–(8): a commander seeking not to institute proceedings must
apply for exemption, with a reasoned report and applicable supporting
documents. The 30-day and 14-day periods belong to successive, distinct
office-holders; provincial submission follows immediately on agreement. -/
structure NIExemptionApplicationFacts where
  commanderOfDefaultingMember : Prop
  commanderConsidersNoDisciplineShouldBeInstituted : Prop
  exemptionApplicationSentToCivilianSecretariat : Prop
  fullReportWithReasonsAttached : Prop
  occurrenceBookEntryAttachedWhereApplicable : Prop
  pocketBookEntryAttachedWhereApplicable : Prop
  arrestWarrantAttachedWhereApplicable : Prop
  investigatingOfficerStatementAttachedWhereDocketOpened : Prop
  complainantStatementAttachedWhereApplicable : Prop
  applicationForwardedToDistrictWithin30DaysOfComplaint : Prop
  districtCommissionerAgreesNoDiscipline : Prop
  districtSubmissionToProvincialCommissionerWithin14Days : Prop
  provincialCommissionerAgreesNoDiscipline : Prop
  provincialCommissionerImmediatelySubmitsToProvincialSecretariat : Prop
  noSecretariatResponseWithin30Days : Prop
  provincialOfficeInformedCommissionerOfSecretariatStatus : Prop

def NIExemptionApplicationCompliant
    (f : NIExemptionApplicationFacts) : Prop :=
  (f.commanderOfDefaultingMember ∧
    f.commanderConsidersNoDisciplineShouldBeInstituted →
      (f.exemptionApplicationSentToCivilianSecretariat ∧
       f.fullReportWithReasonsAttached ∧
       f.occurrenceBookEntryAttachedWhereApplicable ∧
       f.pocketBookEntryAttachedWhereApplicable ∧
       f.arrestWarrantAttachedWhereApplicable ∧
       f.investigatingOfficerStatementAttachedWhereDocketOpened ∧
       f.complainantStatementAttachedWhereApplicable ∧
       f.applicationForwardedToDistrictWithin30DaysOfComplaint)) ∧
  (f.districtCommissionerAgreesNoDiscipline →
    f.districtSubmissionToProvincialCommissionerWithin14Days) ∧
  (f.provincialCommissionerAgreesNoDiscipline →
    f.provincialCommissionerImmediatelySubmitsToProvincialSecretariat) ∧
  (f.noSecretariatResponseWithin30Days →
    f.provincialOfficeInformedCommissionerOfSecretariatStatus)

/-- Topic 17(9)–(11): monthly progress reports, implementation reports
and Provincial Compliance Forum representation are distinct controls. -/
structure NIProvincialDisciplineOversightFacts where
  disciplinaryProceedingsUnderActSection18_4 : Prop
  monthlyProgressReportToDistrictByStationOrUnitCommander : Prop
  monthlyProvincialCommissionerImplementationReport : Prop
  provincialCommissionerDesignatedForumMembers : Prop
  designatedMembersAttendProvincialComplianceForum : Prop

def NIProvincialDisciplineOversightCompliant
    (f : NIProvincialDisciplineOversightFacts) : Prop :=
  (f.disciplinaryProceedingsUnderActSection18_4 →
    f.monthlyProgressReportToDistrictByStationOrUnitCommander) ∧
  f.monthlyProvincialCommissionerImplementationReport ∧
  (f.provincialCommissionerDesignatedForumMembers →
    f.designatedMembersAttendProvincialComplianceForum)

inductive NIMisconductReturnForm
  | SAPS508e
  | SAPS508f
  deriving DecidableEq, Repr

inductive NIMisconductReturnRecipient
  | provincialHeadVisiblePolicing
  | provincialHeadDisciplineManagement
  | relevantDistrictCommissioner
  | provincialSecretariat
  | divisionalCommissionerVisiblePolicingAndOperations
  deriving DecidableEq, Repr

def NIMisconductReturnRecipients : List NIMisconductReturnRecipient :=
  [ .provincialHeadVisiblePolicing, .provincialHeadDisciplineManagement,
    .relevantDistrictCommissioner ]

/-- Topic 18(2)–(3): every allegation is reported by the relevant member's
commander on SAPS 508(e), within 48 hours of awareness, to all three
prescribed provincial/district offices. -/
structure NI508eInitialReportFacts where
  commanderAwareOfMisconductAllegation : Prop
  SAPS508eCompleted : Prop
  completedWithin48HoursOfAwareness : Prop
  sentToProvincialHeadVisiblePolicing : Prop
  sentToProvincialHeadDisciplineManagement : Prop
  sentToRelevantDistrictCommissioner : Prop

def NI508eInitialReportCompliant (f : NI508eInitialReportFacts) : Prop :=
  f.commanderAwareOfMisconductAllegation →
    (f.SAPS508eCompleted ∧ f.completedWithin48HoursOfAwareness ∧
      f.sentToProvincialHeadVisiblePolicing ∧
      f.sentToProvincialHeadDisciplineManagement ∧
      f.sentToRelevantDistrictCommissioner)

/-- Topic 18(4): station-level record of complaints, proceedings/decisions
and implementation of Civilian Secretariat recommendations. -/
structure NIStationMisconductRegisterFacts where
  complaintReceivedAgainstMember : Prop
  complaintNumberAndParticularsRecorded : Prop
  disciplinaryProceedingsInstituted : Prop
  disciplinaryDecisionsRecorded : Prop
  secretariatRecommendationReceived : Prop
  stepsOnSecretariatRecommendationRecorded : Prop

def NIStationMisconductRegisterCompliant
    (f : NIStationMisconductRegisterFacts) : Prop :=
  f.complaintReceivedAgainstMember →
    (f.complaintNumberAndParticularsRecorded ∧
      (f.disciplinaryProceedingsInstituted →
        f.disciplinaryDecisionsRecorded) ∧
      (f.secretariatRecommendationReceived →
        f.stepsOnSecretariatRecommendationRecorded))

/-- Topic 18(5)–(6): monthly SAPS 508 returns move through three distinct
deadlines and reporting levels. -/
structure NI508MonthlyReturnFacts where
  previousMonthMisconductAllegations : Prop
  stationReturnWithSupportingDocumentsBeforeThirdWorkingDay : Prop
  submittedToDistrictCommissioner : Prop
  districtConsolidatedReturnBeforeSeventhWorkingDay : Prop
  districtReturnSubmittedToProvincialCommissioner : Prop
  provincialConsolidatedReturnBeforeTenthWorkingDay : Prop
  provincialReturnSubmittedToProvincialSecretariat : Prop
  provincialReturnSubmittedToDivisionalCommissionerForParliament : Prop

def NI508MonthlyReturnCompliant (f : NI508MonthlyReturnFacts) : Prop :=
  f.previousMonthMisconductAllegations →
    (f.stationReturnWithSupportingDocumentsBeforeThirdWorkingDay ∧
      f.submittedToDistrictCommissioner ∧
      f.districtConsolidatedReturnBeforeSeventhWorkingDay ∧
      f.districtReturnSubmittedToProvincialCommissioner ∧
      f.provincialConsolidatedReturnBeforeTenthWorkingDay ∧
      f.provincialReturnSubmittedToProvincialSecretariat ∧
      f.provincialReturnSubmittedToDivisionalCommissionerForParliament)

/-- Topic 18(7): disciplinary outcome reporting uses SAPS 508(f), a
separate 48-hour clock beginning when the commander becomes aware of the
outcome. -/
structure NI508fOutcomeReportFacts where
  commanderAwareOfDisciplinaryOutcome : Prop
  SAPS508fCompleted : Prop
  completedWithin48HoursOfAwareness : Prop
  sentToProvincialHeadVisiblePolicing : Prop
  sentToProvincialHeadDisciplineManagement : Prop
  sentToRelevantDistrictCommissioner : Prop

def NI508fOutcomeReportCompliant (f : NI508fOutcomeReportFacts) : Prop :=
  f.commanderAwareOfDisciplinaryOutcome →
    (f.SAPS508fCompleted ∧ f.completedWithin48HoursOfAwareness ∧
      f.sentToProvincialHeadVisiblePolicing ∧
      f.sentToProvincialHeadDisciplineManagement ∧
      f.sentToRelevantDistrictCommissioner)

/-- Topic 18(8): an unresolved complaint is carried forward with its
original monthly serial, not renumbered as a new complaint. -/
structure NIContinuingMisconductCaseFacts where
  disciplinaryProceedingsStillIncomplete : Prop
  includedInFollowingMonthReturn : Prop
  originalMonthlySerialRetained : Prop

def NIContinuingMisconductCaseCompliant
    (f : NIContinuingMisconductCaseFacts) : Prop :=
  f.disciplinaryProceedingsStillIncomplete →
    (f.includedInFollowingMonthReturn ∧ f.originalMonthlySerialRetained)

inductive NIMisconductOutcomeCode
  | correctiveCounsellingAfterInitialInterview
  | verbalWarningAfterInitialInterview
  | writtenWarning
  | finalWrittenWarning
  | departmentalInvestigationOngoing
  | departmentalInvestigationGuilty
  | departmentalInvestigationNotGuilty
  deriving DecidableEq, Repr

def NIMisconductOutcomeCodes : List NIMisconductOutcomeCode :=
  [ .correctiveCounsellingAfterInitialInterview,
    .verbalWarningAfterInitialInterview, .writtenWarning,
    .finalWrittenWarning, .departmentalInvestigationOngoing,
    .departmentalInvestigationGuilty, .departmentalInvestigationNotGuilty ]

def NIMisconductTopicPage :
    Nat → List Nat
  | 17 => [48,49,50]
  | 18 => [50,51,52]
  | _ => []

theorem ni_topics_17_18_page_locators :
    (NIMisconductTopicPage 17).all (fun p => 48 ≤ p ∧ p ≤ 50) = true ∧
    (NIMisconductTopicPage 18).all (fun p => 50 ≤ p ∧ p ≤ 52) = true := by decide

theorem ni_misconduct_return_form_recipients_count :
    NIMisconductReturnRecipients.length = 3 := by decide

theorem ni_misconduct_outcome_code_count :
    NIMisconductOutcomeCodes.length = 7 := by decide

theorem ni_508e_requires_all_three_recipients
    (f : NI508eInitialReportFacts)
    (h : NI508eInitialReportCompliant f)
    (aware : f.commanderAwareOfMisconductAllegation) :
    f.SAPS508eCompleted ∧ f.completedWithin48HoursOfAwareness ∧
      f.sentToProvincialHeadVisiblePolicing ∧
      f.sentToProvincialHeadDisciplineManagement ∧
      f.sentToRelevantDistrictCommissioner := h aware

theorem ni_508f_requires_all_three_recipients
    (f : NI508fOutcomeReportFacts)
    (h : NI508fOutcomeReportCompliant f)
    (aware : f.commanderAwareOfDisciplinaryOutcome) :
    f.SAPS508fCompleted ∧ f.completedWithin48HoursOfAwareness ∧
      f.sentToProvincialHeadVisiblePolicing ∧
      f.sentToProvincialHeadDisciplineManagement ∧
      f.sentToRelevantDistrictCommissioner := h aware



/-- Topic 15(5): accompaniment is limited to property identified in the
protection order. The member's function is complainant safety, not
adjudication of ownership. -/
structure NIPropertyCollectionAssistanceFacts where
  courtOrderDirectsPeaceOfficerAccompaniment : Prop
  memberApproachedForAccompaniment : Prop
  collectionPlaceSpecifiedInProtectionOrder : Prop
  propertySpecifiedInProtectionOrder : Prop
  memberAccompaniesComplainant : Prop
  reasonableSafetyStepsTakenDuringCollection : Prop
  memberInvolvedInOwnershipDispute : Prop
  privateDwellingToBeEntered : Prop
  audibleDemandForAdmissionMade : Prop
  occupantInformedOfPurposeOfEntry : Prop
  respondentRefusesConsentAfterDemand : Prop
  memberCannotAccompanyImmediately : Prop
  noOtherPeaceOfficerAvailable : Prop
  reasonableAlternativeTimeArranged : Prop

def NIPropertyCollectionAssistanceCompliant
    (f : NIPropertyCollectionAssistanceFacts) : Prop :=
  (f.courtOrderDirectsPeaceOfficerAccompaniment ∧
    f.memberApproachedForAccompaniment →
      (f.collectionPlaceSpecifiedInProtectionOrder ∧
       f.propertySpecifiedInProtectionOrder ∧
       f.memberAccompaniesComplainant ∧
       f.reasonableSafetyStepsTakenDuringCollection ∧
       ¬ f.memberInvolvedInOwnershipDispute)) ∧
  (f.memberAccompaniesComplainant ∧ f.privateDwellingToBeEntered →
    (f.audibleDemandForAdmissionMade ∧
      f.occupantInformedOfPurposeOfEntry)) ∧
  (f.memberCannotAccompanyImmediately ∧ f.noOtherPeaceOfficerAvailable →
    f.reasonableAlternativeTimeArranged)

/-- Paragraph 15(5)(c) creates a conditional power, not an unconditional
duty to break entry. After audible demand and refusal, any force actually
used must be reasonably necessary to overcome resistance. -/
structure NIPropertyCollectionEntryPowerFacts where
  audibleDemandForAdmissionMade : Prop
  occupantInformedOfPurposeOfEntry : Prop
  respondentRefusesConsentAfterDemand : Prop
  refusalConstitutesContemptOfCourt : Prop
  memberElectsToUseForce : Prop
  memberElectsToArrestRespondent : Prop
  forceReasonablyNecessaryToOvercomeResistance : Prop
  doorOrWindowBrokenOnlyIfReasonablyNecessary : Prop

def NIPropertyCollectionForceAuthorised
    (f : NIPropertyCollectionEntryPowerFacts) : Prop :=
  f.audibleDemandForAdmissionMade ∧
    f.occupantInformedOfPurposeOfEntry ∧
    (f.respondentRefusesConsentAfterDemand →
      f.refusalConstitutesContemptOfCourt) ∧
    (f.memberElectsToUseForce →
      (f.respondentRefusesConsentAfterDemand ∧
       f.forceReasonablyNecessaryToOvercomeResistance ∧
       f.doorOrWindowBrokenOnlyIfReasonablyNecessary))

/-- The instruction expressly characterises refusal after the audible
demand as contempt and authorises arrest in that branch. This is a power,
not an obligation to arrest in every case. -/
def NIPropertyCollectionArrestAuthorised
    (f : NIPropertyCollectionEntryPowerFacts) : Prop :=
  f.audibleDemandForAdmissionMade ∧
    f.occupantInformedOfPurposeOfEntry ∧
    f.respondentRefusesConsentAfterDemand ∧
    f.refusalConstitutesContemptOfCourt ∧
    f.memberElectsToArrestRespondent

theorem ni_property_collection_force_requires_prior_demand_and_notice
    (f : NIPropertyCollectionEntryPowerFacts)
    (h : NIPropertyCollectionForceAuthorised f) :
    f.audibleDemandForAdmissionMade ∧
      f.occupantInformedOfPurposeOfEntry ∧
      (f.respondentRefusesConsentAfterDemand →
        f.refusalConstitutesContemptOfCourt) :=
  ⟨h.1, h.2.1, h.2.2.1⟩


end DomesticViolenceAct
