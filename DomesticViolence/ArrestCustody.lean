import DomesticViolence.ArrestAndEntry

namespace DomesticViolenceAct

/-! ## Criminal Procedure Act s 39(3) — legal custody effect -/

structure CPAArrestCustodyEffectFacts where
  detainedPersonIdentity : Nat
  placedInLawfulCustody : Prop
  remainsInCustodyUntilLawfulDischargeOrRelease : Prop
  dischargedOrReleased : Prop
  dischargeOrReleaseIsLawful : Prop

def CPAArrestCustodyEffectCompliant
    (f : CPAArrestCustodyEffectFacts) : Prop :=
  f.placedInLawfulCustody ∧
    f.remainsInCustodyUntilLawfulDischargeOrRelease ∧
    (f.dischargedOrReleased → f.dischargeOrReleaseIsLawful)

/-- The legal custody effect under CPA s 39(3) is attached to the same
respondent as the section 3 arrest execution. -/
structure Section3ArrestCustodyEffectLink where
  execution : Section3ArrestExecutionLink
  effect : CPAArrestCustodyEffectFacts

def Section3ArrestCustodyEffectLinkedCompliant
    (link : Section3ArrestCustodyEffectLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
    link.execution.arrestedRespondentIdentity =
      link.effect.detainedPersonIdentity ∧
    CPAArrestCustodyEffectCompliant link.effect

theorem section3_arrest_custody_effect_requires_same_person
    (link : Section3ArrestCustodyEffectLink)
    (h : Section3ArrestCustodyEffectLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity =
      link.effect.detainedPersonIdentity :=
  h.2.1

theorem section3_arrest_custody_effect_requires_lawful_custody
    (link : Section3ArrestCustodyEffectLink)
    (h : Section3ArrestCustodyEffectLinkedCompliant link) :
    CPAArrestCustodyEffectCompliant link.effect :=
  h.2.2

/-! ## Criminal Procedure Act s 49 — force in effecting arrest -/

/-- CPA s 49(2): force is available only during an attempted arrest that is
clear to the suspect, where the suspect resists or flees and cannot be
arrested without force. The force must be reasonably necessary and
proportional. -/
structure CPAArrestForceFacts where
  suspectIdentity : Nat
  arrestorIdentity : Nat
  arrestorAuthorisedToArrestOrAssist : Prop
  suspectReasonablySuspectedOfCommittingOrHavingCommittedAnOffence : Prop
  arrestAttempted : Prop
  arrestAttemptClearToSuspect : Prop
  suspectResists : Prop
  suspectFlees : Prop
  cannotArrestWithoutForce : Prop
  forceUsed : Prop
  forceReasonablyNecessary : Prop
  forceProportional : Prop
  deadlyForceUsed : Prop
  suspectThreatensSeriousViolenceToAnyPerson : Prop
  reasonableGroundsForSeriousBodilyHarmOffence : Prop
  noOtherReasonableMeansOfEffectingArrest : Prop

def CPAArrestForceCompliant (f : CPAArrestForceFacts) : Prop :=
  (f.forceUsed →
    (f.arrestorAuthorisedToArrestOrAssist ∧
      f.suspectReasonablySuspectedOfCommittingOrHavingCommittedAnOffence ∧
      f.arrestAttempted ∧
      f.arrestAttemptClearToSuspect ∧
      (f.suspectResists ∨ f.suspectFlees) ∧
      f.cannotArrestWithoutForce ∧
      f.forceReasonablyNecessary ∧
      f.forceProportional)) ∧
  (f.deadlyForceUsed →
    (f.forceUsed ∧
      (f.suspectThreatensSeriousViolenceToAnyPerson ∨
        (f.reasonableGroundsForSeriousBodilyHarmOffence ∧
          f.noOtherReasonableMeansOfEffectingArrest))))

/-- The CPA force assessment is attached to the same respondent as the
section 3 arrest execution. CPA s 39(1) physical manner and s 49 force are
kept as distinct legal questions. -/
structure Section3ArrestForceLink where
  execution : Section3ArrestExecutionLink
  force : CPAArrestForceFacts

def Section3ArrestForceLinkedCompliant
    (link : Section3ArrestForceLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
  link.execution.arrestedRespondentIdentity = link.force.suspectIdentity ∧
  CPAArrestForceCompliant link.force

theorem cpa_arrest_force_requires_authorised_arrestor
    (f : CPAArrestForceFacts)
    (h : CPAArrestForceCompliant f)
    (used : f.forceUsed) :
    f.arrestorAuthorisedToArrestOrAssist :=
  (h.1 used).1

theorem cpa_arrest_force_requires_reasonable_suspicion
    (f : CPAArrestForceFacts)
    (h : CPAArrestForceCompliant f)
    (used : f.forceUsed) :
    f.suspectReasonablySuspectedOfCommittingOrHavingCommittedAnOffence :=
  (h.1 used).2.1

theorem cpa_arrest_force_requires_necessity_and_proportionality
    (f : CPAArrestForceFacts)
    (h : CPAArrestForceCompliant f)
    (used : f.forceUsed) :
    f.forceReasonablyNecessary ∧ f.forceProportional := by
  rcases h.1 used with
    ⟨_, _, _, _, _, _, hNecessary, hProportional⟩
  exact ⟨hNecessary, hProportional⟩

theorem cpa_deadly_force_requires_statutory_gateway
    (f : CPAArrestForceFacts)
    (h : CPAArrestForceCompliant f)
    (used : f.deadlyForceUsed) :
    f.suspectThreatensSeriousViolenceToAnyPerson ∨
      (f.reasonableGroundsForSeriousBodilyHarmOffence ∧
        f.noOtherReasonableMeansOfEffectingArrest) :=
  (h.2 used).2

theorem section3_arrest_force_requires_same_respondent
    (link : Section3ArrestForceLink)
    (h : Section3ArrestForceLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity = link.force.suspectIdentity :=
  h.2.1

/-! ## Criminal Procedure Act s 50 — procedure after arrest -/

/- CPA s 50(2): ordinary court hours run from 09:00 until 16:00. -/
def CPA50WithinOrdinaryCourtHours (minutesAfterMidnight : Nat) : Prop :=
  540 ≤ minutesAfterMidnight ∧ minutesAfterMidnight < 960

structure CPA50InitialPostArrestFacts where
  arrestedPersonIdentity : Nat
  broughtToPoliceStationAsSoonAsPossible : Prop
  informedOfRightToInstituteBailProceedingsAsSoonAsReasonablyPossible : Prop

def CPA50InitialPostArrestCompliant
    (f : CPA50InitialPostArrestFacts) : Prop :=
  f.broughtToPoliceStationAsSoonAsPossible ∧
    f.informedOfRightToInstituteBailProceedingsAsSoonAsReasonablyPossible

/-- CPA s 50(1)(d)(ii): court-authorised detention where physical illness or
another physical condition prevents appearance. Application timing abstracts
the statutory before-expiry / next-succeeding-court-day alternatives. -/
structure CPA50IllnessExtensionFacts where
  physicalConditionPreventsAppearanceAtDeemedExpiry : Prop
  prosecutorApplicationMade : Prop
  applicationTimingCompliant : Prop
  medicalPractitionerCertificateProvided : Prop
  courtAuthorisedDetention : Prop
  courtSpecifiedPlace : Prop
  courtSpecifiedPeriod : Prop

def CPA50IllnessExtensionCompliant
    (f : CPA50IllnessExtensionFacts) : Prop :=
  f.physicalConditionPreventsAppearanceAtDeemedExpiry ∧
    f.prosecutorApplicationMade ∧
    f.applicationTimingCompliant ∧
    f.medicalPractitionerCertificateProvided ∧
    f.courtAuthorisedDetention ∧
    f.courtSpecifiedPlace ∧
    f.courtSpecifiedPeriod

/-- CPA s 50(1)(d)(iii): the deemed-expiry route for a person outside the
lower court's jurisdiction while in transit from detention to that court. -/
structure CPA50TransitExtensionFacts where
  outsideCourtJurisdictionAtDeemedExpiry : Prop
  inTransitFromDetentionToCourt : Prop
  broughtWithinCourtJurisdiction : Prop
  broughtByEndOfNextCourtDay : Prop

def CPA50TransitExtensionCompliant
    (f : CPA50TransitExtensionFacts) : Prop :=
  f.outsideCourtJurisdictionAtDeemedExpiry ∧
    f.inTransitFromDetentionToCourt ∧
    f.broughtWithinCourtJurisdiction ∧
    f.broughtByEndOfNextCourtDay

/-- CPA s 50(1)(c)–(d): the ordinary 48-hour limit and the separately stated
first-court-day, illness-authorisation and transit-deemed-expiry routes. -/
structure CPA50CourtAppearanceDeadlineFacts where
  minutesFromArrestToCourt : Nat
  broughtAsSoonAsReasonablyPossible : Prop
  minutesAfter48HourExpiry : Nat
  ordinaryCourtDayAt48HourExpiry : Prop
  broughtByEndOfFirstCourtDay : Prop
  illnessExtension : CPA50IllnessExtensionFacts
  transitExtension : CPA50TransitExtensionFacts

def CPA50CourtAppearanceDeadlineCompliant
    (f : CPA50CourtAppearanceDeadlineFacts) : Prop :=
  f.broughtAsSoonAsReasonablyPossible ∧
    (f.minutesFromArrestToCourt ≤ 2880 ∨
      ((¬ CPA50WithinOrdinaryCourtHours f.minutesAfter48HourExpiry ∨
        ¬ f.ordinaryCourtDayAt48HourExpiry) ∧
        f.broughtByEndOfFirstCourtDay) ∨
      CPA50IllnessExtensionCompliant f.illnessExtension ∨
      CPA50TransitExtensionCompliant f.transitExtension)

/-- CPA s 50(6)(a)–(b): at the first appearance the accused is charged and
entitled to apply for bail, or informed of the reason for further detention;
if neither occurs, release follows. The appearance is within ordinary court
hours. -/
structure CPA50FirstAppearanceFacts where
  firstAppearanceOccurred : Prop
  arrestedInRespectOfOffence : Prop
  firstAppearanceMinutesAfterMidnight : Nat
  charged : Prop
  entitledToApplyForBail : Prop
  reasonForFurtherDetentionGivenByCourt : Prop
  releasedIfNeitherChargedNorInformed : Prop
  entitledToAdjudicationUponCauseOfArrest : Prop

def CPA50FirstAppearanceCompliant
    (f : CPA50FirstAppearanceFacts) : Prop :=
  f.firstAppearanceOccurred ∧
    (f.arrestedInRespectOfOffence →
      (CPA50WithinOrdinaryCourtHours f.firstAppearanceMinutesAfterMidnight ∧
        ((f.charged ∧ f.entitledToApplyForBail) ∨
          f.reasonForFurtherDetentionGivenByCourt ∨
          (¬ f.charged ∧
            ¬ f.reasonForFurtherDetentionGivenByCourt ∧
            f.releasedIfNeitherChargedNorInformed)))) ∧
    (¬ f.arrestedInRespectOfOffence →
      f.entitledToAdjudicationUponCauseOfArrest)

/-! ## CPA s 59: police-bail eligibility and procedure -/

structure CPA59PoliceBailFacts where
  accusedIdentity : Nat
  policeBailGranted : Prop
  offenceInSchedule2PartIIOrIII : Prop
  offenceAgainstPersonInDomesticRelationship : Prop
  offenceUnderDVASection17_1a : Prop
  offenceUnderPHASection18_1a : Prop
  offenceUnderLawCriminalisingProtectiveOrderContravention : Prop
  policeOfficialAtLeastNonCommissionedOfficer : Prop
  consultationWithInvestigatingOfficer : Prop
  bailSumDetermined : Prop
  bailSumDeposited : Prop
  recognizanceCompletedAndHandedToAccused : Prop
  receiptForDepositProvided : Prop
  offenceAndTrialPlaceDateTimeRecorded : Prop
  duplicateRecognizanceForwardedForthwithToClerk : Prop

def CPA59PoliceBailStatutoryExclusion
    (f : CPA59PoliceBailFacts) : Prop :=
  f.offenceInSchedule2PartIIOrIII ∨
    f.offenceAgainstPersonInDomesticRelationship ∨
    f.offenceUnderDVASection17_1a ∨
    f.offenceUnderPHASection18_1a ∨
    f.offenceUnderLawCriminalisingProtectiveOrderContravention

def CPA59PoliceBailCompliant (f : CPA59PoliceBailFacts) : Prop :=
  f.policeBailGranted →
    (¬ CPA59PoliceBailStatutoryExclusion f ∧
      f.policeOfficialAtLeastNonCommissionedOfficer ∧
      f.consultationWithInvestigatingOfficer ∧
      f.bailSumDetermined ∧
      f.bailSumDeposited ∧
      f.recognizanceCompletedAndHandedToAccused ∧
      f.receiptForDepositProvided ∧
      f.offenceAndTrialPlaceDateTimeRecorded ∧
      f.duplicateRecognizanceForwardedForthwithToClerk)

/-! ## CPA s 59A: prosecutor-authorised bail and DVA exclusions -/

structure CPA59AProsecutorBailFacts where
  accusedIdentity : Nat
  prosecutorBailGranted : Prop
  offenceInSchedule7 : Prop
  authorisedByDPPOrProsecutorAuthorisedInWriting : Prop
  consultationWithInvestigatingOfficer : Prop
  offenceAgainstPersonInDomesticRelationship : Prop
  offenceUnderDVASection17_1a : Prop
  offenceUnderPHASection18_1a : Prop
  offenceUnderLawCriminalisingProtectiveOrderContravention : Prop
  releaseByPaymentOrGuarantee : Prop
  reasonableConditionsImposed : Prop
  appearsOnFirstCourtDayAtDeterminedCourtAndTime : Prop
  courtExtendedOrAmendedOrAddedConditions : Prop
  courtConsideredBailApplicationUnderSection60 : Prop
  bailProceedingsRecordedInFull : Prop
  bailTreatedAsSection60BailForPurposesOfAct : Prop

def CPA59AProsecutorBailStatutoryExclusion
    (f : CPA59AProsecutorBailFacts) : Prop :=
  f.offenceAgainstPersonInDomesticRelationship ∨
    f.offenceUnderDVASection17_1a ∨
    f.offenceUnderPHASection18_1a ∨
    f.offenceUnderLawCriminalisingProtectiveOrderContravention

def CPA59AProsecutorBailCompliant
    (f : CPA59AProsecutorBailFacts) : Prop :=
  f.prosecutorBailGranted →
    (f.offenceInSchedule7 ∧
      f.authorisedByDPPOrProsecutorAuthorisedInWriting ∧
      f.consultationWithInvestigatingOfficer ∧
      ¬ CPA59AProsecutorBailStatutoryExclusion f ∧
      (f.releaseByPaymentOrGuarantee ∨ f.reasonableConditionsImposed) ∧
      f.appearsOnFirstCourtDayAtDeterminedCourtAndTime ∧
      (f.courtExtendedOrAmendedOrAddedConditions ∨
        f.courtConsideredBailApplicationUnderSection60) ∧
      f.bailProceedingsRecordedInFull ∧
      f.bailTreatedAsSection60BailForPurposesOfAct)

/-- CPA s 50(1)(c) and s 50(3): recognised pre-court release routes.
The substantive requirements of CPA ss 56, 59, 59A and 72 are modelled
separately and linked conditionally to this release-basis discriminator. -/
inductive CPA50EarlyReleaseBasis
  | noChargeToBeBrought
  | bailUnderSection59
  | bailUnderSection59A
  | warningUnderSection72
  | writtenNoticeUnderSection56
  | bailUnderOtherLaw
  | warningUnderOtherLaw
  | writtenNoticeUnderOtherLaw
  deriving DecidableEq, Repr

/-- CPA s 50(6)(c): a Schedule 6 bail application is heard by a
magistrate's court unless the DPP or a prosecutor authorised in writing
directs in writing that the regional court hear it for the administration
of justice in the particular case. -/
inductive CPA50Schedule6BailForum
  | magistratesCourt
  | regionalCourt
  deriving DecidableEq, Repr

structure CPA50Schedule6BailForumFacts where
  courtBailApplicationMade : Prop
  schedule6Offence : Prop
  forum : Option CPA50Schedule6BailForum
  regionalCourtDirectionByDPPOrAuthorisedProsecutor : Prop
  regionalCourtDirectionInWriting : Prop
  regionalCourtDirectionExpedientOrNecessary : Prop

def CPA50Schedule6BailForumCompliant
    (f : CPA50Schedule6BailForumFacts) : Prop :=
  (f.courtBailApplicationMade ∧ f.schedule6Offence) →
    (f.forum = some .magistratesCourt ∨
      (f.forum = some .regionalCourt ∧
        f.regionalCourtDirectionByDPPOrAuthorisedProsecutor ∧
        f.regionalCourtDirectionInWriting ∧
        f.regionalCourtDirectionExpedientOrNecessary))

/-- CPA s 50(6)(d): postponement is limited to seven days at a time, on
proper terms consistent with the Act, and only for one of the operative
statutory grounds. The deleted former subparagraph (iii) is excluded; operative grounds (i), (ii), (iv) and (v) are represented. -/
structure CPA50BailPostponementFacts where
  bailProceedingsPostponed : Prop
  postponementPeriodDays : Nat
  courtTermsProper : Prop
  courtTermsConsistentWithAct : Prop
  insufficientInformationOrEvidenceForDecision : Prop
  prosecutorInformedCourtOfReferralForSection60_11AConfirmation : Prop
  stateNeedsOpportunityToProcureMaterialEvidenceAtRiskOfLoss : Prop
  stateNeedsOpportunityToPerformSection37Functions : Prop
  postponementNecessaryInInterestsOfJustice : Prop

def CPA50BailPostponementCompliant
    (f : CPA50BailPostponementFacts) : Prop :=
  f.bailProceedingsPostponed →
    (f.postponementPeriodDays ≤ 7 ∧
      f.courtTermsProper ∧
      f.courtTermsConsistentWithAct ∧
      (f.insufficientInformationOrEvidenceForDecision ∨
        f.prosecutorInformedCourtOfReferralForSection60_11AConfirmation ∨
        f.stateNeedsOpportunityToProcureMaterialEvidenceAtRiskOfLoss ∨
        f.stateNeedsOpportunityToPerformSection37Functions ∨
        f.postponementNecessaryInInterestsOfJustice))

def CPA50EarlyReleaseRequiresFirstAppearance :
    CPA50EarlyReleaseBasis → Bool
  | .noChargeToBeBrought => false
  | _ => true

structure CPA50PostArrestProcedureFacts where
  initial : CPA50InitialPostArrestFacts
  releasedBeforeCourt : Prop
  earlyReleaseBasis : Option CPA50EarlyReleaseBasis
  schedule6Forum : CPA50Schedule6BailForumFacts
  bailPostponement : CPA50BailPostponementFacts
  section59PoliceBail : CPA59PoliceBailFacts
  section59AProsecutorBail : CPA59AProsecutorBailFacts
  courtDeadline : CPA50CourtAppearanceDeadlineFacts
  firstAppearance : CPA50FirstAppearanceFacts

def CPA50PostArrestProcedureCompliant
    (f : CPA50PostArrestProcedureFacts) : Prop :=
  CPA50InitialPostArrestCompliant f.initial ∧
    (f.releasedBeforeCourt →
      ∃ basis, f.earlyReleaseBasis = some basis) ∧
    (¬ f.releasedBeforeCourt → f.earlyReleaseBasis = none) ∧
    (f.earlyReleaseBasis = some .bailUnderSection59 →
      (f.section59PoliceBail.policeBailGranted ∧
        f.section59PoliceBail.accusedIdentity =
          f.initial.arrestedPersonIdentity ∧
        CPA59PoliceBailCompliant f.section59PoliceBail)) ∧
    (f.earlyReleaseBasis = some .bailUnderSection59A →
      (f.section59AProsecutorBail.prosecutorBailGranted ∧
        f.section59AProsecutorBail.accusedIdentity =
          f.initial.arrestedPersonIdentity ∧
        CPA59AProsecutorBailCompliant f.section59AProsecutorBail)) ∧
    CPA50Schedule6BailForumCompliant f.schedule6Forum ∧
    CPA50BailPostponementCompliant f.bailPostponement ∧
    (¬ f.releasedBeforeCourt →
      CPA50CourtAppearanceDeadlineCompliant f.courtDeadline) ∧
    ((¬ f.releasedBeforeCourt ∨
        (∃ basis, f.earlyReleaseBasis = some basis ∧
          CPA50EarlyReleaseRequiresFirstAppearance basis = true)) →
      CPA50FirstAppearanceCompliant f.firstAppearance)

/-! ## Constitution s 35(1)(d)–(f) — court appearance and release -/

structure ConstitutionSection35CourtAppearanceFacts where
  minutesFromArrestToCourt : Nat
  broughtAsSoonAsReasonablyPossible : Prop
  minutesAfter48HourExpiry : Nat
  ordinaryCourtDayAt48HourExpiry : Prop
  broughtByEndOfFirstCourtDay : Prop

def ConstitutionSection35CourtAppearanceCompliant
    (f : ConstitutionSection35CourtAppearanceFacts) : Prop :=
  f.broughtAsSoonAsReasonablyPossible ∧
    (f.minutesFromArrestToCourt ≤ 2880 ∨
      ((¬ CPA50WithinOrdinaryCourtHours f.minutesAfter48HourExpiry ∨
        ¬ f.ordinaryCourtDayAt48HourExpiry) ∧
        f.broughtByEndOfFirstCourtDay))

structure ConstitutionSection35FirstAppearanceFacts where
  firstAppearanceOccurred : Prop
  charged : Prop
  reasonForContinuedDetentionGiven : Prop
  releasedIfNeitherChargedNorInformed : Prop

def ConstitutionSection35FirstAppearanceCompliant
    (f : ConstitutionSection35FirstAppearanceFacts) : Prop :=
  f.firstAppearanceOccurred ∧
    (f.charged ∨ f.reasonForContinuedDetentionGiven ∨
      (¬ f.charged ∧
        ¬ f.reasonForContinuedDetentionGiven ∧
        f.releasedIfNeitherChargedNorInformed))

structure ConstitutionSection35ReleaseFacts where
  interestsOfJusticePermitRelease : Prop
  releasedFromDetention : Prop
  conditionsIfAnyAreReasonable : Prop

def ConstitutionSection35ReleaseCompliant
    (f : ConstitutionSection35ReleaseFacts) : Prop :=
  f.interestsOfJusticePermitRelease →
    (f.releasedFromDetention ∧ f.conditionsIfAnyAreReasonable)

structure ConstitutionSection35PostArrestFacts where
  arrestedPersonIdentity : Nat
  courtAppearance : ConstitutionSection35CourtAppearanceFacts
  firstAppearance : ConstitutionSection35FirstAppearanceFacts
  release : ConstitutionSection35ReleaseFacts

def ConstitutionSection35PostArrestCompliant
    (f : ConstitutionSection35PostArrestFacts) : Prop :=
  ConstitutionSection35CourtAppearanceCompliant f.courtAppearance ∧
    ConstitutionSection35FirstAppearanceCompliant f.firstAppearance ∧
    ConstitutionSection35ReleaseCompliant f.release

/-! ## Constitution s 35(2) — rights of detained persons -/

structure ConstitutionSection35DetentionRightsFacts where
  detainedPersonIdentity : Nat
  reasonForDetentionPromptlyCommunicated : Prop
  rightToChooseAndConsultLegalPractitionerRespected : Prop
  legalPractitionerRightPromptlyExplained : Prop
  substantialInjusticeWouldOtherwiseResultWithoutLegalAid : Prop
  stateLegalPractitionerAssignedAtStateExpenseWhenRequired : Prop
  stateLegalAidRightPromptlyExplainedWhenRequired : Prop
  canChallengeLawfulnessInPersonBeforeCourt : Prop
  detentionUnlawful : Prop
  releasedIfDetentionUnlawful : Prop
  conditionsConsistentWithHumanDignity : Prop
  exerciseProvided : Prop
  adequateAccommodationProvidedAtStateExpense : Prop
  adequateNutritionProvidedAtStateExpense : Prop
  readingMaterialProvidedAtStateExpense : Prop
  medicalTreatmentProvidedAtStateExpense : Prop
  communicationWithSpouseOrPartner : Prop
  visitsFromSpouseOrPartner : Prop
  communicationWithNextOfKin : Prop
  visitsFromNextOfKin : Prop
  communicationWithChosenReligiousCounsellor : Prop
  visitsFromChosenReligiousCounsellor : Prop
  communicationWithChosenMedicalPractitioner : Prop
  visitsFromChosenMedicalPractitioner : Prop

def ConstitutionSection35DetentionRightsCompliant
    (f : ConstitutionSection35DetentionRightsFacts) : Prop :=
  f.reasonForDetentionPromptlyCommunicated ∧
    f.rightToChooseAndConsultLegalPractitionerRespected ∧
    f.legalPractitionerRightPromptlyExplained ∧
    (f.substantialInjusticeWouldOtherwiseResultWithoutLegalAid →
      (f.stateLegalPractitionerAssignedAtStateExpenseWhenRequired ∧
        f.stateLegalAidRightPromptlyExplainedWhenRequired)) ∧
    f.canChallengeLawfulnessInPersonBeforeCourt ∧
    (f.detentionUnlawful → f.releasedIfDetentionUnlawful) ∧
    f.conditionsConsistentWithHumanDignity ∧
    f.exerciseProvided ∧
    f.adequateAccommodationProvidedAtStateExpense ∧
    f.adequateNutritionProvidedAtStateExpense ∧
    f.readingMaterialProvidedAtStateExpense ∧
    f.medicalTreatmentProvidedAtStateExpense ∧
    f.communicationWithSpouseOrPartner ∧
    f.visitsFromSpouseOrPartner ∧
    f.communicationWithNextOfKin ∧
    f.visitsFromNextOfKin ∧
    f.communicationWithChosenReligiousCounsellor ∧
    f.visitsFromChosenReligiousCounsellor ∧
    f.communicationWithChosenMedicalPractitioner ∧
    f.visitsFromChosenMedicalPractitioner

/-- Section 35(2) detention rights are bound to the respondent in the same
section 3 arrest execution, not merely to an uncorrelated detention record. -/
structure Section3ConstitutionalDetentionRightsLink where
  execution : Section3ArrestExecutionLink
  rights : ConstitutionSection35DetentionRightsFacts

def Section3ConstitutionalDetentionRightsLinkedCompliant
    (link : Section3ConstitutionalDetentionRightsLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
    link.execution.arrestedRespondentIdentity =
      link.rights.detainedPersonIdentity ∧
    ConstitutionSection35DetentionRightsCompliant link.rights

theorem section3_detention_rights_require_same_person
    (link : Section3ConstitutionalDetentionRightsLink)
    (h : Section3ConstitutionalDetentionRightsLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity =
      link.rights.detainedPersonIdentity :=
  h.2.1

theorem section3_detention_rights_require_full_s35_2_compliance
    (link : Section3ConstitutionalDetentionRightsLink)
    (h : Section3ConstitutionalDetentionRightsLinkedCompliant link) :
    ConstitutionSection35DetentionRightsCompliant link.rights :=
  h.2.2

/-- CPA s 50 and Constitution s 35(1)(d)–(f) are joined to the same
respondent already recorded in the section 3 arrest execution. Their
separate deadline and first-appearance predicates are not collapsed. -/
structure Section3PostArrestProcedureLink where
  execution : Section3ArrestExecutionLink
  cpa50 : CPA50PostArrestProcedureFacts
  constitution : ConstitutionSection35PostArrestFacts

def Section3PostArrestProcedureLinkedCompliant
    (link : Section3PostArrestProcedureLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
    link.execution.arrestedRespondentIdentity =
      link.cpa50.initial.arrestedPersonIdentity ∧
    link.execution.arrestedRespondentIdentity =
      link.constitution.arrestedPersonIdentity ∧
    CPA50PostArrestProcedureCompliant link.cpa50 ∧
    ConstitutionSection35PostArrestCompliant link.constitution

theorem section3_post_arrest_requires_same_person
    (link : Section3PostArrestProcedureLink)
    (h : Section3PostArrestProcedureLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity =
        link.cpa50.initial.arrestedPersonIdentity ∧
      link.execution.arrestedRespondentIdentity =
        link.constitution.arrestedPersonIdentity :=
  ⟨h.2.1, h.2.2.1⟩

theorem section3_post_arrest_requires_cpa50_procedure
    (link : Section3PostArrestProcedureLink)
    (h : Section3PostArrestProcedureLinkedCompliant link) :
    CPA50PostArrestProcedureCompliant link.cpa50 :=
  h.2.2.2.1

theorem section3_post_arrest_requires_constitutional_rights
    (link : Section3PostArrestProcedureLink)
    (h : Section3PostArrestProcedureLinkedCompliant link) :
    ConstitutionSection35PostArrestCompliant link.constitution :=
  h.2.2.2.2

end DomesticViolenceAct
