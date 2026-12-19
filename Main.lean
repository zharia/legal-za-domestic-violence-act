import DomesticViolence
import DomesticViolence.Verification

open DomesticViolenceAct

def main : IO Unit := do
  let repositoryStatus :=
    match SourceSection6AStatus with
    | .commenced => "commenced"
    | .awaitingProclamation => "awaiting proclamation"
  IO.println "Domestic Violence Act 116 of 1998 — Lean formalisation"
  IO.println s!"Violence categories: {violenceForms.length}"
  IO.println s!"Protection-order term constructors: {orderTerms.length}"
  IO.println "Section 2A/2B reporting pathways: separately formalised"
  IO.println "Sections 3/3A arrest and evidence-entry safeguards: separately formalised"
  IO.println "Sections 4/4A application and safety-monitoring procedures: partially formalised"
  IO.println "Sections 5/5A interim-order and witness-attendance rules: separately formalised"
  IO.println "Section 6 final-order routes, hearings, service and effectiveness: separately formalised"
  IO.println "Sections 7 to 9 protection terms, warrants and weapons: separately formalised"
  IO.println "Sections 10 to 16 variation, attendance, service, costs and review: separately formalised"
  IO.println "Sections 17, 19 and 21 offences, penalties, regulations and savings: separately formalised"
  IO.println s!"Section 6A source status: {repositoryStatus}"
  IO.println s!"Act components indexed: {allActComponents.length}"
  IO.println s!"Subsection registers: {subsectionCoverage.length}"
  IO.println s!"Whole-Act statutory rules: {wholeActRules.length}"
  IO.println s!"Schedule amendments: {scheduleAmendments.length}"
  IO.println s!"External statutory dependencies: {externalStatuteDependencies.length}"
  IO.println s!"Domestic Violence Regulations: {regulationRegister.length}"
  IO.println s!"Prescribed forms incl. 2025 Form 6A: {prescribedForms.length}"
  IO.println s!"Form 6A field entries: {form6AFields.length}"
  IO.println s!"Public-facing forms: {publicFacingFormLabels.length}"
  IO.println s!"Court-official forms: {courtOfficialFormLabels.length}"
  IO.println s!"Office-use-only attachments: {officeUseOnlyFormLabels.length}"
  IO.println s!"Form inventory classified: {prescribedForms.all (fun f => (formPublicationClass f.label).isSome)}"
  IO.println s!"Statutory penalty profiles: {penaltyProfiles.length}"
  IO.println s!"ECSP tariff events (R.3281): {ecspTariffEvents.length}"
  IO.println s!"Section 18A directive clusters (R.3282): {section18ADirectives.length}"
  IO.println s!"Section 18B statutory subject areas: {section18BRequiredSubjects.length}"
  IO.println s!"Section 18B Cabinet portfolios to consult: {section18BRequiredCabinetPortfolios.length}"
  IO.println s!"Section 18(5) first submission deadline: {section18FirstSubmissionDeadline.day}/{section18FirstSubmissionDeadline.month}/{section18FirstSubmissionDeadline.year}"
  IO.println s!"Section 19A failure-report deadline: {section19AFailureReportDeadline.day}/{section19AFailureReportDeadline.month}/{section19AFailureReportDeadline.year}"
  IO.println s!"Revised National Instruction pages (R.3364): {revisedNationalInstruction7.pageCount}"
  IO.println s!"National Instruction numbered topics indexed: {nationalInstruction7Topics.length}"
  IO.println s!"Weapon value threshold (R.3283): R{weaponForfeitureValueThresholdRand}"
