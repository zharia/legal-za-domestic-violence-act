import DVAActOnly.Section4A7MonitoringDirections

namespace DomesticViolenceAct

/-!
# DVA section 4A(8): notice service and confidential Annexure

The notice must be served on both the station commander and the respondent
in the prescribed manner. The Annexure used for the electronic-contact
direction under subsection (7)(a) may not be disclosed to the respondent.
The prescribed service method and Annexure contents remain opaque.
-/

structure DVASection4A8NoticeServiceFacts where
  directionFacts : DVASection4A7DirectionFacts
  noticeDocumentIdentity : Nat
  stationCommanderServiceNoticeIdentity : Nat
  respondentServiceNoticeIdentity : Nat
  stationCommanderServiceEventIdentity : Nat
  respondentServiceEventIdentity : Nat
  stationCommanderServiceRecipientIdentity : Nat
  respondentServiceRecipientIdentity : Nat
  noticeServedOnStationCommander : Prop
  noticeServedOnRespondent : Prop
  serviceInPrescribedManner : Prop
  annexureIdentity : Option Nat
  annexureAttachedToNotice : Prop
  annexureDisclosedToRespondent : Prop

def DVASection4A7ElectronicContactSelected
    (f : DVASection4A7DirectionFacts) : Prop :=
  ∃ action, action ∈ f.actions ∧
    action.kind = .electronicContact

/-- Both service acts under s 4A(8) are mandatory. Their internal
correlation tokens must be positive rather than the zero/unset sentinel.
The two acts may share a token: no statutory distinct-event rule is inferred. -/
def DVASection4A8ServiceEventIdentitiesPositive
    (f : DVASection4A8NoticeServiceFacts) : Prop :=
  0 < f.stationCommanderServiceEventIdentity ∧
  0 < f.respondentServiceEventIdentity

def DVASection4A8NoticeServiceCompliant
    (f : DVASection4A8NoticeServiceFacts) : Prop :=
  DVASection4A7DirectionCompliant f.directionFacts ∧
  f.noticeDocumentIdentity = f.directionFacts.noticeIdentity ∧
  f.stationCommanderServiceNoticeIdentity = f.noticeDocumentIdentity ∧
  f.respondentServiceNoticeIdentity = f.noticeDocumentIdentity ∧
  f.stationCommanderServiceRecipientIdentity =
    f.directionFacts.stationCommanderIdentity ∧
  f.respondentServiceRecipientIdentity =
    f.directionFacts.respondentIdentity ∧
  f.noticeServedOnStationCommander ∧
  f.noticeServedOnRespondent ∧
  f.serviceInPrescribedManner ∧
  (f.annexureIdentity.isSome → f.annexureAttachedToNotice) ∧
  ¬ f.annexureDisclosedToRespondent ∧
  (DVASection4A7ElectronicContactSelected f.directionFacts →
    f.annexureIdentity.isSome) ∧
  DVASection4A8ServiceEventIdentitiesPositive f

theorem dva_s4a_8_service_events_require_positive_identities
    (f : DVASection4A8NoticeServiceFacts)
    (h : DVASection4A8NoticeServiceCompliant f) :
    0 < f.stationCommanderServiceEventIdentity ∧
      0 < f.respondentServiceEventIdentity := by
  unfold DVASection4A8NoticeServiceCompliant at h
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,_,_,hPositive⟩
  exact hPositive

theorem dva_s4a_8_rejects_zero_station_commander_service_event_identity
    (f : DVASection4A8NoticeServiceFacts)
    (hZero : f.stationCommanderServiceEventIdentity = 0) :
    ¬ DVASection4A8NoticeServiceCompliant f := by
  intro h
  have hPositive :=
    dva_s4a_8_service_events_require_positive_identities f h
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive.1

theorem dva_s4a_8_rejects_zero_respondent_service_event_identity
    (f : DVASection4A8NoticeServiceFacts)
    (hZero : f.respondentServiceEventIdentity = 0) :
    ¬ DVASection4A8NoticeServiceCompliant f := by
  intro h
  have hPositive :=
    dva_s4a_8_service_events_require_positive_identities f h
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive.2

theorem dva_s4a_8_notice_must_be_served_on_both_recipients
    (f : DVASection4A8NoticeServiceFacts)
    (h : DVASection4A8NoticeServiceCompliant f) :
    f.noticeServedOnStationCommander ∧
      f.noticeServedOnRespondent ∧
      f.serviceInPrescribedManner := by
  exact ⟨h.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.1,
    h.2.2.2.2.2.2.2.2.1⟩

theorem dva_s4a_8_annexure_is_not_disclosed_to_respondent
    (f : DVASection4A8NoticeServiceFacts)
    (h : DVASection4A8NoticeServiceCompliant f) :
    ¬ f.annexureDisclosedToRespondent :=
  h.2.2.2.2.2.2.2.2.2.2.1

theorem dva_s4a_8_rejects_disclosure_even_without_annexure_identity
    (f : DVASection4A8NoticeServiceFacts)
    (hDisclosed : f.annexureDisclosedToRespondent) :
    ¬ DVASection4A8NoticeServiceCompliant f := by
  intro h
  exact (dva_s4a_8_annexure_is_not_disclosed_to_respondent f h) hDisclosed

theorem dva_s4a_8_electronic_contact_requires_annexure
    (f : DVASection4A8NoticeServiceFacts)
    (h : DVASection4A8NoticeServiceCompliant f)
    (hContact : DVASection4A7ElectronicContactSelected f.directionFacts) :
    f.annexureIdentity.isSome := by
  unfold DVASection4A8NoticeServiceCompliant at h
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,_,hAnnexure,hPositive⟩
  exact hAnnexure hContact

/-- The Act requires service on both recipients but does not require
those services to occur in distinct service events. The same-event case
therefore remains compliant when all substantive service conditions hold. -/
theorem dva_s4a_8_same_service_event_is_not_excluded
    (f : DVASection4A8NoticeServiceFacts)
    (h : DVASection4A8NoticeServiceCompliant f) :
    DVASection4A8NoticeServiceCompliant
      { f with respondentServiceEventIdentity :=
        f.stationCommanderServiceEventIdentity } := by
  unfold DVASection4A8NoticeServiceCompliant at h ⊢
  rcases h with ⟨hDirection,hNotice,hStationNotice,hRespondentNotice,
    hStationRecipient,hRespondentRecipient,hStationServed,hRespondentServed,
    hManner,hAttached,hNotDisclosed,hAnnexure,hPositive⟩
  refine ⟨hDirection,hNotice,hStationNotice,hRespondentNotice,
    hStationRecipient,hRespondentRecipient,hStationServed,hRespondentServed,
    hManner,hAttached,hNotDisclosed,hAnnexure,?_⟩
  unfold DVASection4A8ServiceEventIdentitiesPositive at hPositive ⊢
  exact ⟨hPositive.1,hPositive.1⟩

end DomesticViolenceAct
