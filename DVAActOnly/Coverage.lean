/-!
# Act-only provision coverage inventory

This file contains only the principal Act's own section/subsection labels.
It deliberately does not import the legacy WholeAct catalogue, whose mixed
content includes external-statute and delegated-instrument registers.
The inventory is structural metadata for Act 116, not a claim that every
listed provision has complete semantics.
-/

namespace DomesticViolenceAct

/-- All enacted components in the supplied consolidation, including inserted
sections and the Schedule. Labels are textual because "2A" is not section 2(a). -/
inductive ActComponent
  | preamble | s1 | s2 | s2A | s2B | s3 | s3A | s4 | s4A | s5 | s5A | s5B | s5C
  | s6 | s6A | s7 | s8 | s9 | s10 | s11 | s12 | s13 | s14 | s15 | s16
  | s17 | s18 | s18A | s18B | s19 | s19A | s20 | s21 | s22 | schedule
  deriving DecidableEq, Repr

def ActComponent.label : ActComponent → String
  | .preamble => "Preamble" | .s1 => "1" | .s2 => "2" | .s2A => "2A" | .s2B => "2B"
  | .s3 => "3" | .s3A => "3A" | .s4 => "4" | .s4A => "4A"
  | .s5 => "5" | .s5A => "5A" | .s5B => "5B" | .s5C => "5C"
  | .s6 => "6" | .s6A => "6A" | .s7 => "7" | .s8 => "8"
  | .s9 => "9" | .s10 => "10" | .s11 => "11" | .s12 => "12"
  | .s13 => "13" | .s14 => "14" | .s15 => "15" | .s16 => "16"
  | .s17 => "17" | .s18 => "18" | .s18A => "18A" | .s18B => "18B"
  | .s19 => "19" | .s19A => "19A" | .s20 => "20" | .s21 => "21"
  | .s22 => "22" | .schedule => "Schedule"

def allActComponents : List ActComponent :=
  [.preamble,.s1,.s2,.s2A,.s2B,.s3,.s3A,.s4,.s4A,.s5,.s5A,.s5B,.s5C,
   .s6,.s6A,.s7,.s8,.s9,.s10,.s11,.s12,.s13,.s14,.s15,.s16,
   .s17,.s18,.s18A,.s18B,.s19,.s19A,.s20,.s21,.s22,.schedule]

theorem all_act_components_count : allActComponents.length = 35 := by decide

/-- Subsection labels are retained exactly as identifiers; paragraph labels
are not coerced into subsection numbers. -/
structure SubsectionCoverage where
  component : ActComponent
  subsections : List String
  deriving Repr

def subsectionCoverage : List SubsectionCoverage :=
  [ ⟨.preamble, [""]⟩,
    ⟨.s1, ["(1)","(2)"]⟩,
    ⟨.s2, [""]⟩,
    ⟨.s2A, ["(1)","(2)","(3)"]⟩,
    ⟨.s2B, ["(1)","(2)","(3)","(4)"]⟩,
    ⟨.s3, ["(1)","(2)","(3)"]⟩,
    ⟨.s3A, ["(1)","(2)"]⟩,
    ⟨.s4, ["(1)","(2)","(3)","(4)","(5)","(6)","(7)"]⟩,
    ⟨.s4A, ["(1)","(2)","(3)","(4)","(5)","(6)","(7)","(8)","(9)","(10)","(11)","(12)"]⟩,
    ⟨.s5, ["(1)","(1A)","(2)","(3)","(4)","(5)","(6)","(7)","(8)","(9)"]⟩,
    ⟨.s5A, ["(1)","(2)","(3)"]⟩,
    ⟨.s5B, ["(1)","(2)","(3)","(4)","(5)","(6)","(7)","(8)","(9)","(10)","(11)","(12)"]⟩,
    ⟨.s5C, ["(1)","(2)","(3)"]⟩,
    ⟨.s6, ["(1)","(1A)","(2)","(2A)","(2B)","(3)","(4)","(5)","(6)","(7)"]⟩,
    ⟨.s6A, ["(1)","(2)","(3)"]⟩,
    ⟨.s7, ["(1)","(2)","(3)","(4)","(4A)","(5)","(6)","(7)"]⟩,
    ⟨.s8, ["(1)","(2)","(3)","(4)","(5)","(6)"]⟩,
    ⟨.s9, ["(1)","(2)","(3)","(4)"]⟩,
    ⟨.s10, ["(1)","(2)","(3)"]⟩,
    ⟨.s11, ["(1)","(2)"]⟩,
    ⟨.s12, ["(1)","(2)","(3)"]⟩,
    ⟨.s13, ["(1)","(2)"]⟩,
    ⟨.s14, [""]⟩,
    ⟨.s15, ["(1)","(2)"]⟩,
    ⟨.s16, [""]⟩,
    ⟨.s17, ["(1)","(2)","(3)","(4)"]⟩,
    ⟨.s18, ["(1)","(2)","(3)","(4)","(5)"]⟩,
    ⟨.s18A, ["(1)","(2)","(3)","(4)"]⟩,
    ⟨.s18B, ["(1)","(2)","(3)","(4)"]⟩,
    ⟨.s19, ["(1)","(2)"]⟩,
    ⟨.s19A, ["(1)","(2)"]⟩,
    ⟨.s20, [""]⟩,
    ⟨.s21, ["(1)","(2)"]⟩,
    ⟨.s22, [""]⟩,
    ⟨.schedule, [""]⟩ ]

theorem subsection_coverage_has_every_component :
    subsectionCoverage.length = allActComponents.length := by decide


set_option maxRecDepth 10000 in
/-- Exact ordered component and subsection projection. A count-only
check could pass after a component was omitted and another duplicated; this
equality validates every label and its registered subsection identifiers. -/
theorem subsection_coverage_exactly_matches_components_and_labels :
    subsectionCoverage.map
      (fun entry => (entry.component, entry.subsections)) =
    [ (.preamble, [""])
    , (.s1, ["(1)", "(2)"])
    , (.s2, [""])
    , (.s2A, ["(1)", "(2)", "(3)"])
    , (.s2B, ["(1)", "(2)", "(3)", "(4)"])
    , (.s3, ["(1)", "(2)", "(3)"])
    , (.s3A, ["(1)", "(2)"])
    , (.s4, ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)"])
    , (.s4A, ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)", "(11)", "(12)"])
    , (.s5, ["(1)", "(1A)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)"])
    , (.s5A, ["(1)", "(2)", "(3)"])
    , (.s5B, ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)", "(11)", "(12)"])
    , (.s5C, ["(1)", "(2)", "(3)"])
    , (.s6, ["(1)", "(1A)", "(2)", "(2A)", "(2B)", "(3)", "(4)", "(5)", "(6)", "(7)"])
    , (.s6A, ["(1)", "(2)", "(3)"])
    , (.s7, ["(1)", "(2)", "(3)", "(4)", "(4A)", "(5)", "(6)", "(7)"])
    , (.s8, ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"])
    , (.s9, ["(1)", "(2)", "(3)", "(4)"])
    , (.s10, ["(1)", "(2)", "(3)"])
    , (.s11, ["(1)", "(2)"])
    , (.s12, ["(1)", "(2)", "(3)"])
    , (.s13, ["(1)", "(2)"])
    , (.s14, [""])
    , (.s15, ["(1)", "(2)"])
    , (.s16, [""])
    , (.s17, ["(1)", "(2)", "(3)", "(4)"])
    , (.s18, ["(1)", "(2)", "(3)", "(4)", "(5)"])
    , (.s18A, ["(1)", "(2)", "(3)", "(4)"])
    , (.s18B, ["(1)", "(2)", "(3)", "(4)"])
    , (.s19, ["(1)", "(2)"])
    , (.s19A, ["(1)", "(2)"])
    , (.s20, [""])
    , (.s21, ["(1)", "(2)"])
    , (.s22, [""])
    , (.schedule, [""])
    ] := by decide

end DomesticViolenceAct
