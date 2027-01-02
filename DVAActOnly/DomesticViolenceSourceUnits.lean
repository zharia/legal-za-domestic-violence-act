import DVAActOnly.DomesticViolenceForms
import DVAActOnly.UnauthorisedEntry

namespace DomesticViolenceAct

/-!
# Section 1 domestic-violence definition source-unit mapping

Canonical parent: DVA:s1-def:L206:domestic-violence.
The sixteen top-level alternatives are mapped bijectively to the sixteen
existing DVA-only form constructors. Paragraph (i) has two nested source
units; these are mapped separately to the residence and workplace/study
premises groups, without flattening them into top-level siblings.
-/

inductive DVASection1DomesticViolenceSourceUnit
  | paragraphA
  | paragraphB
  | paragraphC
  | paragraphD
  | paragraphE
  | paragraphF
  | paragraphFA
  | paragraphFB
  | paragraphG
  | paragraphH
  | paragraphHA
  | paragraphHB
  | paragraphHC
  | paragraphHD
  | paragraphI
  | paragraphJ
  deriving DecidableEq, Repr

def dvaSection1DomesticViolenceSourceUnits :
    List DVASection1DomesticViolenceSourceUnit :=
  [ .paragraphA, .paragraphB, .paragraphC, .paragraphD
  , .paragraphE, .paragraphF, .paragraphFA, .paragraphFB
  , .paragraphG, .paragraphH, .paragraphHA, .paragraphHB
  , .paragraphHC, .paragraphHD, .paragraphI, .paragraphJ ]

def dvaSection1DomesticViolenceFormForSourceUnit :
    DVASection1DomesticViolenceSourceUnit → DVASection1DomesticViolenceForm
  | .paragraphA => .physicalAbuse
  | .paragraphB => .sexualAbuse
  | .paragraphC => .emotionalVerbalPsychologicalAbuse
  | .paragraphD => .economicAbuse
  | .paragraphE => .intimidation
  | .paragraphF => .harassment
  | .paragraphFA => .sexualHarassment
  | .paragraphFB => .relatedPersonAbuse
  | .paragraphG => .spiritualAbuse
  | .paragraphH => .damageToProperty
  | .paragraphHA => .elderAbuse
  | .paragraphHB => .coerciveBehaviour
  | .paragraphHC => .controllingBehaviour
  | .paragraphHD => .exposingChildToDomesticViolence
  | .paragraphI => .unauthorisedEntry
  | .paragraphJ => .residualConduct

def dvaSection1DomesticViolenceSourceUnitForForm :
    DVASection1DomesticViolenceForm → DVASection1DomesticViolenceSourceUnit
  | .physicalAbuse => .paragraphA
  | .sexualAbuse => .paragraphB
  | .emotionalVerbalPsychologicalAbuse => .paragraphC
  | .economicAbuse => .paragraphD
  | .intimidation => .paragraphE
  | .harassment => .paragraphF
  | .sexualHarassment => .paragraphFA
  | .relatedPersonAbuse => .paragraphFB
  | .spiritualAbuse => .paragraphG
  | .damageToProperty => .paragraphH
  | .elderAbuse => .paragraphHA
  | .coerciveBehaviour => .paragraphHB
  | .controllingBehaviour => .paragraphHC
  | .exposingChildToDomesticViolence => .paragraphHD
  | .unauthorisedEntry => .paragraphI
  | .residualConduct => .paragraphJ

def dvaSection1DomesticViolenceSourceUnitId :
    DVASection1DomesticViolenceSourceUnit → String
  | .paragraphA => "DVA:s-1:L208:a"
  | .paragraphB => "DVA:s-1:L210:b"
  | .paragraphC => "DVA:s-1:L212:c"
  | .paragraphD => "DVA:s-1:L214:d"
  | .paragraphE => "DVA:s-1:L216:e"
  | .paragraphF => "DVA:s-1:L218:f"
  | .paragraphFA => "DVA:s-1:L220:fA"
  | .paragraphFB => "DVA:s-1:L222:fB"
  | .paragraphG => "DVA:s-1:L224:g"
  | .paragraphH => "DVA:s-1:L226:h"
  | .paragraphHA => "DVA:s-1:L228:hA"
  | .paragraphHB => "DVA:s-1:L230:hB"
  | .paragraphHC => "DVA:s-1:L232:hC"
  | .paragraphHD => "DVA:s-1:L234:hD"
  | .paragraphI => "DVA:s-1:L236:i"
  | .paragraphJ => "DVA:s-1:L244:j"

def dvaSection1DomesticViolenceSourceUnitIds : List String :=
  dvaSection1DomesticViolenceSourceUnits.map
    dvaSection1DomesticViolenceSourceUnitId

theorem dva_s1_domestic_violence_source_unit_form_roundtrip
    (unit : DVASection1DomesticViolenceSourceUnit) :
    dvaSection1DomesticViolenceSourceUnitForForm
      (dvaSection1DomesticViolenceFormForSourceUnit unit) = unit := by
  cases unit <;> rfl

theorem dva_s1_domestic_violence_form_source_unit_roundtrip
    (form : DVASection1DomesticViolenceForm) :
    dvaSection1DomesticViolenceFormForSourceUnit
      (dvaSection1DomesticViolenceSourceUnitForForm form) = form := by
  cases form <;> rfl

theorem dva_s1_domestic_violence_source_unit_inventory_has_sixteen_entries :
    dvaSection1DomesticViolenceSourceUnits.length = 16 := by
  decide

theorem dva_s1_domestic_violence_source_units_are_exact_form_image :
    dvaSection1DomesticViolenceForms =
      dvaSection1DomesticViolenceSourceUnits.map
        dvaSection1DomesticViolenceFormForSourceUnit := by
  rfl

theorem dva_s1_domestic_violence_source_unit_ids_are_sixteen :
    dvaSection1DomesticViolenceSourceUnitIds.length = 16 := by
  decide

/-- Paragraph (i)'s two nested units remain children of paragraph (i), not
siblings of the sixteen top-level alternatives. -/
inductive DVASection1UnauthorisedEntrySourceUnit
  | residence
  | workplaceOrStudy
  deriving DecidableEq, Repr

def dvaSection1UnauthorisedEntrySourceUnits :
    List DVASection1UnauthorisedEntrySourceUnit :=
  [ .residence, .workplaceOrStudy ]

def dvaSection1UnauthorisedEntryPremisesForSourceUnit :
    DVASection1UnauthorisedEntrySourceUnit →
      List DVASection1UnauthorisedEntryPremisesKind
  | .residence => [ .permanentResidence, .temporaryResidence ]
  | .workplaceOrStudy => [ .workplace, .placeOfStudy ]

def dvaSection1UnauthorisedEntrySourceUnitId :
    DVASection1UnauthorisedEntrySourceUnit → String
  | .residence => "DVA:s-1:L238:i"
  | .workplaceOrStudy => "DVA:s-1:L241:ii"

def dvaSection1UnauthorisedEntrySourceUnitIds : List String :=
  dvaSection1UnauthorisedEntrySourceUnits.map
    dvaSection1UnauthorisedEntrySourceUnitId

theorem dva_s1_unauthorised_entry_source_unit_inventory_has_two_entries :
    dvaSection1UnauthorisedEntrySourceUnits.length = 2 := by
  decide

theorem dva_s1_unauthorised_entry_source_units_are_exact_premises_image :
    dvaSection1UnauthorisedEntryPremisesKinds =
      dvaSection1UnauthorisedEntrySourceUnits.flatMap
        dvaSection1UnauthorisedEntryPremisesForSourceUnit := by
  rfl

end DomesticViolenceAct
