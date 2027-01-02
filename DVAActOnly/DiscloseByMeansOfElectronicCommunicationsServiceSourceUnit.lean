import DVAActOnly.DiscloseByMeansOfElectronicCommunicationsService

namespace DomesticViolenceAct

/-!
# Section 1 “disclose by means of an electronic communications service”
# definition source-unit mapping

Canonical parent: DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service.
The unnumbered definition has three alternative statutory routes: sending
to a person, storing on a qualifying network, and sending/making available a
link to a stored communication. Existing route-specific network and access
conditions remain in the parent predicate.
-/

inductive DVASection1DisclosureSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

def dvaSection1DisclosureSourceUnits : List DVASection1DisclosureSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1DisclosureSourceUnitRouteKinds :
    List DVASection1DisclosureRouteKind :=
  [ .sendToPerson, .storeOnNetwork, .sendOrMakeAvailableLink ]

def dvaSection1DisclosureRouteKindsForSourceUnit :
    DVASection1DisclosureSourceUnit → List DVASection1DisclosureRouteKind
  | .unnumberedDefinition => dvaSection1DisclosureSourceUnitRouteKinds

def dvaSection1DisclosureSourceUnitId :
    DVASection1DisclosureSourceUnit → String
  | .unnumberedDefinition =>
      "DVA:s1-def:L168:disclose-by-means-of-an-electronic-communications-service"

def dvaSection1DisclosureSourceUnitIds : List String :=
  dvaSection1DisclosureSourceUnits.map dvaSection1DisclosureSourceUnitId

theorem dva_s1_disclosure_source_unit_inventory_has_one_entry :
    dvaSection1DisclosureSourceUnits.length = 1 := by
  decide

theorem dva_s1_disclosure_parent_maps_to_three_routes :
    dvaSection1DisclosureSourceUnitRouteKinds =
      dvaSection1DisclosureSourceUnits.flatMap
        dvaSection1DisclosureRouteKindsForSourceUnit := by
  rfl

theorem dva_s1_disclosure_source_unit_requires_qualifying_service
    (facts : DVASection1DisclosureFacts)
    (qualifies : DVASection1DisclosureQualifies facts) :
    DVASection1ElectronicCommunicationsServiceQualifies facts.serviceFacts :=
  dva_s1_disclosure_requires_qualifying_DVA_service facts qualifies

end DomesticViolenceAct
