import DVAActOnly.Section5BRemovalOrderLink
import DVAActOnly.Section5BPrescribedDefinitionLink

namespace DomesticViolenceAct

/-!
# Current s 5B(6)(a) prescribed removal-order form and manner

The section 5B(6)(a) removal-order record carries the order identity. This
wrapper requires both prescribed-form and prescribed-manner evidence for
the same issued removal order, binding each evidence event and matter to
that operational order identity. It does not import regulation or form
contents.
-/

structure DVASection5BRemovalOrderPrescribedLinkFacts where
  targetFacts : DVASection5BRemovalOrderTargetFacts
  removalOrderFormEvidence : DVASection5BPrescribedUseEvidence
  removalOrderMannerEvidence : DVASection5BPrescribedUseEvidence

def DVASection5BRemovalOrderPrescribedLinked
    (f : DVASection5BRemovalOrderPrescribedLinkFacts) : Prop :=
  DVASection5BRemovalOrderTargetQualifies f.targetFacts ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.removalOrderFormEvidence .removalOrderForm
    f.targetFacts.removalOrderIdentity
    f.targetFacts.removalOrderIdentity ∧
  DVASection5BPrescribedUseEvidenceQualifies
    f.removalOrderMannerEvidence .removalOrderManner
    f.targetFacts.removalOrderIdentity
    f.targetFacts.removalOrderIdentity

theorem dva_s5b6a_removal_order_requires_section1_prescribed_form
    (f : DVASection5BRemovalOrderPrescribedLinkFacts)
    (h : DVASection5BRemovalOrderPrescribedLinked f) :
    DVASection1PrescribedQualifies
      f.removalOrderFormEvidence.prescribedMatter := by
  rcases h with ⟨_, hForm, _⟩
  rcases hForm with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s5b6a_removal_order_requires_section1_prescribed_manner
    (f : DVASection5BRemovalOrderPrescribedLinkFacts)
    (h : DVASection5BRemovalOrderPrescribedLinked f) :
    DVASection1PrescribedQualifies
      f.removalOrderMannerEvidence.prescribedMatter := by
  rcases h with ⟨_, _, hManner⟩
  rcases hManner with ⟨_, _, _, _, hPrescribed⟩
  exact hPrescribed

theorem dva_s5b6a_removal_order_rejects_wrong_form_event
    (f : DVASection5BRemovalOrderPrescribedLinkFacts)
    (hWrong :
      f.removalOrderFormEvidence.eventIdentity ≠
        f.targetFacts.removalOrderIdentity) :
    ¬ DVASection5BRemovalOrderPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hForm, _⟩
  rcases hForm with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b6a_removal_order_rejects_wrong_form_matter
    (f : DVASection5BRemovalOrderPrescribedLinkFacts)
    (hWrong :
      f.removalOrderFormEvidence.matterIdentity ≠
        f.targetFacts.removalOrderIdentity) :
    ¬ DVASection5BRemovalOrderPrescribedLinked f := by
  intro h
  rcases h with ⟨_, hForm, _⟩
  rcases hForm with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

theorem dva_s5b6a_removal_order_rejects_wrong_manner_event
    (f : DVASection5BRemovalOrderPrescribedLinkFacts)
    (hWrong :
      f.removalOrderMannerEvidence.eventIdentity ≠
        f.targetFacts.removalOrderIdentity) :
    ¬ DVASection5BRemovalOrderPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, hManner⟩
  rcases hManner with ⟨_, hEvent, _, _, _⟩
  exact hWrong hEvent

theorem dva_s5b6a_removal_order_rejects_wrong_manner_matter
    (f : DVASection5BRemovalOrderPrescribedLinkFacts)
    (hWrong :
      f.removalOrderMannerEvidence.matterIdentity ≠
        f.targetFacts.removalOrderIdentity) :
    ¬ DVASection5BRemovalOrderPrescribedLinked f := by
  intro h
  rcases h with ⟨_, _, hManner⟩
  rcases hManner with ⟨_, _, hMatter, _, _⟩
  exact hWrong hMatter

end DomesticViolenceAct
