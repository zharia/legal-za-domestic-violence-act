import DomesticViolence.ArrestCustody

namespace DomesticViolenceAct

/-! ## CPA s 60(2A): safety material in bail proceedings -/

structure CPASection60SafetyConsiderationsFacts where
  accusedIdentity : Nat
  preTrialServicesReportAvailable : Prop
  preTrialServicesReportConsidered : Prop
  personAgainstWhomOffenceSafetyViewAvailable : Prop
  personAgainstWhomOffenceSafetyViewConsidered : Prop

def CPASection60SafetyConsiderationsCompliant
    (f : CPASection60SafetyConsiderationsFacts) : Prop :=
  (f.preTrialServicesReportAvailable →
    f.preTrialServicesReportConsidered) ∧
  (f.personAgainstWhomOffenceSafetyViewAvailable →
    f.personAgainstWhomOffenceSafetyViewConsidered)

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

def Section3CPASection60BailLinkedCompliant
    (link : Section3CPASection60BailLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
    link.execution.arrestedRespondentIdentity = link.safety.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity = link.schedule6.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity = link.generalRiskGrounds.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity =
      link.dvaRiskFactors.accusedIdentity ∧
    CPASection60SafetyConsiderationsCompliant link.safety ∧
    CPASection60Schedule6BailCompliant link.schedule6 ∧
    CPASection60BailGrantCompliant link.generalRiskGrounds

theorem section3_bail_link_requires_same_accused
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    link.execution.arrestedRespondentIdentity = link.safety.accusedIdentity ∧
      link.execution.arrestedRespondentIdentity = link.schedule6.accusedIdentity ∧
      link.execution.arrestedRespondentIdentity = link.generalRiskGrounds.accusedIdentity ∧
      link.execution.arrestedRespondentIdentity =
        link.dvaRiskFactors.accusedIdentity :=
  ⟨h.2.1, h.2.2.1, h.2.2.2.1, h.2.2.2.2.1⟩

theorem section3_bail_link_requires_safety_considerations
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60SafetyConsiderationsCompliant link.safety :=
  h.2.2.2.2.2.1

theorem section3_bail_link_requires_general_risk_compliance
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60BailGrantCompliant link.generalRiskGrounds :=
  h.2.2.2.2.2.2.2

theorem section3_bail_link_requires_schedule6_merits_compliance
    (link : Section3CPASection60BailLink)
    (h : Section3CPASection60BailLinkedCompliant link) :
    CPASection60Schedule6BailCompliant link.schedule6 :=
  h.2.2.2.2.2.2.1

/-! ## CPA s 68(1)(cA) and (eA): DVA protection-order bail-cancellation grounds

These are grounds on which a court may act after bail has been granted; they
do not automatically cancel bail. -/

structure CPASection68DVAContraventionCancellationFacts where
  accusedIdentity : Nat
  bailGranted : Prop
  informationOnOathReceived : Prop
  accusedContravenedSection7ProtectionOrder : Prop
  orderIssuedToProtectComplainantFromAccused : Prop

def CPASection68DVAContraventionCancellationGround
    (f : CPASection68DVAContraventionCancellationFacts) : Prop :=
  f.bailGranted ∧
    f.informationOnOathReceived ∧
    f.accusedContravenedSection7ProtectionOrder ∧
    f.orderIssuedToProtectComplainantFromAccused

structure CPASection68DVANonDisclosureCancellationFacts where
  accusedIdentity : Nat
  bailGranted : Prop
  informationOnOathReceived : Prop
  protectionOrderUnderSection5Or6Issued : Prop
  orderIssuedToProtectComplainantFromAccused : Prop
  accusedFailedToDiscloseOrderInBailProceedings : Prop
  whetherOrderRemainsInForceNotDisclosed : Prop

def CPASection68DVANonDisclosureCancellationGround
    (f : CPASection68DVANonDisclosureCancellationFacts) : Prop :=
  f.bailGranted ∧
    f.informationOnOathReceived ∧
    f.protectionOrderUnderSection5Or6Issued ∧
    f.orderIssuedToProtectComplainantFromAccused ∧
    f.accusedFailedToDiscloseOrderInBailProceedings ∧
    f.whetherOrderRemainsInForceNotDisclosed

structure Section3CPASection68DVACancellationLink where
  execution : Section3ArrestExecutionLink
  contravention : CPASection68DVAContraventionCancellationFacts
  nonDisclosure : CPASection68DVANonDisclosureCancellationFacts

def Section3CPASection68DVACancellationLinked
    (link : Section3CPASection68DVACancellationLink) : Prop :=
  Section3ArrestExecutionLinkedCompliant link.execution ∧
    link.execution.arrestedRespondentIdentity =
      link.contravention.accusedIdentity ∧
    link.execution.arrestedRespondentIdentity =
      link.nonDisclosure.accusedIdentity

theorem section3_bail_cancellation_requires_same_accused
    (link : Section3CPASection68DVACancellationLink)
    (h : Section3CPASection68DVACancellationLinked link) :
    link.execution.arrestedRespondentIdentity =
        link.contravention.accusedIdentity ∧
      link.execution.arrestedRespondentIdentity =
        link.nonDisclosure.accusedIdentity :=
  ⟨h.2.1, h.2.2⟩

end DomesticViolenceAct
