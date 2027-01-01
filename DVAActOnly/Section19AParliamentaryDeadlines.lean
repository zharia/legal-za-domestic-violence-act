import DVAActOnly.Section18BDirectives
import DVAActOnly.DirectorGeneral
import DVAActOnly.Minister

namespace DomesticViolenceAct

/-!
# DVA section 19A: parliamentary submission deadlines and failure reports

Section 19A was inserted by Act 14 of 2021, s 26, with effect from
28 January 2022. The Act was assented to on 25 January 2022 and published on 28 January 2022.
Section 19A commenced on publication, but its 12-month submission period is
measured from assent and expires on 25 January 2023. A failure report is due
before the end of February 2023; 28 February is only a calendar-boundary
marker, with a separate proposition requiring submission before month-end.
-/

def dvaSection19AAssentDateYYYYMMDD : Nat := 20220125
def dvaSection19A12MonthSubmissionDeadlineYYYYMMDD : Nat := 20230125
def dvaSection19AFailureReportDeadlineYYYYMMDD : Nat := 20230228

inductive DVASection19AInstrumentKind
  | directivesUnder18A
  | directivesUnder18B
  | regulationsUnder19
  deriving DecidableEq, Repr

inductive DVASection19AReportingAuthority
  | directorGeneral18A
  | directorGeneral18B (responsibleDirectorGeneral : DVASection18BResponsibleDirectorGeneral)
  | minister
  deriving DecidableEq, Repr

def DVASection19AReportingAuthorityMatches
    (kind : DVASection19AInstrumentKind)
    (authority : DVASection19AReportingAuthority) : Prop :=
  match kind, authority with
  | .directivesUnder18A, .directorGeneral18A => True
  | .directivesUnder18B, .directorGeneral18B _ => True
  | .regulationsUnder19, .minister => True
  | _, _ => False

structure DVASection19AParliamentarySubmissionFacts where
  instrumentKind : DVASection19AInstrumentKind
  instrumentNecessaryOrRequiredForProperImplementationAndAdministration : Prop
  submissionDateYYYYMMDD : Option Nat
  failureReportDateYYYYMMDD : Option Nat
  failureReportBeforeMonthEnd : Prop
  failureReportSubmittedToParliament : Prop
  failureReportIncludesReasons : Prop
  failureReportAuthority : DVASection19AReportingAuthority
  subsequentReportsAtParliamentDeterminedIntervals : Prop
  instrumentFinalisedAfterLateSubmission : Prop
  instrumentValid : Prop

def DVASection19ASubmissionDeadlineApplies
    (f : DVASection19AParliamentarySubmissionFacts) : Prop :=
  match f.instrumentKind with
  | .directivesUnder18A | .directivesUnder18B => True
  | .regulationsUnder19 =>
      f.instrumentNecessaryOrRequiredForProperImplementationAndAdministration

def DVASection19AFailureToSubmitWithin12Months
    (f : DVASection19AParliamentarySubmissionFacts) : Prop :=
  DVASection19ASubmissionDeadlineApplies f ∧
    (match f.submissionDateYYYYMMDD with
     | none => True
     | some date => date > dvaSection19A12MonthSubmissionDeadlineYYYYMMDD)

def DVASection19AFailureReportCompliant
    (f : DVASection19AParliamentarySubmissionFacts) : Prop :=
  DVASection19AFailureToSubmitWithin12Months f →
    (∃ reportDate,
      f.failureReportDateYYYYMMDD = some reportDate ∧
      dvaSection19A12MonthSubmissionDeadlineYYYYMMDD < reportDate ∧
      reportDate ≤ dvaSection19AFailureReportDeadlineYYYYMMDD ∧
      f.failureReportBeforeMonthEnd ∧
      f.failureReportSubmittedToParliament ∧
      f.failureReportIncludesReasons ∧
      DVASection19AReportingAuthorityMatches
        f.instrumentKind f.failureReportAuthority ∧
      f.subsequentReportsAtParliamentDeterminedIntervals)

def DVASection19ALateSubmissionValidityPreserved
    (f : DVASection19AParliamentarySubmissionFacts) : Prop :=
  (DVASection19AFailureToSubmitWithin12Months f ∧
    f.submissionDateYYYYMMDD.isSome ∧
    f.instrumentFinalisedAfterLateSubmission) →
      f.instrumentValid

theorem dva_s19a_failure_to_submit_requires_report_and_reasons
    (f : DVASection19AParliamentarySubmissionFacts)
    (h : DVASection19AFailureReportCompliant f)
    (hFailure : DVASection19AFailureToSubmitWithin12Months f) :
    ∃ reportDate,
      f.failureReportDateYYYYMMDD = some reportDate ∧
      dvaSection19A12MonthSubmissionDeadlineYYYYMMDD < reportDate ∧
      reportDate ≤ dvaSection19AFailureReportDeadlineYYYYMMDD ∧
      f.failureReportBeforeMonthEnd ∧
      f.failureReportSubmittedToParliament ∧
      f.failureReportIncludesReasons ∧
      DVASection19AReportingAuthorityMatches f.instrumentKind f.failureReportAuthority ∧
      f.subsequentReportsAtParliamentDeterminedIntervals :=
  h hFailure

theorem dva_s19a_late_submission_does_not_invalidate_late_issued_or_made_instrument
    (f : DVASection19AParliamentarySubmissionFacts)
    (h : DVASection19ALateSubmissionValidityPreserved f)
    (hFailure : DVASection19AFailureToSubmitWithin12Months f)
    (hSubmitted : f.submissionDateYYYYMMDD.isSome)
    (hFinalised : f.instrumentFinalisedAfterLateSubmission) :
    f.instrumentValid :=
  h ⟨hFailure,hSubmitted,hFinalised⟩

private def s19ADirectivesOnTime : DVASection19AParliamentarySubmissionFacts :=
  { instrumentKind := .directivesUnder18A
    instrumentNecessaryOrRequiredForProperImplementationAndAdministration := True
    submissionDateYYYYMMDD := some 20230125
    failureReportDateYYYYMMDD := none
    failureReportBeforeMonthEnd := False
    failureReportSubmittedToParliament := False
    failureReportIncludesReasons := False
    failureReportAuthority := .directorGeneral18A
    subsequentReportsAtParliamentDeterminedIntervals := False
    instrumentFinalisedAfterLateSubmission := False
    instrumentValid := True }

private def s19ALateDirectives : DVASection19AParliamentarySubmissionFacts :=
  { instrumentKind := .directivesUnder18A
    instrumentNecessaryOrRequiredForProperImplementationAndAdministration := True
    submissionDateYYYYMMDD := some 20230210
    failureReportDateYYYYMMDD := some 20230228
    failureReportBeforeMonthEnd := True
    failureReportSubmittedToParliament := True
    failureReportIncludesReasons := True
    failureReportAuthority := .directorGeneral18A
    subsequentReportsAtParliamentDeterminedIntervals := True
    instrumentFinalisedAfterLateSubmission := True
    instrumentValid := True }

private def s19ALateRegulations : DVASection19AParliamentarySubmissionFacts :=
  { instrumentKind := .regulationsUnder19
    instrumentNecessaryOrRequiredForProperImplementationAndAdministration := True
    submissionDateYYYYMMDD := some 20230301
    failureReportDateYYYYMMDD := some 20230228
    failureReportBeforeMonthEnd := True
    failureReportSubmittedToParliament := True
    failureReportIncludesReasons := True
    failureReportAuthority := .minister
    subsequentReportsAtParliamentDeterminedIntervals := True
    instrumentFinalisedAfterLateSubmission := True
    instrumentValid := True }

example : ¬ DVASection19AFailureToSubmitWithin12Months s19ADirectivesOnTime := by
  simp [DVASection19AFailureToSubmitWithin12Months,
    s19ADirectivesOnTime,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD]

example : ¬ DVASection19AFailureToSubmitWithin12Months
    { s19ADirectivesOnTime with submissionDateYYYYMMDD := some 20230125 } := by
  simp [DVASection19AFailureToSubmitWithin12Months,
    s19ADirectivesOnTime,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD]

example : DVASection19AFailureToSubmitWithin12Months
    { s19ADirectivesOnTime with submissionDateYYYYMMDD := some 20230126 } := by
  simp [DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    s19ADirectivesOnTime,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD]

example : ¬ DVASection19AFailureReportCompliant
    { s19ALateDirectives with failureReportBeforeMonthEnd := False } := by
  simp [DVASection19AFailureReportCompliant,
    DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    DVASection19AReportingAuthorityMatches,
    s19ALateDirectives,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD,
    dvaSection19AFailureReportDeadlineYYYYMMDD]

example : DVASection19AFailureToSubmitWithin12Months
    { s19ADirectivesOnTime with submissionDateYYYYMMDD := some 20230126 } := by
  simp [DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    s19ADirectivesOnTime,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD]

example : DVASection19AFailureReportCompliant s19ALateDirectives := by
  simp [DVASection19AFailureReportCompliant,
    DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    DVASection19AReportingAuthorityMatches,
    s19ALateDirectives,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD,
    dvaSection19AFailureReportDeadlineYYYYMMDD]

example : DVASection19AFailureReportCompliant s19ALateRegulations := by
  simp [DVASection19AFailureReportCompliant,
    DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    DVASection19AReportingAuthorityMatches,
    s19ALateRegulations,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD,
    dvaSection19AFailureReportDeadlineYYYYMMDD]

example : ¬ DVASection19AFailureReportCompliant
    { s19ALateDirectives with failureReportIncludesReasons := False } := by
  simp [DVASection19AFailureReportCompliant,
    DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    DVASection19AReportingAuthorityMatches,
    s19ALateDirectives,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD,
    dvaSection19AFailureReportDeadlineYYYYMMDD]

example : ¬ DVASection19AFailureReportCompliant
    { s19ALateDirectives with failureReportDateYYYYMMDD := some 20230301 } := by
  simp [DVASection19AFailureReportCompliant,
    DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    DVASection19AReportingAuthorityMatches,
    s19ALateDirectives,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD,
    dvaSection19AFailureReportDeadlineYYYYMMDD]

example : DVASection19ALateSubmissionValidityPreserved s19ALateDirectives := by
  simp [DVASection19ALateSubmissionValidityPreserved,
    DVASection19AFailureToSubmitWithin12Months,
    s19ALateDirectives,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD]

example : DVASection19ALateSubmissionValidityPreserved s19ALateRegulations := by
  simp [DVASection19ALateSubmissionValidityPreserved,
    DVASection19AFailureToSubmitWithin12Months,
    s19ALateRegulations,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD]

private def s19ANonRequiredRegulations : DVASection19AParliamentarySubmissionFacts :=
  { instrumentKind := .regulationsUnder19
    instrumentNecessaryOrRequiredForProperImplementationAndAdministration := False
    submissionDateYYYYMMDD := none
    failureReportDateYYYYMMDD := none
    failureReportBeforeMonthEnd := False
    failureReportSubmittedToParliament := False
    failureReportIncludesReasons := False
    failureReportAuthority := .minister
    subsequentReportsAtParliamentDeterminedIntervals := False
    instrumentFinalisedAfterLateSubmission := False
    instrumentValid := True }

example : ¬ DVASection19AFailureToSubmitWithin12Months
    s19ANonRequiredRegulations := by
  simp [DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    DVASection19AReportingAuthorityMatches,
    s19ANonRequiredRegulations]


private def s19BLateDirectives : DVASection19AParliamentarySubmissionFacts :=
  { instrumentKind := .directivesUnder18B
    instrumentNecessaryOrRequiredForProperImplementationAndAdministration := True
    submissionDateYYYYMMDD := some 20230210
    failureReportDateYYYYMMDD := some 20230228
    failureReportBeforeMonthEnd := True
    failureReportSubmittedToParliament := True
    failureReportIncludesReasons := True
    failureReportAuthority := .directorGeneral18B .health
    subsequentReportsAtParliamentDeterminedIntervals := True
    instrumentFinalisedAfterLateSubmission := True
    instrumentValid := True }

example : DVASection19AFailureReportCompliant s19BLateDirectives := by
  simp [DVASection19AFailureReportCompliant,
    DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    DVASection19AReportingAuthorityMatches,
    s19BLateDirectives,dvaSection19A12MonthSubmissionDeadlineYYYYMMDD,
    dvaSection19AFailureReportDeadlineYYYYMMDD]

example : ¬ DVASection19AReportingAuthorityMatches
    .directivesUnder18A .minister := by
  simp [DVASection19AReportingAuthorityMatches]


end DomesticViolenceAct
