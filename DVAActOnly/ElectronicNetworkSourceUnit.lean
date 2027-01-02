import DVAActOnly.ElectronicNetwork

namespace DomesticViolenceAct

/-!
# Section 1 “electronic communications network” parent source-unit mapping

Canonical parent: DVA:s1-def:L289:electronic-communications-network.
The unnumbered definition has two routes: the opaque referenced ECA s 1
network definition OR the DVA's express computer-system inclusion.
-/

inductive DVASection1ElectronicNetworkSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

def dvaSection1ElectronicNetworkSourceUnits :
    List DVASection1ElectronicNetworkSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1ElectronicNetworkSourceUnitRoutes :
    List DVASection1ElectronicNetworkRoute :=
  [ .referencedNetworkDefinition, .computerSystem ]

def dvaSection1ElectronicNetworkRoutesForSourceUnit :
    DVASection1ElectronicNetworkSourceUnit →
      List DVASection1ElectronicNetworkRoute
  | .unnumberedDefinition => dvaSection1ElectronicNetworkSourceUnitRoutes

def dvaSection1ElectronicNetworkSourceUnitId :
    DVASection1ElectronicNetworkSourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L289:electronic-communications-network"

def dvaSection1ElectronicNetworkSourceUnitIds : List String :=
  dvaSection1ElectronicNetworkSourceUnits.map
    dvaSection1ElectronicNetworkSourceUnitId

theorem dva_s1_electronic_network_source_unit_inventory_has_one_entry :
    dvaSection1ElectronicNetworkSourceUnits.length = 1 := by
  decide

theorem dva_s1_electronic_network_parent_maps_to_two_routes :
    dvaSection1ElectronicNetworkSourceUnitRoutes =
      dvaSection1ElectronicNetworkSourceUnits.flatMap
        dvaSection1ElectronicNetworkRoutesForSourceUnit := by
  rfl

theorem dva_s1_electronic_network_source_unit_preserves_external_reference
    (facts : DVASection1ElectronicCommunicationsNetworkFacts)
    (route : facts.route = .referencedNetworkDefinition)
    (qualifies : DVASection1ElectronicCommunicationsNetworkQualifies facts) :
    facts.qualifiesUnderReferencedSection1Definition :=
  dva_s1_electronic_network_external_route_retains_reference facts route qualifies

theorem dva_s1_electronic_network_source_unit_includes_computer_system :
    DVASection1ElectronicCommunicationsNetworkQualifies
      { networkIdentity := 1, route := .computerSystem } :=
  dva_s1_electronic_network_includes_computer_system

end DomesticViolenceAct
