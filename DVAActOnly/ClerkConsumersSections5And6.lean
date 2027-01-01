import DVAActOnly.ClerkConsumers
import DVAActOnly.PeaceOfficer

namespace DomesticViolenceAct

/-!
# DVA section 1 “clerk of the court” — sections 5 and 6 consumers

Models only the DVA's own service, notification, causing-service and
forwarding duties. Capture operations are already linked in
`DVAActOnly/CaptureConsumers.lean`. Prescribed form/manner remains opaque;
no external service procedure, form, regulation or directive is imported.
-/

inductive DVASection5And6ServiceActorRoute
  | clerk
  | sheriff
  | peaceOfficerIdentifiedByCourt
  deriving DecidableEq, Repr

structure DVASection5And6ServiceActorFacts where
  route : DVASection5And6ServiceActorRoute
  actorIdentity : Nat
  clerkFacts : Option DVASection1ClerkOfCourtFacts
  sheriffFacts : Option DVASection1SheriffQualificationFacts
  peaceOfficerFacts : Option DVASection1PeaceOfficerFacts
  peaceOfficerIdentifyingCourtIdentity : Option Nat

def DVASection5And6ServiceActorQualifies
    (f : DVASection5And6ServiceActorFacts) : Prop :=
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
  | .peaceOfficerIdentifiedByCourt =>
      ∃ peaceOfficerFacts,
        f.peaceOfficerFacts = some peaceOfficerFacts ∧
        peaceOfficerFacts.personIdentity = f.actorIdentity ∧
        DVASection1PeaceOfficerQualifies peaceOfficerFacts

/-- Sections 5(3)(a) and 6(5): the court-directed service actor may be the
qualified DVA clerk, a sheriff, or a peace officer identified by the court. -/
structure DVASection5And6DirectedServiceFacts where
  serviceActorFacts : DVASection5And6ServiceActorFacts
  directingCourtIdentity : Nat
  courtDirectedService : Prop
  statutoryDocumentsServed : Prop
  serviceEffectedInPrescribedManner : Prop
  /-- Identity of the directed service event. -/
  serviceEventIdentity : Nat := 0
  /-- Identity of the served statutory document/matter. -/
  servedMatterIdentity : Nat := 0
  /-- Respondent who receives the s 5(3)(a) directed service. -/
  servedRespondentIdentity : Nat := 0

/-- A completed directed-service record carries positive internal
correlation identities for the service event, served matter and respondent.
The tokens are not uniqueness constraints and add no event-distinctness rule. -/
def DVASection5And6DirectedServiceEventIdentitiesPositive
    (f : DVASection5And6DirectedServiceFacts) : Prop :=
  0 < f.serviceEventIdentity ∧
  0 < f.servedMatterIdentity ∧
  0 < f.servedRespondentIdentity

def DVASection5And6DirectedServiceCompliant
    (f : DVASection5And6DirectedServiceFacts) : Prop :=
  DVASection5And6ServiceActorQualifies f.serviceActorFacts ∧
  (f.serviceActorFacts.route = .peaceOfficerIdentifiedByCourt →
    f.serviceActorFacts.peaceOfficerIdentifyingCourtIdentity =
      some f.directingCourtIdentity) ∧
  f.courtDirectedService ∧
  f.statutoryDocumentsServed ∧
  f.serviceEffectedInPrescribedManner ∧
  DVASection5And6DirectedServiceEventIdentitiesPositive f

theorem dva_s5_s6_directed_service_requires_positive_event_matter_and_respondent_identities
    (f : DVASection5And6DirectedServiceFacts)
    (h : DVASection5And6DirectedServiceCompliant f) :
    0 < f.serviceEventIdentity ∧
      0 < f.servedMatterIdentity ∧
      0 < f.servedRespondentIdentity := by
  unfold DVASection5And6DirectedServiceCompliant at h
  rcases h with ⟨_,_,_,_,_,hPositive⟩
  exact hPositive

theorem dva_s5_s6_directed_service_rejects_zero_event_identity
    (f : DVASection5And6DirectedServiceFacts)
    (hZero : f.serviceEventIdentity = 0) :
    ¬ DVASection5And6DirectedServiceCompliant f := by
  intro h
  have hPositive :=
    dva_s5_s6_directed_service_requires_positive_event_matter_and_respondent_identities
      f h
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive.1

theorem dva_s5_s6_directed_service_rejects_zero_matter_identity
    (f : DVASection5And6DirectedServiceFacts)
    (hZero : f.servedMatterIdentity = 0) :
    ¬ DVASection5And6DirectedServiceCompliant f := by
  intro h
  have hPositive :=
    dva_s5_s6_directed_service_requires_positive_event_matter_and_respondent_identities
      f h
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive.2.1

theorem dva_s5_s6_directed_service_rejects_zero_respondent_identity
    (f : DVASection5And6DirectedServiceFacts)
    (hZero : f.servedRespondentIdentity = 0) :
    ¬ DVASection5And6DirectedServiceCompliant f := by
  intro h
  have hPositive :=
    dva_s5_s6_directed_service_requires_positive_event_matter_and_respondent_identities
      f h
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive.2.2

theorem dva_s5_s6_directed_service_clerk_route_requires_same_DVA_clerk
    (f : DVASection5And6DirectedServiceFacts)
    (h : DVASection5And6DirectedServiceCompliant f)
    (hClerkRoute : f.serviceActorFacts.route = .clerk) :
    ∃ clerkFacts,
      f.serviceActorFacts.clerkFacts = some clerkFacts ∧
      clerkFacts.personIdentity = f.serviceActorFacts.actorIdentity ∧
      DVASection1ClerkOfCourtQualifies clerkFacts := by
  simpa [DVASection5And6ServiceActorQualifies,hClerkRoute] using h.1


theorem dva_s5_s6_directed_service_sheriff_route_requires_same_DVA_sheriff
    (f : DVASection5And6DirectedServiceFacts)
    (h : DVASection5And6DirectedServiceCompliant f)
    (hSheriffRoute : f.serviceActorFacts.route = .sheriff) :
    ∃ sheriffFacts,
      f.serviceActorFacts.sheriffFacts = some sheriffFacts ∧
        sheriffFacts.personIdentity = f.serviceActorFacts.actorIdentity ∧
        DVASection1SheriffQualifies sheriffFacts := by
  simpa [DVASection5And6ServiceActorQualifies,hSheriffRoute] using h.1

theorem dva_s5_s6_directed_service_peace_officer_route_requires_same_DVA_peace_officer
    (f : DVASection5And6DirectedServiceFacts)
    (h : DVASection5And6DirectedServiceCompliant f)
    (hPeaceOfficer : f.serviceActorFacts.route = .peaceOfficerIdentifiedByCourt) :
    (∃ peaceOfficerFacts,
      f.serviceActorFacts.peaceOfficerFacts = some peaceOfficerFacts ∧
        peaceOfficerFacts.personIdentity = f.serviceActorFacts.actorIdentity ∧
        DVASection1PeaceOfficerQualifies peaceOfficerFacts) ∧
      f.serviceActorFacts.peaceOfficerIdentifyingCourtIdentity =
        some f.directingCourtIdentity := by
  exact ⟨by
    simpa [DVASection5And6ServiceActorQualifies,hPeaceOfficer] using h.1,
    h.2.1 hPeaceOfficer⟩

theorem dva_s5_s6_directed_service_rejects_sheriff_identity_mismatch
    (f : DVASection5And6DirectedServiceFacts)
    (hSheriffRoute : f.serviceActorFacts.route = .sheriff)
    (hWrong : ∀ sheriffFacts,
      f.serviceActorFacts.sheriffFacts = some sheriffFacts →
      sheriffFacts.personIdentity ≠ f.serviceActorFacts.actorIdentity) :
    ¬ DVASection5And6DirectedServiceCompliant f := by
  intro h
  rcases dva_s5_s6_directed_service_sheriff_route_requires_same_DVA_sheriff
    f h hSheriffRoute with ⟨sheriffFacts,hSome,hIdentity,_⟩
  exact hWrong sheriffFacts hSome hIdentity

theorem dva_s5_s6_directed_service_rejects_peace_officer_identity_mismatch
    (f : DVASection5And6DirectedServiceFacts)
    (hPeaceOfficer : f.serviceActorFacts.route = .peaceOfficerIdentifiedByCourt)
    (hWrong : ∀ peaceOfficerFacts,
      f.serviceActorFacts.peaceOfficerFacts = some peaceOfficerFacts →
      peaceOfficerFacts.personIdentity ≠ f.serviceActorFacts.actorIdentity) :
    ¬ DVASection5And6DirectedServiceCompliant f := by
  intro h
  rcases (dva_s5_s6_directed_service_peace_officer_route_requires_same_DVA_peace_officer
    f h hPeaceOfficer).1 with ⟨peaceOfficerFacts,hSome,hIdentity,_⟩
  exact hWrong peaceOfficerFacts hSome hIdentity


theorem dva_s5_s6_peace_officer_identification_binds_same_directing_court
    (f : DVASection5And6DirectedServiceFacts)
    (h : DVASection5And6DirectedServiceCompliant f)
    (hPeaceOfficer : f.serviceActorFacts.route = .peaceOfficerIdentifiedByCourt) :
    f.serviceActorFacts.peaceOfficerIdentifyingCourtIdentity =
      some f.directingCourtIdentity := by
  exact h.2.1 hPeaceOfficer

structure DVASection5ClerkInterimOrderNotificationFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  interimOrderIssued : Prop
  complainantNotifiedImmediately : Prop
  notificationInPrescribedFormAndManner : Prop
  /-- Identity of the s 5(3)(c) notification event. -/
  notificationEventIdentity : Nat := 0
  /-- Identity of the interim order notified. -/
  interimOrderIdentity : Nat := 0

/-- Section 5(3)(c): on issue of an interim protection order, the clerk
immediately notifies the complainant; capture is separately covered by
the section 1 capture-consumer bridge. -/
def DVASection5ClerkInterimOrderNotificationSatisfied
    (f : DVASection5ClerkInterimOrderNotificationFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.interimOrderIssued →
    (0 < f.notificationEventIdentity ∧
      0 < f.interimOrderIdentity ∧
      f.complainantNotifiedImmediately ∧
      f.notificationInPrescribedFormAndManner))

theorem dva_s5_3_c_notification_requires_same_qualified_clerk
    (f : DVASection5ClerkInterimOrderNotificationFacts)
    (h : DVASection5ClerkInterimOrderNotificationSatisfied f) :
    DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
      f.clerkFacts.personIdentity = f.clerkIdentity :=
  ⟨h.1,h.2.1⟩


theorem dva_s5_3_c_triggered_notification_requires_positive_identities
    (f : DVASection5ClerkInterimOrderNotificationFacts)
    (h : DVASection5ClerkInterimOrderNotificationSatisfied f)
    (hIssued : f.interimOrderIssued) :
    0 < f.notificationEventIdentity ∧ 0 < f.interimOrderIdentity := by
  rcases h.2.2 hIssued with ⟨hNotification,hOrder,_,_⟩
  exact ⟨hNotification,hOrder⟩

theorem dva_s5_3_c_rejects_zero_notification_identity
    (f : DVASection5ClerkInterimOrderNotificationFacts)
    (hIssued : f.interimOrderIssued)
    (hZero : f.notificationEventIdentity = 0) :
    ¬ DVASection5ClerkInterimOrderNotificationSatisfied f := by
  intro h
  have hPositive :=
    (dva_s5_3_c_triggered_notification_requires_positive_identities f h hIssued).1
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s5_3_c_rejects_zero_interim_order_identity
    (f : DVASection5ClerkInterimOrderNotificationFacts)
    (hIssued : f.interimOrderIssued)
    (hZero : f.interimOrderIdentity = 0) :
    ¬ DVASection5ClerkInterimOrderNotificationSatisfied f := by
  intro h
  have hPositive :=
    (dva_s5_3_c_triggered_notification_requires_positive_identities f h hIssued).2
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive


structure DVASection5ClerkNoInterimOrderNotificationFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  interimOrderNotIssued : Prop
  complainantNotifiedOfNonIssue : Prop
  returnDateNotified : Prop
  notificationInPrescribedFormAndManner : Prop
  /-- Identity of the s 5(4)(b) notification event. -/
  notificationEventIdentity : Nat := 0
  /-- Identity of the application to which the no-order notification relates. -/
  applicationIdentity : Nat := 0

/-- Section 5(4)(b): where no interim order is issued, the clerk notifies
the complainant of non-issue and the return date. -/
def DVASection5ClerkNoInterimOrderNotificationSatisfied
    (f : DVASection5ClerkNoInterimOrderNotificationFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.interimOrderNotIssued →
    (0 < f.notificationEventIdentity ∧
      0 < f.applicationIdentity ∧
      f.complainantNotifiedOfNonIssue ∧
      f.returnDateNotified ∧
      f.notificationInPrescribedFormAndManner))


theorem dva_s5_4_b_no_order_notification_requires_positive_event_identity
    (f : DVASection5ClerkNoInterimOrderNotificationFacts)
    (h : DVASection5ClerkNoInterimOrderNotificationSatisfied f)
    (hNoOrder : f.interimOrderNotIssued) :
    0 < f.notificationEventIdentity :=
  (h.2.2 hNoOrder).1

theorem dva_s5_4_b_no_order_notification_requires_positive_application_identity
    (f : DVASection5ClerkNoInterimOrderNotificationFacts)
    (h : DVASection5ClerkNoInterimOrderNotificationSatisfied f)
    (hNoOrder : f.interimOrderNotIssued) :
    0 < f.applicationIdentity :=
  (h.2.2 hNoOrder).2.1

theorem dva_s5_4_b_rejects_zero_application_identity
    (f : DVASection5ClerkNoInterimOrderNotificationFacts)
    (hNoOrder : f.interimOrderNotIssued)
    (hZero : f.applicationIdentity = 0) :
    ¬ DVASection5ClerkNoInterimOrderNotificationSatisfied f := by
  intro h
  have hPositive :=
    dva_s5_4_b_no_order_notification_requires_positive_application_identity
      f h hNoOrder
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s5_4_b_rejects_zero_notification_event_identity
    (f : DVASection5ClerkNoInterimOrderNotificationFacts)
    (hNoOrder : f.interimOrderNotIssued)
    (hZero : f.notificationEventIdentity = 0) :
    ¬ DVASection5ClerkNoInterimOrderNotificationSatisfied f := by
  intro h
  have hPositive :=
    dva_s5_4_b_no_order_notification_requires_positive_event_identity f h hNoOrder
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

structure DVASection5ClerkCauseServiceFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  courtDirectedClerkToCauseRespondentService : Prop
  certifiedApplicationAndSupportingAffidavitsServed : Prop
  prescribedShowCauseNoticeServed : Prop
  serviceEffectedInPrescribedManner : Prop
  /-- Identity of the s 5(4)(a) respondent-service event. -/
  serviceEventIdentity : Nat := 0
  /-- Identity of the prescribed show-cause notice. -/
  showCauseNoticeIdentity : Nat := 0

/-- Section 5(4)(a): the clerk causes the application, supporting affidavits
and prescribed show-cause notice to be served on the respondent when
directed by the court. -/
def DVASection5ClerkCauseRespondentServiceSatisfied
    (f : DVASection5ClerkCauseServiceFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.courtDirectedClerkToCauseRespondentService →
    (0 < f.serviceEventIdentity ∧
      0 < f.showCauseNoticeIdentity ∧
      f.certifiedApplicationAndSupportingAffidavitsServed ∧
      f.prescribedShowCauseNoticeServed ∧
      f.serviceEffectedInPrescribedManner))


theorem dva_s5_4_a_triggered_service_requires_positive_event_and_notice_identities
    (f : DVASection5ClerkCauseServiceFacts)
    (h : DVASection5ClerkCauseRespondentServiceSatisfied f)
    (hDirected : f.courtDirectedClerkToCauseRespondentService) :
    0 < f.serviceEventIdentity ∧ 0 < f.showCauseNoticeIdentity := by
  rcases h.2.2 hDirected with ⟨hService,hNotice,_,_,_⟩
  exact ⟨hService,hNotice⟩

theorem dva_s5_4_a_rejects_zero_service_event_identity
    (f : DVASection5ClerkCauseServiceFacts)
    (hDirected : f.courtDirectedClerkToCauseRespondentService)
    (hZero : f.serviceEventIdentity = 0) :
    ¬ DVASection5ClerkCauseRespondentServiceSatisfied f := by
  intro h
  have hPositive :=
    (dva_s5_4_a_triggered_service_requires_positive_event_and_notice_identities
      f h hDirected).1
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s5_4_a_rejects_zero_show_cause_notice_identity
    (f : DVASection5ClerkCauseServiceFacts)
    (hDirected : f.courtDirectedClerkToCauseRespondentService)
    (hZero : f.showCauseNoticeIdentity = 0) :
    ¬ DVASection5ClerkCauseRespondentServiceSatisfied f := by
  intro h
  have hPositive :=
    (dva_s5_4_a_triggered_service_requires_positive_event_and_notice_identities
      f h hDirected).2
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

structure DVASection5ClerkPostRespondentServiceFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  respondentServedOrReturnReceived : Prop
  complainantNotifiedOfRespondentService : Prop
  certifiedInterimOrderAndOriginalWarrantServedOnComplainant : Prop
  serviceEffectedInPrescribedManner : Prop
  /-- Whether the s 5(7)(b) complainant notification uses prescribed form/manner. -/
  notificationInPrescribedFormAndManner : Prop := True
  /-- Identity of the s 5(7)(b) notification event. -/
  notificationEventIdentity : Nat := 0
  /-- Identity of the s 5(7)(c) complainant service event. -/
  serviceEventIdentity : Nat := 0
  /-- Identity of the interim order served. -/
  interimOrderIdentity : Nat := 0

/-- Section 5(7)(b)–(c): after respondent service or receipt of its return,
the clerk notifies the complainant and causes service of the certified
interim order and original warrant on the complainant. -/
def DVASection5ClerkPostRespondentServiceSatisfied
    (f : DVASection5ClerkPostRespondentServiceFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.respondentServedOrReturnReceived →
    (0 < f.notificationEventIdentity ∧
      0 < f.serviceEventIdentity ∧
      0 < f.interimOrderIdentity ∧
      f.complainantNotifiedOfRespondentService ∧
      f.certifiedInterimOrderAndOriginalWarrantServedOnComplainant ∧
      f.serviceEffectedInPrescribedManner))

structure DVASection5ClerkForwardCopiesFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  complainantServedOrReturnReceived : Prop
  certifiedOrderAndWarrantForwardedToComplainantChosenPoliceStation : Prop
  forwardingInPrescribedManner : Prop
  /-- Identity of the s 5(8)(b) forwarding event. -/
  forwardingEventIdentity : Nat := 0
  /-- Identity of the interim order/warrant forwarding matter. -/
  interimOrderIdentity : Nat := 0

/-- Section 5(8)(b): after service on the complainant or receipt of its
return, the clerk forwards certified copies to the police station chosen
by the complainant. -/
def DVASection5ClerkForwardCopiesSatisfied
    (f : DVASection5ClerkForwardCopiesFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.complainantServedOrReturnReceived →
    (0 < f.forwardingEventIdentity ∧
      0 < f.interimOrderIdentity ∧
      f.certifiedOrderAndWarrantForwardedToComplainantChosenPoliceStation ∧
      f.forwardingInPrescribedManner))

theorem dva_s5_7_b_c_triggered_complainant_service_requires_positive_identities
    (f : DVASection5ClerkPostRespondentServiceFacts)
    (h : DVASection5ClerkPostRespondentServiceSatisfied f)
    (hTriggered : f.respondentServedOrReturnReceived) :
    0 < f.notificationEventIdentity ∧
      0 < f.serviceEventIdentity ∧
      0 < f.interimOrderIdentity := by
  rcases h.2.2 hTriggered with ⟨hNotice,hService,hOrder,_,_,_⟩
  exact ⟨hNotice,hService,hOrder⟩

theorem dva_s5_8_b_triggered_forwarding_requires_positive_identities
    (f : DVASection5ClerkForwardCopiesFacts)
    (h : DVASection5ClerkForwardCopiesSatisfied f)
    (hTriggered : f.complainantServedOrReturnReceived) :
    0 < f.forwardingEventIdentity ∧ 0 < f.interimOrderIdentity := by
  rcases h.2.2 hTriggered with ⟨hForwarding,hOrder,_,_⟩
  exact ⟨hForwarding,hOrder⟩

theorem dva_s5_7_b_c_rejects_zero_notification_event_identity
    (f : DVASection5ClerkPostRespondentServiceFacts)
    (hTriggered : f.respondentServedOrReturnReceived)
    (hZero : f.notificationEventIdentity = 0) :
    ¬ DVASection5ClerkPostRespondentServiceSatisfied f := by
  intro h
  have hPositive :=
    (dva_s5_7_b_c_triggered_complainant_service_requires_positive_identities
      f h hTriggered).1
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s5_7_b_c_rejects_zero_service_event_identity
    (f : DVASection5ClerkPostRespondentServiceFacts)
    (hTriggered : f.respondentServedOrReturnReceived)
    (hZero : f.serviceEventIdentity = 0) :
    ¬ DVASection5ClerkPostRespondentServiceSatisfied f := by
  intro h
  have hPositive :=
    (dva_s5_7_b_c_triggered_complainant_service_requires_positive_identities
      f h hTriggered).2.1
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s5_7_b_c_rejects_zero_interim_order_identity
    (f : DVASection5ClerkPostRespondentServiceFacts)
    (hTriggered : f.respondentServedOrReturnReceived)
    (hZero : f.interimOrderIdentity = 0) :
    ¬ DVASection5ClerkPostRespondentServiceSatisfied f := by
  intro h
  have hPositive :=
    (dva_s5_7_b_c_triggered_complainant_service_requires_positive_identities
      f h hTriggered).2.2
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s5_8_b_rejects_zero_forwarding_event_identity
    (f : DVASection5ClerkForwardCopiesFacts)
    (hTriggered : f.complainantServedOrReturnReceived)
    (hZero : f.forwardingEventIdentity = 0) :
    ¬ DVASection5ClerkForwardCopiesSatisfied f := by
  intro h
  have hPositive :=
    (dva_s5_8_b_triggered_forwarding_requires_positive_identities
      f h hTriggered).1
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s5_8_b_rejects_zero_interim_order_identity
    (f : DVASection5ClerkForwardCopiesFacts)
    (hTriggered : f.complainantServedOrReturnReceived)
    (hZero : f.interimOrderIdentity = 0) :
    ¬ DVASection5ClerkForwardCopiesSatisfied f := by
  intro h
  have hPositive :=
    (dva_s5_8_b_triggered_forwarding_requires_positive_identities
      f h hTriggered).2
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive


structure DVASection6ClerkReturnDateNotificationFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  respondentAppeared : Prop
  complainantAppeared : Prop
  interimOrderAndReturnDateExtended : Prop
  complainantNotifiedOfExtendedDate : Prop
  respondentNotifiedOfExtendedDate : Prop
  notificationInPrescribedFormAndManner : Prop
  /-- Identity of the s 6(2A)(a) extended-date notification event. -/
  notificationEventIdentity : Nat := 0
  /-- Identity of the extended return-date matter. -/
  extendedDateIdentity : Nat := 0

/-- Section 6(2A)(a): if the respondent appears but the complainant does
not, the clerk notifies the complainant; if neither appears, the clerk
notifies both. The court's extension duty remains explicit. -/
def DVASection6_2AClerkReturnDateNotificationSatisfied
    (f : DVASection6ClerkReturnDateNotificationFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  ((f.respondentAppeared ∧ ¬ f.complainantAppeared) →
    (f.interimOrderAndReturnDateExtended ∧
      f.complainantNotifiedOfExtendedDate ∧
      f.notificationInPrescribedFormAndManner ∧
      0 < f.notificationEventIdentity ∧
      0 < f.extendedDateIdentity)) ∧
  ((¬ f.respondentAppeared ∧ ¬ f.complainantAppeared) →
    (f.interimOrderAndReturnDateExtended ∧
      f.complainantNotifiedOfExtendedDate ∧
      f.respondentNotifiedOfExtendedDate ∧
      f.notificationInPrescribedFormAndManner ∧
      0 < f.notificationEventIdentity ∧
      0 < f.extendedDateIdentity))

structure DVASection6ClerkNewReturnDateNotificationFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  newReturnDateSetForOralEvidence : Prop
  partiesNotifiedOfNewReturnDate : Prop
  notificationInPrescribedFormAndManner : Prop
  /-- Identity of the s 6(2B)(b) new-date notification event. -/
  notificationEventIdentity : Nat := 0
  /-- Identity of the new return-date matter. -/
  newReturnDateIdentity : Nat := 0

/-- Section 6(2B)(b): where the court sets a new return date under
subsection (2B)(a)(i), the clerk notifies the parties of that date. -/
def DVASection6_2BClerkNewReturnDateNotificationSatisfied
    (f : DVASection6ClerkNewReturnDateNotificationFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.newReturnDateSetForOralEvidence →
    (f.partiesNotifiedOfNewReturnDate ∧
      f.notificationInPrescribedFormAndManner ∧
      0 < f.notificationEventIdentity ∧
      0 < f.newReturnDateIdentity))

structure DVASection6ClerkForwardCopiesFacts where
  clerkIdentity : Nat
  clerkFacts : DVASection1ClerkOfCourtFacts
  finalProtectionOrderIssued : Prop
  certifiedOrderAndWarrantForwardedToComplainantChosenPoliceStation : Prop
  forwardingImmediately : Prop
  forwardingInPrescribedManner : Prop
  /-- Identity of the s 6(6)(a) forwarding event. -/
  forwardingEventIdentity : Nat := 0
  /-- Identity of the final order/warrant forwarded. -/
  finalOrderIdentity : Nat := 0

/-- Section 6(6)(a): upon issue of a final protection order, the clerk
immediately forwards certified copies of the order and warrant to the
police station chosen by the complainant. Capture is covered separately. -/
def DVASection6ClerkForwardCopiesSatisfied
    (f : DVASection6ClerkForwardCopiesFacts) : Prop :=
  DVASection1ClerkOfCourtQualifies f.clerkFacts ∧
  f.clerkFacts.personIdentity = f.clerkIdentity ∧
  (f.finalProtectionOrderIssued →
    (f.certifiedOrderAndWarrantForwardedToComplainantChosenPoliceStation ∧
      f.forwardingImmediately ∧
      f.forwardingInPrescribedManner ∧
      0 < f.forwardingEventIdentity ∧
      0 < f.finalOrderIdentity))


theorem dva_s6_2a_first_trigger_requires_positive_notification_and_date_identities
    (f : DVASection6ClerkReturnDateNotificationFacts)
    (h : DVASection6_2AClerkReturnDateNotificationSatisfied f)
    (hTrigger : f.respondentAppeared ∧ ¬ f.complainantAppeared) :
    0 < f.notificationEventIdentity ∧ 0 < f.extendedDateIdentity := by
  rcases h.2.2.1 hTrigger with ⟨_,_,_,hNotification,hDate⟩
  exact ⟨hNotification,hDate⟩

theorem dva_s6_2a_second_trigger_requires_positive_notification_and_date_identities
    (f : DVASection6ClerkReturnDateNotificationFacts)
    (h : DVASection6_2AClerkReturnDateNotificationSatisfied f)
    (hTrigger : ¬ f.respondentAppeared ∧ ¬ f.complainantAppeared) :
    0 < f.notificationEventIdentity ∧ 0 < f.extendedDateIdentity := by
  rcases h.2.2.2 hTrigger with ⟨_,_,_,_,hNotification,hDate⟩
  exact ⟨hNotification,hDate⟩

theorem dva_s6_2b_triggered_notification_requires_positive_event_and_date_identities
    (f : DVASection6ClerkNewReturnDateNotificationFacts)
    (h : DVASection6_2BClerkNewReturnDateNotificationSatisfied f)
    (hTriggered : f.newReturnDateSetForOralEvidence) :
    0 < f.notificationEventIdentity ∧ 0 < f.newReturnDateIdentity := by
  rcases h.2.2 hTriggered with ⟨_,_,hNotification,hDate⟩
  exact ⟨hNotification,hDate⟩

theorem dva_s6_6a_triggered_forwarding_requires_positive_event_and_order_identities
    (f : DVASection6ClerkForwardCopiesFacts)
    (h : DVASection6ClerkForwardCopiesSatisfied f)
    (hIssued : f.finalProtectionOrderIssued) :
    0 < f.forwardingEventIdentity ∧ 0 < f.finalOrderIdentity := by
  rcases h.2.2 hIssued with ⟨_,_,_,hForwarding,hOrder⟩
  exact ⟨hForwarding,hOrder⟩


theorem dva_s6_2a_rejects_zero_notification_identity_for_first_trigger
    (f : DVASection6ClerkReturnDateNotificationFacts)
    (hTrigger : f.respondentAppeared ∧ ¬ f.complainantAppeared)
    (hZero : f.notificationEventIdentity = 0) :
    ¬ DVASection6_2AClerkReturnDateNotificationSatisfied f := by
  intro h
  have hPositive :=
    (dva_s6_2a_first_trigger_requires_positive_notification_and_date_identities
      f h hTrigger).1
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s6_2a_rejects_zero_date_identity_for_first_trigger
    (f : DVASection6ClerkReturnDateNotificationFacts)
    (hTrigger : f.respondentAppeared ∧ ¬ f.complainantAppeared)
    (hZero : f.extendedDateIdentity = 0) :
    ¬ DVASection6_2AClerkReturnDateNotificationSatisfied f := by
  intro h
  have hPositive :=
    (dva_s6_2a_first_trigger_requires_positive_notification_and_date_identities
      f h hTrigger).2
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s6_2a_rejects_zero_notification_identity_for_second_trigger
    (f : DVASection6ClerkReturnDateNotificationFacts)
    (hTrigger : ¬ f.respondentAppeared ∧ ¬ f.complainantAppeared)
    (hZero : f.notificationEventIdentity = 0) :
    ¬ DVASection6_2AClerkReturnDateNotificationSatisfied f := by
  intro h
  have hPositive :=
    (dva_s6_2a_second_trigger_requires_positive_notification_and_date_identities
      f h hTrigger).1
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s6_2a_rejects_zero_date_identity_for_second_trigger
    (f : DVASection6ClerkReturnDateNotificationFacts)
    (hTrigger : ¬ f.respondentAppeared ∧ ¬ f.complainantAppeared)
    (hZero : f.extendedDateIdentity = 0) :
    ¬ DVASection6_2AClerkReturnDateNotificationSatisfied f := by
  intro h
  have hPositive :=
    (dva_s6_2a_second_trigger_requires_positive_notification_and_date_identities
      f h hTrigger).2
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s6_2b_rejects_zero_notification_identity
    (f : DVASection6ClerkNewReturnDateNotificationFacts)
    (hTriggered : f.newReturnDateSetForOralEvidence)
    (hZero : f.notificationEventIdentity = 0) :
    ¬ DVASection6_2BClerkNewReturnDateNotificationSatisfied f := by
  intro h
  have hPositive :=
    (dva_s6_2b_triggered_notification_requires_positive_event_and_date_identities
      f h hTriggered).1
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s6_2b_rejects_zero_new_date_identity
    (f : DVASection6ClerkNewReturnDateNotificationFacts)
    (hTriggered : f.newReturnDateSetForOralEvidence)
    (hZero : f.newReturnDateIdentity = 0) :
    ¬ DVASection6_2BClerkNewReturnDateNotificationSatisfied f := by
  intro h
  have hPositive :=
    (dva_s6_2b_triggered_notification_requires_positive_event_and_date_identities
      f h hTriggered).2
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s6_6a_rejects_zero_forwarding_event_identity
    (f : DVASection6ClerkForwardCopiesFacts)
    (hIssued : f.finalProtectionOrderIssued)
    (hZero : f.forwardingEventIdentity = 0) :
    ¬ DVASection6ClerkForwardCopiesSatisfied f := by
  intro h
  have hPositive :=
    (dva_s6_6a_triggered_forwarding_requires_positive_event_and_order_identities
      f h hIssued).1
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s6_6a_rejects_zero_final_order_identity
    (f : DVASection6ClerkForwardCopiesFacts)
    (hIssued : f.finalProtectionOrderIssued)
    (hZero : f.finalOrderIdentity = 0) :
    ¬ DVASection6ClerkForwardCopiesSatisfied f := by
  intro h
  have hPositive :=
    (dva_s6_6a_triggered_forwarding_requires_positive_event_and_order_identities
      f h hIssued).2
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

private def clerk56Fixture (identity : Nat) : DVASection1ClerkOfCourtFacts :=
  { personIdentity := identity
    role := .clerk
    appointedUnderReferencedMagistratesCourtsActSection13 := True }

example : DVASection5And6DirectedServiceCompliant
    { serviceActorFacts :=
        { route := .clerk
          actorIdentity := 1
          clerkFacts := some (clerk56Fixture 1)
          sheriffFacts := none
          peaceOfficerFacts := none
          peaceOfficerIdentifyingCourtIdentity := none }
      directingCourtIdentity := 70
      serviceEventIdentity := 801
      servedMatterIdentity := 901
      servedRespondentIdentity := 1001
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,clerk56Fixture,
    DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection5And6DirectedServiceCompliant
    { serviceActorFacts :=
        { route := .peaceOfficerIdentifiedByCourt
          actorIdentity := 2
          clerkFacts := none
          sheriffFacts := none
          peaceOfficerFacts := none
          peaceOfficerIdentifyingCourtIdentity := none }
      directingCourtIdentity := 70
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies]

example : DVASection5And6DirectedServiceCompliant
    { serviceActorFacts :=
        { route := .sheriff
          actorIdentity := 12
          clerkFacts := none
          sheriffFacts := some {
            personIdentity := 12
            appointedUnderSheriffsActSection2 := True
            actingSheriffAppointedUnderSection5 := False }
          peaceOfficerFacts := none
          peaceOfficerIdentifyingCourtIdentity := none }
      directingCourtIdentity := 70
      serviceEventIdentity := 802
      servedMatterIdentity := 902
      servedRespondentIdentity := 1002
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,DVASection1SheriffQualifies]

example : DVASection5And6DirectedServiceCompliant
    { serviceActorFacts :=
        { route := .sheriff
          actorIdentity := 19
          clerkFacts := none
          sheriffFacts := some {
            personIdentity := 19
            appointedUnderSheriffsActSection2 := False
            actingSheriffAppointedUnderSection5 := True }
          peaceOfficerFacts := none
          peaceOfficerIdentifyingCourtIdentity := none }
      directingCourtIdentity := 70
      serviceEventIdentity := 803
      servedMatterIdentity := 903
      servedRespondentIdentity := 1003
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,DVASection1SheriffQualifies]


example : ¬ DVASection5And6DirectedServiceCompliant
    { serviceActorFacts :=
        { route := .sheriff
          actorIdentity := 13
          clerkFacts := none
          sheriffFacts := some {
            personIdentity := 13
            appointedUnderSheriffsActSection2 := False
            actingSheriffAppointedUnderSection5 := False }
          peaceOfficerFacts := none
          peaceOfficerIdentifyingCourtIdentity := none }
      directingCourtIdentity := 70
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,DVASection1SheriffQualifies]

example : DVASection5And6DirectedServiceCompliant
    { serviceActorFacts :=
        { route := .peaceOfficerIdentifiedByCourt
          actorIdentity := 14
          clerkFacts := none
          sheriffFacts := none
          peaceOfficerFacts := some {
            personIdentity := 14
            qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
          peaceOfficerIdentifyingCourtIdentity := some 70 }
      directingCourtIdentity := 70
      serviceEventIdentity := 804
      servedMatterIdentity := 904
      servedRespondentIdentity := 1004
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,DVASection1PeaceOfficerQualifies]

example : ¬ DVASection5And6DirectedServiceCompliant
    { serviceActorFacts :=
        { route := .peaceOfficerIdentifiedByCourt
          actorIdentity := 15
          clerkFacts := none
          sheriffFacts := none
          peaceOfficerFacts := some {
            personIdentity := 15
            qualifiesAsPeaceOfficerUnderReferencedSection1 := False }
          peaceOfficerIdentifyingCourtIdentity := some 70 }
      directingCourtIdentity := 70
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,DVASection1PeaceOfficerQualifies]


example : ¬ DVASection5And6DirectedServiceCompliant
    { serviceActorFacts :=
        { route := .sheriff
          actorIdentity := 16
          clerkFacts := none
          sheriffFacts := some {
            personIdentity := 99
            appointedUnderSheriffsActSection2 := True
            actingSheriffAppointedUnderSection5 := False }
          peaceOfficerFacts := none
          peaceOfficerIdentifyingCourtIdentity := none }
      directingCourtIdentity := 70
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,DVASection1SheriffQualifies]

example : ¬ DVASection5And6DirectedServiceCompliant
    { serviceActorFacts :=
        { route := .peaceOfficerIdentifiedByCourt
          actorIdentity := 17
          clerkFacts := none
          sheriffFacts := none
          peaceOfficerFacts := some {
            personIdentity := 99
            qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
          peaceOfficerIdentifyingCourtIdentity := some 70 }
      directingCourtIdentity := 70
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,DVASection1PeaceOfficerQualifies]

example : ¬ DVASection5And6DirectedServiceCompliant
    { serviceActorFacts :=
        { route := .peaceOfficerIdentifiedByCourt
          actorIdentity := 18
          clerkFacts := none
          sheriffFacts := none
          peaceOfficerFacts := some {
            personIdentity := 18
            qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
          peaceOfficerIdentifyingCourtIdentity := none }
      directingCourtIdentity := 70
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,DVASection1PeaceOfficerQualifies]


example : ¬ DVASection5And6DirectedServiceCompliant
    { serviceActorFacts :=
        { route := .peaceOfficerIdentifiedByCourt
          actorIdentity := 20
          clerkFacts := none
          sheriffFacts := none
          peaceOfficerFacts := some {
            personIdentity := 20
            qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
          peaceOfficerIdentifyingCourtIdentity := some 71 }
      directingCourtIdentity := 70
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,DVASection1PeaceOfficerQualifies]


example : DVASection5ClerkInterimOrderNotificationSatisfied
    { clerkIdentity := 3
      clerkFacts := clerk56Fixture 3
      interimOrderIssued := True
      notificationEventIdentity := 145
      interimOrderIdentity := 146
      complainantNotifiedImmediately := True
      notificationInPrescribedFormAndManner := True } := by
  simp [DVASection5ClerkInterimOrderNotificationSatisfied,
    clerk56Fixture,DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection5ClerkNoInterimOrderNotificationSatisfied
    { clerkIdentity := 4
      clerkFacts := clerk56Fixture 4
      interimOrderNotIssued := True
      notificationEventIdentity := 133
      applicationIdentity := 134
      complainantNotifiedOfNonIssue := True
      returnDateNotified := False
      notificationInPrescribedFormAndManner := True } := by
  simp [DVASection5ClerkNoInterimOrderNotificationSatisfied,
    clerk56Fixture,DVASection1ClerkOfCourtQualifies]

example : DVASection5ClerkCauseRespondentServiceSatisfied
    { clerkIdentity := 5
      clerkFacts := clerk56Fixture 5
      courtDirectedClerkToCauseRespondentService := True
      serviceEventIdentity := 131
      showCauseNoticeIdentity := 132
      certifiedApplicationAndSupportingAffidavitsServed := True
      prescribedShowCauseNoticeServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5ClerkCauseRespondentServiceSatisfied,
    clerk56Fixture,DVASection1ClerkOfCourtQualifies]

example : DVASection5ClerkPostRespondentServiceSatisfied
    { clerkIdentity := 6
      clerkFacts := clerk56Fixture 6
      respondentServedOrReturnReceived := True
      notificationEventIdentity := 141
      serviceEventIdentity := 142
      interimOrderIdentity := 143
      complainantNotifiedOfRespondentService := True
      certifiedInterimOrderAndOriginalWarrantServedOnComplainant := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5ClerkPostRespondentServiceSatisfied,
    clerk56Fixture,DVASection1ClerkOfCourtQualifies]

example : DVASection5ClerkForwardCopiesSatisfied
    { clerkIdentity := 7
      clerkFacts := clerk56Fixture 7
      complainantServedOrReturnReceived := True
      forwardingEventIdentity := 144
      interimOrderIdentity := 143
      certifiedOrderAndWarrantForwardedToComplainantChosenPoliceStation := True
      forwardingInPrescribedManner := True } := by
  simp [DVASection5ClerkForwardCopiesSatisfied,
    clerk56Fixture,DVASection1ClerkOfCourtQualifies]

example : DVASection6_2AClerkReturnDateNotificationSatisfied
    { clerkIdentity := 8
      clerkFacts := clerk56Fixture 8
      respondentAppeared := False
      complainantAppeared := False
      interimOrderAndReturnDateExtended := True
      notificationEventIdentity := 151
      extendedDateIdentity := 152
      complainantNotifiedOfExtendedDate := True
      respondentNotifiedOfExtendedDate := True
      notificationInPrescribedFormAndManner := True } := by
  simp [DVASection6_2AClerkReturnDateNotificationSatisfied,
    clerk56Fixture,DVASection1ClerkOfCourtQualifies]

example : ¬ DVASection6_2AClerkReturnDateNotificationSatisfied
    { clerkIdentity := 9
      clerkFacts := clerk56Fixture 9
      respondentAppeared := True
      complainantAppeared := False
      interimOrderAndReturnDateExtended := True
      complainantNotifiedOfExtendedDate := False
      respondentNotifiedOfExtendedDate := False
      notificationInPrescribedFormAndManner := True } := by
  simp [DVASection6_2AClerkReturnDateNotificationSatisfied,
    clerk56Fixture,DVASection1ClerkOfCourtQualifies]

example : DVASection6_2BClerkNewReturnDateNotificationSatisfied
    { clerkIdentity := 10
      clerkFacts := clerk56Fixture 10
      newReturnDateSetForOralEvidence := True
      notificationEventIdentity := 153
      newReturnDateIdentity := 154
      partiesNotifiedOfNewReturnDate := True
      notificationInPrescribedFormAndManner := True } := by
  simp [DVASection6_2BClerkNewReturnDateNotificationSatisfied,
    clerk56Fixture,DVASection1ClerkOfCourtQualifies]

example : DVASection6ClerkForwardCopiesSatisfied
    { clerkIdentity := 11
      clerkFacts := clerk56Fixture 11
      finalProtectionOrderIssued := True
      forwardingEventIdentity := 155
      finalOrderIdentity := 156
      certifiedOrderAndWarrantForwardedToComplainantChosenPoliceStation := True
      forwardingImmediately := True
      forwardingInPrescribedManner := True } := by
  simp [DVASection6ClerkForwardCopiesSatisfied,
    clerk56Fixture,DVASection1ClerkOfCourtQualifies]


example : DVASection5And6ServiceActorQualifies
    { route := .sheriff
      actorIdentity := 40
      clerkFacts := none
      sheriffFacts := some {
        personIdentity := 40
        appointedUnderSheriffsActSection2 := True
        actingSheriffAppointedUnderSection5 := False }
      peaceOfficerFacts := none
      peaceOfficerIdentifyingCourtIdentity := none } := by
  simp [DVASection5And6ServiceActorQualifies,DVASection1SheriffQualifies]

example : ¬ DVASection5And6ServiceActorQualifies
    { route := .sheriff
      actorIdentity := 40
      clerkFacts := none
      sheriffFacts := some {
        personIdentity := 41
        appointedUnderSheriffsActSection2 := True
        actingSheriffAppointedUnderSection5 := False }
      peaceOfficerFacts := none
      peaceOfficerIdentifyingCourtIdentity := none } := by
  simp [DVASection5And6ServiceActorQualifies,DVASection1SheriffQualifies]

example : DVASection5And6DirectedServiceCompliant
    { serviceActorFacts := {
        route := .peaceOfficerIdentifiedByCourt
        actorIdentity := 50
        clerkFacts := none
        sheriffFacts := none
        peaceOfficerFacts := some {
          personIdentity := 50
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
        peaceOfficerIdentifyingCourtIdentity := some 70 }
      directingCourtIdentity := 70
      serviceEventIdentity := 805
      servedMatterIdentity := 905
      servedRespondentIdentity := 1005
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,
    DVASection1PeaceOfficerQualifies]

example : ¬ DVASection5And6DirectedServiceCompliant
    { serviceActorFacts := {
        route := .peaceOfficerIdentifiedByCourt
        actorIdentity := 50
        clerkFacts := none
        sheriffFacts := none
        peaceOfficerFacts := some {
          personIdentity := 51
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
        peaceOfficerIdentifyingCourtIdentity := some 70 }
      directingCourtIdentity := 70
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,
    DVASection1PeaceOfficerQualifies]

example : ¬ DVASection5And6DirectedServiceCompliant
    { serviceActorFacts := {
        route := .peaceOfficerIdentifiedByCourt
        actorIdentity := 50
        clerkFacts := none
        sheriffFacts := none
        peaceOfficerFacts := some {
          personIdentity := 50
          qualifiesAsPeaceOfficerUnderReferencedSection1 := True }
        peaceOfficerIdentifyingCourtIdentity := some 71 }
      directingCourtIdentity := 70
      courtDirectedService := True
      statutoryDocumentsServed := True
      serviceEffectedInPrescribedManner := True } := by
  simp [DVASection5And6DirectedServiceCompliant,
    DVASection5And6DirectedServiceEventIdentitiesPositive,
    DVASection5And6ServiceActorQualifies,
    DVASection1PeaceOfficerQualifies]


end DomesticViolenceAct