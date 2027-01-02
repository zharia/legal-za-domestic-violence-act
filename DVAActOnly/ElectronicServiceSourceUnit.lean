import DVAActOnly.ElectronicService

namespace DomesticViolenceAct

/-!
# Section 1 “electronic communications service” parent source-unit mapping

Canonical parent: DVA:s1-def:L293:electronic-communications-service.
The unnumbered definition contains a wholly OR mainly conveyance threshold,
then cumulative any-means, electronic-communication, network and
non-broadcasting conditions. The external broadcasting definition remains
opaque; the model does not equate the singular network phrase with another
defined term.
-/

inductive DVASection1ElectronicServiceSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

inductive DVASection1ElectronicServiceCondition
  | whollyOrMainlyConveyance
  | conveyanceByAnyMeans
  | conveysElectronicCommunication
  | overElectronicCommunicationNetwork
  | excludesReferencedBroadcastingService
  deriving DecidableEq, Repr

def dvaSection1ElectronicServiceSourceUnits :
    List DVASection1ElectronicServiceSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1ElectronicServiceSourceUnitConditions :
    List DVASection1ElectronicServiceCondition :=
  [ .whollyOrMainlyConveyance, .conveyanceByAnyMeans,
    .conveysElectronicCommunication, .overElectronicCommunicationNetwork,
    .excludesReferencedBroadcastingService ]

def dvaSection1ElectronicServiceConditionsForSourceUnit :
    DVASection1ElectronicServiceSourceUnit →
      List DVASection1ElectronicServiceCondition
  | .unnumberedDefinition => dvaSection1ElectronicServiceSourceUnitConditions

def dvaSection1ElectronicServiceSourceUnitId :
    DVASection1ElectronicServiceSourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L293:electronic-communications-service"

def dvaSection1ElectronicServiceSourceUnitIds : List String :=
  dvaSection1ElectronicServiceSourceUnits.map
    dvaSection1ElectronicServiceSourceUnitId

theorem dva_s1_electronic_service_source_unit_inventory_has_one_entry :
    dvaSection1ElectronicServiceSourceUnits.length = 1 := by
  decide

theorem dva_s1_electronic_service_parent_maps_to_five_conditions :
    dvaSection1ElectronicServiceSourceUnitConditions =
      dvaSection1ElectronicServiceSourceUnits.flatMap
        dvaSection1ElectronicServiceConditionsForSourceUnit := by
  rfl

theorem dva_s1_electronic_service_source_unit_has_five_conditions :
    dvaSection1ElectronicServiceSourceUnitConditions.length = 5 := by
  decide

theorem dva_s1_electronic_service_source_unit_preserves_all_conditions
    (facts : DVASection1ElectronicCommunicationsServiceFacts)
    (qualifies : DVASection1ElectronicCommunicationsServiceQualifies facts) :
    (facts.whollyConsistsOfConveyance ∨ facts.mainlyConsistsOfConveyance) ∧
      facts.conveyanceByAnyMeans ∧
      facts.conveysElectronicCommunication ∧
      facts.overElectronicCommunicationNetwork ∧
      ¬ facts.isBroadcastingServiceUnderReferencedDefinition :=
  qualifies

end DomesticViolenceAct
