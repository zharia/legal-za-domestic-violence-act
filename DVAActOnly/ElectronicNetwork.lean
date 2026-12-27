import DVAActOnly.DomesticViolenceForms

namespace DomesticViolenceAct

/-!
# DVA section 1(1): electronic communications network

The DVA adopts the meaning of "electronic communications network" in
section 1 of the Electronic Communications Act and expressly includes a
computer system. The external definition is an opaque qualification only.
The DVA's express computer-system inclusion is modelled directly; no ECA
content is imported.
-/

inductive DVASection1ElectronicNetworkRoute
  | referencedNetworkDefinition
  | computerSystem
  deriving DecidableEq, Repr

structure DVASection1ElectronicCommunicationsNetworkFacts where
  networkIdentity : Nat
  route : DVASection1ElectronicNetworkRoute
  /-- Opaque cross-reference to the definition expressly named by the DVA. -/
  qualifiesUnderReferencedSection1Definition : Prop := False

def DVASection1ElectronicCommunicationsNetworkQualifies
    (f : DVASection1ElectronicCommunicationsNetworkFacts) : Prop :=
  match f.route with
  | .referencedNetworkDefinition =>
      f.qualifiesUnderReferencedSection1Definition
  | .computerSystem => True

theorem dva_s1_electronic_network_external_route_retains_reference
    (f : DVASection1ElectronicCommunicationsNetworkFacts)
    (hRoute : f.route = .referencedNetworkDefinition)
    (h : DVASection1ElectronicCommunicationsNetworkQualifies f) :
    f.qualifiesUnderReferencedSection1Definition := by
  simp [DVASection1ElectronicCommunicationsNetworkQualifies,hRoute] at h
  exact h

theorem dva_s1_electronic_network_includes_computer_system :
    DVASection1ElectronicCommunicationsNetworkQualifies
      { networkIdentity := 1, route := .computerSystem } := by
  simp [DVASection1ElectronicCommunicationsNetworkQualifies]

example : DVASection1ElectronicCommunicationsNetworkQualifies
    { networkIdentity := 2
      route := .referencedNetworkDefinition
      qualifiesUnderReferencedSection1Definition := True } := by
  simp [DVASection1ElectronicCommunicationsNetworkQualifies]

example : ¬ DVASection1ElectronicCommunicationsNetworkQualifies
    { networkIdentity := 3
      route := .referencedNetworkDefinition
      qualifiesUnderReferencedSection1Definition := False } := by
  simp [DVASection1ElectronicCommunicationsNetworkQualifies]

end DomesticViolenceAct
