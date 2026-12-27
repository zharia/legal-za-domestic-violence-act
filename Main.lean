import DomesticViolenceActCore

open DomesticViolenceAct

def main : IO Unit := do
  IO.println "South African Domestic Violence Act 116 of 1998 — Act-only core"
  IO.println s!"Act components indexed: {allActComponents.length}"
  IO.println s!"Subsection coverage entries: {subsectionCoverage.length}"
  IO.println s!"DVA Schedule amendment entries: {dvaScheduleEntries.length}"
  IO.println s!"Act 14 amendment sections mapped: {dva2021AmendmentMap.length}"
  IO.println s!"Provision-level amendment links: {dvaPrimaryAmendmentLinks.length}"
  IO.println s!"Enactment events with permitted-text commencement record: {dvaEnactmentChronology.length}"
  IO.println s!"Section 17(1)(d) text variants: {dvaSection17ParagraphDTextVersions.length}"
  IO.println s!"Section 17(3) actor classes: {dvaSection17ECSPActors.length}"
  IO.println "Build boundary: DomesticViolenceActCore"
  IO.println "Status: partial core; provision-version reconciliation remains open"
