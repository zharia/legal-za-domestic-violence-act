import DVAActOnly.DirectorGeneral

namespace DomesticViolenceAct

/-!
# Section 1 “Director-General” definition source-unit mapping

Canonical parent: DVA:s1-def:L180:director-general.
The single unnumbered source unit identifies the DVA-defined office as
Director-General: Justice and Constitutional Development. It does not
identify or authenticate an incumbent or import external appointment law.
-/

inductive DVASection1DirectorGeneralSourceUnit
  | unnumberedDefinition
  deriving DecidableEq, Repr

def dvaSection1DirectorGeneralSourceUnits :
    List DVASection1DirectorGeneralSourceUnit :=
  [ .unnumberedDefinition ]

def dvaSection1DirectorGeneralSourceUnitId :
    DVASection1DirectorGeneralSourceUnit → String
  | .unnumberedDefinition => "DVA:s1-def:L180:director-general"

def dvaSection1DirectorGeneralSourceUnitIds : List String :=
  dvaSection1DirectorGeneralSourceUnits.map
    dvaSection1DirectorGeneralSourceUnitId

def dvaSection1DirectorGeneralOfficeForSourceUnit :
    DVASection1DirectorGeneralSourceUnit → DVASection1DirectorGeneralOffice
  | .unnumberedDefinition => .justiceAndConstitutionalDevelopment

theorem dva_s1_director_general_source_unit_inventory_has_one_entry :
    dvaSection1DirectorGeneralSourceUnits.length = 1 := by
  decide

theorem dva_s1_director_general_source_unit_maps_to_defined_office :
    dvaSection1DirectorGeneralOfficeForSourceUnit .unnumberedDefinition =
      dvaSection1DirectorGeneralOffice :=
  rfl

end DomesticViolenceAct
