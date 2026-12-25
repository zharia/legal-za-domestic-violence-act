import DomesticViolence.ArrestCustody

namespace DomesticViolenceAct

/-! ## CPA s 60(2A): safety material in bail proceedings -/

structure CPASection60SafetyConsiderationsFacts where
  accusedIdentity : Nat
  preTrialServicesReportAvailable : Prop
  preTrialServicesReportConsideredBeforeDecision : Prop
  personAgainstWhomOffenceSafetyViewAvailable : Prop
  personAgainstWhomOffenceSafetyViewConsideredBeforeDecision : Prop

def CPASection60SafetyConsiderationsCompliant
    (f : CPASection60SafetyConsiderationsFacts) : Prop :=
  (f.preTrialServicesReportAvailable →
    f.preTrialServicesReportConsideredBeforeDecision) ∧
  (f.personAgainstWhomOffenceSafetyViewAvailable →
    f.personAgainstWhomOffenceSafetyViewConsideredBeforeDecision)

/-! ## CPA s 60(2B): separate bail-affordability inquiry -/

structure CPASection60BailAffordabilityFacts where
  accusedIdentity : Nat
  interestsOfJusticePermitRelease : Prop
  monetaryBailConditionToBeConsidered : Prop
  separateAbilityToPayInquiryHeld : Prop
  abilityToPayDeterminedUnable : Prop
  appropriateNonMonetaryConditionsConsidered : Prop
  releaseBySection60_13_bGuaranteeConsidered : Prop
  abilityToPayDeterminedAble : Prop
  appropriateMonetarySumAndConditionsConsidered : Prop

def CPASection60BailAffordabilityCompliant
    (f : CPASection60BailAffordabilityFacts) : Prop :=
  (f.interestsOfJusticePermitRelease ∧
    f.monetaryBailConditionToBeConsidered →
      (f.separateAbilityToPayInquiryHeld ∧
        (f.abilityToPayDeterminedUnable ∨ f.abilityToPayDeterminedAble) ∧
        ¬ (f.abilityToPayDeterminedUnable ∧
          f.abilityToPayDeterminedAble) ∧
        (f.abilityToPayDeterminedUnable →
          (f.appropriateNonMonetaryConditionsConsidered ∨
            f.releaseBySection60_13_bGuaranteeConsidered)) ∧
        (f.abilityToPayDeterminedAble →
          f.appropriateMonetarySumAndConditionsConsidered)))

/-! ## CPA s 60(2)(d): reasons where the prosecutor does not oppose bail -/

structure CPASection60UnopposedBailReasonsFacts where
  accusedIdentity : Nat
  prosecutorDoesNotOpposeBail : Prop
  chargedWithSchedule6Offence : Prop
  chargedWithSchedule5ButNotSchedule6Offence : Prop
  offenceContemplatedInSection59_1_a_ii_or_iii : Prop
  reasonsForNotOpposingPlacedOnRecord : Prop

def CPASection60UnopposedBailReasonsCompliant
    (f : CPASection60UnopposedBailReasonsFacts) : Prop :=
  (f.prosecutorDoesNotOpposeBail ∧
    (f.chargedWithSchedule6Offence ∨
      f.chargedWithSchedule5ButNotSchedule6Offence ∨
      f.offenceContemplatedInSection59_1_a_ii_or_iii)) →
        f.reasonsForNotOpposingPlacedOnRecord

/-! ## CPA s 60(3): order to place missing bail information before court -/

structure CPASection60InformationOrderFacts where
  accusedIdentity : Nat
  courtLacksReliableOrSufficientInformationOrEvidence : Prop
  courtLacksImportantInformationForBailDecision : Prop
  presidingOfficerOrdersInformationOrEvidencePlacedBeforeCourt : Prop

def CPASection60InformationOrderCompliant
    (f : CPASection60InformationOrderFacts) : Prop :=
  (f.courtLacksReliableOrSufficientInformationOrEvidence ∨
    f.courtLacksImportantInformationForBailDecision) →
      f.presidingOfficerOrdersInformationOrEvidencePlacedBeforeCourt

/-! ## CPA s 60(4): grounds barring release in the interests of justice -/

structure CPASection60BailRiskGroundsFacts where
  accusedIdentity : Nat
  bailGranted : Prop
  likelyToEndangerSafetyOfPublicOrVictimOrParticularPerson : Prop
  likelyToCommitSchedule1Offence : Prop
  likelyToEvadeTrial : Prop
  likelyToInfluenceOrIntimidateWitnessOrConcealOrDestroyEvidence : Prop
  likelyToUndermineCriminalJusticeSystem : Prop
  exceptionalLikelihoodToDisturbPublicOrderOrUnderminePublicPeaceOrSecurity : Prop

def CPASection60InterestsOfJusticeProhibitRelease
    (f : CPASection60BailRiskGroundsFacts) : Prop :=
  f.likelyToEndangerSafetyOfPublicOrVictimOrParticularPerson ∨
    f.likelyToCommitSchedule1Offence ∨
    f.likelyToEvadeTrial ∨
    f.likelyToInfluenceOrIntimidateWitnessOrConcealOrDestroyEvidence ∨
    f.likelyToUndermineCriminalJusticeSystem ∨
    f.exceptionalLikelihoodToDisturbPublicOrderOrUnderminePublicPeaceOrSecurity

def CPASection60BailGrantCompliant
    (f : CPASection60BailRiskGroundsFacts) : Prop :=
  f.bailGranted → ¬ CPASection60InterestsOfJusticeProhibitRelease f

/-! ## CPA s 60(11B)(a)(iii), (b): disclosure of DVA protection orders -/

structure CPASection60DVAPriorOrderDisclosureFacts where
  accusedIdentity : Nat
  bailProceedings : Prop
  previousConvictionStatusDisclosed : Prop
  pendingChargesAndBailStatusDisclosed : Prop
  DVASection5Or6OrderIssuedToProtectComplainant : Prop
  orderRemainsInForce : Prop
  courtInformedWhetherOrderWasIssued : Prop
  courtInformedWhetherOrderRemainsInForce : Prop
  correctionalSupervisionOrParoleStatusDisclosed : Prop
  legalAdviserSubmittedInformationOnAccusedBehalf : Prop
  accusedRequiredToConfirmOrDenyInformation : Prop
  recordExcludesParagraphAInformation : Prop
  accusedElectsToTestifyAtBailProceedings : Prop
  courtWarnedThatTestimonyMayBeUsedAtTrial : Prop
  testimonyAdmissibleInSubsequentProceedings : Prop
  wilfulFailureOrRefusalToDisclose : Prop
  wilfullyFurnishedFalseInformation : Prop
  statutoryOffenceElementsRecorded : Prop

def CPASection60DVAPriorOrderDisclosureCompliant
    (f : CPASection60DVAPriorOrderDisclosureFacts) : Prop :=
  (f.bailProceedings →
    (f.previousConvictionStatusDisclosed ∧
      f.pendingChargesAndBailStatusDisclosed ∧
      f.courtInformedWhetherOrderWasIssued ∧
      (f.DVASection5Or6OrderIssuedToProtectComplainant →
        f.courtInformedWhetherOrderRemainsInForce) ∧
      f.correctionalSupervisionOrParoleStatusDisclosed ∧
      (f.legalAdviserSubmittedInformationOnAccusedBehalf →
        f.accusedRequiredToConfirmOrDenyInformation) ∧
      f.recordExcludesParagraphAInformation ∧
      (f.accusedElectsToTestifyAtBailProceedings →
        (f.courtWarnedThatTestimonyMayBeUsedAtTrial ∧
          f.testimonyAdmissibleInSubsequentProceedings)))) ∧
  ((f.wilfulFailureOrRefusalToDisclose ∨
      f.wilfullyFurnishedFalseInformation) →
    f.statutoryOffenceElementsRecorded)

/-! ## CPA s 60(12)(a): victim safety in bail-condition discretion -/

structure CPASection60DVABailConditionFacts where
  accusedIdentity : Nat
  bailConditionImposed : Prop
  courtConsidersConditionInInterestsOfJustice : Prop
  complainantSafetyRelevantToConditionDecision : Prop
  complainantSafetyIncludedInInterestsOfJusticeAssessment : Prop

def CPASection60DVABailConditionCompliant
    (f : CPASection60DVABailConditionFacts) : Prop :=
  f.bailConditionImposed →
    (f.courtConsidersConditionInInterestsOfJustice ∧
      (f.complainantSafetyRelevantToConditionDecision →
        f.complainantSafetyIncludedInInterestsOfJusticeAssessment))

/-! ## CPA s 60(12)(b): mandatory DVA protection order on qualifying bail release -/

structure CPASection60DVAProtectionOrderOnBailFacts where
  accusedIdentity : Nat
  bailGranted : Prop
  offenceAllegedlyCommittedAgainstPersonInDomesticRelationship : Prop
  DVAProtectionOrderAlreadyIssuedAgainstAccused : Prop
  courtEnquiryHeld : Prop
  section6ProtectionOrderIssuedAgainstAccused : Prop

def CPASection60DVAProtectionOrderOnBailCompliant
    (f : CPASection60DVAProtectionOrderOnBailFacts) : Prop :=
  (f.bailGranted ∧
    f.offenceAllegedlyCommittedAgainstPersonInDomesticRelationship ∧
    ¬ f.DVAProtectionOrderAlreadyIssuedAgainstAccused) →
      (f.courtEnquiryHeld ∧ f.section6ProtectionOrderIssuedAgainstAccused)

/-! ## CPA s 60(11)(b)–(c): Schedule 5 and DVA-related merits thresholds

These routes are distinct from the exceptional-circumstances threshold for
Schedule 6 offences. The accused must have a reasonable opportunity to adduce
evidence, and must adduce evidence satisfying the interests-of-justice
release threshold. -/

structure CPASection60Schedule5AndDVABailFacts where
  accusedIdentity : Nat
  bailGranted : Prop
  chargedWithSchedule5ButNotSchedule6Offence : Prop
  offenceContemplatedInSection59_1_a_ii_or_iii : Prop
  reasonableOpportunityToAdduceEvidence : Prop
  accusedAdducedEvidence : Prop
  evidenceSatisfiesInterestsOfJusticePermitRelease : Prop

def CPASection60Schedule5AndDVABailCompliant
    (f : CPASection60Schedule5AndDVABailFacts) : Prop :=
  (f.bailGranted ∧
    (f.chargedWithSchedule5ButNotSchedule6Offence ∨
      f.offenceContemplatedInSection59_1_a_ii_or_iii)) →
    (f.reasonableOpportunityToAdduceEvidence ∧
      f.accusedAdducedEvidence ∧
      f.evidenceSatisfiesInterestsOfJusticePermitRelease)

/-! ## CPA s 60(5)(e): DVA-related past-conduct risk factors

These are permissive statutory factors ("may, where applicable, take into
account"), not automatic bars to bail and not mandatory findings. -/

structure CPASection60DVABailRiskFactors where
  accusedIdentity : Nat
  pastConductShowsDispositionToOffendAgainstPersonInDomesticRelationship : Prop
  pastConductShowsDispositionToCommitDVASection17_1aOffence : Prop
  courtTakesDomesticRelationshipDispositionIntoAccount : Prop
  courtTakesSection17_1aDispositionIntoAccount : Prop

def CPASection60DVABailFactorAvailable
    (f : CPASection60DVABailRiskFactors) : Prop :=
  f.pastConductShowsDispositionToOffendAgainstPersonInDomesticRelationship ∨
    f.pastConductShowsDispositionToCommitDVASection17_1aOffence

/-! ## CPA s 60(5): complete risk-factor catalogue for the s 60(4)(a) inquiry

The statute says the court may, where applicable, take these factors into
account. The predicate therefore validates a factor when the court elects
to consider it; it does not turn any factor into a mandatory finding. -/

structure CPASection60BailRiskFactorCatalogueFacts where
  accusedIdentity : Nat
  degreeOfViolenceImplicitInChargeAvailable : Prop
  threatOfViolenceMadeAvailable : Prop
  resentmentAgainstVictimOrOtherPersonAlleged : Prop
  dispositionToViolenceFromPastConductAvailable : Prop
  dispositionToSchedule1OffenceFromPastConductAvailable : Prop
  dispositionToDomesticRelationshipOffenceFromPastConductAvailable : Prop
  dispositionToDVASection17_1aOffenceFromPastConductAvailable : Prop
  dispositionToPHASection18_1aOffenceFromPastConductAvailable : Prop
  dispositionToProtectiveOrderContraventionFromPastConductAvailable : Prop
  prevalenceOfParticularOffenceTypeAvailable : Prop
  priorSchedule1OffenceWhileOnBailOrCorrectionalSupervisionDayParoleParoleOrMedicalParole : Prop
  priorDomesticRelationshipOffenceWhileOnBailOrCorrectionalSupervisionDayParoleParoleOrMedicalParole : Prop
  priorDVASection17_1aOffenceWhileOnBailOrCorrectionalSupervisionDayParoleParoleOrMedicalParole : Prop
  priorPHASection18_1aOffenceWhileOnBailOrCorrectionalSupervisionDayParoleParoleOrMedicalParole : Prop
  priorProtectiveOrderContraventionWhileOnBailOrCorrectionalSupervisionDayParoleParoleOrMedicalParole : Prop
  otherFactorCourtConsidersRelevant : Prop
  courtConsidersDegreeOfViolence : Prop
  courtConsidersThreatOfViolence : Prop
  courtConsidersResentment : Prop
  courtConsidersDispositionToViolence : Prop
  courtConsidersSchedule1Disposition : Prop
  courtConsidersDomesticRelationshipDisposition : Prop
  courtConsidersDVASection17_1aDisposition : Prop
  courtConsidersPHASection18_1aDisposition : Prop
  courtConsidersProtectiveOrderContraventionDisposition : Prop
  courtConsidersOffencePrevalence : Prop
  courtConsidersPriorSchedule1OffenceWhileOnRelease : Prop
  courtConsidersPriorDomesticRelationshipOffenceWhileOnRelease : Prop
  courtConsidersPriorDVASection17_1aOffenceWhileOnRelease : Prop
  courtConsidersPriorPHASection18_1aOffenceWhileOnRelease : Prop
  courtConsidersPriorProtectiveOrderContraventionWhileOnRelease : Prop
  courtConsidersOtherFactor : Prop

def CPASection60BailRiskFactorCatalogueCompliant
    (f : CPASection60BailRiskFactorCatalogueFacts) : Prop :=
  (f.courtConsidersDegreeOfViolence →
    f.degreeOfViolenceImplicitInChargeAvailable) ∧
  (f.courtConsidersThreatOfViolence → f.threatOfViolenceMadeAvailable) ∧
  (f.courtConsidersResentment → f.resentmentAgainstVictimOrOtherPersonAlleged) ∧
  (f.courtConsidersDispositionToViolence →
    f.dispositionToViolenceFromPastConductAvailable) ∧
  (f.courtConsidersSchedule1Disposition →
    f.dispositionToSchedule1OffenceFromPastConductAvailable) ∧
  (f.courtConsidersDomesticRelationshipDisposition →
    f.dispositionToDomesticRelationshipOffenceFromPastConductAvailable) ∧
  (f.courtConsidersDVASection17_1aDisposition →
    f.dispositionToDVASection17_1aOffenceFromPastConductAvailable) ∧
  (f.courtConsidersPHASection18_1aDisposition →
    f.dispositionToPHASection18_1aOffenceFromPastConductAvailable) ∧
  (f.courtConsidersProtectiveOrderContraventionDisposition →
    f.dispositionToProtectiveOrderContraventionFromPastConductAvailable) ∧
  (f.courtConsidersOffencePrevalence →
    f.prevalenceOfParticularOffenceTypeAvailable) ∧
  (f.courtConsidersPriorSchedule1OffenceWhileOnRelease →
    f.priorSchedule1OffenceWhileOnBailOrCorrectionalSupervisionDayParoleParoleOrMedicalParole) ∧
  (f.courtConsidersPriorDomesticRelationshipOffenceWhileOnRelease →
    f.priorDomesticRelationshipOffenceWhileOnBailOrCorrectionalSupervisionDayParoleParoleOrMedicalParole) ∧
  (f.courtConsidersPriorDVASection17_1aOffenceWhileOnRelease →
    f.priorDVASection17_1aOffenceWhileOnBailOrCorrectionalSupervisionDayParoleParoleOrMedicalParole) ∧
  (f.courtConsidersPriorPHASection18_1aOffenceWhileOnRelease →
    f.priorPHASection18_1aOffenceWhileOnBailOrCorrectionalSupervisionDayParoleParoleOrMedicalParole) ∧
  (f.courtConsidersPriorProtectiveOrderContraventionWhileOnRelease →
    f.priorProtectiveOrderContraventionWhileOnBailOrCorrectionalSupervisionDayParoleParoleOrMedicalParole) ∧
  (f.courtConsidersOtherFactor → f.otherFactorCourtConsidersRelevant)

/-! ## CPA s 60(11)(a): Schedule 6 bail merits threshold

This is distinct from the Schedule 6 forum rule in CPA s 50(6)(c). -/

structure CPASection60Schedule6BailFacts where
  accusedIdentity : Nat
  chargedWithSchedule6Offence : Prop
  reasonableOpportunityToAdduceEvidence : Prop
  accusedAdducedEvidence : Prop
  evidenceSatisfiesExceptionalCircumstances : Prop
  exceptionalCircumstancesInInterestsOfJusticePermitRelease : Prop
  bailGranted : Prop

def CPASection60Schedule6BailCompliant
    (f : CPASection60Schedule6BailFacts) : Prop :=
  f.bailGranted →
    (¬ f.chargedWithSchedule6Offence ∨
      (f.reasonableOpportunityToAdduceEvidence ∧
        f.accusedAdducedEvidence ∧
        f.evidenceSatisfiesExceptionalCircumstances ∧
        f.exceptionalCircumstancesInInterestsOfJusticePermitRelease))

/-- The safety view, Schedule 6 merits threshold and DVA-specific past
conduct factors are joined to the same accused in the section 3 arrest path. -/
structure Section3CPASection60BailLink where
  execution : Section3ArrestExecutionLink
  safety : CPASection60SafetyConsiderationsFacts
  schedule6 : CPASection60Schedule6BailFacts
  generalRiskGrounds : CPASection60BailRiskGroundsFacts
  dvaRiskFactors : CPASection60DVABailRiskFactors
  priorOrderDisclosure : CPASection60DVAPriorOrderDisclosureFacts
  bailConditions : CPASection60DVABailConditionFacts
  protectionOrderOnBail : CPASection60DVAProtectionOrderOnBailFacts
  affordability : CPASection60BailAffordabilityFacts
  riskFactorCatalogue : CPASection60BailRiskFactorCatalogueFacts
  unopposedBailReasons : CPASection60UnopposedBailReasonsFacts
  informationOrder : CPASection60InformationOrderFacts
  schedule5AndDVAThreshold : CPASection60Schedule5AndDVABailFacts

def Section3CPASection60BailLinkedCompliant
    (link : Section3CPASection60BailLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
    link.execution.arrestedRespondentIdentity = link.safety.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity = link.schedule6.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity = link.generalRiskGrounds.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity = link.dvaRiskFactors.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity = link.priorOrderDisclosure.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity = link.bailConditions.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity = link.protectionOrderOnBail.accusedIdentity ∧
    CPASection60SafetyConsiderationsCompliant link.safety ∧
    CPASection60Schedule6BailCompliant link.schedule6 ∧
    CPASection60BailGrantCompliant link.generalRiskGrounds ∧
    CPASection60DVAPriorOrderDisclosureCompliant link.priorOrderDisclosure ∧
    CPASection60DVABailConditionCompliant link.bailConditions ∧
    CPASection60DVAProtectionOrderOnBailCompliant link.protectionOrderOnBail ∧
    link.execution.arrestedRespondentIdentity =
      link.affordability.accusedIdentity ∧
    CPASection60BailAffordabilityCompliant link.affordability ∧
    link.execution.arrestedRespondentIdentity =
      link.riskFactorCatalogue.accusedIdentity ∧
    CPASection60BailRiskFactorCatalogueCompliant link.riskFactorCatalogue ∧
    link.execution.arrestedRespondentIdentity =
      link.unopposedBailReasons.accusedIdentity ∧
    CPASection60UnopposedBailReasonsCompliant link.unopposedBailReasons ∧
    link.execution.arrestedRespondentIdentity =
      link.informationOrder.accusedIdentity ∧
    CPASection60InformationOrderCompliant link.informationOrder ∧
    link.execution.arrestedRespondentIdentity =
      link.schedule5AndDVAThreshold.accusedIdentity ∧
    CPASection60Schedule5AndDVABailCompliant link.schedule5AndDVAThreshold

theorem section3_bail_link_requires_same_accused
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity = link.safety.accusedIdentity ∧
      link.execution.arrestedRespondentIdentity = link.schedule6.accusedIdentity ∧
      link.execution.arrestedRespondentIdentity = link.generalRiskGrounds.accusedIdentity ∧
      link.execution.arrestedRespondentIdentity = link.dvaRiskFactors.accusedIdentity ∧
      link.execution.arrestedRespondentIdentity = link.priorOrderDisclosure.accusedIdentity ∧
      link.execution.arrestedRespondentIdentity = link.bailConditions.accusedIdentity ∧
      link.execution.arrestedRespondentIdentity = link.protectionOrderOnBail.accusedIdentity := by
  rcases h with ⟨_, hSafety, hSchedule, hGeneral, hDva, hDisclosure,
    hConditions, hProtection, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact ⟨hSafety, hSchedule, hGeneral, hDva, hDisclosure,
    hConditions, hProtection⟩

theorem section3_bail_link_requires_safety_considerations
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60SafetyConsiderationsCompliant link.safety := by
  rcases h with ⟨_, _, _, _, _, _, _, _, hSafety, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hSafety

theorem section3_bail_link_requires_general_risk_compliance
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60BailGrantCompliant link.generalRiskGrounds := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hRisk, _, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hRisk

theorem section3_bail_link_requires_schedule6_merits_compliance
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60Schedule6BailCompliant link.schedule6 := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, hSchedule, _, _, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hSchedule

theorem section3_bail_link_requires_DVA_order_disclosure
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60DVAPriorOrderDisclosureCompliant link.priorOrderDisclosure := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hDisclosure, _, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hDisclosure

theorem section3_bail_link_requires_DVA_bail_condition_compliance
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60DVABailConditionCompliant link.bailConditions := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hConditions, _, _, _, _, _, _, _, _, _, _, _⟩
  exact hConditions

theorem section3_bail_link_requires_affordability_same_accused
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity =
      link.affordability.accusedIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, hIdentity, _, _, _, _, _, _, _, _, _⟩
  exact hIdentity

theorem section3_bail_link_requires_affordability_inquiry
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60BailAffordabilityCompliant link.affordability := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hAffordability, _, _, _, _, _, _, _, _⟩
  exact hAffordability

theorem section3_bail_link_requires_DVA_protection_order_on_bail
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60DVAProtectionOrderOnBailCompliant link.protectionOrderOnBail := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, hProtection, _, _, _, _, _, _, _, _, _, _⟩
  exact hProtection

/-! ## CPA s 68(1)(cA) and (eA): DVA protection-order bail-cancellation grounds

These are grounds on which a court may act after bail has been granted; they
do not automatically cancel bail. -/

structure CPASection68DVAContraventionCancellationFacts where
  accusedIdentity : Nat
  bailGranted : Prop
  chargePendingBeforeThisCourt : Prop
  informationOnOathReceived : Prop
  accusedContravenedSection7ProtectionOrder : Prop
  orderIssuedToProtectComplainantFromAccused : Prop

def CPASection68DVAContraventionCancellationGround
    (f : CPASection68DVAContraventionCancellationFacts) : Prop :=
  f.bailGranted ∧
    f.chargePendingBeforeThisCourt ∧
    f.informationOnOathReceived ∧
    f.accusedContravenedSection7ProtectionOrder ∧
    f.orderIssuedToProtectComplainantFromAccused

structure CPASection68DVANonDisclosureCancellationFacts where
  accusedIdentity : Nat
  bailGranted : Prop
  chargePendingBeforeThisCourt : Prop
  informationOnOathReceived : Prop
  protectionOrderUnderSection5Or6Issued : Prop
  orderIssuedToProtectComplainantFromAccused : Prop
  accusedFailedToDiscloseOrderInBailProceedings : Prop
  whetherOrderRemainsInForceNotDisclosed : Prop

def CPASection68DVANonDisclosureCancellationGround
    (f : CPASection68DVANonDisclosureCancellationFacts) : Prop :=
  f.bailGranted ∧
    f.chargePendingBeforeThisCourt ∧
    f.informationOnOathReceived ∧
    f.protectionOrderUnderSection5Or6Issued ∧
    f.orderIssuedToProtectComplainantFromAccused ∧
    f.accusedFailedToDiscloseOrderInBailProceedings ∧
    f.whetherOrderRemainsInForceNotDisclosed

/-! ## CPA s 68(2)(d), (f): urgent DVA bail-cancellation pathway

This is a distinct magistrate/peace-officer route. It is not the ordinary
s 68(1) information-on-oath application: it additionally requires that
obtaining a warrant under s 68(1) is not practicable, an application by a
peace officer, and that officer's written statement on oath. The DVA grounds
are modelled alongside an open other-ground alternative. -/

structure CPASection68DVAUrgentCancellationFacts where
  accusedIdentity : Nat
  bailGranted : Prop
  chargePendingBeforeThisCourt : Prop
  obtainingSection68_1WarrantNotPracticable : Prop
  peaceOfficerApplicationMade : Prop
  peaceOfficerWrittenStatementOnOath : Prop
  accusedContravenedSection7ProtectionOrder : Prop
  accusedFailedToDiscloseSection5Or6ProtectionOrder : Prop
  accusedFailedToDiscloseWhetherOrderRemainsInForce : Prop
  otherSection68_2GroundEstablished : Prop
  interestsOfJusticeToIssueWarrant : Prop
  magistrateIssuesWarrant : Prop
  magistrateSatisfiedEndsOfJusticeWouldBeDefeatedWithoutCustody : Prop
  bailCancelled : Prop
  accusedCommittedToPrison : Prop
  committalRemainsUntilConclusionOrBailReinstated : Prop

def CPASection68DVAUrgentCancellationCompliant
    (f : CPASection68DVAUrgentCancellationFacts) : Prop :=
  (f.magistrateIssuesWarrant →
    (f.bailGranted ∧
      f.chargePendingBeforeThisCourt ∧
      f.obtainingSection68_1WarrantNotPracticable ∧
      f.peaceOfficerApplicationMade ∧
      f.peaceOfficerWrittenStatementOnOath ∧
      (f.accusedContravenedSection7ProtectionOrder ∨
        (f.accusedFailedToDiscloseSection5Or6ProtectionOrder ∧
          f.accusedFailedToDiscloseWhetherOrderRemainsInForce) ∨
        f.otherSection68_2GroundEstablished ∨
        f.interestsOfJusticeToIssueWarrant))) ∧
  (f.bailCancelled →
    (f.magistrateIssuesWarrant ∧
      f.magistrateSatisfiedEndsOfJusticeWouldBeDefeatedWithoutCustody ∧
      f.accusedCommittedToPrison)) ∧
  (f.accusedCommittedToPrison →
    (f.bailCancelled ∧ f.committalRemainsUntilConclusionOrBailReinstated))

structure Section3CPASection68DVACancellationLink where
  execution : Section3ArrestExecutionLink
  contravention : CPASection68DVAContraventionCancellationFacts
  nonDisclosure : CPASection68DVANonDisclosureCancellationFacts
  urgentProcedure : CPASection68DVAUrgentCancellationFacts

def Section3CPASection68DVACancellationLinked
    (link : Section3CPASection68DVACancellationLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
    link.execution.arrestedRespondentIdentity =
      link.contravention.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity =
      link.nonDisclosure.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity =
      link.urgentProcedure.accusedIdentity ∧
    CPASection68DVAUrgentCancellationCompliant link.urgentProcedure

theorem section3_bail_cancellation_requires_same_accused
    (link : Section3CPASection68DVACancellationLink)
    (h : Section3CPASection68DVACancellationLinked link) :
    link.execution.arrestedRespondentIdentity =
        link.contravention.accusedIdentity ∧
      link.execution.arrestedRespondentIdentity =
        link.nonDisclosure.accusedIdentity :=
  ⟨h.2.1, h.2.2.1⟩

theorem section3_bail_cancellation_urgent_procedure_requires_same_accused
    (link : Section3CPASection68DVACancellationLink)
    (h : Section3CPASection68DVACancellationLinked link) :
    link.execution.arrestedRespondentIdentity =
      link.urgentProcedure.accusedIdentity :=
  h.2.2.2.1

theorem section3_bail_cancellation_requires_urgent_procedure_compliance
    (link : Section3CPASection68DVACancellationLink)
    (h : Section3CPASection68DVACancellationLinked link) :
    CPASection68DVAUrgentCancellationCompliant link.urgentProcedure :=
  h.2.2.2.2

theorem section3_bail_link_requires_risk_catalogue_same_accused
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity =
      link.riskFactorCatalogue.accusedIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hIdentity, _, _, _, _, _, _, _⟩
  exact hIdentity

theorem section3_bail_link_requires_risk_catalogue_compliance
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60BailRiskFactorCatalogueCompliant link.riskFactorCatalogue := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hCatalogue, _, _, _, _, _, _⟩
  exact hCatalogue

theorem section3_bail_link_requires_unopposed_reasons_same_accused
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity =
      link.unopposedBailReasons.accusedIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hIdentity, _, _, _, _, _⟩
  exact hIdentity

theorem section3_bail_link_requires_unopposed_reasons_recorded
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60UnopposedBailReasonsCompliant link.unopposedBailReasons := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hReasons, _, _, _, _⟩
  exact hReasons

theorem section3_bail_link_requires_information_order_same_accused
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity =
      link.informationOrder.accusedIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hIdentity, _, _, _⟩
  exact hIdentity

theorem section3_bail_link_requires_information_order
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60InformationOrderCompliant link.informationOrder := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hOrder, _, _⟩
  exact hOrder

theorem section3_bail_link_requires_schedule5_DVA_threshold_same_accused
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity =
      link.schedule5AndDVAThreshold.accusedIdentity := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hIdentity, _⟩
  exact hIdentity

theorem section3_bail_link_requires_schedule5_DVA_threshold
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60Schedule5AndDVABailCompliant link.schedule5AndDVAThreshold := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, _, hThreshold⟩
  exact hThreshold


/-! ## CPA s 60(7): witness-influence and evidence-interference factors -/

/-- Section 60(7) factors are discretionary ("may, where applicable").
The model checks that a factor the court elects to use has an evidential
basis; it does not require the court to use every available factor. -/
structure CPASection60WitnessRiskFactorFacts where
  witnessIdentityAndEvidenceFamiliarityAvailable : Prop
  witnessesHaveMadeStatementsAndAgreedToTestify : Prop
  investigationCompleted : Prop
  relationshipCreatesInfluenceOrIntimidationRisk : Prop
  nonCommunicationConditionsEffectiveAndEnforceable : Prop
  accusedHasAccessToTrialEvidence : Prop
  evidenceCanBeConcealedOrDestroyed : Prop
  otherRelevantWitnessRiskFactorAvailable : Prop
  courtConsidersWitnessIdentityAndEvidenceFamiliarity : Prop
  courtConsidersStatementsAndTestimonyReadiness : Prop
  courtConsidersInvestigationCompletion : Prop
  courtConsidersRelationshipAndInfluenceRisk : Prop
  courtConsidersNonCommunicationConditions : Prop
  courtConsidersAccessToTrialEvidence : Prop
  courtConsidersConcealmentOrDestructionRisk : Prop
  courtConsidersOtherWitnessRiskFactor : Prop

def CPASection60WitnessRiskFactorsCompliant
    (f : CPASection60WitnessRiskFactorFacts) : Prop :=
  (f.courtConsidersWitnessIdentityAndEvidenceFamiliarity →
    f.witnessIdentityAndEvidenceFamiliarityAvailable) ∧
  (f.courtConsidersStatementsAndTestimonyReadiness →
    f.witnessesHaveMadeStatementsAndAgreedToTestify) ∧
  (f.courtConsidersInvestigationCompletion → f.investigationCompleted) ∧
  (f.courtConsidersRelationshipAndInfluenceRisk →
    f.relationshipCreatesInfluenceOrIntimidationRisk) ∧
  (f.courtConsidersNonCommunicationConditions →
    f.nonCommunicationConditionsEffectiveAndEnforceable) ∧
  (f.courtConsidersAccessToTrialEvidence →
    f.accusedHasAccessToTrialEvidence) ∧
  (f.courtConsidersConcealmentOrDestructionRisk →
    f.evidenceCanBeConcealedOrDestroyed) ∧
  (f.courtConsidersOtherWitnessRiskFactor →
    f.otherRelevantWitnessRiskFactorAvailable)

/-! ## CPA s 60(9): mandatory interests-of-justice / personal-freedom balance -/

structure CPASection60LibertyPrejudiceFacts where
  bailDecisionMade : Prop
  courtWeighsInterestsOfJusticeAgainstPersonalFreedom : Prop
  periodAlreadyInCustodyApplicable : Prop
  periodAlreadyInCustodyConsidered : Prop
  probableFutureDetentionApplicable : Prop
  probableFutureDetentionConsidered : Prop
  delayReasonAndAccusedFaultApplicable : Prop
  delayReasonAndAccusedFaultConsidered : Prop
  financialLossFromDetentionApplicable : Prop
  financialLossFromDetentionConsidered : Prop
  defencePreparationOrLegalRepresentationImpedimentApplicable : Prop
  defencePreparationOrLegalRepresentationImpedimentConsidered : Prop
  accusedHealthApplicable : Prop
  accusedHealthConsidered : Prop
  otherRelevantPrejudiceFactorApplicable : Prop
  otherRelevantPrejudiceFactorConsidered : Prop

def CPASection60LibertyPrejudiceCompliant
    (f : CPASection60LibertyPrejudiceFacts) : Prop :=
  f.bailDecisionMade →
    (f.courtWeighsInterestsOfJusticeAgainstPersonalFreedom ∧
      (f.periodAlreadyInCustodyApplicable →
        f.periodAlreadyInCustodyConsidered) ∧
      (f.probableFutureDetentionApplicable →
        f.probableFutureDetentionConsidered) ∧
      (f.delayReasonAndAccusedFaultApplicable →
        f.delayReasonAndAccusedFaultConsidered) ∧
      (f.financialLossFromDetentionApplicable →
        f.financialLossFromDetentionConsidered) ∧
      (f.defencePreparationOrLegalRepresentationImpedimentApplicable →
        f.defencePreparationOrLegalRepresentationImpedimentConsidered) ∧
      (f.accusedHealthApplicable → f.accusedHealthConsidered) ∧
      (f.otherRelevantPrejudiceFactorApplicable →
        f.otherRelevantPrejudiceFactorConsidered))

structure Section3CPASection60WitnessAndLibertyLink where
  execution : Section3ArrestExecutionLink
  accusedIdentity : Nat
  witnessRisk : CPASection60WitnessRiskFactorFacts
  libertyPrejudice : CPASection60LibertyPrejudiceFacts

def Section3CPASection60WitnessAndLibertyLinkedCompliant
    (link : Section3CPASection60WitnessAndLibertyLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
    link.execution.arrestedRespondentIdentity = link.accusedIdentity ∧
    CPASection60WitnessRiskFactorsCompliant link.witnessRisk ∧
    CPASection60LibertyPrejudiceCompliant link.libertyPrejudice

theorem section3_bail_witness_and_liberty_link_requires_same_accused
    (link : Section3CPASection60WitnessAndLibertyLink)
    (h : Section3CPASection60WitnessAndLibertyLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity = link.accusedIdentity :=
  h.2.1


/-! ## CPA s 60(6): flight-risk factors -/

/-- Section 60(6) factors are discretionary and applicable to the evasion-of-
trial ground in s 60(4)(b). A factor selected by the court must have a
corresponding factual basis. -/
structure CPASection60FlightRiskFactorFacts where
  tiesToTrialPlaceAvailable : Prop
  assetsAndLocationsAvailable : Prop
  meansAndTravelDocumentsAvailable : Prop
  abilityToForfeitBailAvailable : Prop
  extraditionFeasibilityAvailable : Prop
  chargeNatureAndGravityAvailable : Prop
  caseStrengthAndEvasionIncentiveAvailable : Prop
  likelyPunishmentNatureAndGravityAvailable : Prop
  bailConditionsEnforceabilityAndBreachRiskAvailable : Prop
  otherFlightRiskFactorAvailable : Prop
  courtConsidersTiesToTrialPlace : Prop
  courtConsidersAssetsAndLocations : Prop
  courtConsidersMeansAndTravelDocuments : Prop
  courtConsidersAbilityToForfeitBail : Prop
  courtConsidersExtraditionFeasibility : Prop
  courtConsidersChargeNatureAndGravity : Prop
  courtConsidersCaseStrengthAndEvasionIncentive : Prop
  courtConsidersLikelyPunishment : Prop
  courtConsidersBailConditionsEnforceability : Prop
  courtConsidersOtherFlightRiskFactor : Prop

def CPASection60FlightRiskFactorsCompliant
    (f : CPASection60FlightRiskFactorFacts) : Prop :=
  (f.courtConsidersTiesToTrialPlace → f.tiesToTrialPlaceAvailable) ∧
  (f.courtConsidersAssetsAndLocations → f.assetsAndLocationsAvailable) ∧
  (f.courtConsidersMeansAndTravelDocuments →
    f.meansAndTravelDocumentsAvailable) ∧
  (f.courtConsidersAbilityToForfeitBail → f.abilityToForfeitBailAvailable) ∧
  (f.courtConsidersExtraditionFeasibility →
    f.extraditionFeasibilityAvailable) ∧
  (f.courtConsidersChargeNatureAndGravity →
    f.chargeNatureAndGravityAvailable) ∧
  (f.courtConsidersCaseStrengthAndEvasionIncentive →
    f.caseStrengthAndEvasionIncentiveAvailable) ∧
  (f.courtConsidersLikelyPunishment →
    f.likelyPunishmentNatureAndGravityAvailable) ∧
  (f.courtConsidersBailConditionsEnforceability →
    f.bailConditionsEnforceabilityAndBreachRiskAvailable) ∧
  (f.courtConsidersOtherFlightRiskFactor →
    f.otherFlightRiskFactorAvailable)

/-! ## CPA s 60(8): criminal-justice-system risk factors -/

structure CPASection60JusticeSystemRiskFactorFacts where
  knowinglyFalseInformationAtArrestOrBailAvailable : Prop
  custodyOnAnotherChargeOrParoleAvailable : Prop
  previousBailConditionFailureOrLikelyNonComplianceAvailable : Prop
  otherJusticeSystemRiskFactorAvailable : Prop
  courtConsidersFalseInformationAtArrestOrBail : Prop
  courtConsidersOtherCustodyOrParole : Prop
  courtConsidersPreviousBailConditionFailure : Prop
  courtConsidersOtherJusticeSystemRiskFactor : Prop

def CPASection60JusticeSystemRiskFactorsCompliant
    (f : CPASection60JusticeSystemRiskFactorFacts) : Prop :=
  (f.courtConsidersFalseInformationAtArrestOrBail →
    f.knowinglyFalseInformationAtArrestOrBailAvailable) ∧
  (f.courtConsidersOtherCustodyOrParole →
    f.custodyOnAnotherChargeOrParoleAvailable) ∧
  (f.courtConsidersPreviousBailConditionFailure →
    f.previousBailConditionFailureOrLikelyNonComplianceAvailable) ∧
  (f.courtConsidersOtherJusticeSystemRiskFactor →
    f.otherJusticeSystemRiskFactorAvailable)

/-! ## CPA s 60(8A): public-order and security risk factors -/

structure CPASection60PublicOrderRiskFactorFacts where
  offenceOrCircumstancesLikelyToShockCommunityAvailable : Prop
  communityOutrageMayCausePublicDisorderAvailable : Prop
  accusedSafetyJeopardisedByReleaseAvailable : Prop
  publicPeaceAndSecurityJeopardisedAvailable : Prop
  publicConfidenceInJusticeSystemUnderminedAvailable : Prop
  otherPublicOrderRiskFactorAvailable : Prop
  courtConsidersShockOrOutrage : Prop
  courtConsidersPublicDisorderRisk : Prop
  courtConsidersAccusedSafety : Prop
  courtConsidersPublicPeaceAndSecurity : Prop
  courtConsidersPublicConfidence : Prop
  courtConsidersOtherPublicOrderFactor : Prop

def CPASection60PublicOrderRiskFactorsCompliant
    (f : CPASection60PublicOrderRiskFactorFacts) : Prop :=
  (f.courtConsidersShockOrOutrage →
    f.offenceOrCircumstancesLikelyToShockCommunityAvailable) ∧
  (f.courtConsidersPublicDisorderRisk →
    f.communityOutrageMayCausePublicDisorderAvailable) ∧
  (f.courtConsidersAccusedSafety →
    f.accusedSafetyJeopardisedByReleaseAvailable) ∧
  (f.courtConsidersPublicPeaceAndSecurity →
    f.publicPeaceAndSecurityJeopardisedAvailable) ∧
  (f.courtConsidersPublicConfidence →
    f.publicConfidenceInJusticeSystemUnderminedAvailable) ∧
  (f.courtConsidersOtherPublicOrderFactor →
    f.otherPublicOrderRiskFactorAvailable)

structure Section3CPASection60AdditionalRiskFactorsLink where
  execution : Section3ArrestExecutionLink
  accusedIdentity : Nat
  flightRisk : CPASection60FlightRiskFactorFacts
  justiceSystemRisk : CPASection60JusticeSystemRiskFactorFacts
  publicOrderRisk : CPASection60PublicOrderRiskFactorFacts

def Section3CPASection60AdditionalRiskFactorsLinkedCompliant
    (link : Section3CPASection60AdditionalRiskFactorsLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
    link.execution.arrestedRespondentIdentity = link.accusedIdentity ∧
    CPASection60FlightRiskFactorsCompliant link.flightRisk ∧
    CPASection60JusticeSystemRiskFactorsCompliant link.justiceSystemRisk ∧
    CPASection60PublicOrderRiskFactorsCompliant link.publicOrderRisk

theorem section3_bail_additional_risk_link_requires_same_accused
    (link : Section3CPASection60AdditionalRiskFactorsLink)
    (h : Section3CPASection60AdditionalRiskFactorsLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity = link.accusedIdentity :=
  h.2.1


/-! ## CPA s 68(1): complete grounds and ordinary warrant/cancellation pathway -/

/-- The DVA-specific grounds above sit within the complete s 68(1) list.
This structure preserves the distinction between a ground established on
information on oath, the court's warrant decision, cancellation of bail,
and committal to prison. -/
structure CPASection68GeneralCancellationFacts where
  accusedIdentity : Nat
  bailGranted : Prop
  chargePendingBeforeThisCourt : Prop
  informationOnOathReceived : Prop
  accusedAboutToEvadeJusticeOrAbscond : Prop
  accusedInterferedThreatenedOrAttemptedToInterfereWithWitness : Prop
  accusedDefeatedOrAttemptedToDefeatEndsOfJustice : Prop
  accusedThreatensSafetyOfPublicComplainantOrOtherPerson : Prop
  previousConvictionsNotDisclosedOrIncorrectlyDisclosed : Prop
  accusedContravenedDVASection7ProtectiveOrder : Prop
  accusedContravenedPHASection10ProtectiveOrder : Prop
  accusedContravenedOtherProtectiveOrder : Prop
  DVASection5Or6OrderNotDisclosedOrForceStatusNotDisclosed : Prop
  PHASection3Or9OrderNotDisclosedOrForceStatusNotDisclosed : Prop
  otherProtectiveOrderNotDisclosedOrForceStatusNotDisclosed : Prop
  correctionalSupervisionOrParoleStatusNotDisclosedOrIncorrect : Prop
  furtherEvidenceOrFactorsIncludingFalseBailInformationMightAffectDecision : Prop
  interestsOfJusticeToCancelBail : Prop
  courtIssuesWarrant : Prop
  courtCancelsBail : Prop
  accusedCommittedToPrison : Prop
  committalContinuesUntilConclusionOfProceedings : Prop

def CPASection68GeneralCancellationCompliant
    (f : CPASection68GeneralCancellationFacts) : Prop :=
  (f.courtIssuesWarrant →
    (f.bailGranted ∧ f.chargePendingBeforeThisCourt ∧
      f.informationOnOathReceived ∧
      (f.accusedAboutToEvadeJusticeOrAbscond ∨
        f.accusedInterferedThreatenedOrAttemptedToInterfereWithWitness ∨
        f.accusedDefeatedOrAttemptedToDefeatEndsOfJustice ∨
        f.accusedThreatensSafetyOfPublicComplainantOrOtherPerson ∨
        f.previousConvictionsNotDisclosedOrIncorrectlyDisclosed ∨
        f.accusedContravenedDVASection7ProtectiveOrder ∨
        f.accusedContravenedPHASection10ProtectiveOrder ∨
        f.accusedContravenedOtherProtectiveOrder ∨
        f.DVASection5Or6OrderNotDisclosedOrForceStatusNotDisclosed ∨
        f.PHASection3Or9OrderNotDisclosedOrForceStatusNotDisclosed ∨
        f.otherProtectiveOrderNotDisclosedOrForceStatusNotDisclosed ∨
        f.correctionalSupervisionOrParoleStatusNotDisclosedOrIncorrect ∨
        f.furtherEvidenceOrFactorsIncludingFalseBailInformationMightAffectDecision ∨
        f.interestsOfJusticeToCancelBail))) ∧
  (f.courtCancelsBail → f.courtIssuesWarrant) ∧
  (f.accusedCommittedToPrison →
    (f.courtCancelsBail ∧
      f.committalContinuesUntilConclusionOfProceedings))

structure Section3CPASection68GeneralCancellationLink where
  execution : Section3ArrestExecutionLink
  cancellation : CPASection68GeneralCancellationFacts

def Section3CPASection68GeneralCancellationLinkedCompliant
    (link : Section3CPASection68GeneralCancellationLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
    link.execution.arrestedRespondentIdentity =
      link.cancellation.accusedIdentity ∧
    CPASection68GeneralCancellationCompliant link.cancellation

theorem section3_bail_general_cancellation_requires_same_accused
    (link : Section3CPASection68GeneralCancellationLink)
    (h : Section3CPASection68GeneralCancellationLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity =
      link.cancellation.accusedIdentity :=
  h.2.1

end DomesticViolenceAct
