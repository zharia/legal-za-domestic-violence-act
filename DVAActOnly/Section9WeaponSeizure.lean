import DVAActOnly.Court
import DVAActOnly.Relationships
import DVAActOnly.Weapon
import DVAActOnly.ClerkConsumersSections7To13
import DVAActOnly.Section6CaptureLifecycle
import DVAActOnly.MemberOfSAPS

namespace DomesticViolenceAct

/-!
# DVA section 9: seizure, custody, forfeiture and firearm-status referral

This module formalises the DVA's weapon-seizure and follow-on police duties.
The Firearms Control Act definition/section 102 processes and the Minister's
Gazette value threshold remain opaque cross-references.
-/

inductive DVASection9ThreatTargetKind
  | respondentSelf
  | personInDomesticRelationship
  | relatedPerson
  | otherPerson
  deriving DecidableEq, Repr

structure DVASection9ThreatTargetFacts where
  respondentIdentity : Nat
  complainantIdentity : Nat
  targetIdentity : Nat
  kind : DVASection9ThreatTargetKind
  relatedPersonEvidence : Option DVASection1RelatedPersonEvidence
  domesticRelationshipEvidence : Option DVASection1DomesticRelationshipEvidence := none

def DVASection9ThreatTargetQualifies
    (f : DVASection9ThreatTargetFacts) : Prop :=
  match f.kind with
  | .respondentSelf =>
      f.targetIdentity = f.respondentIdentity
  | .personInDomesticRelationship =>
      f.targetIdentity = f.complainantIdentity ∧
      ∃ relationship, f.domesticRelationshipEvidence = some relationship ∧
        relationship.complainantIdentity = f.complainantIdentity ∧
        relationship.respondentIdentity = f.respondentIdentity ∧
        DVASection1DomesticRelationshipEstablished relationship
  | .relatedPerson =>
      ∃ relatedFacts,
        f.relatedPersonEvidence = some relatedFacts ∧
        relatedFacts.complainantIdentity = f.complainantIdentity ∧
        relatedFacts.relatedPersonIdentity = f.targetIdentity ∧
        DVASection1RelatedPersonEstablished relatedFacts
  | .otherPerson => True

inductive DVASection9BestInterestsSubjectKind
  | respondent
  | personInDomesticRelationship
  | relatedPerson
  deriving DecidableEq, Repr

structure DVASection9BestInterestsSubjectFacts where
  respondentIdentity : Nat
  complainantIdentity : Nat
  subjectIdentity : Nat
  kind : DVASection9BestInterestsSubjectKind
  relatedPersonEvidence : Option DVASection1RelatedPersonEvidence
  domesticRelationshipEvidence : Option DVASection1DomesticRelationshipEvidence := none

def DVASection9BestInterestsSubjectQualifies
    (f : DVASection9BestInterestsSubjectFacts) : Prop :=
  match f.kind with
  | .respondent =>
      f.subjectIdentity = f.respondentIdentity
  | .personInDomesticRelationship =>
      f.subjectIdentity = f.complainantIdentity ∧
      ∃ relationship, f.domesticRelationshipEvidence = some relationship ∧
        relationship.complainantIdentity = f.complainantIdentity ∧
        relationship.respondentIdentity = f.respondentIdentity ∧
        DVASection1DomesticRelationshipEstablished relationship
  | .relatedPerson =>
      ∃ relatedFacts,
        f.relatedPersonEvidence = some relatedFacts ∧
        relatedFacts.complainantIdentity = f.complainantIdentity ∧
        relatedFacts.relatedPersonIdentity = f.subjectIdentity ∧
        DVASection1RelatedPersonEstablished relatedFacts

inductive DVASection9PossessionRiskGround
  | stateOfMindOrMentalCondition
  | inclinationToViolence
  | useOrDependenceOnIntoxicatingLiquorOrDrugs
  deriving DecidableEq, Repr

structure DVASection9ThreatGroundFacts where
  respondentIdentity : Nat
  targetFacts : DVASection9ThreatTargetFacts
  respondentThreatenedOrExpressedIntentionToKillOrInjure : Prop

structure DVASection9BestInterestsGroundFacts where
  respondentIdentity : Nat
  subjectFacts : DVASection9BestInterestsSubjectFacts
  possessionNotInBestInterestsOfSubject : Prop
  ground : DVASection9PossessionRiskGround
  groundIsAttributableToRespondent : Prop

inductive DVASection9WeaponSeizureGroundFacts
  | threat (facts : DVASection9ThreatGroundFacts)
  | notInBestInterests (facts : DVASection9BestInterestsGroundFacts)

def DVASection9WeaponSeizureGroundQualifies
    (respondentIdentity : Nat)
    (complainantIdentity : Nat)
    (ground : DVASection9WeaponSeizureGroundFacts) : Prop :=
  match ground with
  | .threat facts =>
      facts.respondentIdentity = respondentIdentity ∧
      facts.targetFacts.respondentIdentity = respondentIdentity ∧
      facts.targetFacts.complainantIdentity = complainantIdentity ∧
      DVASection9ThreatTargetQualifies facts.targetFacts ∧
      facts.respondentThreatenedOrExpressedIntentionToKillOrInjure
  | .notInBestInterests facts =>
      facts.respondentIdentity = respondentIdentity ∧
      facts.subjectFacts.respondentIdentity = respondentIdentity ∧
      facts.subjectFacts.complainantIdentity = complainantIdentity ∧
      DVASection9BestInterestsSubjectQualifies facts.subjectFacts ∧
      facts.possessionNotInBestInterestsOfSubject ∧
      facts.groundIsAttributableToRespondent

/-- Section 9(1): the court's mandatory seizure order is tied to a
DVA-defined weapon in the respondent's possession or control and one of
the two statutory grounds. The threat limb does not require the threat to
have been made by means of the seized weapon. -/
structure DVASection9WeaponSeizureOrderFacts where
  courtIdentity : Nat
  courtFacts : DVASection1CourtFacts
  complainantIdentity : Nat
  respondentIdentity : Nat
  weaponIdentity : Nat
  weaponEvidence : DVASection1WeaponEvidence
  weaponInPossessionOrControlOfRespondent : Prop
  weaponSpecifiedInOrder : Prop
  evidencePlacedBeforeCourt : Prop
  evidenceRecordIdentity : Nat
  section4_1AffidavitFiled : Prop
  section4_1AffidavitEvidenceIncluded : Prop
  courtSatisfiedOnEvidence : Prop
  groundFacts : DVASection9WeaponSeizureGroundFacts
  seizureOrderMade : Prop
  orderDirectsSAPSMemberToSeize : Prop
  seizureOrderNotLimitedByEmploymentRequirements : Prop
  seizingMemberFacts : DVASection1MemberOfSAPSFact

/-- The s 9(1) mandatory-order trigger: a qualifying DVA court is
satisfied on evidence placed before it that a qualifying weapon is in the
respondent's possession or control and one of the statutory grounds holds. -/
def DVASection9WeaponSeizureOrderRequired
    (f : DVASection9WeaponSeizureOrderFacts) : Prop :=
  DVASection1CourtQualifies f.courtFacts ∧
    f.evidencePlacedBeforeCourt ∧
    f.courtSatisfiedOnEvidence ∧
    DVASection1WeaponQualifies f.weaponEvidence ∧
    f.weaponInPossessionOrControlOfRespondent ∧
    DVASection9WeaponSeizureGroundQualifies
      f.respondentIdentity f.complainantIdentity f.groundFacts

def DVASection9SeizingMemberQualifies
    (f : DVASection9WeaponSeizureOrderFacts) : Prop :=
  DVASection1MemberOfSAPSQualifies f.seizingMemberFacts

def DVASection9WeaponSeizureOrderCompliant
    (f : DVASection9WeaponSeizureOrderFacts) : Prop :=
  (DVASection9WeaponSeizureOrderRequired f → f.seizureOrderMade) ∧
    (f.seizureOrderMade →
      (f.courtFacts.courtIdentity = f.courtIdentity ∧
        DVASection1CourtQualifies f.courtFacts ∧
        f.weaponEvidence.weaponIdentity = f.weaponIdentity ∧
        DVASection1WeaponQualifies f.weaponEvidence ∧
        f.weaponInPossessionOrControlOfRespondent ∧
        f.weaponSpecifiedInOrder ∧
        f.evidencePlacedBeforeCourt ∧
        (f.section4_1AffidavitFiled →
          f.section4_1AffidavitEvidenceIncluded) ∧
        f.courtSatisfiedOnEvidence ∧
        DVASection9WeaponSeizureGroundQualifies
          f.respondentIdentity f.complainantIdentity f.groundFacts ∧
        f.orderDirectsSAPSMemberToSeize ∧
        f.seizureOrderNotLimitedByEmploymentRequirements ∧
        DVASection9SeizingMemberQualifies f))

theorem dva_s9_1_order_requires_DVA_defined_SAPS_member
    (f : DVASection9WeaponSeizureOrderFacts)
    (h : DVASection9WeaponSeizureOrderCompliant f)
    (hOrder : f.seizureOrderMade) :
    DVASection1MemberOfSAPSQualifies f.seizingMemberFacts := by
  rcases (h.2 hOrder) with
    ⟨_,_,_,_,_,_,_,_,_,_,_,_,hMember⟩
  exact hMember

theorem dva_s9_1_mandatory_trigger_requires_seizure_order
    (f : DVASection9WeaponSeizureOrderFacts)
    (h : DVASection9WeaponSeizureOrderCompliant f)
    (hRequired : DVASection9WeaponSeizureOrderRequired f) :
    f.seizureOrderMade :=
  h.1 hRequired

theorem dva_s9_1_seizure_order_requires_weapon_and_statutory_ground
    (f : DVASection9WeaponSeizureOrderFacts)
    (h : DVASection9WeaponSeizureOrderCompliant f)
    (hOrder : f.seizureOrderMade) :
    DVASection1WeaponQualifies f.weaponEvidence ∧
      f.weaponInPossessionOrControlOfRespondent ∧
      f.weaponSpecifiedInOrder ∧
      DVASection9WeaponSeizureGroundQualifies
        f.respondentIdentity f.complainantIdentity f.groundFacts := by
  rcases h.2 hOrder with
    ⟨_, _, _, hWeapon, hPossession, hSpecified, _, _, _, hGround, _, _⟩
  exact ⟨hWeapon,hPossession,hSpecified,hGround⟩

/-- Section 9(2): paragraph (a) weapons (the six externally classified
classes) are retained by SAPS; the court-directed clerk referral and both
record-copy destinations are bound to the same evidence record. -/
structure DVASection9ParagraphAWeaponHandlingFacts where
  seizureOrderFacts : DVASection9WeaponSeizureOrderFacts
  weaponSeized : Prop
  weaponRetainedBySAPS : Prop
  retainedWeaponIdentity : Nat
  clerkReferralFacts : DVASection9ClerkRecordReferralFacts
  seizureOrderCourtIdentity : Nat
  clerkCourtIdentity : Nat
  clerkAttachedToSeizureOrderCourt : Prop
  recordIdentity : Nat
  stationCommanderIdentity : Nat
  nationalCommissionerIdentity : Nat
  recordCopyRecipientStationCommanderIdentity : Nat
  recordCopyRecipientNationalCommissionerIdentity : Nat
  stationCommanderIsRelevantForSeizingStation : Prop
  stationCommanderRecordCopyIdentity : Nat
  nationalCommissionerRecordCopyIdentity : Nat

def DVASection9ParagraphAWeaponHandlingCompliant
    (f : DVASection9ParagraphAWeaponHandlingFacts) : Prop :=
  f.weaponSeized →
    (DVASection9WeaponSeizureOrderCompliant f.seizureOrderFacts ∧
      f.seizureOrderFacts.seizureOrderMade ∧
      f.seizureOrderFacts.weaponEvidence.weaponClass ∈
        dvaSection1FCAWeaponClasses ∧
      f.weaponRetainedBySAPS ∧
      f.retainedWeaponIdentity = f.seizureOrderFacts.weaponIdentity ∧
      f.clerkReferralFacts.paragraphAWeaponSeized ∧
      DVASection9ClerkRecordReferralSatisfied f.clerkReferralFacts ∧
      f.recordIdentity = f.seizureOrderFacts.evidenceRecordIdentity ∧
      f.clerkReferralFacts.recordIdentity = f.recordIdentity ∧
      f.clerkReferralFacts.stationCommanderIdentity = f.stationCommanderIdentity ∧
      f.clerkReferralFacts.nationalCommissionerIdentity = f.nationalCommissionerIdentity ∧
      f.clerkReferralFacts.recordCopyRecipientStationCommanderIdentity = f.recordCopyRecipientStationCommanderIdentity ∧
      f.clerkReferralFacts.recordCopyRecipientNationalCommissionerIdentity = f.recordCopyRecipientNationalCommissionerIdentity ∧
      f.seizureOrderCourtIdentity =
        f.seizureOrderFacts.courtIdentity ∧
      f.clerkCourtIdentity = f.seizureOrderCourtIdentity ∧
      f.clerkAttachedToSeizureOrderCourt ∧
      f.stationCommanderIsRelevantForSeizingStation ∧
      f.recordCopyRecipientStationCommanderIdentity =
        f.stationCommanderIdentity ∧
      f.recordCopyRecipientNationalCommissionerIdentity =
        f.nationalCommissionerIdentity ∧
      f.stationCommanderRecordCopyIdentity = f.recordIdentity ∧
      f.nationalCommissionerRecordCopyIdentity = f.recordIdentity)

theorem dva_s9_2_paragraph_a_weapon_must_be_retained_and_record_referred
    (f : DVASection9ParagraphAWeaponHandlingFacts)
    (h : DVASection9ParagraphAWeaponHandlingCompliant f)
    (hSeized : f.weaponSeized) :
    f.weaponRetainedBySAPS ∧
      f.clerkReferralFacts.paragraphAWeaponSeized ∧
      DVASection9ClerkRecordReferralSatisfied f.clerkReferralFacts ∧
      f.stationCommanderRecordCopyIdentity = f.recordIdentity ∧
      f.nationalCommissionerRecordCopyIdentity = f.recordIdentity := by
  rcases h hSeized with
    ⟨_, _, _, hRetained, _, hClassified, hReferral, _, _, _, _, _, _,
      _, _, _, _, _, _, hStationCopy, hCommissionerCopy⟩
  exact ⟨hRetained,hClassified,hReferral,hStationCopy,hCommissionerCopy⟩

inductive DVASection9ReturnRecipientKind
  | respondent
  | owner
  deriving DecidableEq, Repr

/-- Section 9(3): paragraph (b) weapons are the DVA's residual-object
class. Custody, distinctive marking, court-controlled return and the three
alternative forfeiture grounds are retained separately. -/
structure DVASection9ParagraphBWeaponCustodyFacts where
  seizureOrderFacts : DVASection9WeaponSeizureOrderFacts
  weaponSeized : Prop
  distinctiveMarkWeaponIdentity : Nat
  distinctiveIdentificationMarkAssigned : Prop
  retainedInPoliceCustody : Prop
  custodyWeaponIdentity : Nat
  retentionPeriodCourtIdentity : Nat
  retentionPeriodDeterminedByCourt : Prop
  respondentIsOwner : Prop
  ownerIdentity : Nat
  returnOrderIssued : Prop
  returnOrderMadeByCourt : Prop
  returnOrderCourtIdentity : Nat
  returnRecipientKind : DVASection9ReturnRecipientKind
  returnRecipientIdentity : Nat
  returnConditionsDeterminedByCourt : Prop
  returnConditionsCourtIdentity : Nat
  returnWeaponIdentity : Nat
  weaponReturned : Prop
  returnConditionsSatisfied : Prop
  forfeitureOrderIssued : Prop
  forfeitureOrderMadeByCourt : Prop
  forfeitureOrderCourtIdentity : Nat
  forfeitureToState : Prop
  forfeitureWeaponIdentity : Nat
  weaponValueBelowMinisterGazettedAmount : Prop
  courtSatisfiedWeaponValueBelowMinisterGazettedAmount : Prop
  returnNotOrderedWithin12Months : Prop
  courtSatisfiedForfeitureIsInSafetyInterest : Prop

def DVASection9ParagraphBWeaponCustodyCompliant
    (f : DVASection9ParagraphBWeaponCustodyFacts) : Prop :=
  f.weaponSeized →
    (DVASection9WeaponSeizureOrderCompliant f.seizureOrderFacts ∧
      f.seizureOrderFacts.seizureOrderMade ∧
      f.seizureOrderFacts.weaponEvidence.weaponClass = .otherObject ∧
      DVASection1WeaponQualifies f.seizureOrderFacts.weaponEvidence ∧
      f.distinctiveMarkWeaponIdentity = f.seizureOrderFacts.weaponIdentity ∧
      f.distinctiveIdentificationMarkAssigned ∧
      f.custodyWeaponIdentity = f.seizureOrderFacts.weaponIdentity ∧
      f.retainedInPoliceCustody ∧
      f.retentionPeriodDeterminedByCourt ∧
      f.retentionPeriodCourtIdentity = f.seizureOrderFacts.courtIdentity ∧
      (f.returnOrderIssued →
        (f.returnOrderMadeByCourt ∧
          f.returnOrderCourtIdentity = f.seizureOrderFacts.courtIdentity ∧
          f.returnConditionsDeterminedByCourt ∧
          f.returnConditionsCourtIdentity = f.seizureOrderFacts.courtIdentity ∧
          f.returnWeaponIdentity = f.seizureOrderFacts.weaponIdentity ∧
          (f.respondentIsOwner →
            (f.returnRecipientKind = .respondent ∧
              f.returnRecipientIdentity =
                f.seizureOrderFacts.respondentIdentity ∧
              f.ownerIdentity = f.seizureOrderFacts.respondentIdentity)) ∧
          (¬ f.respondentIsOwner →
            (f.returnRecipientKind = .owner ∧
              f.returnRecipientIdentity = f.ownerIdentity ∧
              f.ownerIdentity ≠ f.seizureOrderFacts.respondentIdentity)))) ∧
      (f.weaponReturned → (f.returnOrderIssued ∧ f.returnConditionsSatisfied)) ∧
      (f.forfeitureOrderIssued →
        (f.forfeitureOrderMadeByCourt ∧
          f.forfeitureOrderCourtIdentity = f.seizureOrderFacts.courtIdentity ∧
          f.forfeitureToState ∧
          f.forfeitureWeaponIdentity = f.seizureOrderFacts.weaponIdentity ∧
          ¬ f.weaponReturned ∧
          ((f.weaponValueBelowMinisterGazettedAmount ∧ f.courtSatisfiedWeaponValueBelowMinisterGazettedAmount) ∨
            f.returnNotOrderedWithin12Months ∨
            f.courtSatisfiedForfeitureIsInSafetyInterest))))

/-- Section 9(4)(a): compose the existing clerk notification duty with
the s 6 final-order route and identities of the court and recipients. -/
structure DVASection9FinalOrderNotificationIdentityFacts where
  baseFacts : DVASection9ClerkFinalOrderNotificationFacts
  finalProtectionOrderIssuedUnderSection6 : Prop
  protectionOrderIdentity : Nat
  respondentIdentity : Nat
  courtIdentity : Nat
  clerkCourtIdentity : Nat
  clerkAttachedToSeizureOrderCourt : Prop
  stationCommanderIdentity : Nat
  notifiedStationCommanderIdentity : Nat
  nationalCommissionerIdentity : Nat
  notifiedNationalCommissionerIdentity : Nat

def DVASection9FinalOrderNotificationIdentityCompliant
    (f : DVASection9FinalOrderNotificationIdentityFacts) : Prop :=
  DVASection9ClerkFinalOrderNotificationSatisfied f.baseFacts ∧
    f.baseFacts.protectionOrderIdentity = f.protectionOrderIdentity ∧
    f.baseFacts.respondentIdentity = f.respondentIdentity ∧
    f.baseFacts.courtIdentity = f.courtIdentity ∧
    f.clerkCourtIdentity = f.courtIdentity ∧
    f.clerkAttachedToSeizureOrderCourt ∧
    f.notifiedStationCommanderIdentity = f.stationCommanderIdentity ∧
    f.notifiedNationalCommissionerIdentity = f.nationalCommissionerIdentity ∧
    (f.baseFacts.finalProtectionOrderIssuedAgainstRespondent →
      f.finalProtectionOrderIssuedUnderSection6)


/-- End-to-end s 6 → s 9(4)(a) join. The notification must concern the
same final order, respondent and issuing court as the compliant s 6 final-order
lifecycle. This is a cross-section identity join, not a new statutory duty. -/
structure DVASection9Section6FinalOrderNotificationLifecycleFacts where
  section6LifecycleFacts : DVASection6FinalOrderCaptureLifecycleFacts
  section6ServicePrescribedLinkFacts : DVASection6FinalOrderServicePrescribedLinkFacts
  section6ForwardingPrescribedLinkFacts : DVASection6PoliceForwardingPrescribedLinkFacts
  section6FinalOrderPrescribedLinkFacts : DVASection6FinalOrderPrescribedLinkFacts
  section9NotificationFacts : DVASection9FinalOrderNotificationIdentityFacts

def DVASection9Section6FinalOrderNotificationLifecycleCompliant
    (f : DVASection9Section6FinalOrderNotificationLifecycleFacts) : Prop :=
  DVASection6FinalOrderFormPrescribedCaptureLifecycleCompliant
    f.section6LifecycleFacts f.section6ServicePrescribedLinkFacts
    f.section6ForwardingPrescribedLinkFacts f.section6FinalOrderPrescribedLinkFacts ∧
    DVASection9FinalOrderNotificationIdentityCompliant f.section9NotificationFacts ∧
    f.section9NotificationFacts.protectionOrderIdentity =
      f.section6LifecycleFacts.finalOrderIdentity ∧
    f.section9NotificationFacts.respondentIdentity =
      f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
    f.section9NotificationFacts.courtIdentity =
      f.section6LifecycleFacts.courtIdentity ∧
    f.section9NotificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent =
      f.section6LifecycleFacts.serviceFacts.finalProtectionOrderIssued ∧
    f.section9NotificationFacts.finalProtectionOrderIssuedUnderSection6 =
      f.section6LifecycleFacts.serviceFacts.finalProtectionOrderIssued

theorem dva_s9_4_a_section6_join_binds_same_order_respondent_and_court
    (f : DVASection9Section6FinalOrderNotificationLifecycleFacts)
    (h : DVASection9Section6FinalOrderNotificationLifecycleCompliant f) :
    f.section9NotificationFacts.protectionOrderIdentity =
        f.section6LifecycleFacts.finalOrderIdentity ∧
      f.section9NotificationFacts.respondentIdentity =
        f.section6LifecycleFacts.serviceFacts.respondentIdentity ∧
      f.section9NotificationFacts.courtIdentity =
        f.section6LifecycleFacts.courtIdentity := by
  rcases h with ⟨_, _, hOrder, hRespondent, hCourt, _, _⟩
  exact ⟨hOrder, hRespondent, hCourt⟩

theorem dva_s9_4_a_section6_join_rejects_wrong_order_identity
    (f : DVASection9Section6FinalOrderNotificationLifecycleFacts)
    (hWrong : f.section9NotificationFacts.protectionOrderIdentity ≠
      f.section6LifecycleFacts.finalOrderIdentity) :
    ¬ DVASection9Section6FinalOrderNotificationLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.1

theorem dva_s9_4_a_section6_join_rejects_wrong_respondent_identity
    (f : DVASection9Section6FinalOrderNotificationLifecycleFacts)
    (hWrong : f.section9NotificationFacts.respondentIdentity ≠
      f.section6LifecycleFacts.serviceFacts.respondentIdentity) :
    ¬ DVASection9Section6FinalOrderNotificationLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.1

theorem dva_s9_4_a_section6_join_rejects_wrong_court_identity
    (f : DVASection9Section6FinalOrderNotificationLifecycleFacts)
    (hWrong : f.section9NotificationFacts.courtIdentity ≠
      f.section6LifecycleFacts.courtIdentity) :
    ¬ DVASection9Section6FinalOrderNotificationLifecycleCompliant f := by
  intro h
  exact hWrong h.2.2.2.2.1

/-- Section 9(4)(b): on receipt of the clerk's final-order notification,
the relevant station commander determines firearm authorisation status,
makes the opaque FCA s 102 fitness determination and informs the National
Commissioner of that same decision. -/
structure DVASection9StationCommanderDecisionFacts where
  notificationFacts : DVASection9FinalOrderNotificationIdentityFacts
  stationCommanderIdentity : Nat
  nationalCommissionerIdentity : Nat
  stationCommanderReceivedNotification : Prop
  stationCommanderIsRelevantToProtectionOrderCourt : Prop
  respondentIdentity : Nat
  firearmAuthorisationStatusDetermined : Prop
  section102FitnessDeterminationMade : Prop
  respondentIsUnfitToPossessFirearm : Prop
  nationalCommissionerInformedOfFitnessDecision : Prop
  reportedUnfitnessDecision : Prop

def DVASection9StationCommanderDecisionCompliant
    (f : DVASection9StationCommanderDecisionFacts) : Prop :=
  DVASection9FinalOrderNotificationIdentityCompliant f.notificationFacts ∧
    f.stationCommanderIdentity =
      f.notificationFacts.stationCommanderIdentity ∧
    f.respondentIdentity = f.notificationFacts.respondentIdentity ∧
    f.nationalCommissionerIdentity =
      f.notificationFacts.nationalCommissionerIdentity ∧
    (f.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent →
      (f.stationCommanderReceivedNotification ∧
        f.stationCommanderIsRelevantToProtectionOrderCourt ∧
        f.firearmAuthorisationStatusDetermined ∧
        f.section102FitnessDeterminationMade ∧
        f.nationalCommissionerInformedOfFitnessDecision ∧
        f.reportedUnfitnessDecision =
          f.respondentIsUnfitToPossessFirearm))

theorem dva_s9_3_other_object_requires_marked_police_custody
    (f : DVASection9ParagraphBWeaponCustodyFacts)
    (h : DVASection9ParagraphBWeaponCustodyCompliant f)
    (hSeized : f.weaponSeized) :
    f.distinctiveIdentificationMarkAssigned ∧
      f.retainedInPoliceCustody ∧
      f.retentionPeriodDeterminedByCourt := by
  rcases h hSeized with
    ⟨_, _, _, _, _, hMark, _, hCustody, hPeriod, _, _, _⟩
  exact ⟨hMark,hCustody,hPeriod⟩

theorem dva_s9_4_b_station_commander_must_determine_and_report_fitness
    (f : DVASection9StationCommanderDecisionFacts)
    (h : DVASection9StationCommanderDecisionCompliant f)
    (hFinalOrder : f.notificationFacts.baseFacts.finalProtectionOrderIssuedAgainstRespondent) :
    f.stationCommanderReceivedNotification ∧
      f.stationCommanderIsRelevantToProtectionOrderCourt ∧
      f.firearmAuthorisationStatusDetermined ∧
      f.section102FitnessDeterminationMade ∧
      f.nationalCommissionerInformedOfFitnessDecision ∧
      f.reportedUnfitnessDecision =
        f.respondentIsUnfitToPossessFirearm :=
  (h.2.2.2.2 hFinalOrder)

private def s9CourtFacts : DVASection1CourtFacts :=
  { courtIdentity := 1
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s9WeaponEvidence : DVASection1WeaponEvidence :=
  { weaponIdentity := 50
    weaponClass := .otherObject
    likelyToInflictGrievousBodilyHarmIfUsedToCommitAssault := True }

private def s9DomesticRelationshipEvidence : DVASection1DomesticRelationshipEvidence :=
  { complainantIdentity := 2
    respondentIdentity := 3
    route := .familyConsanguinityAffinityOrAdoption
    marriedUnderLawCustomOrReligion := False
    cohabitedInNatureOfMarriage := False
    parentOrHadParentalResponsibility := False
    familyRelatedByConsanguinityAffinityOrAdoption := True
    engagedDatingCustomaryOrActualOrPerceivedIntimateRelationship := False
    closeRelationshipAssessment := none
    sharedOrFormerlySharedResidence := False }

private def s9ThreatTarget : DVASection9ThreatTargetFacts :=
  { respondentIdentity := 3
    complainantIdentity := 2
    targetIdentity := 4
    kind := .relatedPerson
    relatedPersonEvidence := some
      { complainantIdentity := 2
        relatedPersonIdentity := 4
        familyMemberOfComplainant := True
        memberOfComplainantHousehold := False
        closeRelationshipAssessment := none } }

private def s9SeizureOrder : DVASection9WeaponSeizureOrderFacts :=
  { courtIdentity := 1
    courtFacts := s9CourtFacts
    complainantIdentity := 2
    respondentIdentity := 3
    weaponIdentity := 50
    weaponEvidence := s9WeaponEvidence
    weaponInPossessionOrControlOfRespondent := True
    weaponSpecifiedInOrder := True
    evidencePlacedBeforeCourt := True
    evidenceRecordIdentity := 90
    section4_1AffidavitFiled := True
    section4_1AffidavitEvidenceIncluded := True
    courtSatisfiedOnEvidence := True
    groundFacts := .threat
      { respondentIdentity := 3
        targetFacts := s9ThreatTarget
        respondentThreatenedOrExpressedIntentionToKillOrInjure := True
        }
    seizureOrderMade := True
    orderDirectsSAPSMemberToSeize := True
    seizureOrderNotLimitedByEmploymentRequirements := True
    seizingMemberFacts :=
      { personIdentity := 51
        qualifiesAsMemberUnderReferencedDefinition := True } }


example : ¬ DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with seizureOrderMade := False } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      seizureOrderMade := False
      courtSatisfiedOnEvidence := False } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      seizingMemberFacts :=
        { personIdentity := 51
          qualifiesAsMemberUnderReferencedDefinition := False } } := by
  intro h
  have hQualified := dva_s9_1_order_requires_DVA_defined_SAPS_member
    _ h (by simp [s9SeizureOrder])
  simpa [DVASection1MemberOfSAPSQualifies] using hQualified

example : DVASection9WeaponSeizureOrderCompliant s9SeizureOrder := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      weaponInPossessionOrControlOfRespondent := False } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      groundFacts := .threat
        { respondentIdentity := 3
          targetFacts :=
            { respondentIdentity := 3
              complainantIdentity := 2
              targetIdentity := 3
              kind := .respondentSelf
              relatedPersonEvidence := none }
          respondentThreatenedOrExpressedIntentionToKillOrInjure := True
          } } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence]

example : DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      groundFacts := .notInBestInterests
        { respondentIdentity := 3
          subjectFacts :=
            { respondentIdentity := 3
              complainantIdentity := 2
              subjectIdentity := 3
              kind := .respondent
              relatedPersonEvidence := none }
          possessionNotInBestInterestsOfSubject := True
          ground := .useOrDependenceOnIntoxicatingLiquorOrDrugs
          groundIsAttributableToRespondent := True } } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence]


example : DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      groundFacts := .threat
        { respondentIdentity := 3
          targetFacts :=
            { respondentIdentity := 3
              complainantIdentity := 2
              targetIdentity := 2
              kind := .personInDomesticRelationship
              relatedPersonEvidence := none
              domesticRelationshipEvidence := some s9DomesticRelationshipEvidence }
          respondentThreatenedOrExpressedIntentionToKillOrInjure := True
          } } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      groundFacts := .threat
        { respondentIdentity := 3
          targetFacts :=
            { respondentIdentity := 3
              complainantIdentity := 2
              targetIdentity := 9
              kind := .otherPerson
              relatedPersonEvidence := none }
          respondentThreatenedOrExpressedIntentionToKillOrInjure := True
          } } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      groundFacts := .threat
        { respondentIdentity := 3
          targetFacts :=
            { respondentIdentity := 3
              complainantIdentity := 2
              targetIdentity := 8
              kind := .personInDomesticRelationship
              relatedPersonEvidence := none
              domesticRelationshipEvidence := some s9DomesticRelationshipEvidence }
          respondentThreatenedOrExpressedIntentionToKillOrInjure := True
          } } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      groundFacts := .notInBestInterests
        { respondentIdentity := 3
          subjectFacts :=
            { respondentIdentity := 3
              complainantIdentity := 2
              subjectIdentity := 2
              kind := .personInDomesticRelationship
              relatedPersonEvidence := none
              domesticRelationshipEvidence := some s9DomesticRelationshipEvidence }
          possessionNotInBestInterestsOfSubject := True
          ground := .inclinationToViolence
          groundIsAttributableToRespondent := True } } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

/-- The standalone s 9(1) seizure-order route is compliant without
a protection-order reference: the enacted subsection does not make an
existing s 5/s 6 protection order a prerequisite. -/
theorem dva_s9_1_standalone_seizure_order_has_no_protection_order_prerequisite :
    DVASection9WeaponSeizureOrderCompliant
      { s9SeizureOrder with
        groundFacts := .notInBestInterests
          { respondentIdentity := 3
            subjectFacts :=
              { respondentIdentity := 3
                complainantIdentity := 2
                subjectIdentity := 2
                kind := .personInDomesticRelationship
                relatedPersonEvidence := none
                domesticRelationshipEvidence := some s9DomesticRelationshipEvidence }
            possessionNotInBestInterestsOfSubject := True
            ground := .inclinationToViolence
            groundIsAttributableToRespondent := True } } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

/-- The s 9(1)(a) threat route requires the threat/intention and a
statutory target, but not that the threat was made by means of the seized
weapon. -/
theorem dva_s9_1_threat_route_does_not_require_use_of_seized_weapon :
    DVASection9WeaponSeizureOrderCompliant s9SeizureOrder := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]



example : DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      groundFacts := .notInBestInterests
        { respondentIdentity := 3
          subjectFacts :=
            { respondentIdentity := 3
              complainantIdentity := 2
              subjectIdentity := 8
              kind := .relatedPerson
              relatedPersonEvidence := some
                { complainantIdentity := 2
                  relatedPersonIdentity := 8
                  familyMemberOfComplainant := True
                  memberOfComplainantHousehold := False
                  closeRelationshipAssessment := none } }
          possessionNotInBestInterestsOfSubject := True
          ground := .stateOfMindOrMentalCondition
          groundIsAttributableToRespondent := True } } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      groundFacts := .notInBestInterests
        { respondentIdentity := 3
          subjectFacts :=
            { respondentIdentity := 3
              complainantIdentity := 2
              subjectIdentity := 8
              kind := .relatedPerson
              relatedPersonEvidence := some
                { complainantIdentity := 2
                  relatedPersonIdentity := 8
                  familyMemberOfComplainant := True
                  memberOfComplainantHousehold := False
                  closeRelationshipAssessment := none } }
          possessionNotInBestInterestsOfSubject := True
          ground := .stateOfMindOrMentalCondition
          groundIsAttributableToRespondent := False } } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      seizureOrderNotLimitedByEmploymentRequirements := False } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9WeaponSeizureOrderCompliant
    { s9SeizureOrder with
      section4_1AffidavitFiled := True
      section4_1AffidavitEvidenceIncluded := False } := by
  simp [DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

private def s9ParagraphBWeaponCustody : DVASection9ParagraphBWeaponCustodyFacts :=
  { seizureOrderFacts := s9SeizureOrder
    weaponSeized := True
    distinctiveMarkWeaponIdentity := 50
    distinctiveIdentificationMarkAssigned := True
    retainedInPoliceCustody := True
    custodyWeaponIdentity := 50
    retentionPeriodCourtIdentity := 1
    retentionPeriodDeterminedByCourt := True
    respondentIsOwner := False
    ownerIdentity := 5
    returnOrderIssued := True
    returnOrderMadeByCourt := True
    returnOrderCourtIdentity := 1
    returnRecipientKind := .owner
    returnRecipientIdentity := 5
    returnConditionsDeterminedByCourt := True
    returnConditionsCourtIdentity := 1
    returnWeaponIdentity := 50
    weaponReturned := True
    returnConditionsSatisfied := True
    forfeitureOrderIssued := False
    forfeitureOrderMadeByCourt := False
    forfeitureOrderCourtIdentity := 1
    forfeitureToState := False
    forfeitureWeaponIdentity := 50
    weaponValueBelowMinisterGazettedAmount := False
    courtSatisfiedWeaponValueBelowMinisterGazettedAmount := False
    returnNotOrderedWithin12Months := False
    courtSatisfiedForfeitureIsInSafetyInterest := False }

example : DVASection9ParagraphBWeaponCustodyCompliant
    s9ParagraphBWeaponCustody := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      returnOrderMadeByCourt := False } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

private def s9ParagraphAWeaponEvidence : DVASection1WeaponEvidence :=
  { weaponIdentity := 70
    weaponClass := .firearm
    qualifiesUnderFirearmsControlActSection1 := True }

private def s9ParagraphASeizureOrder : DVASection9WeaponSeizureOrderFacts :=
  { s9SeizureOrder with
    weaponIdentity := 70
    weaponEvidence := s9ParagraphAWeaponEvidence }

private def s9ParagraphAClerkFacts : DVASection1ClerkOfCourtFacts :=
  { personIdentity := 31
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }

private def s9ParagraphAHandling : DVASection9ParagraphAWeaponHandlingFacts :=
  { seizureOrderFacts := s9ParagraphASeizureOrder
    weaponSeized := True
    weaponRetainedBySAPS := True
    retainedWeaponIdentity := 70
    clerkReferralFacts :=
      { clerkIdentity := 31
        clerkFacts := s9ParagraphAClerkFacts
        recordIdentity := 90
        stationCommanderIdentity := 40
        nationalCommissionerIdentity := 41
        recordCopyRecipientStationCommanderIdentity := 40
        recordCopyRecipientNationalCommissionerIdentity := 41
        paragraphAWeaponSeized := True
        courtDirectedClerkToReferRecordCopy := True
        clerkReferredRecordCopyToStationCommander := True
        recordCopySubmittedToNationalCommissioner := True }
    seizureOrderCourtIdentity := 1
    clerkCourtIdentity := 1
    clerkAttachedToSeizureOrderCourt := True
    recordIdentity := 90
    stationCommanderIdentity := 40
    nationalCommissionerIdentity := 41
    recordCopyRecipientStationCommanderIdentity := 40
    recordCopyRecipientNationalCommissionerIdentity := 41
    stationCommanderIsRelevantForSeizingStation := True
    stationCommanderRecordCopyIdentity := 90
    nationalCommissionerRecordCopyIdentity := 90 }

example : DVASection9ParagraphAWeaponHandlingCompliant
    s9ParagraphAHandling := by
  simp [DVASection9ParagraphAWeaponHandlingCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    DVASection9ClerkRecordReferralSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9ParagraphAHandling,s9ParagraphASeizureOrder,
    s9ParagraphAWeaponEvidence,s9ParagraphAClerkFacts,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphAWeaponHandlingCompliant
    { s9ParagraphAHandling with weaponRetainedBySAPS := False } := by
  simp [DVASection9ParagraphAWeaponHandlingCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    DVASection9ClerkRecordReferralSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9ParagraphAHandling,s9ParagraphASeizureOrder,
    s9ParagraphAWeaponEvidence,s9ParagraphAClerkFacts,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

private def s9ClerkFacts : DVASection1ClerkOfCourtFacts :=
  { personIdentity := 30
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }

private def s9FinalOrderNotificationBase : DVASection9ClerkFinalOrderNotificationFacts :=
  { clerkIdentity := 30
    clerkFacts := s9ClerkFacts
    protectionOrderIdentity := 10
    respondentIdentity := 3
    courtIdentity := 1
    notificationEventIdentity := 60
    finalProtectionOrderIssuedAgainstRespondent := True
    stationCommanderNotified := True
    nationalCommissionerNotified := True
    notificationAsSoonAsReasonablyPossible := True
    notificationInPrescribedManner := True }

private def s9FinalOrderNotification : DVASection9FinalOrderNotificationIdentityFacts :=
  { baseFacts := s9FinalOrderNotificationBase
    finalProtectionOrderIssuedUnderSection6 := True
    protectionOrderIdentity := 10
    respondentIdentity := 3
    courtIdentity := 1
    clerkCourtIdentity := 1
    clerkAttachedToSeizureOrderCourt := True
    stationCommanderIdentity := 40
    notifiedStationCommanderIdentity := 40
    nationalCommissionerIdentity := 41
    notifiedNationalCommissionerIdentity := 41 }

example : DVASection9FinalOrderNotificationIdentityCompliant
    s9FinalOrderNotification := by
  simp [DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9FinalOrderNotification,s9FinalOrderNotificationBase,s9ClerkFacts]


example : ¬ DVASection9FinalOrderNotificationIdentityCompliant
    { s9FinalOrderNotification with protectionOrderIdentity := 99 } := by
  simp [DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9FinalOrderNotification,s9FinalOrderNotificationBase,s9ClerkFacts]

example : ¬ DVASection9FinalOrderNotificationIdentityCompliant
    { s9FinalOrderNotification with respondentIdentity := 99 } := by
  simp [DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9FinalOrderNotification,s9FinalOrderNotificationBase,s9ClerkFacts]

example : ¬ DVASection9FinalOrderNotificationIdentityCompliant
    { s9FinalOrderNotification with courtIdentity := 99 } := by
  simp [DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9FinalOrderNotification,s9FinalOrderNotificationBase,s9ClerkFacts]


example : ¬ DVASection9FinalOrderNotificationIdentityCompliant
    { s9FinalOrderNotification with
      baseFacts :=
        { s9FinalOrderNotificationBase with
          stationCommanderNotified := False } } := by
  simp [DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9FinalOrderNotification,s9FinalOrderNotificationBase,s9ClerkFacts]

example : ¬ DVASection9FinalOrderNotificationIdentityCompliant
    { s9FinalOrderNotification with
      baseFacts :=
        { s9FinalOrderNotificationBase with
          nationalCommissionerNotified := False } } := by
  simp [DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9FinalOrderNotification,s9FinalOrderNotificationBase,s9ClerkFacts]

example : ¬ DVASection9FinalOrderNotificationIdentityCompliant
    { s9FinalOrderNotification with
      baseFacts :=
        { s9FinalOrderNotificationBase with
          notificationAsSoonAsReasonablyPossible := False } } := by
  simp [DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9FinalOrderNotification,s9FinalOrderNotificationBase,s9ClerkFacts]

example : ¬ DVASection9FinalOrderNotificationIdentityCompliant
    { s9FinalOrderNotification with
      baseFacts :=
        { s9FinalOrderNotificationBase with
          notificationInPrescribedManner := False } } := by
  simp [DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9FinalOrderNotification,s9FinalOrderNotificationBase,s9ClerkFacts]

example : ¬ DVASection9FinalOrderNotificationIdentityCompliant
    { s9FinalOrderNotification with
      finalProtectionOrderIssuedUnderSection6 := False } := by
  simp [DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9FinalOrderNotification,s9FinalOrderNotificationBase,s9ClerkFacts]

example : DVASection9FinalOrderNotificationIdentityCompliant
    { s9FinalOrderNotification with
      baseFacts :=
        { s9FinalOrderNotificationBase with
          finalProtectionOrderIssuedAgainstRespondent := False
          stationCommanderNotified := False
          nationalCommissionerNotified := False
          notificationAsSoonAsReasonablyPossible := False
          notificationInPrescribedManner := False }
      finalProtectionOrderIssuedUnderSection6 := False } := by
  simp [DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9FinalOrderNotification,s9FinalOrderNotificationBase,s9ClerkFacts]

private def s9StationCommanderDecision : DVASection9StationCommanderDecisionFacts :=
  { notificationFacts := s9FinalOrderNotification
    stationCommanderIdentity := 40
    nationalCommissionerIdentity := 41
    stationCommanderReceivedNotification := True
    stationCommanderIsRelevantToProtectionOrderCourt := True
    respondentIdentity := 3
    firearmAuthorisationStatusDetermined := True
    section102FitnessDeterminationMade := True
    respondentIsUnfitToPossessFirearm := True
    nationalCommissionerInformedOfFitnessDecision := True
    reportedUnfitnessDecision := True }

example : DVASection9StationCommanderDecisionCompliant
    s9StationCommanderDecision := by
  simp [DVASection9StationCommanderDecisionCompliant,
    DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9StationCommanderDecision,s9FinalOrderNotification,
    s9FinalOrderNotificationBase,s9ClerkFacts]

example : ¬ DVASection9StationCommanderDecisionCompliant
    { s9StationCommanderDecision with
      reportedUnfitnessDecision := False } := by
  simp [DVASection9StationCommanderDecisionCompliant,
    DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9StationCommanderDecision,s9FinalOrderNotification,
    s9FinalOrderNotificationBase,s9ClerkFacts]



example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      retentionPeriodCourtIdentity := 99 } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      returnOrderCourtIdentity := 99 } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      returnConditionsCourtIdentity := 99 } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      forfeitureOrderIssued := True
      forfeitureOrderMadeByCourt := False
      forfeitureToState := True
      returnNotOrderedWithin12Months := True } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      forfeitureOrderIssued := True
      forfeitureOrderMadeByCourt := True
      forfeitureOrderCourtIdentity := 99
      forfeitureToState := True
      returnNotOrderedWithin12Months := True } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      respondentIsOwner := True
      ownerIdentity := 3
      returnRecipientKind := .respondent
      returnRecipientIdentity := 3 } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      forfeitureOrderIssued := True
      forfeitureOrderMadeByCourt := True
      forfeitureToState := True
      weaponReturned := False
      weaponValueBelowMinisterGazettedAmount := True
      courtSatisfiedWeaponValueBelowMinisterGazettedAmount := True } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      forfeitureOrderIssued := True
      forfeitureOrderMadeByCourt := True
      forfeitureToState := True
      weaponValueBelowMinisterGazettedAmount := False
      returnNotOrderedWithin12Months := False
      courtSatisfiedForfeitureIsInSafetyInterest := False } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,
    dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,
    DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]


example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with custodyWeaponIdentity := 99 } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      weaponReturned := True
      returnConditionsSatisfied := False } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      forfeitureOrderIssued := True
      forfeitureOrderMadeByCourt := True
      forfeitureToState := True
      forfeitureWeaponIdentity := 99
      returnNotOrderedWithin12Months := True } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      forfeitureOrderIssued := True
      forfeitureOrderMadeByCourt := True
      forfeitureToState := True
      weaponValueBelowMinisterGazettedAmount := True
      courtSatisfiedWeaponValueBelowMinisterGazettedAmount := False } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphAWeaponHandlingCompliant
    { s9ParagraphAHandling with retainedWeaponIdentity := 99 } := by
  simp [DVASection9ParagraphAWeaponHandlingCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    DVASection9ClerkRecordReferralSatisfied,DVASection1ClerkOfCourtQualifies,
    s9ParagraphAHandling,s9ParagraphASeizureOrder,
    s9ParagraphAWeaponEvidence,s9ParagraphAClerkFacts,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]


example : ¬ DVASection9ParagraphAWeaponHandlingCompliant
    { s9ParagraphAHandling with recordIdentity := 91 } := by
  simp [DVASection9ParagraphAWeaponHandlingCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    DVASection9ClerkRecordReferralSatisfied,DVASection1ClerkOfCourtQualifies,
    s9ParagraphAHandling,s9ParagraphASeizureOrder,
    s9ParagraphAWeaponEvidence,s9ParagraphAClerkFacts,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphAWeaponHandlingCompliant
    { s9ParagraphAHandling with
      clerkReferralFacts :=
        { s9ParagraphAHandling.clerkReferralFacts with recordIdentity := 91 } } := by
  simp [DVASection9ParagraphAWeaponHandlingCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    DVASection9ClerkRecordReferralSatisfied,DVASection1ClerkOfCourtQualifies,
    s9ParagraphAHandling,s9ParagraphASeizureOrder,
    s9ParagraphAWeaponEvidence,s9ParagraphAClerkFacts,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphAWeaponHandlingCompliant
    { s9ParagraphAHandling with
      clerkReferralFacts :=
        { s9ParagraphAHandling.clerkReferralFacts with
          recordCopyRecipientStationCommanderIdentity := 99 } } := by
  simp [DVASection9ParagraphAWeaponHandlingCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    DVASection9ClerkRecordReferralSatisfied,DVASection1ClerkOfCourtQualifies,
    s9ParagraphAHandling,s9ParagraphASeizureOrder,
    s9ParagraphAWeaponEvidence,s9ParagraphAClerkFacts,
    s9SeizureOrder,s9CourtFacts,s9WeaponEvidence,s9ThreatTarget]


example : DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      forfeitureOrderIssued := True
      forfeitureOrderMadeByCourt := True
      forfeitureToState := True
      weaponReturned := False
      returnNotOrderedWithin12Months := True } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      forfeitureOrderIssued := True
      forfeitureOrderMadeByCourt := True
      forfeitureToState := True
      weaponReturned := False
      courtSatisfiedForfeitureIsInSafetyInterest := True } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      forfeitureOrderIssued := True
      forfeitureOrderMadeByCourt := True
      forfeitureToState := False
      returnNotOrderedWithin12Months := True } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9StationCommanderDecisionCompliant
    { s9StationCommanderDecision with
      firearmAuthorisationStatusDetermined := False } := by
  simp [DVASection9StationCommanderDecisionCompliant,
    DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9StationCommanderDecision,s9FinalOrderNotification,
    s9FinalOrderNotificationBase,s9ClerkFacts]

example : ¬ DVASection9StationCommanderDecisionCompliant
    { s9StationCommanderDecision with
      section102FitnessDeterminationMade := False } := by
  simp [DVASection9StationCommanderDecisionCompliant,
    DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9StationCommanderDecision,s9FinalOrderNotification,
    s9FinalOrderNotificationBase,s9ClerkFacts]

example : ¬ DVASection9StationCommanderDecisionCompliant
    { s9StationCommanderDecision with
      nationalCommissionerInformedOfFitnessDecision := False } := by
  simp [DVASection9StationCommanderDecisionCompliant,
    DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9StationCommanderDecision,s9FinalOrderNotification,
    s9FinalOrderNotificationBase,s9ClerkFacts]

example : ¬ DVASection9StationCommanderDecisionCompliant
    { s9StationCommanderDecision with
      stationCommanderReceivedNotification := False } := by
  simp [DVASection9StationCommanderDecisionCompliant,
    DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9StationCommanderDecision,s9FinalOrderNotification,
    s9FinalOrderNotificationBase,s9ClerkFacts]

example : DVASection9StationCommanderDecisionCompliant
    { s9StationCommanderDecision with
      notificationFacts :=
        { s9FinalOrderNotification with
          baseFacts :=
            { s9FinalOrderNotificationBase with
              finalProtectionOrderIssuedAgainstRespondent := False } }
      stationCommanderReceivedNotification := False
      firearmAuthorisationStatusDetermined := False
      section102FitnessDeterminationMade := False
      nationalCommissionerInformedOfFitnessDecision := False } := by
  simp [DVASection9StationCommanderDecisionCompliant,
    DVASection9FinalOrderNotificationIdentityCompliant,
    DVASection9ClerkFinalOrderNotificationSatisfied,
    DVASection1ClerkOfCourtQualifies,
    s9StationCommanderDecision,s9FinalOrderNotification,
    s9FinalOrderNotificationBase,s9ClerkFacts]

example : ¬ DVASection9ThreatTargetQualifies
    { respondentIdentity := 3
      complainantIdentity := 2
      targetIdentity := 8
      kind := .personInDomesticRelationship
      relatedPersonEvidence := none
      domesticRelationshipEvidence := some s9DomesticRelationshipEvidence } := by
  simp [DVASection9ThreatTargetQualifies]

example : ¬ DVASection9BestInterestsSubjectQualifies
    { respondentIdentity := 3
      complainantIdentity := 2
      subjectIdentity := 8
      kind := .personInDomesticRelationship
      relatedPersonEvidence := none
      domesticRelationshipEvidence := some s9DomesticRelationshipEvidence } := by
  simp [DVASection9BestInterestsSubjectQualifies]

example : DVASection9ThreatTargetQualifies
    { respondentIdentity := 3
      complainantIdentity := 2
      targetIdentity := 2
      kind := .personInDomesticRelationship
      relatedPersonEvidence := none
      domesticRelationshipEvidence := some s9DomesticRelationshipEvidence } := by
  simp [DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence]

example : DVASection9BestInterestsSubjectQualifies
    { respondentIdentity := 3
      complainantIdentity := 2
      subjectIdentity := 2
      kind := .personInDomesticRelationship
      relatedPersonEvidence := none
      domesticRelationshipEvidence := some s9DomesticRelationshipEvidence } := by
  simp [DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence]

example : ¬ DVASection9ParagraphBWeaponCustodyCompliant
    { s9ParagraphBWeaponCustody with
      forfeitureOrderIssued := True
      forfeitureOrderMadeByCourt := True
      forfeitureToState := True
      weaponReturned := True
      returnNotOrderedWithin12Months := True } := by
  simp [DVASection9ParagraphBWeaponCustodyCompliant,
    DVASection9WeaponSeizureOrderCompliant,
    DVASection9WeaponSeizureOrderRequired,
    DVASection1CourtQualifies,
    DVASection1WeaponQualifies,dvaSection1FCAWeaponClasses,
    DVASection9WeaponSeizureGroundQualifies,
    DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence,DVASection1RelatedPersonEstablished,
    s9ParagraphBWeaponCustody,s9SeizureOrder,s9CourtFacts,
    s9WeaponEvidence,s9ThreatTarget]

example : ¬ DVASection9ThreatTargetQualifies
    { respondentIdentity := 3
      complainantIdentity := 2
      targetIdentity := 2
      kind := .personInDomesticRelationship
      relatedPersonEvidence := none } := by
  simp [DVASection9ThreatTargetQualifies]

example : ¬ DVASection9BestInterestsSubjectQualifies
    { respondentIdentity := 3
      complainantIdentity := 2
      subjectIdentity := 2
      kind := .personInDomesticRelationship
      relatedPersonEvidence := none } := by
  simp [DVASection9BestInterestsSubjectQualifies]

example : ¬ DVASection9ThreatTargetQualifies
    { respondentIdentity := 3
      complainantIdentity := 2
      targetIdentity := 2
      kind := .personInDomesticRelationship
      relatedPersonEvidence := none
      domesticRelationshipEvidence := some
        { s9DomesticRelationshipEvidence with respondentIdentity := 99 } } := by
  simp [DVASection9ThreatTargetQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence]

example : ¬ DVASection9BestInterestsSubjectQualifies
    { respondentIdentity := 3
      complainantIdentity := 2
      subjectIdentity := 2
      kind := .personInDomesticRelationship
      relatedPersonEvidence := none
      domesticRelationshipEvidence := some
        { s9DomesticRelationshipEvidence with respondentIdentity := 99 } } := by
  simp [DVASection9BestInterestsSubjectQualifies,DVASection1DomesticRelationshipEstablished,s9DomesticRelationshipEvidence]

end DomesticViolenceAct
