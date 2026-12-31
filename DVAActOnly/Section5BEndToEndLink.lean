import DVAActOnly.Section5BProviderDuties
import DVAActOnly.Section5BRemovalOrderPrescribedLink

namespace DomesticViolenceAct

/-!
# DVA section 5B end-to-end provider continuity

This composition joins lawful direction service, the provider response
deadline, a qualifying removal/disabling-order target, and respondent
notification. It binds the same provider, direction and furnished-information
record throughout. No provider-list content, prescribed forms or external
procedure is imported.
-/

structure DVASection5BEndToEndFacts where
  serviceFacts : DVASection5BDirectionServiceFacts
  responseFacts : DVASection5BResponseFacts
  responseDirectionIdentity : Nat
  responseProviderIdentity : Nat
  protectionOrderIdentity : Nat
  removalOrderPrescribedFacts : DVASection5BRemovalOrderPrescribedLinkFacts
  notificationFacts : DVASection5BRespondentNotificationFacts

def DVASection5BEndToEndCompliant
    (f : DVASection5BEndToEndFacts) : Prop :=
  DVASection5BDirectionServiceCompliant f.serviceFacts ∧
  f.responseFacts.directionServedOnProvider ∧
  f.responseDirectionIdentity = f.serviceFacts.directionIdentity ∧
  f.responseProviderIdentity = f.serviceFacts.providerFacts.providerIdentity ∧
  DVASection5BResponseDeadlineSatisfied f.responseFacts ∧
  DVASection5BRemovalOrderPrescribedLinked f.removalOrderPrescribedFacts ∧
  f.removalOrderPrescribedFacts.targetFacts.protectionOrderIdentity = f.protectionOrderIdentity ∧
  f.removalOrderPrescribedFacts.targetFacts.orderedProviderIdentity =
    f.serviceFacts.providerFacts.providerIdentity ∧
  DVASection5BRespondentNotificationDutySatisfied f.notificationFacts ∧
  f.notificationFacts.informationProviderIdentity =
    f.serviceFacts.providerFacts.providerIdentity ∧
  f.responseFacts.informationIdentity =
    f.notificationFacts.informationFurnishedIdentity ∧
  f.notificationFacts.directionIdentity =
    f.serviceFacts.directionIdentity ∧
  f.responseFacts.communicationIdentity =
    f.removalOrderPrescribedFacts.targetFacts.orderedCommunicationIdentity


theorem dva_s5b_end_to_end_requires_same_protection_order_identity
    (f : DVASection5BEndToEndFacts)
    (h : DVASection5BEndToEndCompliant f) :
    f.removalOrderPrescribedFacts.targetFacts.protectionOrderIdentity =
      f.protectionOrderIdentity := by
  rcases h with ⟨_,_,_,_,_,_,hSameProtectionOrder,_,_,_,_,_⟩
  exact hSameProtectionOrder


theorem dva_s5b_end_to_end_requires_same_qualified_removal_order_court
    (f : DVASection5BEndToEndFacts)
    (h : DVASection5BEndToEndCompliant f) :
    DVASection1CourtQualifies
        f.removalOrderPrescribedFacts.targetFacts.protectionOrderCourtFacts ∧
      f.removalOrderPrescribedFacts.targetFacts.removalOrderCourtIdentity =
        f.removalOrderPrescribedFacts.targetFacts.protectionOrderCourtFacts.courtIdentity :=
  dva_s5b6_order_target_requires_qualified_protection_order_court
    f.removalOrderPrescribedFacts.targetFacts h.2.2.2.2.2.1.1

theorem dva_s5b_end_to_end_requires_prescribed_removal_order_form_and_manner
    (f : DVASection5BEndToEndFacts)
    (h : DVASection5BEndToEndCompliant f) :
    DVASection1PrescribedQualifies
      f.removalOrderPrescribedFacts.removalOrderFormEvidence.prescribedMatter ∧
    DVASection1PrescribedQualifies
      f.removalOrderPrescribedFacts.removalOrderMannerEvidence.prescribedMatter :=
  ⟨dva_s5b6a_removal_order_requires_section1_prescribed_form
      f.removalOrderPrescribedFacts h.2.2.2.2.2.1,
   dva_s5b6a_removal_order_requires_section1_prescribed_manner
      f.removalOrderPrescribedFacts h.2.2.2.2.2.1⟩

theorem dva_s5b_end_to_end_binds_same_provider_across_service_response_order_and_notice
    (f : DVASection5BEndToEndFacts)
    (h : DVASection5BEndToEndCompliant f) :
    f.responseProviderIdentity =
        f.serviceFacts.providerFacts.providerIdentity ∧
      f.removalOrderPrescribedFacts.targetFacts.orderedProviderIdentity =
        f.serviceFacts.providerFacts.providerIdentity ∧
      f.notificationFacts.informationProviderIdentity =
        f.serviceFacts.providerFacts.providerIdentity := by
  rcases h with ⟨_,_,_,hResponseProvider,_,_,_,hRemovalProvider,
    _,hNotificationProvider,_,_,_⟩
  exact ⟨hResponseProvider, hRemovalProvider, hNotificationProvider⟩

theorem dva_s5b_end_to_end_binds_same_direction_and_response_deadline
    (f : DVASection5BEndToEndFacts)
    (h : DVASection5BEndToEndCompliant f) :
    f.responseDirectionIdentity = f.serviceFacts.directionIdentity ∧
      DVASection5BResponseDeadlineSatisfied f.responseFacts := by
  rcases h with ⟨_,_,hDirection,_,hDeadline,_,_,_,_,_,_,_,_⟩
  exact ⟨hDirection, hDeadline⟩

theorem dva_s5b_end_to_end_binds_furnished_information_record_to_response_and_notice
    (f : DVASection5BEndToEndFacts)
    (h : DVASection5BEndToEndCompliant f) :
    f.responseFacts.informationIdentity =
      f.notificationFacts.informationFurnishedIdentity := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,hInformation,_,_⟩
  exact hInformation

theorem dva_s5b_end_to_end_binds_notification_to_served_direction
    (f : DVASection5BEndToEndFacts)
    (h : DVASection5BEndToEndCompliant f) :
    f.notificationFacts.directionIdentity = f.serviceFacts.directionIdentity := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,_,hDirection,_⟩
  exact hDirection

theorem dva_s5b_end_to_end_binds_response_to_ordered_communication
    (f : DVASection5BEndToEndFacts)
    (h : DVASection5BEndToEndCompliant f) :
    f.responseFacts.communicationIdentity =
      f.removalOrderPrescribedFacts.targetFacts.orderedCommunicationIdentity := by
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,_,_,hCommunication⟩
  exact hCommunication

theorem dva_s5b_end_to_end_rejects_removal_order_for_different_provider
    (f : DVASection5BEndToEndFacts)
    (hMismatch :
      f.removalOrderPrescribedFacts.targetFacts.orderedProviderIdentity ≠
        f.serviceFacts.providerFacts.providerIdentity) :
    ¬ DVASection5BEndToEndCompliant f := by
  intro h
  rcases h with ⟨_,_,_,_,_,_,_,hRemovalProvider,_,_,_,_,_⟩
  exact hMismatch hRemovalProvider

theorem dva_s5b_end_to_end_rejects_notification_by_different_provider
    (f : DVASection5BEndToEndFacts)
    (hMismatch :
      f.notificationFacts.informationProviderIdentity ≠
        f.serviceFacts.providerFacts.providerIdentity) :
    ¬ DVASection5BEndToEndCompliant f := by
  intro h
  rcases h with ⟨_,_,_,_,_,_,_,_,_,hNotificationProvider,_,_,_⟩
  exact hMismatch hNotificationProvider

theorem dva_s5b_end_to_end_rejects_information_record_mismatch
    (f : DVASection5BEndToEndFacts)
    (hMismatch :
      f.responseFacts.informationIdentity ≠
        f.notificationFacts.informationFurnishedIdentity) :
    ¬ DVASection5BEndToEndCompliant f := by
  intro h
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,hInformation,_,_⟩
  exact hMismatch hInformation

theorem dva_s5b_end_to_end_rejects_notification_for_different_direction
    (f : DVASection5BEndToEndFacts)
    (hMismatch :
      f.notificationFacts.directionIdentity ≠
        f.serviceFacts.directionIdentity) :
    ¬ DVASection5BEndToEndCompliant f := by
  intro h
  rcases h with ⟨_,_,_,_,_,_,_,_,_,_,_,hDirection,_⟩
  exact hMismatch hDirection

end DomesticViolenceAct
