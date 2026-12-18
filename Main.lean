import DomesticViolence.Model

open DomesticViolenceAct

def main : IO Unit := do
  IO.println "Domestic Violence Act 116 of 1998 — Lean formalisation"
  IO.println s!"Violence categories: {violenceForms.length}"
  IO.println s!"Protection-order term constructors: {orderTerms.length}"
  IO.println s!"Section 6A source status: {SourceSection6AStatus}"
