import DVAActOnly.Section5BProviderDuties
import DVAActOnly.Section5BDirectedParticulars
import DVAActOnly.Section5BPrescribedDefinitionLink

namespace DomesticViolenceAct

/-!
# Current s 5B(1)(b) direction form and information furnishing joins

The wrapper composes the actual direction-service, provider-response and
directed-particulars records. It binds direction-form evidence to the issued
direction identity, and information-furnishing manner/affidavit-form evidence
to the same identified information record and communication furnished in
response. It does not require the later respondent-notification event.
-/

structure DVASection5BDirectionAndInformationPrescribedLinkFacts where
  serviceFacts : DVASection5BDirectionServiceFacts
  responseFacts : DVASection5BResponseFacts
  responseDirectionIdentity : Nat
  responseProviderIdentity : Nat
  particularsFacts : DVASection5BDirectedParticularsFacts
  directionFormEvidence : DVASection5BPrescribedUseEvidence
  informationMannerEvidence : DVASection5BPrescribedUseEvidence
  informationAffidavitEvidence : DVASection5BPrescribedUseEvidence

def DVASection5BDirectionAndInformationPrescribedLinked
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts) : Prop :=
  DVASection5BDirectionServiceCompliant f.serviceFacts ∧
  f.responseFacts.directionServedOnProvider ∧
  f.responseDirectionIdentity = f.serviceFacts.directionIdentity ∧
  f.responseProviderIdentity = f.serviceFacts.providerFacts.providerIdentity ∧
  DVASection5BResponseDeadlineSatisfied f.responseFacts ∧
  DVASection5BDirectedParticularsQualify f.particularsFacts ∧
  f.particularsFacts.directionIdentity = f.serviceFacts.directionIdentity ∧
  f.particularsFacts.informationIdentity = f.responseFacts.informationIdentity ∧
  f.particularsFacts.directionGateway.directedProviderFacts.providerIdentity =
    f.serviceFacts.providerFacts.providerIdentity ∧
  f.particularsFacts.directionGateway.communicationFacts.communicationIdentity =
    f.responseFacts.communicationIdentity ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.directionFormEvidence .directionForm
    f.serviceFacts.directionIdentity
    f.serviceFacts.directionIdentity ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.informationMannerEvidence .informationFurnishingManner
    f.responseFacts.informationIdentity
    f.responseFacts.informationIdentity ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.informationAffidavitEvidence .informationAffidavitForm
    f.responseFacts.informationIdentity
    f.responseFacts.informationIdentity

theorem dva_s5b1b_direction_requires_section1_prescribed_form
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (h : DVASection5BDirectionAndInformationPrescribedLinked f) :
    DVASection1PrescribedQualifies
      f.directionFormEvidence.prescribedMatter := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hEvidence, _, _⟩
  rcases hEvidence with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s5b1b_information_requires_section1_prescribed_manner_and_affidavit_form
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (h : DVASection5BDirectionAndInformationPrescribedLinked f) :
    DVASection1PrescribedQualifies
      f.informationMannerEvidence.prescribedMatter ∧
    DVASection1PrescribedQualifies
      f.informationAffidavitEvidence.prescribedMatter := by
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hManner, hAffidavit⟩
  rcases hManner with ⟨_, _, _, _, hMannerPrescribed⟩
  rcases hAffidavit with ⟨_, _, _, _, hAffidavitPrescribed⟩
  exact ⟨hMannerPrescribed, hAffidavitPrescribed⟩

theorem dva_s5b1b_direction_rejects_wrong_direction_form_event
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.directionFormEvidence.eventIdentity ≠ f.serviceFacts.directionIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hEvidence, _, _⟩
  rcases hEvidence with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b1b_direction_rejects_wrong_direction_form_matter
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.directionFormEvidence.matterIdentity ≠ f.serviceFacts.directionIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, hEvidence, _, _⟩
  rcases hEvidence with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s5b1b_information_rejects_wrong_furnishing_event
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.informationMannerEvidence.eventIdentity ≠ f.responseFacts.informationIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hEvidence, _⟩
  rcases hEvidence with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b1b_information_rejects_wrong_furnishing_matter
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.informationMannerEvidence.matterIdentity ≠ f.responseFacts.informationIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, hEvidence, _⟩
  rcases hEvidence with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s5b1b_information_rejects_wrong_affidavit_event
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.informationAffidavitEvidence.eventIdentity ≠ f.responseFacts.informationIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hEvidence⟩
  rcases hEvidence with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b1b_information_rejects_wrong_affidavit_matter
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.informationAffidavitEvidence.matterIdentity ≠ f.responseFacts.informationIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, _, _, _, _, hEvidence⟩
  rcases hEvidence with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

end DomesticViolenceAct
