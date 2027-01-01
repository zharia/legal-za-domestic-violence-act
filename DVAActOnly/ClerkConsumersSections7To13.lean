import DVAActOnly.ClerkConsumersSections5And6
import DVAActOnly.PeaceOfficer

namespace DomesticViolenceAct

/-!
# DVA section 1 “clerk of the court” — sections 7 to 13 consumers

Only the DVA's own clerk roles and service/certification/notification duties
are represented. External appointment qualifications, prescribed form and
manner, and the external Firearms Control Act consideration remain opaque.
Directive content under s 18A is excluded.
-/

inductive DVASection7_4ARecordCertificationRoute
  | clerk
  | electronicTranscriber
  deriving DecidableEq, Repr

structure DVASection7_4ARecordCertificationFacts where
  hearingIdentity : Nat
  recordIdentity : Nat
  route : DVASection7_4ARecordCertificationRoute
  clerkIdentity : Nat
  clerkFacts : Option DVASection1ClerkOfCourtFacts
  recordRecordedElectronically : Prop
  transcriberIdentity : Nat
  personWhoTranscribedIdentity : Nat
  certifiedAsTrueCopy : Prop
  purportsToBeCertifiedAsTrueCopy : Prop

/-- Section 7(4A)(e): the hearing record is certified or purporting to be
certified as a true copy by the DVA-defined clerk, or, if electronically
recorded, by the person who transcribed it. -/
def DVASection7_4ARecordCertificationQualifies
    (f : DVASection7_4ARecordCertificationFacts) : Prop :=
  match f.route with
  | .clerk =>
      ∃ clerkFacts,
        f.clerkFacts = some clerkFacts ∧
        clerkFacts.personIdentity = f.clerkIdentity ∧
        DVASection1ClerkOfCourtQualifies clerkFacts ∧
        (f.certifiedAsTrueCopy ∨ f.purportsToBeCertifiedAsTrueCopy)
  | .electronicTranscriber =>
      f.recordRecordedElectronically ∧
      f.transcriberIdentity = f.personWhoTranscribedIdentity ∧
      (f.certifiedAsTrueCopy ∨ f.purportsToBeCertifiedAsTrueCopy)

structure DVASection8FurtherWarrantFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  complainantAffidavitFiledInPrescribedForm : Prop
  affidavitStatesFurtherWarrantRequiredForProtection : Prop
  existingWarrantExecutedAndCancelled : Prop
  existingWarrantLostOrDestroyed : Prop
  furtherWarrantIssued : Prop

/-- Section 8(3): on the complainant's qualifying affidavit and either
stated status of the existing warrant, the clerk issues a further warrant. -/
def DVASection8FurtherWarrantDutySatisfied
    (f : DVASection8FurtherWarrantFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  ((f.complainantAffidavitFiledInPrescribedForm ∧
      f.affidavitStatesFurtherWarrantRequiredForProtection ∧
      (f.existingWarrantExecutedAndCancelled ∨
        f.existingWarrantLostOrDestroyed)) →
    f.furtherWarrantIssued)

structure DVASection8DuplicateOriginalRecipientFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  memberForwardedDuplicateOriginalToClerk : Prop

/-- Section 8(4)(d): the member forwards the duplicate original to the
clerk concerned. This is a recipient/identity link, not a new duty imposed
on the clerk. -/
def DVASection8DuplicateOriginalRecipientQualifies
    (f : DVASection8DuplicateOriginalRecipientFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  f.memberForwardedDuplicateOriginalToClerk

structure DVASection9ClerkRecordReferralFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  recordIdentity : Nat
  stationCommanderIdentity : Nat
  nationalCommissionerIdentity : Nat
  recordCopyRecipientStationCommanderIdentity : Nat
  recordCopyRecipientNationalCommissionerIdentity : Nat
  paragraphAWeaponSeized : Prop
  courtDirectedClerkToReferRecordCopy : Prop
  clerkReferredRecordCopyToStationCommander : Prop
  recordCopySubmittedToNationalCommissioner : Prop

/-- Section 9(2): for the specified seized-weapon class, the court directs
the clerk to refer the evidence-record copy to the station commander, and
a copy is submitted to the National Commissioner. External Firearms
Control Act consideration is not modelled. -/
def DVASection9ClerkRecordReferralSatisfied
    (f : DVASection9ClerkRecordReferralFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.paragraphAWeaponSeized →
    (f.courtDirectedClerkToReferRecordCopy ∧
      f.clerkReferredRecordCopyToStationCommander ∧
      f.recordCopySubmittedToNationalCommissioner))

structure DVASection9ClerkFinalOrderNotificationFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  protectionOrderIdentity : Nat
  respondentIdentity : Nat
  courtIdentity : Nat
  /-- Identity of the s 9(4)(a) notification event. -/
  notificationEventIdentity : Nat := 0
  finalProtectionOrderIssuedAgainstRespondent : Prop
  stationCommanderNotified : Prop
  nationalCommissionerNotified : Prop
  notificationAsSoonAsReasonablyPossible : Prop
  notificationInPrescribedManner : Prop

/-- Section 9(4)(a): on issue of a final protection order against the
respondent, the clerk informs the station commander and National
Commissioner as soon as reasonably possible. -/
def DVASection9ClerkFinalOrderNotificationSatisfied
    (f : DVASection9ClerkFinalOrderNotificationFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.finalProtectionOrderIssuedAgainstRespondent →
    (f.stationCommanderNotified ∧
      f.nationalCommissionerNotified ∧
      f.notificationAsSoonAsReasonablyPossible ∧
      f.notificationInPrescribedManner ∧
      0 < f.notificationEventIdentity))

structure DVASection10ClerkNoticeForwardingFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  protectionOrderVariedOrSetAside : Prop
  noticeForwardedToComplainant : Prop
  noticeForwardedToRespondent : Prop
  forwardingInPrescribedManner : Prop
  /-- Identity of the s 10(3) prescribed notice. -/
  noticeIdentity : Nat := 0

/-- Section 10(3): if the protection order is varied or set aside, the
clerk forwards the prescribed notice to both complainant and respondent. -/
def DVASection10ClerkNoticeForwardingSatisfied
    (f : DVASection10ClerkNoticeForwardingFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.protectionOrderVariedOrSetAside →
    (f.noticeForwardedToComplainant ∧
      f.noticeForwardedToRespondent ∧
      f.forwardingInPrescribedManner ∧
      0 < f.noticeIdentity))


theorem dva_s9_4_a_triggered_notification_requires_positive_event_identity
    (f : DVASection9ClerkFinalOrderNotificationFacts)
    (h : DVASection9ClerkFinalOrderNotificationSatisfied f)
    (hIssued : f.finalProtectionOrderIssuedAgainstRespondent) :
    0 < f.notificationEventIdentity :=
  (h.2.2 hIssued).2.2.2.2

theorem dva_s9_4_a_rejects_zero_notification_event_identity
    (f : DVASection9ClerkFinalOrderNotificationFacts)
    (hIssued : f.finalProtectionOrderIssuedAgainstRespondent)
    (hZero : f.notificationEventIdentity = 0) :
    ¬ DVASection9ClerkFinalOrderNotificationSatisfied f := by
  intro h
  have hPositive :=
    dva_s9_4_a_triggered_notification_requires_positive_event_identity f h hIssued
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s10_3_triggered_notice_requires_positive_identity
    (f : DVASection10ClerkNoticeForwardingFacts)
    (h : DVASection10ClerkNoticeForwardingSatisfied f)
    (hVariedOrSetAside : f.protectionOrderVariedOrSetAside) :
    0 < f.noticeIdentity :=
  (h.2.2 hVariedOrSetAside).2.2.2

theorem dva_s10_3_rejects_zero_notice_identity
    (f : DVASection10ClerkNoticeForwardingFacts)
    (hVariedOrSetAside : f.protectionOrderVariedOrSetAside)
    (hZero : f.noticeIdentity = 0) :
    ¬ DVASection10ClerkNoticeForwardingSatisfied f := by
  intro h
  have hPositive :=
    dva_s10_3_triggered_notice_requires_positive_identity f h hVariedOrSetAside
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

inductive DVASection13ServiceActorRoute
  | clerk
  | sheriff
  | peaceOfficer
  deriving DecidableEq, Repr

structure DVASection13ServiceActorFacts where
  route : DVASection13ServiceActorRoute
  actorIdentity : Nat
  clerkFacts : Option DVASection1ClerkOfCourtFacts
  sheriffFacts : Option DVASection1SheriffQualificationFacts
  peaceOfficerFacts : Option DVASection1PeaceOfficerFacts

def DVASection13ServiceActorQualifies
    (f : DVASection13ServiceActorFacts) : Prop :=
  match f.route with
  | .clerk =>
      ∃ clerkFacts,
        f.clerkFacts = some clerkFacts ∧
        clerkFacts.personIdentity = f.actorIdentity ∧
        DVASection1ClerkOfCourtQualifies clerkFacts
  | .sheriff =>
      ∃ sheriffFacts,
        f.sheriffFacts = some sheriffFacts ∧
        sheriffFacts.personIdentity = f.actorIdentity ∧
        DVASection1SheriffQualifies sheriffFacts
  | .peaceOfficer =>
      ∃ peaceOfficerFacts,
        f.peaceOfficerFacts = some peaceOfficerFacts ∧
        peaceOfficerFacts.personIdentity = f.actorIdentity ∧
        DVASection1PeaceOfficerQualifies peaceOfficerFacts

inductive DVASection13ServiceLocation
  | residence
  | business
  | employment
  | study
  deriving DecidableEq, Repr

def dvaSection13ServiceLocations : List DVASection13ServiceLocation :=
  [.residence,.business,.employment,.study]

theorem dva_s13_1_a_has_four_service_locations :
    dvaSection13ServiceLocations.length = 4 := by decide

structure DVASection13ServiceFacts where
  serviceActorFacts : DVASection13ServiceActorFacts
  personAffectedIdentity : Nat
  documentIdentity : Nat
  /-- Identity of the s 13 ordinary-service event. -/
  serviceEventIdentity : Nat := 0
  serviceLocation : DVASection13ServiceLocation
  serviceEffectedImmediately : Prop
  serviceInPrescribedManner : Prop

/-- Section 13(1)(a): immediate service on the affected person at one of
the four stated locations by the clerk, sheriff or peace officer. -/
def DVASection13ServiceCompliant
    (f : DVASection13ServiceFacts) : Prop :=
  DVASection13ServiceActorQualifies f.serviceActorFacts ∧
  f.serviceEffectedImmediately ∧
  f.serviceInPrescribedManner ∧
  0 < f.serviceEventIdentity

inductive DVASection13SharedResidenceDocumentGroup
  | documentsUnderSection5_3aOr5_4Or6_5a
  | documentsUnderSection5_7cOr6_5b
  deriving DecidableEq, Repr

/-- Identifies which underlying DVA order/notice route supplied the s 13 document. -/
inductive DVASection13DocumentSourceSection
  | section5InterimOrder
  | section5NoInterimOrder
  | section6FinalOrder
  deriving DecidableEq, Repr

structure DVASection13SharedResidencePersonalServiceFacts where
  serviceActorFacts : DVASection13ServiceActorFacts
  complainantIdentity : Nat
  respondentIdentity : Nat
  complainantAndRespondentShareSameResidence : Prop
  documentIdentity : Nat
  /-- Identity of the s 13(1)(b) personal hand-service event. -/
  serviceEventIdentity : Nat := 0
  documentGroup : DVASection13SharedResidenceDocumentGroup
  documentSourceSection : DVASection13DocumentSourceSection
  recipientIdentity : Nat
  serviceEffectedByHand : Prop
  recipientPersonallyServed : Prop

/-- Section 13(1)(b): where the parties share a residence, the specified
s 5(3)(a), 5(4), 6(5)(a) documents are served by hand on the respondent
personally; s 5(7)(c), 6(5)(b) documents are served by hand on the complainant. -/
def DVASection13SharedResidencePersonalServiceCompliant
    (f : DVASection13SharedResidencePersonalServiceFacts) : Prop :=
  DVASection13ServiceActorQualifies f.serviceActorFacts ∧
  (f.documentSourceSection = .section5NoInterimOrder →
    f.documentGroup = .documentsUnderSection5_3aOr5_4Or6_5a) ∧
  (f.complainantAndRespondentShareSameResidence →
    (f.serviceEffectedByHand ∧
      f.recipientPersonallyServed ∧
      (match f.documentGroup with
       | .documentsUnderSection5_3aOr5_4Or6_5a =>
           f.recipientIdentity = f.respondentIdentity
       | .documentsUnderSection5_7cOr6_5b =>
           f.recipientIdentity = f.complainantIdentity) ∧
      0 < f.serviceEventIdentity))


theorem dva_s13_1_a_service_requires_positive_event_identity
    (f : DVASection13ServiceFacts)
    (h : DVASection13ServiceCompliant f) :
    0 < f.serviceEventIdentity :=
  h.2.2.2

theorem dva_s13_1_a_rejects_zero_service_event_identity
    (f : DVASection13ServiceFacts)
    (hZero : f.serviceEventIdentity = 0) :
    ¬ DVASection13ServiceCompliant f := by
  intro h
  have hPositive := dva_s13_1_a_service_requires_positive_event_identity f h
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s13_1_b_no_interim_order_requires_respondent_document_group
    (f : DVASection13SharedResidencePersonalServiceFacts)
    (h : DVASection13SharedResidencePersonalServiceCompliant f) :
    f.documentSourceSection = .section5NoInterimOrder →
      f.documentGroup = .documentsUnderSection5_3aOr5_4Or6_5a :=
  h.2.1

theorem dva_s13_1_b_rejects_no_order_complainant_document_group
    (f : DVASection13SharedResidencePersonalServiceFacts)
    (hWrong :
      f.documentSourceSection = .section5NoInterimOrder ∧
      f.documentGroup = .documentsUnderSection5_7cOr6_5b) :
    ¬ DVASection13SharedResidencePersonalServiceCompliant f := by
  intro h
  have hGroup := dva_s13_1_b_no_interim_order_requires_respondent_document_group f h hWrong.1
  have hImpossible :
      DVASection13SharedResidenceDocumentGroup.documentsUnderSection5_7cOr6_5b =
        DVASection13SharedResidenceDocumentGroup.documentsUnderSection5_3aOr5_4Or6_5a :=
    hWrong.2.symm.trans hGroup
  cases hImpossible

theorem dva_s13_1_b_shared_residence_service_requires_positive_event_identity
    (f : DVASection13SharedResidencePersonalServiceFacts)
    (h : DVASection13SharedResidencePersonalServiceCompliant f)
    (hShared : f.complainantAndRespondentShareSameResidence) :
    0 < f.serviceEventIdentity :=
  (h.2.2 hShared).2.2.2

theorem dva_s13_1_b_rejects_zero_service_event_identity_when_shared
    (f : DVASection13SharedResidencePersonalServiceFacts)
    (hShared : f.complainantAndRespondentShareSameResidence)
    (hZero : f.serviceEventIdentity = 0) :
    ¬ DVASection13SharedResidencePersonalServiceCompliant f := by
  intro h
  have hPositive :=
    dva_s13_1_b_shared_residence_service_requires_positive_event_identity
      f h hShared
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

private def clerk713Fixture (identity : Nat) : DVASection1ClerkOfCourtFacts :=
  { personIdentity := identity
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }


example : ¬ DVASection13ServiceCompliant
    { serviceActorFacts :=
        { route := .clerk
          actorIdentity := 10
          clerkFacts := some (clerk713Fixture 10)
          sheriffFacts := none
          peaceOfficerFacts := none }
      personAffectedIdentity := 20
      documentIdentity := 30
      serviceEventIdentity := 0
      serviceLocation := .study
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True } := by
  exact dva_s13_1_a_rejects_zero_service_event_identity _ rfl

example : ¬ DVASection13SharedResidencePersonalServiceCompliant
    { serviceActorFacts :=
        { route := .clerk
          actorIdentity := 11
          clerkFacts := some (clerk713Fixture 11)
          sheriffFacts := none
          peaceOfficerFacts := none }
      complainantIdentity := 21
      respondentIdentity := 22
      complainantAndRespondentShareSameResidence := True
      documentIdentity := 301
      serviceEventIdentity := 0
      documentGroup := .documentsUnderSection5_3aOr5_4Or6_5a
      documentSourceSection := .section5InterimOrder
      recipientIdentity := 22
      serviceEffectedByHand := True
      recipientPersonallyServed := True } := by
  exact dva_s13_1_b_rejects_zero_service_event_identity_when_shared _ (by decide) rfl

example : DVASection13SharedResidencePersonalServiceCompliant
    { serviceActorFacts :=
        { route := .clerk
          actorIdentity := 12
          clerkFacts := some (clerk713Fixture 12)
          sheriffFacts := none
          peaceOfficerFacts := none }
      complainantIdentity := 21
      respondentIdentity := 22
      complainantAndRespondentShareSameResidence := False
      documentIdentity := 302
      serviceEventIdentity := 0
      documentGroup := .documentsUnderSection5_3aOr5_4Or6_5a
      documentSourceSection := .section5InterimOrder
      recipientIdentity := 0
      serviceEffectedByHand := False
      recipientPersonallyServed := False } := by
  simp [DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection7_4ARecordCertificationQualifies
    { hearingIdentity := 10
      recordIdentity := 11
      route := .clerk
      clerkIdentity := 1
      clerkFacts := some (clerk713Fixture 1)
      recordRecordedElectronically := False
      transcriberIdentity := 0
      personWhoTranscribedIdentity := 0
      certifiedAsTrueCopy := True
      purportsToBeCertifiedAsTrueCopy := False } := by
  simp [DVASection7_4ARecordCertificationQualifies,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection7_4ARecordCertificationQualifies
    { hearingIdentity := 10
      recordIdentity := 11
      route := .electronicTranscriber
      clerkIdentity := 0
      clerkFacts := none
      recordRecordedElectronically := True
      transcriberIdentity := 2
      personWhoTranscribedIdentity := 2
      certifiedAsTrueCopy := False
      purportsToBeCertifiedAsTrueCopy := True } := by
  simp [DVASection7_4ARecordCertificationQualifies]

example : ¬ DVASection7_4ARecordCertificationQualifies
    { hearingIdentity := 10
      recordIdentity := 11
      route := .electronicTranscriber
      clerkIdentity := 0
      clerkFacts := none
      recordRecordedElectronically := True
      transcriberIdentity := 2
      personWhoTranscribedIdentity := 3
      certifiedAsTrueCopy := True
      purportsToBeCertifiedAsTrueCopy := False } := by
  simp [DVASection7_4ARecordCertificationQualifies]

example : DVASection8FurtherWarrantDutySatisfied
    { clerkIdentity := 4
      clerkFacts := clerk713Fixture 4
      complainantAffidavitFiledInPrescribedForm := True
      affidavitStatesFurtherWarrantRequiredForProtection := True
      existingWarrantExecutedAndCancelled := True
      existingWarrantLostOrDestroyed := False
      furtherWarrantIssued := True } := by
  simp [DVASection8FurtherWarrantDutySatisfied,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection8FurtherWarrantDutySatisfied
    { clerkIdentity := 5
      clerkFacts := clerk713Fixture 5
      complainantAffidavitFiledInPrescribedForm := True
      affidavitStatesFurtherWarrantRequiredForProtection := True
      existingWarrantExecutedAndCancelled := False
      existingWarrantLostOrDestroyed := True
      furtherWarrantIssued := False } := by
  simp [DVASection8FurtherWarrantDutySatisfied,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection8DuplicateOriginalRecipientQualifies
    { clerkIdentity := 6
      clerkFacts := clerk713Fixture 6
      memberForwardedDuplicateOriginalToClerk := True } := by
  simp [DVASection8DuplicateOriginalRecipientQualifies,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection9ClerkRecordReferralSatisfied
    { clerkIdentity := 7
      clerkFacts := clerk713Fixture 7
      recordIdentity := 90
      stationCommanderIdentity := 40
      nationalCommissionerIdentity := 41
      recordCopyRecipientStationCommanderIdentity := 40
      recordCopyRecipientNationalCommissionerIdentity := 41
      paragraphAWeaponSeized := True
      courtDirectedClerkToReferRecordCopy := True
      clerkReferredRecordCopyToStationCommander := True
      recordCopySubmittedToNationalCommissioner := True } := by
  simp [DVASection9ClerkRecordReferralSatisfied,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection9ClerkFinalOrderNotificationSatisfied
    { clerkIdentity := 8
      clerkFacts := clerk713Fixture 8
      protectionOrderIdentity := 10
      respondentIdentity := 3
      courtIdentity := 1
      notificationEventIdentity := 61
      finalProtectionOrderIssuedAgainstRespondent := True
      stationCommanderNotified := True
      nationalCommissionerNotified := True
      notificationAsSoonAsReasonablyPossible := True
      notificationInPrescribedManner := True } := by
  simp [DVASection9ClerkFinalOrderNotificationSatisfied,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection10ClerkNoticeForwardingSatisfied
    { clerkIdentity := 9
      clerkFacts := clerk713Fixture 9
      noticeIdentity := 62
      protectionOrderVariedOrSetAside := True
      noticeForwardedToComplainant := True
      noticeForwardedToRespondent := True
      forwardingInPrescribedManner := True } := by
  simp [DVASection10ClerkNoticeForwardingSatisfied,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection13ServiceCompliant
    { serviceActorFacts :=
        { route := .clerk
          actorIdentity := 10
          clerkFacts := some (clerk713Fixture 10)
          sheriffFacts := none
          peaceOfficerFacts := none }
      personAffectedIdentity := 20
      documentIdentity := 30

      serviceEventIdentity := 101
      serviceLocation := .study
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True } := by
  simp [DVASection13ServiceCompliant,DVASection13ServiceActorQualifies,
    clerk713Fixture,DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection13SharedResidencePersonalServiceCompliant
    { serviceActorFacts :=
        { route := .clerk
          actorIdentity := 11
          clerkFacts := some (clerk713Fixture 11)
          sheriffFacts := none
          peaceOfficerFacts := none }
      complainantIdentity := 21
      respondentIdentity := 22
      complainantAndRespondentShareSameResidence := True
      documentIdentity := 301

      serviceEventIdentity := 102
      documentGroup := .documentsUnderSection5_3aOr5_4Or6_5a
      documentSourceSection := .section5InterimOrder
      recipientIdentity := 21
      serviceEffectedByHand := True
      recipientPersonallyServed := True } := by
  simp [DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]


example : DVASection13SharedResidencePersonalServiceCompliant
    { serviceActorFacts :=
        { route := .clerk
          actorIdentity := 12
          clerkFacts := some (clerk713Fixture 12)
          sheriffFacts := none
          peaceOfficerFacts := none }
      complainantIdentity := 21
      respondentIdentity := 22
      complainantAndRespondentShareSameResidence := True
      documentIdentity := 302

      serviceEventIdentity := 103
      documentGroup := .documentsUnderSection5_3aOr5_4Or6_5a
      documentSourceSection := .section5InterimOrder
      recipientIdentity := 22
      serviceEffectedByHand := True
      recipientPersonallyServed := True } := by
  simp [DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection13SharedResidencePersonalServiceCompliant
    { serviceActorFacts :=
        { route := .clerk
          actorIdentity := 13
          clerkFacts := some (clerk713Fixture 13)
          sheriffFacts := none
          peaceOfficerFacts := none }
      complainantIdentity := 21
      respondentIdentity := 22
      complainantAndRespondentShareSameResidence := True
      documentIdentity := 303

      serviceEventIdentity := 104
      documentGroup := .documentsUnderSection5_7cOr6_5b
      documentSourceSection := .section5InterimOrder
      recipientIdentity := 21
      serviceEffectedByHand := True
      recipientPersonallyServed := True } := by
  simp [DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection13SharedResidencePersonalServiceCompliant
    { serviceActorFacts :=
        { route := .clerk
          actorIdentity := 14
          clerkFacts := some (clerk713Fixture 14)
          sheriffFacts := none
          peaceOfficerFacts := none }
      complainantIdentity := 21
      respondentIdentity := 22
      complainantAndRespondentShareSameResidence := True
      documentIdentity := 304

      serviceEventIdentity := 105
      documentGroup := .documentsUnderSection5_7cOr6_5b
      documentSourceSection := .section5InterimOrder
      recipientIdentity := 21
      serviceEffectedByHand := False
      recipientPersonallyServed := True } := by
  simp [DVASection13SharedResidencePersonalServiceCompliant,
    DVASection13ServiceActorQualifies,clerk713Fixture,
    DVASection1ClerkOfCourtQualifies]

example : DVASection13ServiceCompliant
    { serviceActorFacts := {
        route := .sheriff
        actorIdentity := 31
        clerkFacts := none
        sheriffFacts := some {
          personIdentity := 31
          appointedUnderSheriffsActSection2 := True
          actingSheriffAppointedUnderSection5 := False }
        peaceOfficerFacts := none }
      personAffectedIdentity := 32
      documentIdentity := 33

      serviceEventIdentity := 106
      serviceLocation := .residence
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True } := by
  simp [DVASection13ServiceCompliant,DVASection13ServiceActorQualifies,
    DVASection1SheriffQualifies]

example : DVASection13ServiceCompliant
    { serviceActorFacts := {
        route := .sheriff
        actorIdentity := 49
        clerkFacts := none
        sheriffFacts := some {
          personIdentity := 49
          appointedUnderSheriffsActSection2 := False
          actingSheriffAppointedUnderSection5 := True }
        peaceOfficerFacts := none }
      personAffectedIdentity := 50
      documentIdentity := 51

      serviceEventIdentity := 107
      serviceLocation := .residence
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True } := by
  simp [DVASection13ServiceCompliant,DVASection13ServiceActorQualifies,
    DVASection1SheriffQualifies]


example : ¬ DVASection13ServiceCompliant
    { serviceActorFacts := {
        route := .sheriff
        actorIdentity := 34
        clerkFacts := none
        sheriffFacts := some {
          personIdentity := 34
          appointedUnderSheriffsActSection2 := False
          actingSheriffAppointedUnderSection5 := False }
        peaceOfficerFacts := none }
      personAffectedIdentity := 35
      documentIdentity := 36

      serviceEventIdentity := 108
      serviceLocation := .residence
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True } := by
  simp [DVASection13ServiceCompliant,DVASection13ServiceActorQualifies,
    DVASection1SheriffQualifies]

example : DVASection13ServiceCompliant
    { serviceActorFacts := {
        route := .peaceOfficer
        actorIdentity := 37
        clerkFacts := none
        sheriffFacts := none
        peaceOfficerFacts := some {
          personIdentity := 37
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True } }
      personAffectedIdentity := 38
      documentIdentity := 39

      serviceEventIdentity := 109
      serviceLocation := .residence
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True } := by
  simp [DVASection13ServiceCompliant,DVASection13ServiceActorQualifies,
    DVASection1PeaceOfficerQualifies]

example : ¬ DVASection13ServiceCompliant
    { serviceActorFacts := {
        route := .peaceOfficer
        actorIdentity := 40
        clerkFacts := none
        sheriffFacts := none
        peaceOfficerFacts := some {
          personIdentity := 40
          qualifiesAsPeaceOfficerUnderReferencedSection1 := False } }
      personAffectedIdentity := 41
      documentIdentity := 42

      serviceEventIdentity := 110
      serviceLocation := .residence
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True } := by
  simp [DVASection13ServiceCompliant,DVASection13ServiceActorQualifies,
    DVASection1PeaceOfficerQualifies]


example : ¬ DVASection13ServiceCompliant
    { serviceActorFacts := {
        route := .sheriff
        actorIdentity := 43
        clerkFacts := none
        sheriffFacts := some {
          personIdentity := 99
          appointedUnderSheriffsActSection2 := True
          actingSheriffAppointedUnderSection5 := False }
        peaceOfficerFacts := none }
      personAffectedIdentity := 44
      documentIdentity := 45

      serviceEventIdentity := 111
      serviceLocation := .residence
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True } := by
  simp [DVASection13ServiceCompliant,DVASection13ServiceActorQualifies,
    DVASection1SheriffQualifies]

example : ¬ DVASection13ServiceCompliant
    { serviceActorFacts := {
        route := .peaceOfficer
        actorIdentity := 46
        clerkFacts := none
        sheriffFacts := none
        peaceOfficerFacts := some {
          personIdentity := 99
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True } }
      personAffectedIdentity := 47
      documentIdentity := 48

      serviceEventIdentity := 112
      serviceLocation := .residence
      serviceEffectedImmediately := True
      serviceInPrescribedManner := True } := by
  simp [DVASection13ServiceCompliant,DVASection13ServiceActorQualifies,
    DVASection1PeaceOfficerQualifies]


end DomesticViolenceAct