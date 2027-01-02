import DVAActOnly.ElectronicServiceProvider

namespace DomesticViolenceAct

/-!
# Section 1 “electronic communications service provider” source-unit mapping

Canonical parent: DVA:s1-def:L297:electronic-communications-service-provider.
The one unnumbered definition combines entity OR person with licensed OR
exempted Chapter 3 authorisation. The four combinations are represented
without importing Chapter 3 criteria. The provided service must independently
satisfy the DVA's section 1 electronic-service predicate.
-/

inductive DVASection1ElectronicServiceProviderSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

def dvaSection1ElectronicServiceProviderSourceUnits :
    List DVASection1ElectronicServiceProviderSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1ElectronicServiceProviderCombinations :
    List (DVASection1ElectronicServiceProviderKind ×
      DVASection1ElectronicServiceProviderAuthorisationRoute) :=
  [ (.entity, .licensed), (.entity, .exempted),
    (.person, .licensed), (.person, .exempted) ]

def dvaSection1ElectronicServiceProviderCombinationsForSourceUnit :
    DVASection1ElectronicServiceProviderSourceUnit →
      List (DVASection1ElectronicServiceProviderKind ×
        DVASection1ElectronicServiceProviderAuthorisationRoute)
  | .unnumberedDefinition => dvaSection1ElectronicServiceProviderCombinations

def dvaSection1ElectronicServiceProviderSourceUnitId :
    DVASection1ElectronicServiceProviderSourceUnit → String
  | .unnumberedDefinition =>
      "DVA:s1-def:L297:electronic-communications-service-provider"

def dvaSection1ElectronicServiceProviderSourceUnitIds : List String :=
  dvaSection1ElectronicServiceProviderSourceUnits.map
    dvaSection1ElectronicServiceProviderSourceUnitId

theorem dva_s1_electronic_service_provider_source_unit_inventory_has_one_entry :
    dvaSection1ElectronicServiceProviderSourceUnits.length = 1 := by
  decide

theorem dva_s1_electronic_service_provider_parent_maps_to_four_combinations :
    dvaSection1ElectronicServiceProviderCombinations =
      dvaSection1ElectronicServiceProviderSourceUnits.flatMap
        dvaSection1ElectronicServiceProviderCombinationsForSourceUnit := by
  rfl

theorem dva_s1_electronic_service_provider_source_unit_has_four_combinations :
    dvaSection1ElectronicServiceProviderCombinations.length = 4 := by
  decide

theorem dva_s1_electronic_service_provider_source_unit_requires_DVA_service
    (facts : DVASection1ElectronicCommunicationsServiceProviderFacts)
    (qualifies : DVASection1ElectronicCommunicationsServiceProviderQualifies facts) :
    DVASection1ElectronicCommunicationsServiceQualifies facts.serviceFacts :=
  dva_s1_electronic_service_provider_requires_DVA_service facts qualifies

end DomesticViolenceAct
