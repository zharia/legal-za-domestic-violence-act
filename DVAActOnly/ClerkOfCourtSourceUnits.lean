import DVAActOnly.ClerkOfCourt

namespace DomesticViolenceAct

/-!
# Section 1 “clerk of the court” definition source-unit mapping

Canonical parent: DVA:s1-def:L117:clerk-of-the-court.
The unnumbered definition has no enacted paragraph children. It expressly
includes a clerk and an assistant clerk, both subject to the same opaque
appointment condition under the referenced Magistrates' Courts Act s 13.
-/ 

inductive DVASection1ClerkOfCourtSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

def dvaSection1ClerkOfCourtSourceUnits : List DVASection1ClerkOfCourtSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1ClerkOfCourtRolesForSourceUnit :
    DVASection1ClerkOfCourtSourceUnit → List DVASection1ClerkOfCourtRole
  | .unnumberedDefinition => [ .clerk, .assistantClerk ]

def dvaSection1ClerkOfCourtSourceUnitId :
    DVASection1ClerkOfCourtSourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L117:clerk-of-the-court"

def dvaSection1ClerkOfCourtSourceUnitIds : List String :=
  dvaSection1ClerkOfCourtSourceUnits.map dvaSection1ClerkOfCourtSourceUnitId

theorem dva_s1_clerk_of_court_source_unit_inventory_has_one_entry :
    dvaSection1ClerkOfCourtSourceUnits.length = 1 := by
  decide

theorem dva_s1_clerk_of_court_source_unit_maps_to_both_roles :
    dvaSection1ClerkOfCourtRoles =
      dvaSection1ClerkOfCourtSourceUnits.flatMap
        dvaSection1ClerkOfCourtRolesForSourceUnit := by
  rfl

theorem dva_s1_clerk_of_court_source_unit_preserves_appointment_condition
    (facts : DVASection1ClerkOfCourtFacts)
    (qualifies : DVASection1ClerkOfCourtQualifies facts) :
    facts.appointedUnderReferencedMagistratesCourtsActSection13 :=
  qualifies

theorem dva_s1_clerk_of_court_source_unit_has_two_roles :
    (dvaSection1ClerkOfCourtRolesForSourceUnit .unnumberedDefinition).length = 2 := by
  decide

end DomesticViolenceAct
