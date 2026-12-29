import DVAActOnly.Section5BHostDisclosureConsumers
import DVAActOnly.Section5BDirectedParticulars

namespace DomesticViolenceAct

/-!
# DVA section 5B(1)(b)(v) particulars-to-evidence composition

The host/disclosure consumer module independently checks typed clues against a
DVA direction gateway. This composition prevents those typed clues from being
detached from the actual six-category particulars record: it binds the
consumer's gateway to the particulars gateway and its textual clue sequence
to the particulars' s 5B(1)(b)(v) clue sequence.
-/

structure DVASection5BDirectedParticularsHostDisclosureCompositionFacts where
  particulars : DVASection5BDirectedParticularsFacts
  hostDisclosure : DVASection5BHostDisclosureParticularsLinkFacts

def DVASection5BDirectedParticularsHostDisclosureComposed
    (f : DVASection5BDirectedParticularsHostDisclosureCompositionFacts) : Prop :=
  DVASection5BDirectedParticularsQualify f.particulars ∧
  DVASection5BHostDisclosureParticularsLinked f.hostDisclosure ∧
  f.hostDisclosure.directionGateway = f.particulars.directionGateway ∧
  f.hostDisclosure.textualClues =
    f.particulars.hostingOrDisclosureProviderClues

theorem dva_s5b1b5_typed_clues_are_the_particulars_actually_requested
    (f : DVASection5BDirectedParticularsHostDisclosureCompositionFacts)
    (h : DVASection5BDirectedParticularsHostDisclosureComposed f) :
    f.hostDisclosure.textualClues =
      f.particulars.hostingOrDisclosureProviderClues :=
  h.2.2.2

theorem dva_s5b1b5_typed_clues_use_the_particulars_direction_gateway
    (f : DVASection5BDirectedParticularsHostDisclosureCompositionFacts)
    (h : DVASection5BDirectedParticularsHostDisclosureComposed f) :
    f.hostDisclosure.directionGateway = f.particulars.directionGateway :=
  h.2.2.1

theorem dva_s5b1b5_composed_typed_clue_binds_to_requested_communication
    (f : DVASection5BDirectedParticularsHostDisclosureCompositionFacts)
    (h : DVASection5BDirectedParticularsHostDisclosureComposed f)
    (clue : DVASection5BTypedHostingOrDisclosureProviderClue)
    (hClue : clue ∈ f.hostDisclosure.typedClues) :
    clue.communicationIdentity =
      f.particulars.directionGateway.communicationFacts.communicationIdentity := by
  have hSameGateway := h.2.2.1
  have hClueIdentity :=
    dva_s5b1b5_host_disclosure_clues_bind_same_communication
      f.hostDisclosure h.2.1 clue hClue
  simpa [hSameGateway] using hClueIdentity


/-- Negative boundary: a host/disclosure consumer using a different
direction gateway cannot satisfy the composition. -/
theorem dva_s5b1b5_composition_rejects_mismatched_direction_gateway
    (f : DVASection5BDirectedParticularsHostDisclosureCompositionFacts)
    (hMismatch :
      f.hostDisclosure.directionGateway ≠ f.particulars.directionGateway) :
    ¬ DVASection5BDirectedParticularsHostDisclosureComposed f := by
  intro hComposed
  exact hMismatch hComposed.2.2.1

/-- Negative boundary: a typed consumer for a different textual clue sequence
cannot satisfy the actual s 5B(1)(b)(v) particulars record. -/
theorem dva_s5b1b5_composition_rejects_detached_clue_sequence
    (f : DVASection5BDirectedParticularsHostDisclosureCompositionFacts)
    (hMismatch :
      f.hostDisclosure.textualClues ≠
        f.particulars.hostingOrDisclosureProviderClues) :
    ¬ DVASection5BDirectedParticularsHostDisclosureComposed f := by
  intro hComposed
  exact hMismatch hComposed.2.2.2

end DomesticViolenceAct
