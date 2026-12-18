import DomesticViolence.Sanctions

open DomesticViolenceAct

def main : IO Unit := do
  let repositoryStatus :=
    match SourceSection6AStatus with
    | .commenced => "commenced"
    | .awaitingProclamation => "awaiting proclamation"
  IO.println "Domestic Violence Act 116 of 1998 — Lean formalisation"
  IO.println s!"Violence categories: {violenceForms.length}"
  IO.println s!"Protection-order term constructors: {orderTerms.length}"
  IO.println s!"Section 6A source status: {repositoryStatus}"
  IO.println s!"Act components indexed: {allActComponents.length}"
  IO.println s!"Subsection registers: {subsectionCoverage.length}"
  IO.println s!"Whole-Act statutory rules: {wholeActRules.length}"
  IO.println s!"Schedule amendments: {scheduleAmendments.length}"
  IO.println s!"External statutory dependencies: {externalStatuteDependencies.length}"
  IO.println s!"Domestic Violence Regulations: {regulationRegister.length}"
  IO.println s!"Prescribed forms incl. 2025 Form 6A: {prescribedForms.length}"
  IO.println s!"Statutory penalty profiles: {penaltyProfiles.length}"
