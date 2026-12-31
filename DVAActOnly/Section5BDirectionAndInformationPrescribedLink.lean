import DVAActOnly.Section5BEndToEndLink
import DVAActOnly.Section5BDirectedParticulars
import DVAActOnly.Section5BPrescribedDefinitionLink

namespace DomesticViolenceAct

/-!
# Current s 5B(1)(b) direction form and information furnishing joins

The wrapper composes the actual direction-service, provider response,
directed-particulars and respondent-notification records. It binds the
direction-form evidence to the issued direction identity and the information
furnishing manner/affidavit-form evidence to the same particulars record
furnished to the court and later conveyed to the respondent.
-/

structure DVASection5BDirectionAndInformationPrescribedLinkFacts where
  endToEndFacts : DVASection5BEndToEndFacts
  particularsFacts : DVASection5BDirectedParticularsFacts
  directionFormEvidence : DVASection5BPrescribedUseEvidence
  informationMannerEvidence : DVASection5BPrescribedUseEvidence
  informationAffidavitEvidence : DVASection5BPrescribedUseEvidence

def DVASection5BDirectionAndInformationPrescribedLinked
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts) : Prop :=
  DVASection5BEndToEndCompliant f.endToEndFacts ∧
  DVASection5BDirectedParticularsQualify f.particularsFacts ∧
  f.particularsFacts.directionIdentity =
    f.endToEndFacts.serviceFacts.directionIdentity ∧
  f.particularsFacts.informationIdentity =
    f.endToEndFacts.responseFacts.informationIdentity ∧
  f.particularsFacts.directionGateway.directedProviderFacts.providerIdentity =
    f.endToEndFacts.serviceFacts.providerFacts.providerIdentity ∧
  f.particularsFacts.directionGateway.communicationFacts.communicationIdentity =
    f.endToEndFacts.removalOrderFacts.orderedCommunicationIdentity ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.directionFormEvidence .directionForm
    f.endToEndFacts.serviceFacts.directionIdentity
    f.endToEndFacts.serviceFacts.directionIdentity ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.informationMannerEvidence .informationFurnishingManner
    f.endToEndFacts.responseFacts.informationIdentity
    f.endToEndFacts.responseFacts.informationIdentity ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.informationAffidavitEvidence .informationAffidavitForm
    f.endToEndFacts.responseFacts.informationIdentity
    f.endToEndFacts.responseFacts.informationIdentity

theorem dva_s5b1b_direction_requires_section1_prescribed_form
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (h : DVASection5BDirectionAndInformationPrescribedLinked f) :
    DVASection1PrescribedQualifies
      f.directionFormEvidence.prescribedMatter := by
  rcases h with ⟨_, _, _, _, _, _, hEvidence, _, _⟩
  rcases hEvidence with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s5b1b_information_requires_section1_prescribed_manner_and_affidavit_form
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (h : DVASection5BDirectionAndInformationPrescribedLinked f) :
    DVASection1PrescribedQualifies
      f.informationMannerEvidence.prescribedMatter ∧
    DVASection1PrescribedQualifies
      f.informationAffidavitEvidence.prescribedMatter := by
  rcases h with ⟨_, _, _, _, _, _, _, hManner, hAffidavit⟩
  rcases hManner with ⟨_, _, _, _, hMannerPrescribed⟩
  rcases hAffidavit with ⟨_, _, _, _, hAffidavitPrescribed⟩
  exact ⟨hMannerPrescribed, hAffidavitPrescribed⟩

theorem dva_s5b1b_direction_rejects_wrong_direction_form_event
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.directionFormEvidence.eventIdentity ≠
        f.endToEndFacts.serviceFacts.directionIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, hEvidence, _, _⟩
  rcases hEvidence with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b1b_direction_rejects_wrong_direction_form_matter
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.directionFormEvidence.matterIdentity ≠
        f.endToEndFacts.serviceFacts.directionIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, hEvidence, _, _⟩
  rcases hEvidence with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s5b1b_information_rejects_wrong_furnishing_event
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.informationMannerEvidence.eventIdentity ≠
        f.endToEndFacts.responseFacts.informationIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, hEvidence, _⟩
  rcases hEvidence with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b1b_information_rejects_wrong_furnishing_matter
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.informationMannerEvidence.matterIdentity ≠
        f.endToEndFacts.responseFacts.informationIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, hEvidence, _⟩
  rcases hEvidence with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s5b1b_information_rejects_wrong_affidavit_event
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.informationAffidavitEvidence.eventIdentity ≠
        f.endToEndFacts.responseFacts.informationIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, hEvidence⟩
  rcases hEvidence with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b1b_information_rejects_wrong_affidavit_matter
    (f : DVASection5BDirectionAndInformationPrescribedLinkFacts)
    (hWrong :
      f.informationAffidavitEvidence.matterIdentity ≠
        f.endToEndFacts.responseFacts.informationIdentity) :
    ¬ DVASection5BDirectionAndInformationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, _, _, _, _, _, hEvidence⟩
  rcases hEvidence with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

end DomesticViolenceAct
