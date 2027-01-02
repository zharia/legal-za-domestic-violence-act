import DVAActOnly.EmergencyMonetaryRelief

namespace DomesticViolenceAct

/-!
# Section 1 "emergency monetary relief" source-unit mapping

Canonical parent: DVA:s1-def:L301:emergency-monetary-relief.
The parent has two top-level alternatives: compensation in paragraph (a)
and maintenance in paragraph (b). Paragraph (a) has seven named
subparagraphs. The model's open otherMonetaryLoss route is not an enacted
eighth child and is deliberately excluded from the source-unit inventory.
-/

inductive DVASection1EmergencyMonetaryReliefSourceUnit
  | unnumberedDefinition
  | compensation
  | lossOfEarnings
  | medicalOpticalDentalAndRelatedExpenses
  | relocationAndAccommodationExpenses
  | householdNecessities
  | educationExpenses
  | transportationCosts
  | psychosocialServicesAndCounsellingExpenses
  | maintenance
  deriving DecidableEq, Repr

def dvaSection1EmergencyMonetaryReliefSourceUnits :
    List DVASection1EmergencyMonetaryReliefSourceUnit :=
  [ .unnumberedDefinition, .compensation, .lossOfEarnings,
    .medicalOpticalDentalAndRelatedExpenses, .relocationAndAccommodationExpenses,
    .householdNecessities, .educationExpenses, .transportationCosts,
    .psychosocialServicesAndCounsellingExpenses, .maintenance ]

def dvaSection1EmergencyMonetaryReliefTopLevelRoutes :
    List DVASection1EmergencyMonetaryReliefSourceUnit :=
  [ .compensation, .maintenance ]

def dvaSection1EmergencyMonetaryReliefCompensationSourceUnits :
    List DVASection1EmergencyMonetaryReliefSourceUnit :=
  [ .lossOfEarnings, .medicalOpticalDentalAndRelatedExpenses,
    .relocationAndAccommodationExpenses, .householdNecessities,
    .educationExpenses, .transportationCosts,
    .psychosocialServicesAndCounsellingExpenses ]

def dvaSection1EmergencyMonetaryReliefSourceUnitId :
    DVASection1EmergencyMonetaryReliefSourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L301:emergency-monetary-relief"
  | .compensation => "DVA:s-1:L303:a"
  | .lossOfEarnings => "DVA:s-1:L306:i"
  | .medicalOpticalDentalAndRelatedExpenses => "DVA:s-1:L308:ii"
  | .relocationAndAccommodationExpenses => "DVA:s-1:L310:iii"
  | .householdNecessities => "DVA:s-1:L312:iv"
  | .educationExpenses => "DVA:s-1:L314:v"
  | .transportationCosts => "DVA:s-1:L316:vi"
  | .psychosocialServicesAndCounsellingExpenses => "DVA:s-1:L318:vii"
  | .maintenance => "DVA:s-1:L320:b"

def dvaSection1EmergencyMonetaryReliefSourceUnitIds : List String :=
  dvaSection1EmergencyMonetaryReliefSourceUnits.map
    dvaSection1EmergencyMonetaryReliefSourceUnitId

def dvaSection1EmergencyMonetaryReliefRoutesForParent :
    DVASection1EmergencyMonetaryReliefSourceUnit →
      List DVASection1EmergencyMonetaryReliefSourceUnit
  | .unnumberedDefinition => dvaSection1EmergencyMonetaryReliefTopLevelRoutes
  | _ => []

def dvaSection1EmergencyMonetaryReliefChildrenForCompensation :
    DVASection1EmergencyMonetaryReliefSourceUnit →
      List DVASection1EmergencyMonetaryReliefSourceUnit
  | .compensation => dvaSection1EmergencyMonetaryReliefCompensationSourceUnits
  | _ => []

theorem dva_s1_emergency_monetary_relief_source_unit_inventory_has_ten_entries :
    dvaSection1EmergencyMonetaryReliefSourceUnits.length = 10 := by
  decide

theorem dva_s1_emergency_monetary_relief_parent_has_two_alternative_limbs :
    dvaSection1EmergencyMonetaryReliefRoutesForParent .unnumberedDefinition =
      dvaSection1EmergencyMonetaryReliefTopLevelRoutes := by
  rfl

theorem dva_s1_emergency_monetary_relief_compensation_has_seven_named_children :
    dvaSection1EmergencyMonetaryReliefChildrenForCompensation .compensation =
      dvaSection1EmergencyMonetaryReliefCompensationSourceUnits := by
  rfl

theorem dva_s1_emergency_monetary_relief_source_unit_ids_are_ten :
    dvaSection1EmergencyMonetaryReliefSourceUnitIds.length = 10 := by
  decide

end DomesticViolenceAct
