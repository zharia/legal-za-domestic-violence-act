import DomesticViolenceActCore

open DomesticViolenceAct

def main : IO Unit := do
  IO.println "South African Domestic Violence Act 116 of 1998 — Act-only core"
  IO.println s!"Act components indexed: {allActComponents.length}"
  IO.println s!"Subsection coverage entries: {subsectionCoverage.length}"
  IO.println s!"DVA Schedule amendment entries: {dvaScheduleEntries.length}"
  IO.println "Build boundary: DomesticViolenceActCore"
  IO.println "Status: partial core; amendment-version reconciliation remains open"
