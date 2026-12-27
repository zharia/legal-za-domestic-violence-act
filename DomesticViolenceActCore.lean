import DomesticViolence.Preamble
import DomesticViolence.Schedule
import DomesticViolence.WholeAct

/-!
# Act-only core import boundary

This target deliberately excludes the legacy aggregate `DomesticViolence`,
which imports regulations, prescribed forms, directives, National
Instructions, delegated-instrument registers and external-statute models.

The imported whole-Act core represents DVA provisions. References which the
Act itself makes to external enactments remain opaque inputs; this target
does not import or formalise those enactments. The DVA Schedule and amendment
chronology are not imported here because their existing modules contain
collateral external-law effects or non-permitted commencement-source claims
and must first be split into Act-text-only representations.
-/ 

namespace DomesticViolenceAct

/-- The first isolated build boundary includes the Act component and
subsection registers without loading the external-instrument aggregate. -/
theorem act_only_core_component_inventory :
    allActComponents.length = 35 := all_act_components_count

theorem act_only_core_subsection_inventory :
    subsectionCoverage.length = allActComponents.length :=
  subsection_coverage_has_every_component

theorem act_only_core_schedule_inventory :
    dvaScheduleEntries.length = 4 := dva_schedule_has_four_entries

end DomesticViolenceAct
