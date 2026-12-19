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

/-- Topics 7–8: records the basic reception facts and the universal
no-turn-away rule. The specific dispatch route and topic 11 criminal
docket obligation are modelled separately with their own triggers. -/
structure NIComplaintReceptionFacts where
  reportReceivedByCSCOrMember : Prop
  reportTreatedSeriously : Prop
  noComplainantTurnedAway : Prop

def NIComplaintReceptionCompliant (f : NIComplaintReceptionFacts) : Prop :=
  f.reportReceivedByCSCOrMember ∧ f.reportTreatedSeriously ∧
    f.noComplainantTurnedAway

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
    (f.reasonableSuspicionAssessment.Valid ∧
      f.reasonableSuspicionAssessment.decisionMaker = .sapsMember) ∧
    f.personWhoMayFurnishInformationInPrivateResidence

def NIPrivatePremisesEntryCompliant (f : NIPrivatePremisesEntryFacts) : Prop :=
  (f.entryWithoutWarrantUnderParagraph10_2 →
    (NIParagraph10_2EntryPowerAvailable f ∧
      f.entryForInterrogationAndStatementOnly ∧
      f.audibleDemandForAdmission ∧ f.purposeOfEntryAnnounced)) ∧
  (f.forceUsed →
    (f.entryWithoutWarrantUnderParagraph10_2 ∧
      f.occupierRefusesAdmission ∧
      f.forceNecessityAssessment.Valid ∧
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
  assistanceReasonablyRequired : Prop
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
        ((f.assistanceReasonablyRequired → f.reasonableAssistanceRendered) ∧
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
  memberAttendsScene : Prop
  personIsOrWasInDomesticRelationship : Prop
  actOfDomesticViolence : Prop
  offenceConstitutesOffenceInLaw : Prop
  offenceAgainstComplainant : Prop
  respondentAtScene : Prop
  reasonableSuspicionAssessment : ReasonableSuspicionAssessment
  statutoryReasonableBeliefAssessment : ReasonableBeliefAssessment
  offenceContainsElementOfViolence : Prop
  moreThanOneRespondentSuspected : Prop
  respondentArrestedWithoutWarrant : Prop
  allSuspectedRespondentsArrested : Prop
  sceneSecured : Prop
  separationNecessary : Prop
  complainantAndRespondentSeparated : Prop

/-- The Instruction's paragraph 10(3)(b) formulation: member suspicion
about any offence against a person in or formerly in a domestic relationship. -/
def NIParagraph10_3bInstructionThreshold
    (f : NIArrestAtSceneFacts) : Prop :=
  f.personIsOrWasInDomesticRelationship ∧
    f.offenceAgainstComplainant ∧
    f.reasonableSuspicionAssessment.Valid ∧
    f.reasonableSuspicionAssessment.decisionMaker = .sapsMember

/-- Domestic Violence Act s 3(1), as substituted with effect from 14 April
2023: the peace officer attends the incident scene and reasonably suspects
an act of domestic violence which constitutes an offence in law. -/
def DVASection3_1ArrestPowerAvailable
    (f : NIArrestAtSceneFacts) : Prop :=
  f.memberAttendsScene ∧ f.actOfDomesticViolence ∧
    f.offenceConstitutesOffenceInLaw ∧
    f.reasonableSuspicionAssessment.Valid ∧
    f.reasonableSuspicionAssessment.decisionMaker = .sapsMember

/-- The discretionary Instruction route is retained, but cannot be treated
as a statutory arrest power unless the distinct s 3(1) conditions also hold. -/
def NIParagraph10_3bDiscretionaryArrestAvailable
    (f : NIArrestAtSceneFacts) : Prop :=
  NIParagraph10_3bInstructionThreshold f ∧
    DVASection3_1ArrestPowerAvailable f

/-- The Instruction's paragraph 10(3)(c) wording is a suspicion threshold.
It is deliberately not equated with the Act's reasonable-grounds-belief test. -/
def NIParagraph10_3cInstructionThreshold
    (f : NIArrestAtSceneFacts) : Prop :=
  f.personIsOrWasInDomesticRelationship ∧
    f.offenceAgainstComplainant ∧
    f.respondentAtScene ∧
    f.offenceContainsElementOfViolence ∧
    f.reasonableSuspicionAssessment.Valid ∧
    f.reasonableSuspicionAssessment.decisionMaker = .sapsMember

/-- Domestic Violence Act s 3(2) requires a peace officer's reasonable
grounds belief, not merely the Instruction's reasonable-suspicion wording. -/
def DVASection3_2ArrestRequired
    (f : NIArrestAtSceneFacts) : Prop :=
  f.memberAttendsScene ∧ f.respondentAtScene ∧
    f.actOfDomesticViolence ∧
    f.offenceContainsElementOfViolence ∧
    f.statutoryReasonableBeliefAssessment.Valid ∧
    f.statutoryReasonableBeliefAssessment.decisionMaker = .sapsMember

/-- The Instruction's paragraph 10(3)(c) suspicion trigger is broader
in formulation than the Act's s 3(2) reasonable-grounds-belief trigger.
This predicate exposes the gap rather than treating the standards as
equivalent. -/
def NIParagraph10_3cInstructionStatutoryConflict
    (f : NIArrestAtSceneFacts) : Prop :=
  NIParagraph10_3cInstructionThreshold f ∧
    ¬ DVASection3_2ArrestRequired f

def NIArrestAtSceneCompliant (f : NIArrestAtSceneFacts) : Prop :=
  f.sceneSecured ∧
    (f.separationNecessary → f.complainantAndRespondentSeparated) ∧
    (f.respondentArrestedWithoutWarrant →
      NIParagraph10_3bDiscretionaryArrestAvailable f ∨
        DVASection3_2ArrestRequired f) ∧
    (DVASection3_2ArrestRequired f →
      (f.respondentArrestedWithoutWarrant ∧
        (f.moreThanOneRespondentSuspected →
          f.allSuspectedRespondentsArrested)))

/-- Firearms Control Act s 110(1) applies CPA Chapter 2, with the
necessary changes, to entry, search and seizure of its listed firearm-control
articles. Section 110(1) is an incorporation provision, not a freestanding
warrantless power: a no-warrant search or entry must independently satisfy
the applicable CPA Chapter 2 gateway (including ss 22 or 25(3), as the facts
and operation require). Section 110(2) adds the specified s 20(d) ground. -/
structure NIChapter2ArticleGrounds where
  articleConcernedInOffence : Prop
  articleMayAffordEvidence : Prop
  articleIntendedForOffence : Prop
  firearmOrAmmunitionWithPersonWhoseConditionCausesIncapacityOrDanger : Prop

def NIChapter2ArticleGrounds.Satisfied
    (g : NIChapter2ArticleGrounds) : Prop :=
  g.articleConcernedInOffence ∨ g.articleMayAffordEvidence ∨
    g.articleIntendedForOffence ∨
    g.firearmOrAmmunitionWithPersonWhoseConditionCausesIncapacityOrDanger

/-- Firearms Control Act s 110(1) is confined to the articles it lists:
firearms, muzzle-loading firearms, imitation firearms, airguns, devices and
ammunition. The Instruction's broader phrase "any weapon" is not silently
treated as expanding that statutory list. -/
structure NIChapter2WarrantlessSearchAssessment where
  articleWithinFirearmsControlAct110_1Scope : Prop
  articleGrounds : NIChapter2ArticleGrounds
  consentToSearchAndSeizure : Prop
  reasonableGroundsWarrantWouldIssue : Prop
  delayWouldDefeatObjectOfSearch : Prop

def NIChapter2WarrantlessSearchAssessment.Available
    (a : NIChapter2WarrantlessSearchAssessment) : Prop :=
  a.articleWithinFirearmsControlAct110_1Scope ∧
    a.articleGrounds.Satisfied ∧
    (a.consentToSearchAndSeizure ∨
      (a.reasonableGroundsWarrantWouldIssue ∧
        a.delayWouldDefeatObjectOfSearch))

/-- Criminal Procedure Act s 27 governs force against resistance during a
lawful search/entry: force must be reasonably necessary and ordinarily
follows audible demand and notice of purpose. Section 27(2) disapplies that
proviso where there are reasonable grounds to think the article may be
destroyed or disposed of if the demand is made. -/
structure NIChapter2ForceAssessment where
  forceUsedAgainstResistance : Prop
  forceReasonablyNecessary : Prop
  audibleDemandAndPurposeNotice : Prop
  reasonableGroundsArticleMayBeDestroyedOrDisposed : Prop

def NIChapter2ForceAssessment.Compliant
    (a : NIChapter2ForceAssessment) : Prop :=
  a.forceUsedAgainstResistance →
    (a.forceReasonablyNecessary ∧
      (a.audibleDemandAndPurposeNotice ∨
        a.reasonableGroundsArticleMayBeDestroyedOrDisposed))


/-- Operative FCA s 102(2) Registrar safeguards, on the pre-2006
provisions still in force: sworn information, hand-delivered notice to
appear at a specified time/place, reasonable opportunity to advance reasons,
due consideration of the matter, and the Registrar's satisfaction that a
s 102(1) ground is established. Later s 30 amendments to Act 28 of 2006
must not be imported unless their commencement is established. -/
structure FCASection102RegistrarDecisionFacts where
  declarationIssued : Prop
  informationInStatementUnderOathOrAffirmation : Prop
  noticeDeliveredByHandCallingPersonToAppearAtSpecifiedTimeAndPlace : Prop
  reasonableOpportunityToAdvanceReasons : Prop
  matterDulyConsidered : Prop
  registrarSatisfiedPersonIsUnfitOnSection102_1Ground : Prop
  firearmDeclarationReliesSolelyOnSameConvictionFactsRejectedByCourtUnderSection103_1_or_2 : Prop

def FCASection102RegistrarDecisionCompliant
    (f : FCASection102RegistrarDecisionFacts) : Prop :=
  f.declarationIssued →
    (f.informationInStatementUnderOathOrAffirmation ∧
      f.noticeDeliveredByHandCallingPersonToAppearAtSpecifiedTimeAndPlace ∧
      f.reasonableOpportunityToAdvanceReasons ∧
      f.matterDulyConsidered ∧
      f.registrarSatisfiedPersonIsUnfitOnSection102_1Ground ∧
      ¬ f.firearmDeclarationReliesSolelyOnSameConvictionFactsRejectedByCourtUnderSection103_1_or_2)

/-- Act 28 of 2006 s 30(f) proposed replacement of FCA s 102(2)(c).
SAFLII/Juta identify this text as subject to proclamation. Keep its
specified evidence-consideration test separate from the operative
pre-amendment duty to duly consider the matter. -/
structure FCASection102UncommencedEvidenceSafeguardFacts where
  personAdvancedReasonsSubmissionsOrEvidenceUnderOathOrAffirmation : Prop
  registrarConsideredThoseReasonsSubmissionsAndEvidence : Prop
  otherSwornInformationOrEvidenceAtRegistrarsDisposal : Prop
  registrarConsideredOtherSwornInformationOrEvidence : Prop

def FCASection102UncommencedEvidenceSafeguardCompliant
    (f : FCASection102UncommencedEvidenceSafeguardFacts) : Prop :=
  (f.personAdvancedReasonsSubmissionsOrEvidenceUnderOathOrAffirmation →
    f.registrarConsideredThoseReasonsSubmissionsAndEvidence) ∧
  (f.otherSwornInformationOrEvidenceAtRegistrarsDisposal →
    f.registrarConsideredOtherSwornInformationOrEvidence)

/-- Act 28 of 2006 s 30(g)–(h): the proposed extension of the existing
s 102(2)(e) prior-court safeguard to muzzle-loading firearms and the
s 102(2A) non-attendance inquiry power are recorded as enacted-but-
uncommenced provisions, not current operative law. -/
structure FCASection102UncommencedAmendmentFacts where
  declarationIssued : Prop
  muzzleLoadingFirearmDeclarationReliesSolelyOnSameConvictionFactsRejectedByCourtUnderSection103_1_or_2 : Prop
  inquiryProceedsAtNotifiedTime : Prop
  proofNoticeDulyDeliveredOrTendered : Prop
  personCompliesWithNotice : Prop

def FCASection102UncommencedMuzzleLoadingPriorCourtSafeguard
    (f : FCASection102UncommencedAmendmentFacts) : Prop :=
  f.declarationIssued →
    ¬ f.muzzleLoadingFirearmDeclarationReliesSolelyOnSameConvictionFactsRejectedByCourtUnderSection103_1_or_2

def FCASection102UncommencedInquiryMayProceed
    (f : FCASection102UncommencedAmendmentFacts) : Prop :=
  f.inquiryProceedsAtNotifiedTime →
    f.proofNoticeDulyDeliveredOrTendered

/-- Operative FCA s 102(3): a person appearing under the Registrar's
notice has distinct rights to representation, to request that a statement
maker be called, and to examine a person called under subsection (1) or
(3)(b). The model records exercise and observance of each right separately. -/
structure FCASection102AppearanceRightsFacts where
  personAppearsPursuantToNotice : Prop
  personElectsLegalRepresentation : Prop
  legalRepresentationPermitted : Prop
  personRequestsRegistrarToCallStatementMaker : Prop
  requestToCallWitnessPermitted : Prop
  witnessCalledUnderSection102_1_or_3b : Prop
  personElectsToExamineCalledPerson : Prop
  examinationOrExaminationByLegalRepresentativePermitted : Prop

def FCASection102AppearanceRightsCompliant
    (f : FCASection102AppearanceRightsFacts) : Prop :=
  f.personAppearsPursuantToNotice →
    ((f.personElectsLegalRepresentation →
        f.legalRepresentationPermitted) ∧
      (f.personRequestsRegistrarToCallStatementMaker →
        f.requestToCallWitnessPermitted) ∧
      (f.witnessCalledUnderSection102_1_or_3b ∧
        f.personElectsToExamineCalledPerson →
          f.examinationOrExaminationByLegalRepresentativePermitted))

/-- Detailed FCA s 102(4) interface. CPA s 183 applies with necessary
changes to the person called under s 102(2)(a) and every witness called
under s 102; CPA s 181 applies with necessary changes to a witness whose
appearance was requested under s 102(3)(b). Because s 183 is adapted, the
written-advice trigger is recorded as an explicit fact; the model does not
assume the literal criminal-proceedings/police-official wording transfers
unchanged to the Registrar inquiry. -/
structure FCASection102WitnessProcedureFacts where
  personCalledUnderSection102_2a : Prop
  witnessCalledUnderSection102 : Prop
  CPASection183AppliedWithNecessaryChanges : Prop
  writtenAdviceUnderAdaptedSection183 : Prop
  addressKeptCurrentUntilReleaseOrFinalDisposal : Prop
  inquiryFinallyDisposedOrOfficiallyAdvisedNoLongerRequired : Prop
  witnessAppearanceRequestedUnderSection102_3b : Prop
  CPASection181AppliedWithNecessaryChanges : Prop
  subpoenaServed : Prop
  subpoenaServedOutsideRelevantMagisterialDistrict : Prop
  witnessRequiredToTravelToInquiry : Prop
  necessaryExpensesDemanded : Prop
  necessaryTravelAndSojournExpensesPaidAtService : Prop

def FCASection102CPA183AddressDutySatisfied
    (f : FCASection102WitnessProcedureFacts) : Prop :=
  ¬ f.writtenAdviceUnderAdaptedSection183 ∨
    f.inquiryFinallyDisposedOrOfficiallyAdvisedNoLongerRequired ∨
    f.addressKeptCurrentUntilReleaseOrFinalDisposal

/-- The incorporated s 183(2) offence trigger is kept separate from
procedural compliance. No penalty amount is imported into this model. -/
def FCASection102CPA183OffenceTriggered
    (f : FCASection102WitnessProcedureFacts) : Prop :=
  f.writtenAdviceUnderAdaptedSection183 ∧
    ¬ f.inquiryFinallyDisposedOrOfficiallyAdvisedNoLongerRequired ∧
    ¬ f.addressKeptCurrentUntilReleaseOrFinalDisposal

/-- CPA s 181 pre-payment is due only where the requested witness is
subpoenaed outside the relevant magisterial district, must travel, and
demands the necessary travel and sojourn expenses. -/
def FCASection102CPA181ExpensesDue
    (f : FCASection102WitnessProcedureFacts) : Prop :=
  f.witnessAppearanceRequestedUnderSection102_3b ∧
    f.subpoenaServed ∧
    f.subpoenaServedOutsideRelevantMagisterialDistrict ∧
    f.witnessRequiredToTravelToInquiry ∧
    f.necessaryExpensesDemanded

def FCASection102WitnessProcedureCompliant
    (f : FCASection102WitnessProcedureFacts) : Prop :=
  ((f.personCalledUnderSection102_2a ∨ f.witnessCalledUnderSection102) →
    f.CPASection183AppliedWithNecessaryChanges) ∧
  (f.writtenAdviceUnderAdaptedSection183 →
    (f.personCalledUnderSection102_2a ∨ f.witnessCalledUnderSection102)) ∧
  FCASection102CPA183AddressDutySatisfied f ∧
  (f.witnessAppearanceRequestedUnderSection102_3b →
    f.CPASection181AppliedWithNecessaryChanges) ∧
  (FCASection102CPA181ExpensesDue f →
    f.necessaryTravelAndSojournExpensesPaidAtService)

/-- FCA s 133(1): categories of adverse administrative decisions
carrying a statutory appeal to the Appeal Board. -/
structure FCASection133AppealEligibilityFacts where
  applicationRefused : Prop
  instrumentCancelled : Prop
  instrumentIssuedSubjectToCondition : Prop
  adverseAdministrativeDecisionNoticeReceived : Prop

def FCASection133AppealEligible (f : FCASection133AppealEligibilityFacts) : Prop :=
  f.applicationRefused ∨ f.instrumentCancelled ∨
    f.instrumentIssuedSubjectToCondition ∨ f.adverseAdministrativeDecisionNoticeReceived

/-- FCA s 133(3): fresh evidence is admissible only with a reasonable
explanation for not presenting it to the Registrar timeously and sufficient
opportunity for the Registrar to verify and answer it. -/
structure FCASection133FreshEvidenceFacts where
  evidenceNotBeforeRegistrar : Prop
  reasonableExplanationForLatePresentation : Prop
  registrarGivenSufficientOpportunityToVerifyAndRespond : Prop

def FCASection133FreshEvidenceAdmissible (f : FCASection133FreshEvidenceFacts) : Prop :=
  f.evidenceNotBeforeRegistrar →
    (f.reasonableExplanationForLatePresentation ∧
      f.registrarGivenSufficientOpportunityToVerifyAndRespond)

/-- Firearms Control Regulations reg 91: filing, response and decision
clocks are represented separately. Late filing requires condonation on
good cause; the appeal is not treated as an automatic stay. -/
structure FCARegulation91AppealFacts where
  appealLodged : Prop
  appealWithin90DaysOfRegistrarDecision : Prop
  lateAppealCondonedOnGoodCause : Prop
  appealNoticeInAnnexureAForm : Prop
  decisionAndDateIdentified : Prop
  groundsOfAppealIdentified : Prop
  writtenSubmissionsAttached : Prop
  regulation89cNotificationAttached : Prop
  receiptAcknowledgedInWriting : Prop
  decisionMakingOfficialNotifiedAndDocumentsSupplied : Prop
  officialResponseWithin21Days : Prop
  appealFinalisedWithin45DaysAfter21DayPeriod : Prop
  outcomeNotifiedWithin14DaysOfDecision : Prop
  boardRequestedOralSubmissions : Prop
  bothPartiesGivenOpportunityForOralSubmissions : Prop

def FCARegulation91AppealCompliant (f : FCARegulation91AppealFacts) : Prop :=
  f.appealLodged →
    ((f.appealWithin90DaysOfRegistrarDecision ∨ f.lateAppealCondonedOnGoodCause) ∧
      f.appealNoticeInAnnexureAForm ∧ f.decisionAndDateIdentified ∧
      f.groundsOfAppealIdentified ∧ f.writtenSubmissionsAttached ∧
      f.regulation89cNotificationAttached ∧ f.receiptAcknowledgedInWriting ∧
      f.decisionMakingOfficialNotifiedAndDocumentsSupplied ∧
      f.officialResponseWithin21Days ∧
      f.appealFinalisedWithin45DaysAfter21DayPeriod ∧
      f.outcomeNotifiedWithin14DaysOfDecision ∧
      (f.boardRequestedOralSubmissions →
        f.bothPartiesGivenOpportunityForOralSubmissions))

/-- FCA s 133(4): an appeal pending before the Board does not, by itself,
excuse compliance with the Act. -/
def FCASection133PendingAppealNoSuspension
    (appealPending : Prop) (statutoryObligationContinues : Prop) : Prop :=
  appealPending → statutoryObligationContinues

/-- FCA s 104(1): on a s 102 declaration, the person's competency
certificates, licences, authorisations and permits cease to be valid from
the declaration date. An appeal does not suspend unfitness. The 2006
muzzle-loading extensions remain outside this operative firearm-only model. -/
structure FCASection104StatusFacts where
  personDeclaredUnfitUnderSection102 : Prop
  instrumentsCeaseToBeValidFromDeclarationDate : Prop
  appealNoted : Prop
  unfitnessRemainsPendingAppeal : Prop

def FCASection104StatusCompliant (f : FCASection104StatusFacts) : Prop :=
  f.personDeclaredUnfitUnderSection102 →
    (f.instrumentsCeaseToBeValidFromDeclarationDate ∧
      (f.appealNoted → f.unfitnessRemainsPendingAppeal))

/-- FCA s 104(2): instruments, firearms and ammunition must be surrendered
to the nearest police station within 24 hours of unfitness. -/
structure FCASection104SurrenderFacts where
  personDeclaredUnfitUnderSection102 : Prop
  instrumentsSurrenderedWithin24Hours : Prop
  firearmsSurrenderedWithin24Hours : Prop
  ammunitionSurrenderedWithin24Hours : Prop

def FCASection104SurrenderCompliant (f : FCASection104SurrenderFacts) : Prop :=
  f.personDeclaredUnfitUnderSection102 →
    (f.instrumentsSurrenderedWithin24Hours ∧
      f.firearmsSurrenderedWithin24Hours ∧ f.ammunitionSurrenderedWithin24Hours)

/-- FCA s 104(3), operative firearm-only text: following an unsuccessful
appeal disposal is due within 60 days of finalisation; with no appeal the
clock runs from receipt of the Registrar's written notice. Good-cause
extension is modelled separately from timely disposal. -/
structure FCASection104DisposalFacts where
  firearmSurrendered : Prop
  appealLodged : Prop
  appealUnsuccessful : Prop
  appealFinalised : Prop
  noAppealLodged : Prop
  registrarWrittenNoticeReceived : Prop
  disposedWithinApplicable60Days : Prop
  registrarExtendedPeriodOnGoodCause : Prop
  60DayPeriodExpiredWithoutDisposal : Prop
  firearmAndAmmunitionForfeitedToState : Prop

def FCASection104DisposalCompliant (f : FCASection104DisposalFacts) : Prop :=
  (f.firearmSurrendered ∧ f.appealLodged ∧ f.appealUnsuccessful ∧ f.appealFinalised →
    (f.disposedWithinApplicable60Days ∨ f.registrarExtendedPeriodOnGoodCause)) ∧
  (f.firearmSurrendered ∧ f.noAppealLodged ∧ f.registrarWrittenNoticeReceived →
    (f.disposedWithinApplicable60Days ∨ f.registrarExtendedPeriodOnGoodCause)) ∧
  (f.60DayPeriodExpiredWithoutDisposal → f.firearmAndAmmunitionForfeitedToState)

/-- FCA s 104(4) additional-licence lapse rule and s 104(5)–(6) relief:
an additional licence lapses if no replacement application is made within
30 days of the relevant appeal milestone; set-aside decisions require
return of items; after five years a fresh application may be made subject
to s 9(3)(b) and the Act. -/
structure FCASection104ReliefFacts where
  holderOfAdditionalLicence : Prop
  appealTimeElapsedWithoutAppeal : Prop
  appealFinalisedWithoutAffectingUnfitness : Prop
  newLicenceApplicationWithin30Days : Prop
  additionalLicenceLapses : Prop
  unfitnessDecisionSetAside : Prop
  seizedOrSurrenderedItemsReturned : Prop
  fiveYearsElapsedFromUnfitnessDecision : Prop
  newApplicationMadeInAccordanceWithAct : Prop

def FCASection104ReliefCompliant (f : FCASection104ReliefFacts) : Prop :=
  (f.holderOfAdditionalLicence ∧
      (f.appealTimeElapsedWithoutAppeal ∨ f.appealFinalisedWithoutAffectingUnfitness) ∧
      ¬ f.newLicenceApplicationWithin30Days → f.additionalLicenceLapses) ∧
  (f.unfitnessDecisionSetAside → f.seizedOrSurrenderedItemsReturned) ∧
  (f.fiveYearsElapsedFromUnfitnessDecision →
    f.newApplicationMadeInAccordanceWithAct)

/- The Domestic Violence Act s 3A private-residence entry power is/- The Domestic Violence Act s 3A private-residence entry power is
modelled separately in NIPrivatePremisesEntryFacts. It is not a substitute
for this FCA s 110 / CPA Chapter 2 route, and this route does not enlarge
the limited interrogation-and-statement purpose of DVA s 3A. -/
/-- The Instruction directs use of the Firearms Control Act s 102(1)(a)-(e)
purposes. These five referenced grounds are represented explicitly; the
separately inserted s 102(1)(aA) Protection from Harassment Act ground is
not silently added to the Instruction's stated range. -/
structure NISection102PurposeGrounds where
  finalDomesticViolenceProtectionOrder : Prop
  intentionToKillOrInjureByFirearmOrDangerousWeapon : Prop
  possessionNotInInterestsDueToConditionViolenceOrSubstance : Prop
  failureToTakePrescribedFirearmSafekeepingSteps : Prop
  falseOrMisleadingInformationProvidedUnderFirearmsControlAct : Prop

def NISection102PurposeGrounds.Satisfied
    (g : NISection102PurposeGrounds) : Prop :=
  g.finalDomesticViolenceProtectionOrder ∨
    g.intentionToKillOrInjureByFirearmOrDangerousWeapon ∨
    g.possessionNotInInterestsDueToConditionViolenceOrSubstance ∨
    g.failureToTakePrescribedFirearmSafekeepingSteps ∨
    g.falseOrMisleadingInformationProvidedUnderFirearmsControlAct

/-- Criminal Procedure Act s 25(1) warrant gateway. The ordinary route
requires sworn information and reasonable grounds for an offence or its
preparation in/on the premises, within the issuing magistrate/justice's
area. Section 25(1A) supplies the defined cross-jurisdiction exception for
the offences listed in CPA s 21(1A)(a)-(d). -/
structure NIChapter2Section25WarrantAssessment where
  issuedByMagistrateOrJustice : Prop
  informationOnOath : Prop
  reasonableGroundsStateSecurityOrLawAndOrderThreatenedByMeeting : Prop
  reasonableGroundsOffenceOrPreparationAtPremises : Prop
  withinIssuingAuthorityArea : Prop
  section21_1AListedOffence : Prop

def NIChapter2Section25WarrantAssessment.SubstantiveGrounds
    (a : NIChapter2Section25WarrantAssessment) : Prop :=
  a.reasonableGroundsStateSecurityOrLawAndOrderThreatenedByMeeting ∨
    a.reasonableGroundsOffenceOrPreparationAtPremises

def NIChapter2Section25WarrantAssessment.TerritorialCompetence
    (a : NIChapter2Section25WarrantAssessment) : Prop :=
  a.withinIssuingAuthorityArea ∨ a.section21_1AListedOffence

def NIChapter2Section25WarrantAssessment.Available
    (a : NIChapter2Section25WarrantAssessment) : Prop :=
  a.issuedByMagistrateOrJustice ∧
    a.informationOnOath ∧ a.SubstantiveGrounds ∧ a.TerritorialCompetence

/-- CPA s 25(1)(i)-(iii) limits execution to a reasonable time and the
specified investigation/prevention, section 20 search and consequential
seizure purposes. Search requires reasonable grounds to suspect the
section 20 article is at the premises; seizure is confined to an article
found through that authorised search. -/
structure NIChapter2Section25Execution where
  entryAtReasonableTime : Prop
  investigationOrPreventionPurpose : Prop
  searchForSection20Article : Prop
  section20ArticleGrounds : NIChapter2ArticleGrounds
  articleAtPremisesSuspicionAssessment : ReasonableSuspicionAssessment
  articleFoundByAuthorisedSearch : Prop
  seizureOfArticleFound : Prop

def NIChapter2Section25Execution.PurposeCompliant
    (a : NIChapter2Section25Execution) : Prop :=
  (a.investigationOrPreventionPurpose ∨
    (a.searchForSection20Article ∧
      a.section20ArticleGrounds.Satisfied ∧
      a.articleAtPremisesSuspicionAssessment.Valid ∧
      a.articleAtPremisesSuspicionAssessment.decisionMaker = .sapsMember ∧
      a.articleAtPremisesSuspicionAssessment.reasonableSuspicionFound)) ∧
    (a.seizureOfArticleFound →
      (a.searchForSection20Article ∧
        a.section20ArticleGrounds.Satisfied ∧
        a.articleAtPremisesSuspicionAssessment.Valid ∧
        a.articleAtPremisesSuspicionAssessment.decisionMaker = .sapsMember ∧
        a.articleAtPremisesSuspicionAssessment.reasonableSuspicionFound ∧
        a.articleFoundByAuthorisedSearch))

/-- CPA s 25(3) permits warrantless action under s 25(1)(i)-(iii) only
where the police official reasonably believes both that a warrant would
issue on application and that delay would defeat its object. The belief is
evidence-supported and attributed to the SAPS member in this model. -/
structure NIChapter2Section25WarrantlessEntryAssessment where
  entryWithoutWarrant : Prop
  warrantWouldIssueAssessment : ReasonableBeliefAssessment
  delayWouldDefeatObjectAssessment : ReasonableBeliefAssessment
  execution : NIChapter2Section25Execution

def NIChapter2Section25WarrantlessEntryAssessment.Available
    (a : NIChapter2Section25WarrantlessEntryAssessment) : Prop :=
  a.entryWithoutWarrant ∧
    a.warrantWouldIssueAssessment.Valid ∧
    a.warrantWouldIssueAssessment.decisionMaker = .sapsMember ∧
    a.warrantWouldIssueAssessment.reasonableBeliefFound ∧
    a.delayWouldDefeatObjectAssessment.Valid ∧
    a.delayWouldDefeatObjectAssessment.decisionMaker = .sapsMember ∧
    a.delayWouldDefeatObjectAssessment.reasonableBeliefFound ∧
    a.execution.entryAtReasonableTime ∧
    a.execution.PurposeCompliant

/-- CPA s 25(1)-(3): execution under warrant requires a valid s 25(1)
warrant and compliance with its statutory time/purpose limits; warrantless
execution must independently satisfy the cumulative s 25(3) conditions. -/
structure NIChapter2PremisesEntryAssessment where
  entryAttempted : Prop
  warrantIssued : Prop
  warrantInForce : Prop
  warrantAssessment : NIChapter2Section25WarrantAssessment
  execution : NIChapter2Section25Execution
  warrantlessAssessment : NIChapter2Section25WarrantlessEntryAssessment

def NIChapter2PremisesEntryAssessment.Compliant
    (a : NIChapter2PremisesEntryAssessment) : Prop :=
  a.entryAttempted →
    ((a.warrantIssued ∧ a.warrantInForce ∧
        a.warrantAssessment.Available ∧
        a.execution.entryAtReasonableTime ∧
        a.execution.PurposeCompliant) ∨
      (¬ a.warrantIssued ∧
        a.warrantAssessment.SubstantiveGrounds ∧
        a.warrantAssessment.TerritorialCompetence ∧
        a.warrantlessAssessment.Available))

/-- Section 25 authority is relevant only where premises entry is
actually attempted. This general predicate includes both a valid s 25(1)
warrant route and the separate cumulative s 25(3) warrantless route. -/
def NIChapter2PremisesEntryAssessment.AuthorityAvailable
    (a : NIChapter2PremisesEntryAssessment) : Prop :=
  a.entryAttempted ∧ a.Compliant

/-- For the National Instruction's expressly warrantless topic 10(4)
action, only the s 25(3) branch can be an alternative no-warrant entry
basis. A s 25(1) warrant cannot be used to justify an action described as
occurring without a warrant. -/
def NIChapter2PremisesEntryAssessment.WarrantlessAuthorityAvailable
    (a : NIChapter2PremisesEntryAssessment) : Prop :=
  a.entryAttempted ∧ ¬ a.warrantIssued ∧ a.Compliant

/-- Topic 10(4): the Instruction's Firearms Control Act s 110(1) seizure
power is conditional on one of its two stated reason-to-believe grounds.
The separate CPA Chapter 2 warrantless-search and force constraints also
apply; firearm-licence and charge-recording duties remain distinct. -/
structure NIIncidentWeaponSeizureFacts where
  decisionMaker : OpenTexturedDecisionMaker
  reasonToBelieveAssessment : ReasonableBeliefAssessment
  threatOrIntentionToKillOrInjureWithWeapon : Prop
  personPossessesFirearm : Prop
  possessionNotInPersonOrOthersInterest : Prop
  physicalOrMentalCondition : Prop
  inclinationToViolence : Prop
  dependenceOnIntoxicatingLiquorOrNarcoticDrug : Prop
  searchWithoutWarrant : Prop
  seizureWithoutWarrant : Prop
  chapter2WarrantlessSearchAssessment : NIChapter2WarrantlessSearchAssessment
  chapter2PremisesEntryAssessment : NIChapter2PremisesEntryAssessment
  chapter2ForceAssessment : NIChapter2ForceAssessment
  section102PurposeGrounds : NISection102PurposeGrounds
  armOrAmmunitionSeized : Prop
  firearmSeized : Prop
  firearmLicenceChecked : Prop
  firearmUnlicensed : Prop
  relevantChargeRecorded : Prop

def NIWeaponSeizurePowerAvailable
    (f : NIIncidentWeaponSeizureFacts) : Prop :=
  f.decisionMaker = .sapsMember ∧
    (f.reasonToBelieveAssessment.Valid ∧
      f.reasonToBelieveAssessment.decisionMaker = .sapsMember) ∧
    (f.threatOrIntentionToKillOrInjureWithWeapon ∨
      (f.personPossessesFirearm ∧
        f.possessionNotInPersonOrOthersInterest ∧
        (f.physicalOrMentalCondition ∨ f.inclinationToViolence ∨
          f.dependenceOnIntoxicatingLiquorOrNarcoticDrug)))

def NIIncidentWeaponSeizureCompliant
    (f : NIIncidentWeaponSeizureFacts) : Prop :=
  ((f.searchWithoutWarrant ∨ f.seizureWithoutWarrant) →
    (NIWeaponSeizurePowerAvailable f ∧
      f.section102PurposeGrounds.Satisfied ∧
      (f.chapter2WarrantlessSearchAssessment.Available ∨
        f.chapter2PremisesEntryAssessment.WarrantlessAuthorityAvailable))) ∧
  f.chapter2PremisesEntryAssessment.Compliant ∧
  (f.chapter2ForceAssessment.Compliant) ∧
  (f.seizureWithoutWarrant → f.armOrAmmunitionSeized) ∧
  (f.firearmSeized →
    (f.armOrAmmunitionSeized ∧ f.firearmLicenceChecked ∧
      (f.firearmUnlicensed → f.relevantChargeRecorded)))

theorem ni_topic10_3c_multiple_respondents_all_arrested
    (f : NIArrestAtSceneFacts)
    (h : NIArrestAtSceneCompliant f)
    (hMandatory : DVASection3_2ArrestRequired f)
    (hMultiple : f.moreThanOneRespondentSuspected) :
    f.allSuspectedRespondentsArrested :=
  h.2.2.2 hMandatory |>.2 hMultiple

theorem ni_topic10_4_search_or_seizure_requires_reason_to_believe
    (f : NIIncidentWeaponSeizureFacts)
    (h : NIIncidentWeaponSeizureCompliant f)
    (hSearchOrSeizure : f.searchWithoutWarrant ∨ f.seizureWithoutWarrant) :
    NIWeaponSeizurePowerAvailable f :=
  (h.1 hSearchOrSeizure).1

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
      f.attendingMemberReportedToCommander ∧
      f.attendingMemberCommanderInformed)) ∧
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

/-- Topic 21(1): the Provincial Commissioner monitors compliance.
Where a member contravenes the National Instruction, the Provincial
Commissioner must ensure that the member's commander institutes disciplinary
steps and criminal charges where applicable. The trigger is not widened to
every breach of the Act: the paragraph expressly says "the National
Instruction". -/
structure NIProvincialImplementationOversightFacts where
  provincialCommissionerMonitorsCompliance : Prop
  memberContraventionOfInstructionIdentified : Prop
  provincialCommissionerEnsuresCommanderInstitutesDisciplinarySteps : Prop
  commanderInstitutedDisciplinarySteps : Prop
  criminalChargeApplicable : Prop
  provincialCommissionerEnsuresCommanderInstitutesCriminalCharge : Prop
  commanderInstitutedCriminalCharge : Prop

def NIProvincialImplementationOversightCompliant
    (f : NIProvincialImplementationOversightFacts) : Prop :=
  f.provincialCommissionerMonitorsCompliance ∧
    (f.memberContraventionOfInstructionIdentified →
      (f.provincialCommissionerEnsuresCommanderInstitutesDisciplinarySteps ∧
        f.commanderInstitutedDisciplinarySteps ∧
        (f.criminalChargeApplicable →
          (f.provincialCommissionerEnsuresCommanderInstitutesCriminalCharge ∧
            f.commanderInstitutedCriminalCharge))))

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
  multiStationRadioControlAreaExists : Prop
  radioControlRoomGivenRelevantContactDetails : Prop
  membersReceiveRegularDomesticViolenceTraining : Prop

def NIStationCommanderOperationalControlsCompliant
    (f : NIStationCommanderOperationalControls) : Prop :=
  f.supportDirectoryReviewedAtLeastEverySixMonths ∧
  f.directoryCopiesAvailableInCSCAndPatrolVehicles ∧
  f.localStationOrdersIssued ∧
  (f.multiStationRadioControlAreaExists →
    f.radioControlRoomGivenRelevantContactDetails) ∧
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
  reporterIdentityDisclosureRequiredByInterestsOfJustice : Prop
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
    (f.reporterIdentityDisclosureRequiredByInterestsOfJustice ∨
      f.adultReporterIdentityKeptConfidential)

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
    f.liaisedWithOtherRelevantLocalInstitutions) ∧
  (f.willingAndAbleSupportOrganisationsIdentified →
    (f.servicesRenderedByEachOrganisationRecorded ∧
     f.afterHoursWeekendHolidayAvailabilityRecorded ∧
     f.freeOrFeeBasisRecorded ∧
     f.organisationContactParticularsRecorded)) ∧
  f.hospitalsAmbulanceServicesAndMedicalPractitionersIncluded ∧
  f.directoryCompiled ∧
  f.originalDirectoryKeptByStationCommander ∧
  f.directoryUpdatedAtLeastEverySixMonths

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
  additionalStationSpecificTreatmentMatterDeemedNecessary : Prop
  correspondingAdditionalStationOrderIncluded : Prop

def NIStationOrdersCompliant (f : NIStationOrdersFacts) : Prop :=
  f.stationOrdersIssued ∧
    f.complainantMustBeInformedOfListedServices ∧
    f.methodOfInformingComplainantSpecified ∧
    f.assistanceStepsOnRequestSpecified ∧
    f.medicalTreatmentAccessStepsSpecified ∧
    (f.additionalStationSpecificTreatmentMatterDeemedNecessary →
      f.correspondingAdditionalStationOrderIncluded)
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
  endeavourMadeToObtainSufficientIncidentInformation : Prop
  vehicleDispatchedWithoutUnreasonableDelay : Prop
  appropriateRadioControlUnitOrStationUsed : Prop
  crewInformedOfViolenceOrThreat : Prop
  crewInformedOfComplainantIdentity : Prop
  crewInformedWhetherRespondentHasFirearm : Prop
  complainantReportsInPersonAtCSC : Prop
  paragraph9_2_a_to_dStepsTaken : Prop
  incidentReportedToService : Prop
  reportMadeToMember : Prop
  personTreatedProfessionally : Prop
  personReassuredReportTakenSeriouslyAndInvestigated : Prop
  personTurnedAway : Prop

def NIComplaintIntakeDispatchCompliant
    (f : NIComplaintIntakeDispatchFacts) : Prop :=
  ((f.telephoneReportByComplainantOrOtherPerson ∨
    f.inPersonReportByOtherThanComplainantAtCSC) →
      (f.endeavourMadeToObtainSufficientIncidentInformation ∧
       f.vehicleDispatchedWithoutUnreasonableDelay ∧
       f.appropriateRadioControlUnitOrStationUsed ∧
       f.crewInformedOfViolenceOrThreat ∧
       f.crewInformedOfComplainantIdentity ∧
       f.crewInformedWhetherRespondentHasFirearm)) ∧
  (f.complainantReportsInPersonAtCSC →
    f.paragraph9_2_a_to_dStepsTaken) ∧
  ((f.incidentReportedToService ∨
    f.telephoneReportByComplainantOrOtherPerson ∨
    f.inPersonReportByOtherThanComplainantAtCSC ∨
    f.complainantReportsInPersonAtCSC) → ¬ f.personTurnedAway) ∧
  (f.reportMadeToMember →
    (f.personTreatedProfessionally ∧
      f.personReassuredReportTakenSeriouslyAndInvestigated))

/-- Topic 8(5)(c): the identity of an adult reporter is confidential. -/
structure NIAdultReporterConfidentialityFacts where
  adultReportMade : Prop
  interestsOfJusticeRequireDisclosure : Prop
  reporterIdentityKeptConfidential : Prop

def NIAdultReporterConfidentialityCompliant
    (f : NIAdultReporterConfidentialityFacts) : Prop :=
  f.adultReportMade →
    (f.interestsOfJusticeRequireDisclosure ∨
      f.reporterIdentityKeptConfidential)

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
  exemptionGrantedByCivilianSecretariat : Prop

def NIMisconductDisciplineCompliant (f : NIMisconductDisciplineFacts) : Prop :=
  (f.memberFailedActOrInstructionObligation →
    (f.memberCommanderInstitutedDisciplinaryProceedings ∨
      f.exemptionGrantedByCivilianSecretariat)) ∧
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
  exemptionGrantedByCivilianSecretariat : Prop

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
    f.provincialOfficeInformedCommissionerOfSecretariatStatus) ∧
  (f.exemptionGrantedByCivilianSecretariat →
    (f.commanderOfDefaultingMember ∧
      f.commanderConsidersNoDisciplineShouldBeInstituted ∧
      f.exemptionApplicationSentToCivilianSecretariat ∧
      f.fullReportWithReasonsAttached ∧
      f.applicationForwardedToDistrictWithin30DaysOfComplaint ∧
      f.districtCommissionerAgreesNoDiscipline ∧
      f.districtSubmissionToProvincialCommissionerWithin14Days ∧
      f.provincialCommissionerAgreesNoDiscipline ∧
      f.provincialCommissionerImmediatelySubmitsToProvincialSecretariat))

/-- An exemption is the only route by which the default disciplinary
proceeding duty can be displaced. A granted exemption requires the complete
commander/district/provincial application chain. -/
def NIMisconductResolutionCompliant
    (discipline : NIMisconductDisciplineFacts)
    (exemption : NIExemptionApplicationFacts) : Prop :=
  NIMisconductDisciplineCompliant discipline ∧
    (discipline.exemptionGrantedByCivilianSecretariat →
      (exemption.exemptionGrantedByCivilianSecretariat ∧
        NIExemptionApplicationCompliant exemption))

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
