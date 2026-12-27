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
  IO.println s!"Section 17(1) paragraphs: {dvaSection17Subsection1Paragraphs.length}"
  IO.println s!"Section 17 text versions: {dvaSection17TextVersions.length}"
  IO.println s!"Section 17(3) s 5B paragraphs: {dvaSection5B11Paragraphs.length}"
  IO.println s!"Section 5A(3) witness failure routes: {dvaSection5AWitnessFailureRouteLabels.length}"
  IO.println s!"Section 5B(11) provider offence routes: {dvaSection5BProviderOffenceRoutes.length}"
  IO.println s!"DVA reporting immunity liability classes: {dvaReportingLiabilityKinds.length}"
  IO.println s!"Section 1 domestic-relationship routes: {dvaSection1DomesticRelationshipRoutes.length}"
  IO.println s!"Section 1 protected-person classes: {dvaSection1ProtectedClasses.length}"
  IO.println s!"Section 1 disability impairment kinds: {dvaSection1ImpairmentKinds.length}"
  IO.println s!"Section 1 functionary classes: {dvaSection1FunctionaryClasses.length}"
  IO.println s!"Section 2B protected-person classes: {dvaSection2BProtectedClasses.length}"
  IO.println s!"Section 17(2) imprisonment ceiling (months): {DVASection17Subsection2Penalty.maximumImprisonmentMonths}"
  IO.println s!"Section 17(4) imprisonment ceiling (months): {DVASection17Subsection4Penalty.maximumImprisonmentMonths}"
  IO.println "Build boundary: DomesticViolenceActCore"
  IO.println "Status: partial core; provision-version reconciliation remains open"
