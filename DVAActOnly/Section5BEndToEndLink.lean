import DVAActOnly.Section5BProviderDuties
import DVAActOnly.Section5BRemovalOrderLink

namespace DomesticViolenceAct

/-!
# DVA section 5B end-to-end provider continuity

This composition joins lawful direction service, the provider response
deadline, a qualifying removal/disabling-order target, and the respondent
notification duty. It binds the same provider throughout and binds the
information identity across the response and notification records. It does
not import provider-list content, prescribed forms or external procedure.
-/

structure DVASection5BEndToEndFacts where
  serviceFacts : DVASection5BDirectionServiceFacts
  responseFacts : DVASection5BResponseFacts
  responseDirectionIdentity : Nat
  responseProviderIdentity : Nat
  responseInformationIdentity : Nat
  removalOrderFacts : DVASection5BRemovalOrderTargetFacts
  notificationFacts : DVASection5BRespondentNotificationFacts
  notificationInformationIdentity : Nat

def DVASection5BEndToEndCompliant
    (f : DVASection5BEndToEndFacts) : Prop :=
  DVASection5BDirectionServiceCompliant f.serviceFacts ∧
  f.responseFacts.directionServedOnProvider ∧
  f.responseDirectionIdentity = f.serviceFacts.directionIdentity ∧
  f.responseProviderIdentity = f.serviceFacts.providerFacts.providerIdentity ∧
  f.responseInformationIdentity = f.notificationInformationIdentity ∧
  DVASection5BResponseDeadlineSatisfied f.responseFacts ∧
  DVASection5BRemovalOrderTargetQualifies f.removalOrderFacts ∧
  f.removalOrderFacts.orderedProviderIdentity =
    f.serviceFacts.providerFacts.providerIdentity ∧
  DVASection5BRespondentNotificationDutySatisfied f.notificationFacts ∧
  f.notificationFacts.informationProviderIdentity =
    f.serviceFacts.providerFacts.providerIdentity

theorem dva_s5b_end_to_end_binds_same_provider_across_service_response_order_and_notice
    (f : DVASection5BEndToEndFacts)
    (h : DVASection5BEndToEndCompliant f) :
    f.responseProviderIdentity =
        f.serviceFacts.providerFacts.providerIdentity ∧
      f.removalOrderFacts.orderedProviderIdentity =
        f.serviceFacts.providerFacts.providerIdentity ∧
      f.notificationFacts.informationProviderIdentity =
        f.serviceFacts.providerFacts.providerIdentity := by
  exact ⟨h.2.2.2.2.1, h.2.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2.2.2.2⟩

theorem dva_s5b_end_to_end_binds_same_direction_and_information
    (f : DVASection5BEndToEndFacts)
    (h : DVASection5BEndToEndCompliant f) :
    f.responseDirectionIdentity = f.serviceFacts.directionIdentity ∧
      f.responseInformationIdentity = f.notificationInformationIdentity ∧
      DVASection5BResponseDeadlineSatisfied f.responseFacts := by
  exact ⟨h.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.1⟩

theorem dva_s5b_end_to_end_rejects_removal_order_for_different_provider
    (f : DVASection5BEndToEndFacts)
    (hMismatch :
      f.removalOrderFacts.orderedProviderIdentity ≠
        f.serviceFacts.providerFacts.providerIdentity) :
    ¬ DVASection5BEndToEndCompliant f := by
  intro h
  exact hMismatch h.2.2.2.2.2.2.2.1

theorem dva_s5b_end_to_end_rejects_notification_by_different_provider
    (f : DVASection5BEndToEndFacts)
    (hMismatch :
      f.notificationFacts.informationProviderIdentity ≠
        f.serviceFacts.providerFacts.providerIdentity) :
    ¬ DVASection5BEndToEndCompliant f := by
  intro h
  exact hMismatch h.2.2.2.2.2.2.2.2.2.2

theorem dva_s5b_end_to_end_rejects_different_information_identity
    (f : DVASection5BEndToEndFacts)
    (hMismatch :
      f.responseInformationIdentity ≠ f.notificationInformationIdentity) :
    ¬ DVASection5BEndToEndCompliant f := by
  intro h
  exact hMismatch h.2.2.2.2.2.1

end DomesticViolenceAct
