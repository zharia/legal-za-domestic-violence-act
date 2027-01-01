import DVAActOnly.Section19AParliamentaryDeadlines
import DVAActOnly.DirectorGeneral

namespace DomesticViolenceAct

/-!
# DVA section 19A — Director-General reporting authority for s 18A directives

Section 19A(1)(b) expressly assigns the failure-report duty for s 18A
directives to the Director-General responsible under s 18A. This bridge
identifies that office using the DVA's own defined Director-General term.
It does not require a directive event to have occurred and does not import
or infer the proclamation-dependent commencement of s 18A.
-/

structure DVASection19A18ADirectorGeneralLinkFacts where
  submissionFacts : DVASection19AParliamentarySubmissionFacts
  responsibleDirectorGeneralOffice : DVASection1DirectorGeneralOffice

def DVASection19A18ADirectorGeneralLinked
    (f : DVASection19A18ADirectorGeneralLinkFacts) : Prop :=
  DVASection19AFailureReportCompliant f.submissionFacts ∧
  f.submissionFacts.instrumentKind = .directivesUnder18A ∧
  f.responsibleDirectorGeneralOffice = dvaSection1DirectorGeneralOffice ∧
  (DVASection19AFailureToSubmitWithin12Months f.submissionFacts →
    f.submissionFacts.failureReportAuthority = .directorGeneral18A)

theorem dva_s19a_s18a_reporting_authority_uses_DVA_defined_director_general
    (f : DVASection19A18ADirectorGeneralLinkFacts)
    (h : DVASection19A18ADirectorGeneralLinked f) :
    f.responsibleDirectorGeneralOffice =
        .justiceAndConstitutionalDevelopment ∧
    (DVASection19AFailureToSubmitWithin12Months f.submissionFacts →
      f.submissionFacts.failureReportAuthority = .directorGeneral18A) :=
  ⟨h.2.2.1, h.2.2.2⟩

private def s19ALate18ADirectiveLinked :
    DVASection19A18ADirectorGeneralLinkFacts :=
  { submissionFacts := {
      instrumentKind := .directivesUnder18A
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
    responsibleDirectorGeneralOffice := dvaSection1DirectorGeneralOffice }

example : DVASection19A18ADirectorGeneralLinked
    s19ALate18ADirectiveLinked := by
  simp [DVASection19A18ADirectorGeneralLinked,
    DVASection19AFailureReportCompliant,
    DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    DVASection19AReportingAuthorityMatches,
    s19ALate18ADirectiveLinked,
    dvaSection19A12MonthSubmissionDeadlineYYYYMMDD,
    dvaSection19AFailureReportDeadlineYYYYMMDD,
    dvaSection1DirectorGeneralOffice]

example : ¬ DVASection19A18ADirectorGeneralLinked
    { s19ALate18ADirectiveLinked with
      submissionFacts := {
        s19ALate18ADirectiveLinked.submissionFacts with
        failureReportAuthority := .minister } } := by
  simp [DVASection19A18ADirectorGeneralLinked,
    DVASection19AFailureReportCompliant,
    DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    DVASection19AReportingAuthorityMatches,
    s19ALate18ADirectiveLinked,
    dvaSection19A12MonthSubmissionDeadlineYYYYMMDD,
    dvaSection19AFailureReportDeadlineYYYYMMDD,
    dvaSection1DirectorGeneralOffice]

end DomesticViolenceAct
