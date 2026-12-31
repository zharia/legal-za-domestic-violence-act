import DVAActOnly.Section5BProviderRegisterAndCosts
import DVAActOnly.Section5BPrescribedDefinitionLink

namespace DomesticViolenceAct

/-!
# Current s 5B(8)(c)–(d) provider-register prescribed manner joins

The provider's change notification and the Director-General's provision of
the list/amendments are distinct statutory events with separate operational
identities. Each prescribed-manner evidence record is bound to its event.
-/

structure DVASection5BProviderRegisterChangePrescribedLinkFacts where
  changeFacts : DVASection5BProviderRegisterChangeFacts
  prescribedMannerEvidence : DVASection5BPrescribedUseEvidence

def DVASection5BProviderRegisterChangePrescribedLinked
    (f : DVASection5BProviderRegisterChangePrescribedLinkFacts) : Prop :=
  DVASection5BProviderRegisterChangeDutySatisfied f.changeFacts ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.prescribedMannerEvidence .providerListChangeNotificationManner
    f.changeFacts.changeNotificationIdentity
    f.changeFacts.changeNotificationIdentity

theorem dva_s5b8c_provider_register_change_requires_section1_prescribed_manner
    (f : DVASection5BProviderRegisterChangePrescribedLinkFacts)
    (h : DVASection5BProviderRegisterChangePrescribedLinked f) :
    DVASection1PrescribedQualifies
      f.prescribedMannerEvidence.prescribedMatter := by
  rcases h with ⟨_, hEvidence⟩
  rcases hEvidence with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s5b8c_provider_register_change_rejects_wrong_event
    (f : DVASection5BProviderRegisterChangePrescribedLinkFacts)
    (hWrong :
      f.prescribedMannerEvidence.eventIdentity ≠
        f.changeFacts.changeNotificationIdentity) :
    ¬ DVASection5BProviderRegisterChangePrescribedLinked f := by
  intro h
  rcases h with ⟨_, hEvidence⟩
  rcases hEvidence with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b8c_provider_register_change_rejects_wrong_matter
    (f : DVASection5BProviderRegisterChangePrescribedLinkFacts)
    (hWrong :
      f.prescribedMannerEvidence.matterIdentity ≠
        f.changeFacts.changeNotificationIdentity) :
    ¬ DVASection5BProviderRegisterChangePrescribedLinked f := by
  intro h
  rcases h with ⟨_, hEvidence⟩
  rcases hEvidence with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

structure DVASection5BProviderRegisterAvailabilityPrescribedLinkFacts where
  availabilityFacts : DVASection5BProviderRegisterAvailabilityFacts
  prescribedMannerEvidence : DVASection5BPrescribedUseEvidence

def DVASection5BProviderRegisterAvailabilityPrescribedLinked
    (f : DVASection5BProviderRegisterAvailabilityPrescribedLinkFacts) : Prop :=
  DVASection5BProviderRegisterAvailabilityDutySatisfied f.availabilityFacts ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.prescribedMannerEvidence .providerListProvisionManner
    f.availabilityFacts.listProvisionIdentity
    f.availabilityFacts.listProvisionIdentity

theorem dva_s5b8d_provider_register_availability_requires_section1_prescribed_manner
    (f : DVASection5BProviderRegisterAvailabilityPrescribedLinkFacts)
    (h : DVASection5BProviderRegisterAvailabilityPrescribedLinked f) :
    DVASection1PrescribedQualifies
      f.prescribedMannerEvidence.prescribedMatter := by
  rcases h with ⟨_, hEvidence⟩
  rcases hEvidence with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s5b8d_provider_register_availability_rejects_wrong_event
    (f : DVASection5BProviderRegisterAvailabilityPrescribedLinkFacts)
    (hWrong :
      f.prescribedMannerEvidence.eventIdentity ≠
        f.availabilityFacts.listProvisionIdentity) :
    ¬ DVASection5BProviderRegisterAvailabilityPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hEvidence⟩
  rcases hEvidence with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b8d_provider_register_availability_rejects_wrong_matter
    (f : DVASection5BProviderRegisterAvailabilityPrescribedLinkFacts)
    (hWrong :
      f.prescribedMannerEvidence.matterIdentity ≠
        f.availabilityFacts.listProvisionIdentity) :
    ¬ DVASection5BProviderRegisterAvailabilityPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hEvidence⟩
  rcases hEvidence with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

end DomesticViolenceAct
