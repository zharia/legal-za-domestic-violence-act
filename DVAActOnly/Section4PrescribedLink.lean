import DVAActOnly.Definitions
import DVAActOnly.Section4Applications
import DVAActOnly.ClerkConsumers
import DVAActOnly.Section4CaptureLifecycle

namespace DomesticViolenceAct

/-!
# Section 1 prescribed-use joins for DVA s 4

The s 4(1)(a) application form/manner, s 4(2) clerk-information manner and
s 4(7)(a) prescribed-information capture are joined to the actual application,
information event and captured-document identities. Prescribed forms and
information contents remain opaque.
-/

/-! ## Section 4(1)(a) — application form and manner -/

structure DVASection4ApplicationPrescribedLinkFacts where
  lodgementLink : DVASection4ApplicationLodgementDefinitionLinkFacts
  formEvidence : DVASection1PrescribedUseEvidence
  mannerEvidence : DVASection1PrescribedUseEvidence

def DVASection4ApplicationPrescribedLinked
    (f : DVASection4ApplicationPrescribedLinkFacts) : Prop :=
  DVASection4ApplicationLodgementDefinitionLinked f.lodgementLink ∧
  f.lodgementLink.applicationFacts.applicationIdentity =
    f.lodgementLink.applicationIdentity ∧
  DVASection1PrescribedUseEvidenceQualifies
    f.formEvidence .section4ApplicationForm
    f.lodgementLink.applicationIdentity f.lodgementLink.applicationIdentity ∧
  DVASection1PrescribedUseEvidenceQualifies
    f.mannerEvidence .section4ApplicationManner
    f.lodgementLink.applicationIdentity f.lodgementLink.applicationIdentity

theorem dva_s4_1_a_application_requires_section1_prescribed_form_and_manner
    (f : DVASection4ApplicationPrescribedLinkFacts)
    (h : DVASection4ApplicationPrescribedLinked f) :
    DVASection1PrescribedQualifies f.formEvidence.prescribedMatter ∧
      DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h with ⟨_, _, hForm, hManner⟩
  exact ⟨hForm.2.2.2.2, hManner.2.2.2.2⟩

theorem dva_s4_1_a_application_rejects_wrong_form_use_site
    (f : DVASection4ApplicationPrescribedLinkFacts)
    (hWrong : f.formEvidence.useSite ≠ .section4ApplicationForm) :
    ¬ DVASection4ApplicationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, hForm, _⟩
  exact hWrong hForm.1

theorem dva_s4_1_a_application_rejects_wrong_manner_use_site
    (f : DVASection4ApplicationPrescribedLinkFacts)
    (hWrong : f.mannerEvidence.useSite ≠ .section4ApplicationManner) :
    ¬ DVASection4ApplicationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, hManner⟩
  exact hWrong hManner.1

theorem dva_s4_1_a_application_rejects_wrong_form_event
    (f : DVASection4ApplicationPrescribedLinkFacts)
    (hWrong : f.formEvidence.eventIdentity ≠
      f.lodgementLink.applicationIdentity) :
    ¬ DVASection4ApplicationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, hForm, _⟩
  exact hWrong hForm.2.1

theorem dva_s4_1_a_application_rejects_wrong_manner_matter
    (f : DVASection4ApplicationPrescribedLinkFacts)
    (hWrong : f.mannerEvidence.matterIdentity ≠
      f.lodgementLink.applicationIdentity) :
    ¬ DVASection4ApplicationPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, _, hManner⟩
  exact hWrong hManner.2.2.1

/-! ## Section 4(2) — clerk information in prescribed manner -/

structure DVASection4ClerkInformationPrescribedLinkFacts where
  informationFacts : DVASection4ClerkInformationFacts
  mannerEvidence : DVASection1PrescribedUseEvidence

/-- The s 4(2) information-event token is a positive correlation identity
when the unrepresented-recipient trigger occurs. Zero remains the default
sentinel and is allowed when the prescribed-use trigger is absent. -/
def DVASection4ClerkInformationEventIdentityPositive
    (f : DVASection4ClerkInformationFacts) : Prop :=
  f.recipientNotRepresentedByLegalRepresentative →
    0 < f.informationEventIdentity

def DVASection4ClerkInformationPrescribedLinked
    (f : DVASection4ClerkInformationPrescribedLinkFacts) : Prop :=
  DVASection4ClerkInformationDutySatisfied f.informationFacts ∧
  (f.informationFacts.recipientNotRepresentedByLegalRepresentative →
    DVASection1PrescribedUseEvidenceQualifies
      f.mannerEvidence .section4ClerkInformationManner
      f.informationFacts.informationEventIdentity
      f.informationFacts.informationEventIdentity) ∧
  DVASection4ClerkInformationEventIdentityPositive f.informationFacts

theorem dva_s4_2_clerk_information_event_identity_is_positive_when_unrepresented
    (f : DVASection4ClerkInformationPrescribedLinkFacts)
    (h : DVASection4ClerkInformationPrescribedLinked f)
    (hUnrepresented : f.informationFacts.recipientNotRepresentedByLegalRepresentative) :
    0 < f.informationFacts.informationEventIdentity := by
  have hPositive :
      f.informationFacts.recipientNotRepresentedByLegalRepresentative →
        0 < f.informationFacts.informationEventIdentity := h.2.2
  exact hPositive hUnrepresented

theorem dva_s4_2_clerk_information_rejects_zero_triggered_event_identity
    (f : DVASection4ClerkInformationPrescribedLinkFacts)
    (hUnrepresented : f.informationFacts.recipientNotRepresentedByLegalRepresentative)
    (hZero : f.informationFacts.informationEventIdentity = 0) :
    ¬ DVASection4ClerkInformationPrescribedLinked f := by
  intro h
  have hPositive :=
    dva_s4_2_clerk_information_event_identity_is_positive_when_unrepresented
      f h hUnrepresented
  rw [hZero] at hPositive
  exact Nat.lt_irrefl 0 hPositive

theorem dva_s4_2_clerk_information_requires_section1_prescribed_manner
    (f : DVASection4ClerkInformationPrescribedLinkFacts)
    (h : DVASection4ClerkInformationPrescribedLinked f)
    (hUnrepresented :
      f.informationFacts.recipientNotRepresentedByLegalRepresentative) :
    DVASection1PrescribedQualifies f.mannerEvidence.prescribedMatter := by
  rcases h.2.1 hUnrepresented with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s4_2_clerk_information_rejects_wrong_use_site
    (f : DVASection4ClerkInformationPrescribedLinkFacts)
    (hUnrepresented :
      f.informationFacts.recipientNotRepresentedByLegalRepresentative)
    (hWrong : f.mannerEvidence.useSite ≠ .section4ClerkInformationManner) :
    ¬ DVASection4ClerkInformationPrescribedLinked f := by
  intro h
  exact hWrong (h.2.1 hUnrepresented).1

theorem dva_s4_2_clerk_information_rejects_wrong_event
    (f : DVASection4ClerkInformationPrescribedLinkFacts)
    (hUnrepresented :
      f.informationFacts.recipientNotRepresentedByLegalRepresentative)
    (hWrong : f.mannerEvidence.eventIdentity ≠
      f.informationFacts.informationEventIdentity) :
    ¬ DVASection4ClerkInformationPrescribedLinked f := by
  intro h
  exact hWrong (h.2.1 hUnrepresented).2.1

theorem dva_s4_2_clerk_information_rejects_wrong_matter
    (f : DVASection4ClerkInformationPrescribedLinkFacts)
    (hUnrepresented :
      f.informationFacts.recipientNotRepresentedByLegalRepresentative)
    (hWrong : f.mannerEvidence.matterIdentity ≠
      f.informationFacts.informationEventIdentity) :
    ¬ DVASection4ClerkInformationPrescribedLinked f := by
  intro h
  exact hWrong (h.2.1 hUnrepresented).2.2.1

theorem dva_s4_2_represented_recipient_does_not_require_prescribed_manner_evidence
    (f : DVASection4ClerkInformationPrescribedLinkFacts)
    (hBase : DVASection4ClerkInformationDutySatisfied f.informationFacts)
    (hRepresented :
      ¬ f.informationFacts.recipientNotRepresentedByLegalRepresentative) :
    DVASection4ClerkInformationPrescribedLinked f := by
  exact ⟨hBase,
    fun hUnrepresented => False.elim (hRepresented hUnrepresented),
    fun hUnrepresented => False.elim (hRepresented hUnrepresented)⟩

/-! ## Section 4(7)(a) — other prescribed information capture -/

structure DVASection4OtherPrescribedInformationLinkFacts where
  captureLifecycle : DVASection4CaptureLifecycleFacts
  prescribedInformationEvidence : List DVASection1PrescribedUseEvidence

def DVASection4OtherPrescribedInformationLinked
    (f : DVASection4OtherPrescribedInformationLinkFacts) : Prop :=
  DVASection4CaptureLifecycleCompliant f.captureLifecycle ∧
  f.prescribedInformationEvidence.map (fun e => e.useSite) =
    List.replicate f.captureLifecycle.otherPrescribedInformationIdentities.length
      .section4OtherPrescribedInformation ∧
  f.prescribedInformationEvidence.map (fun e => e.eventIdentity) =
    f.captureLifecycle.otherPrescribedInformationIdentities ∧
  f.prescribedInformationEvidence.map (fun e => e.matterIdentity) =
    f.captureLifecycle.otherPrescribedInformationIdentities ∧
  f.prescribedInformationEvidence.map
      (fun e => e.prescribedMatter.matterIdentity) =
    f.captureLifecycle.otherPrescribedInformationIdentities ∧
  (∀ evidence ∈ f.prescribedInformationEvidence,
    DVASection1PrescribedQualifies evidence.prescribedMatter)

theorem dva_s4_7_a_other_prescribed_information_requires_section1_definition
    (f : DVASection4OtherPrescribedInformationLinkFacts)
    (h : DVASection4OtherPrescribedInformationLinked f) :
    ∀ evidence ∈ f.prescribedInformationEvidence,
      DVASection1PrescribedQualifies evidence.prescribedMatter := by
  exact h.2.2.2.2.2

theorem dva_s4_7_a_rejects_wrong_prescribed_information_use_site_list
    (f : DVASection4OtherPrescribedInformationLinkFacts)
    (hWrong : f.prescribedInformationEvidence.map (fun e => e.useSite) ≠
      List.replicate f.captureLifecycle.otherPrescribedInformationIdentities.length
        .section4OtherPrescribedInformation) :
    ¬ DVASection4OtherPrescribedInformationLinked f := by
  intro h
  exact hWrong h.2.1

theorem dva_s4_7_a_rejects_wrong_prescribed_information_event_list
    (f : DVASection4OtherPrescribedInformationLinkFacts)
    (hWrong : f.prescribedInformationEvidence.map
      (fun e => e.eventIdentity) ≠
        f.captureLifecycle.otherPrescribedInformationIdentities) :
    ¬ DVASection4OtherPrescribedInformationLinked f := by
  intro h
  exact hWrong h.2.2.1

theorem dva_s4_7_a_rejects_wrong_prescribed_information_matter_list
    (f : DVASection4OtherPrescribedInformationLinkFacts)
    (hWrong : f.prescribedInformationEvidence.map
      (fun e => e.matterIdentity) ≠
        f.captureLifecycle.otherPrescribedInformationIdentities) :
    ¬ DVASection4OtherPrescribedInformationLinked f := by
  intro h
  exact hWrong h.2.2.2.1

theorem dva_s4_7_a_no_other_prescribed_information_requires_no_evidence
    (f : DVASection4OtherPrescribedInformationLinkFacts)
    (hBase : DVASection4CaptureLifecycleCompliant f.captureLifecycle)
    (hNone : f.captureLifecycle.otherPrescribedInformationIdentities = [])
    (hNoEvidence : f.prescribedInformationEvidence = []) :
    DVASection4OtherPrescribedInformationLinked f := by
  simp [DVASection4OtherPrescribedInformationLinked, hBase,
    hNone, hNoEvidence]

end DomesticViolenceAct
