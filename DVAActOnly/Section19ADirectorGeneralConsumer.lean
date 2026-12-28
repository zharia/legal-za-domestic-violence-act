import DVAActOnly.Section18ADirectives
import DVAActOnly.Section19AParliamentaryDeadlines
import DVAActOnly.DirectorGeneral

namespace DomesticViolenceAct

/-!
# DVA section 1 Director-General — section 19A reporting authority for s 18A directives

The s 19A reporting authority for late/absent submission of s 18A directives
is the Director-General responsible under s 18A. Section 18A expressly uses
the DVA-defined Director-General: Justice and Constitutional Development.
This bridge joins those two DVA provisions. It does not conflate the
separately named responsible Directors-General under s 18B with the defined
section 1 office, and it imports no external office/appointment law.
-/

structure DVASection19A18ADirectorGeneralLinkFacts where
  submissionFacts : DVASection19AParliamentarySubmissionFacts
  directiveEventFacts : DVASection18ADirectiveEventFacts

def DVASection19A18ADirectorGeneralLinked
    (f : DVASection19A18ADirectorGeneralLinkFacts) : Prop :=
  DVASection19AFailureReportCompliant f.submissionFacts ∧
  f.submissionFacts.instrumentKind = .directivesUnder18A ∧
  DVASection18ADirectiveEventCompliant f.directiveEventFacts ∧
  f.directiveEventFacts.eventDateYYYYMMDD ≥ 20230414 ∧
  f.directiveEventFacts.eventOccurs ∧
  f.directiveEventFacts.directorGeneralOffice =
    dvaSection1DirectorGeneralOffice ∧
  (DVASection19AFailureToSubmitWithin12Months f.submissionFacts →
    f.submissionFacts.failureReportAuthority = .directorGeneral18A)

theorem dva_s19a_s18a_reporting_authority_uses_DVA_defined_director_general
    (f : DVASection19A18ADirectorGeneralLinkFacts)
    (h : DVASection19A18ADirectorGeneralLinked f) :
    f.directiveEventFacts.directorGeneralOffice =
      .justiceAndConstitutionalDevelopment ∧
    (DVASection19AFailureToSubmitWithin12Months f.submissionFacts →
      f.submissionFacts.failureReportAuthority = .directorGeneral18A) :=
  ⟨h.2.2.2.2.2.1,h.2.2.2.2.2.2⟩

private def s19ADirectorGeneralEvent : DVASection18ADirectiveEventFacts :=
  { eventDateYYYYMMDD := 20230414
    action := .issue
    eventOccurs := True
    directorGeneralOffice := .justiceAndConstitutionalDevelopment
    directorGeneralPerformsAction := True
    directiveRequiresClerksOfCourtToComply := True
    directiveAppliesToClerkFunctionsUnderThisAct := True
    directivesPublishedInGazette := True
    ministerFacts := {
      personIdentity := 19
      isCabinetMember := True
      responsibleForAdministrationOfJustice := True }
    ministerSubmittingIdentity := 19
    ministerSubmittedDirectivesToParliament := True
    submissionBeforeDirectivesTakeEffect := True
    disciplinaryStepsAdequateForClerk := fun _ => True }

private def s19ALate18ADirectiveLinked :
    DVASection19A18ADirectorGeneralLinkFacts :=
  { submissionFacts := {
      instrumentKind := .directivesUnder18A
      instrumentNecessaryOrRequiredForProperImplementationAndAdministration := True
      submissionDateYYYYMMDD := some 20230210
      failureReportDateYYYYMMDD := some 20230228
      failureReportSubmittedToParliament := True
      failureReportIncludesReasons := True
      failureReportAuthority := .directorGeneral18A
      subsequentReportsAtParliamentDeterminedIntervals := True
      instrumentFinalisedAfterLateSubmission := True
      instrumentValid := True }
    directiveEventFacts := s19ADirectorGeneralEvent }

example : DVASection19A18ADirectorGeneralLinked
    s19ALate18ADirectiveLinked := by
  simp [DVASection19A18ADirectorGeneralLinked,
    DVASection19AFailureReportCompliant,
    DVASection19AFailureToSubmitWithin12Months,
    DVASection19ASubmissionDeadlineApplies,
    DVASection19AReportingAuthorityMatches,
    DVASection18ADirectiveEventCompliant,
    DVASection1MinisterQualifies,
    s19ALate18ADirectiveLinked,s19ADirectorGeneralEvent,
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
    DVASection18ADirectiveEventCompliant,
    DVASection1MinisterQualifies,
    s19ALate18ADirectiveLinked,s19ADirectorGeneralEvent,
    dvaSection19A12MonthSubmissionDeadlineYYYYMMDD,
    dvaSection19AFailureReportDeadlineYYYYMMDD,
    dvaSection1DirectorGeneralOffice]

end DomesticViolenceAct
