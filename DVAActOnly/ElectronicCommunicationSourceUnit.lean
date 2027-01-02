import DVAActOnly.ElectronicCommunication

namespace DomesticViolenceAct

/-!
# Section 1 “electronic communication” definition source-unit mapping

Canonical parent: DVA:s1-def:L281:electronic-communication.
The definition is one unnumbered source unit. The model inventory retains
the enacted “in any form” and “includes without limitation” open-texture
language: the enumerated representations are not a closed exhaustive set.
-/

inductive DVASection1ElectronicCommunicationSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

def dvaSection1ElectronicCommunicationSourceUnits :
    List DVASection1ElectronicCommunicationSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1ElectronicCommunicationSourceUnitForms :
    List DVASection1ElectronicRepresentationKind :=
  dvaSection1ElectronicRepresentationExamples

def dvaSection1ElectronicCommunicationFormsForSourceUnit :
    DVASection1ElectronicCommunicationSourceUnit →
      List DVASection1ElectronicRepresentationKind
  | .unnumberedDefinition => dvaSection1ElectronicCommunicationSourceUnitForms

def dvaSection1ElectronicCommunicationSourceUnitId :
    DVASection1ElectronicCommunicationSourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L281:electronic-communication"

def dvaSection1ElectronicCommunicationSourceUnitIds : List String :=
  dvaSection1ElectronicCommunicationSourceUnits.map
    dvaSection1ElectronicCommunicationSourceUnitId

theorem dva_s1_electronic_communication_source_unit_inventory_has_one_entry :
    dvaSection1ElectronicCommunicationSourceUnits.length = 1 := by
  decide

theorem dva_s1_electronic_communication_parent_maps_to_exact_form_inventory :
    dvaSection1ElectronicCommunicationSourceUnitForms =
      dvaSection1ElectronicCommunicationSourceUnits.flatMap
        dvaSection1ElectronicCommunicationFormsForSourceUnit := by
  rfl

theorem dva_s1_electronic_communication_parent_has_thirteen_inventory_forms :
    dvaSection1ElectronicCommunicationSourceUnitForms.length = 13 := by
  exact dva_s1_electronic_communication_has_thirteen_explicit_or_open_forms

theorem dva_s1_electronic_communication_source_unit_preserves_information_and_identity
    (facts : DVASection1ElectronicCommunicationFacts)
    (qualifies : DVASection1ElectronicCommunicationQualifies facts) :
    facts.representsInformation ∧
      facts.disclosureFacts.communicationIdentity = facts.communicationIdentity :=
  ⟨dva_s1_electronic_communication_requires_information_representation facts qualifies,
   dva_s1_electronic_communication_requires_same_disclosed_communication facts qualifies⟩

end DomesticViolenceAct
