import DVAActOnly.Court

namespace DomesticViolenceAct

/-!
# Current DVA section 1 “court” definition source-unit mapping

Canonical parent: DVA:s1-def:L157:court.
The current amended definition is one unnumbered source unit and maps to
the existing district magistrates-court qualification predicate. The former
family-court alternative is not reintroduced. Historical text states and
commencement intervals remain in the source lineage record; this module
does not select an effective interval or import proclamation content.
-/

inductive DVASection1CourtSourceUnit
  | currentDefinition
  deriving DecidableEq, Repr

def dvaSection1CourtSourceUnits : List DVASection1CourtSourceUnit :=
  [ .currentDefinition ]

def dvaSection1CourtSourceUnitId :
    DVASection1CourtSourceUnit → String
  | .currentDefinition => "DVA:s1-def:L157:court"

def dvaSection1CourtSourceUnitIds : List String :=
  dvaSection1CourtSourceUnits.map dvaSection1CourtSourceUnitId

def DVASection1CourtSourceUnitQualifies
    (_unit : DVASection1CourtSourceUnit)
    (facts : DVASection1CourtFacts) : Prop :=
  DVASection1CourtQualifies facts

theorem dva_s1_court_source_unit_inventory_has_one_entry :
    dvaSection1CourtSourceUnits.length = 1 := by
  decide

theorem dva_s1_court_source_unit_preserves_current_definition
    (facts : DVASection1CourtFacts) :
    DVASection1CourtSourceUnitQualifies .currentDefinition facts ↔
      facts.magistratesCourtForDistrictContemplatedUnderReferencedAct :=
  Iff.rfl

theorem dva_s1_court_source_unit_qualification_is_exact
    (facts : DVASection1CourtFacts)
    (qualifies : DVASection1CourtSourceUnitQualifies .currentDefinition facts) :
    facts.magistratesCourtForDistrictContemplatedUnderReferencedAct :=
  qualifies

end DomesticViolenceAct
