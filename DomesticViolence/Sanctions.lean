import DomesticViolence.Regulations

namespace DomesticViolenceAct

/-- Preamble principles are interpretive context, not stand-alone causes of
action or mechanically decisive rules. -/
inductive PreamblePrinciple
  | domesticViolenceIsSeriousSocialEvil
  | equalityAndFreedomAndSecurity
  | internationalCommitmentsToEndViolence
  | maximumProtectionForVictims
  | fullEffectByOrgansOfState
  deriving DecidableEq, Repr

def preamblePrinciples : List PreamblePrinciple :=
  [.domesticViolenceIsSeriousSocialEvil,.equalityAndFreedomAndSecurity,
   .internationalCommitmentsToEndViolence,.maximumProtectionForVictims,
   .fullEffectByOrgansOfState]

theorem preamble_principles_count : preamblePrinciples.length = 5 := by decide

/-- Statutory sentencing ceilings. These are maxima and alternatives, not
predictions or automatic sentences. Monetary amounts are rand. -/
structure PenaltyProfile where
  statutoryAnchor : String
  maximumImprisonmentMonths : Option Nat
  maximumFineRand : Option Nat
  fineAvailable : Bool
  imprisonmentAvailable : Bool
  mayImposeBoth : Bool
  deriving Repr

def penaltyProfiles : List PenaltyProfile :=
  [ ⟨"s 17(1)(a), first conviction",some 60,none,true,true,true⟩,
    ⟨"s 17(1)(a), second or subsequent conviction",some 120,none,true,true,false⟩,
    ⟨"s 17(1)(b)-(d), first conviction",some 24,none,true,true,true⟩,
    ⟨"s 17(1)(b)-(d), second or subsequent conviction",some 48,none,true,true,true⟩,
    ⟨"s 17(2)",some 6,none,true,true,true⟩,
    ⟨"s 17(3)(a), ECSP",none,some 10000,true,false,false⟩,
    ⟨"s 17(3)(b), ECSP employee",some 6,none,true,true,true⟩,
    ⟨"s 17(4)",some 3,none,true,true,true⟩,
    ⟨"s 19(2)(c), regulation offence",some 12,none,true,true,false⟩ ]

theorem penalty_profiles_count : penaltyProfiles.length = 9 := by decide

/-- Section 19A uses calendar months from assent, not a 365-day approximation. -/
structure ParliamentaryInstrumentDeadline where
  monthsFromAssent : Nat
  failureReportedByEndOfFollowingMonth : Prop
  deriving Repr

def InstrumentSubmittedWithinTwelveMonths
    (d : ParliamentaryInstrumentDeadline) : Prop :=
  d.monthsFromAssent ≤ 12

def LateInstrumentReportingCompliant
    (d : ParliamentaryInstrumentDeadline) : Prop :=
  12 < d.monthsFromAssent → d.failureReportedByEndOfFollowingMonth

/-- The Domestic Violence Amendment Act 14 of 2021 was assented to on
25 January 2022 and published on 28 January 2022. Section 19A's twelve-month
period therefore expired on 25 January 2023; a failure report was due before
the end of February 2023. -/
structure StatutoryCalendarDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def domesticViolenceAmendmentAssentDate : StatutoryCalendarDate :=
  ⟨2022, 1, 25⟩

def section19ASubmissionDeadline : StatutoryCalendarDate :=
  ⟨2023, 1, 25⟩

def section19AFailureReportDeadline : StatutoryCalendarDate :=
  ⟨2023, 2, 28⟩

inductive Section19AInstrument
  | section18ADirectives
  | section18BDirectives
  | implementationRegulations
  deriving DecidableEq, Repr

inductive Section19AResponsibleOffice
  | directorGeneralJustice
  | fiveDepartmentDirectorsGeneral
  | ministerResponsibleForJustice
  deriving DecidableEq, Repr

def Section19AInstrument.responsibleOffice :
    Section19AInstrument → Section19AResponsibleOffice
  | .section18ADirectives => .directorGeneralJustice
  | .section18BDirectives => .fiveDepartmentDirectorsGeneral
  | .implementationRegulations => .ministerResponsibleForJustice

theorem section19a_18a_responsibility :
    Section19AInstrument.section18ADirectives.responsibleOffice =
      .directorGeneralJustice := rfl

theorem section19a_18b_responsibility :
    Section19AInstrument.section18BDirectives.responsibleOffice =
      .fiveDepartmentDirectorsGeneral := rfl

theorem section19a_regulation_responsibility :
    Section19AInstrument.implementationRegulations.responsibleOffice =
      .ministerResponsibleForJustice := rfl

/-- Section 19A's submission and failure-report duties are alternatives:
timely submission satisfies the deadline; otherwise the responsible office
must report the failure and reasons by the statutory reporting date. -/
structure Section19AComplianceFacts where
  instrument : Section19AInstrument
  submittedToParliamentWithinTwelveMonths : Prop
  failureAndReasonsReportedByDeadline : Prop
  laterSubmittedToParliament : Prop
  laterIssuedOrMade : Prop

def Section19AReportingDutySatisfied (f : Section19AComplianceFacts) : Prop :=
  f.submittedToParliamentWithinTwelveMonths ∨
    f.failureAndReasonsReportedByDeadline

/-- Section 19A(1)(c) and (2)(c) preserve validity of a later-submitted
directive or regulation, provided the instrument is thereafter issued/made
in accordance with its enabling provision. This does not excuse the
separate failure-report duty. -/
def LateInstrumentValidlyCompleted (f : Section19AComplianceFacts) : Prop :=
  f.laterSubmittedToParliament ∧ f.laterIssuedOrMade

theorem section19a_timely_submission_or_failure_report
    (f : Section19AComplianceFacts)
    (h : Section19AReportingDutySatisfied f) :
    f.submittedToParliamentWithinTwelveMonths ∨
      f.failureAndReasonsReportedByDeadline := h

theorem section19a_late_instrument_can_be_valid
    (f : Section19AComplianceFacts)
    (h : LateInstrumentValidlyCompleted f) :
    f.laterSubmittedToParliament ∧ f.laterIssuedOrMade := h

theorem section19a_late_completion_does_not_imply_timely_submission
    (f : Section19AComplianceFacts)
    (hLate : f.laterSubmittedToParliament)
    (hNotTimely : ¬ f.submittedToParliamentWithinTwelveMonths) :
    f.laterSubmittedToParliament ∧
      ¬ f.submittedToParliamentWithinTwelveMonths := ⟨hLate,hNotTimely⟩

theorem section19a_dates_are_source_anchored :
    domesticViolenceAmendmentAssentDate = ⟨2022,1,25⟩ ∧
    section19ASubmissionDeadline = ⟨2023,1,25⟩ ∧
    section19AFailureReportDeadline = ⟨2023,2,28⟩ := by
  decide

theorem parliamentary_submission_twelve_month_limit
    (d : ParliamentaryInstrumentDeadline)
    (h : InstrumentSubmittedWithinTwelveMonths d) :
    d.monthsFromAssent ≤ 12 := h

/-- R.3283 (GG 48419, 14 April 2023) determines R200 under s 9(3)(i).
The amount is versioned and must be rechecked against later Gazettes. -/
def weaponForfeitureValueThresholdRand : Nat := 200
def weaponThresholdEffectiveFrom : String := "14 April 2023"

/-- Section 9(3) makes forfeiture a judicial discretion where a listed ground
exists; forfeiture is not automatic. The low-value limb also requires the
court's opinion that the weapon is below the gazetted amount. -/
structure DangerousObjectDisposition where
  weaponValueRand : Nat
  courtConsidersValueBelowThreshold : Prop
  noReturnOrderedWithinTwelveMonths : Prop
  forfeitureNecessaryForSafety : Prop
  courtOrdersReturn : Prop
  returnConditionsSatisfied : Prop

def BelowGazettedWeaponValueThreshold
    (d : DangerousObjectDisposition) : Prop :=
  d.courtConsidersValueBelowThreshold ∧
    d.weaponValueRand < weaponForfeitureValueThresholdRand

def CourtMayOrderForfeiture (d : DangerousObjectDisposition) : Prop :=
  BelowGazettedWeaponValueThreshold d ∨
  d.noReturnOrderedWithinTwelveMonths ∨ d.forfeitureNecessaryForSafety

def CourtMayReturnDangerousObject (d : DangerousObjectDisposition) : Prop :=
  d.courtOrdersReturn ∧ d.returnConditionsSatisfied

theorem forfeiture_requires_one_statutory_ground
    (d : DangerousObjectDisposition) (h : CourtMayOrderForfeiture d) :
    BelowGazettedWeaponValueThreshold d ∨
    d.noReturnOrderedWithinTwelveMonths ∨
    d.forfeitureNecessaryForSafety := h


/-!
## Section 19A — responsible offices and continuing failure reports

This refinement identifies each issuing office separately, makes the initial
failure report conditional on missing the twelve-month deadline, and models
later reports only at intervals Parliament has determined. It does not invent
the content or frequency of any missing parliamentary record.
-/

inductive Section19AReportingOffice
  | directorGeneralJustice18A
  | directorGeneralHealth18B
  | directorGeneralSocialDevelopment18B
  | directorGeneralBasicEducation18B
  | directorGeneralHigherEducation18B
  | directorGeneralCommunications18B
  | ministerResponsibleForJusticeRegulations
  deriving DecidableEq, Repr

def section19ADirectiveReportingOffices : List Section19AReportingOffice :=
  [ .directorGeneralJustice18A
  , .directorGeneralHealth18B
  , .directorGeneralSocialDevelopment18B
  , .directorGeneralBasicEducation18B
  , .directorGeneralHigherEducation18B
  , .directorGeneralCommunications18B ]

def section19AReportingOffices : List Section19AReportingOffice :=
  section19ADirectiveReportingOffices ++
    [.ministerResponsibleForJusticeRegulations]

theorem section19a_six_directive_reporting_offices :
    section19ADirectiveReportingOffices.length = 6 := by decide

theorem section19a_seven_reporting_offices_including_minister :
    section19AReportingOffices.length = 7 := by decide

structure Section19AFailureReportFacts where
  office : Section19AReportingOffice
  /-- Correlation token for the Director-General who performs the report duty. -/
  reportingDirectorGeneralIdentity : Nat
  failedToSubmitWithinTwelveMonths : Prop
  reportOfFailureAndReasonsSubmittedBy28February2023 : Prop
  laterReportIntervalsDeterminedByParliament : Prop
  reportsAtEachParliamentDeterminedIntervalSubmitted : Prop
  instrumentLaterSubmitted : Prop
  instrumentThereafterIssuedOrMade : Prop

def Section19AInitialFailureReportCompliant
    (f : Section19AFailureReportFacts) : Prop :=
  f.failedToSubmitWithinTwelveMonths →
    f.reportOfFailureAndReasonsSubmittedBy28February2023

def Section19AContinuingReportsCompliant
    (f : Section19AFailureReportFacts) : Prop :=
  f.failedToSubmitWithinTwelveMonths →
    (f.laterReportIntervalsDeterminedByParliament →
      f.reportsAtEachParliamentDeterminedIntervalSubmitted)

def Section19ALateInstrumentValidityPreserved
    (f : Section19AFailureReportFacts) : Prop :=
  f.instrumentLaterSubmitted ∧ f.instrumentThereafterIssuedOrMade

theorem section19a_failure_triggers_initial_report
    (f : Section19AFailureReportFacts)
    (h : Section19AInitialFailureReportCompliant f)
    (missed : f.failedToSubmitWithinTwelveMonths) :
    f.reportOfFailureAndReasonsSubmittedBy28February2023 :=
  h missed

theorem section19a_continuing_reports_follow_parliament_intervals
    (f : Section19AFailureReportFacts)
    (h : Section19AContinuingReportsCompliant f)
    (missed : f.failedToSubmitWithinTwelveMonths)
    (intervals : f.laterReportIntervalsDeterminedByParliament) :
    f.reportsAtEachParliamentDeterminedIntervalSubmitted :=
  h missed intervals

theorem section19a_late_issuance_does_not_cure_initial_reporting_failure
    (f : Section19AFailureReportFacts)
    (h : Section19AInitialFailureReportCompliant f)
    (missed : f.failedToSubmitWithinTwelveMonths)
    (late : f.instrumentLaterSubmitted) :
    f.reportOfFailureAndReasonsSubmittedBy28February2023 ∧
      f.instrumentLaterSubmitted :=
  ⟨h missed, late⟩

theorem section19a_reporting_dates_are_28_february_2023 :
    section19AFailureReportDeadline = ⟨2023,2,28⟩ := by decide

/-- Section 19A(2) applies to regulations necessary or required for proper
implementation and administration; the model does not assume every power
to make regulations necessarily had to be exercised. -/
structure Section19ARegulationScopeFacts where
  /-- Correlation token for the Minister responsible for the regulation report. -/
  responsibleMinisterIdentity : Nat
  regulationNecessaryOrRequiredForImplementation : Prop
  submittedToParliamentWithinTwelveMonths : Prop
  failureAndReasonsReportedByDeadline : Prop
  laterReportIntervalsDeterminedByParliament : Prop
  reportsAtEachParliamentDeterminedIntervalSubmitted : Prop
  laterSubmittedToParliament : Prop
  thereafterMade : Prop

def Section19ARegulationDutySatisfied
    (f : Section19ARegulationScopeFacts) : Prop :=
  f.regulationNecessaryOrRequiredForImplementation →
    (f.submittedToParliamentWithinTwelveMonths ∨
      (f.failureAndReasonsReportedByDeadline ∧
        (f.laterReportIntervalsDeterminedByParliament →
          f.reportsAtEachParliamentDeterminedIntervalSubmitted)))

theorem section19a_regulation_reporting_is_scope_conditioned
    (f : Section19ARegulationScopeFacts)
    (h : Section19ARegulationDutySatisfied f)
    (scope : f.regulationNecessaryOrRequiredForImplementation) :
    f.submittedToParliamentWithinTwelveMonths ∨
      (f.failureAndReasonsReportedByDeadline ∧
        (f.laterReportIntervalsDeterminedByParliament →
          f.reportsAtEachParliamentDeterminedIntervalSubmitted)) :=
  h scope

theorem section19a_late_regulations_may_be_made_after_submission
    (f : Section19ARegulationScopeFacts)
    (h : f.laterSubmittedToParliament ∧ f.thereafterMade) :
    f.laterSubmittedToParliament ∧ f.thereafterMade := h

/-- Section 19A(2)(b)'s reporting route is performed by the Minister defined
in section 1; the represented Minister must be the same office-holder as the
person responsible for the report. -/
structure Section19ARegulationReportingDefinitionLink where
  qualification : MinisterQualification
  ministerIdentity : Nat
  facts : Section19ARegulationScopeFacts

def Section19ARegulationReportingDefinitionLinkedCompliant
    (link : Section19ARegulationReportingDefinitionLink) : Prop :=
  Section19ARegulationDutySatisfied link.facts ∧
    (link.facts.regulationNecessaryOrRequiredForImplementation →
      (link.ministerIdentity = link.facts.responsibleMinisterIdentity ∧
        IsDvaMinister link.qualification))

theorem section19a_regulation_reporting_requires_statutory_minister
    (link : Section19ARegulationReportingDefinitionLink)
    (h : Section19ARegulationReportingDefinitionLinkedCompliant link)
    (scope : link.facts.regulationNecessaryOrRequiredForImplementation) :
    IsDvaMinister link.qualification :=
  (h.2 scope).2

theorem section19a_regulation_reporting_requires_same_minister_identity
    (link : Section19ARegulationReportingDefinitionLink)
    (h : Section19ARegulationReportingDefinitionLinkedCompliant link)
    (scope : link.facts.regulationNecessaryOrRequiredForImplementation) :
    link.ministerIdentity = link.facts.responsibleMinisterIdentity :=
  (h.2 scope).1

theorem section19a_regulation_reporting_rejects_identity_mismatch
    (link : Section19ARegulationReportingDefinitionLink)
    (h : Section19ARegulationReportingDefinitionLinkedCompliant link)
    (scope : link.facts.regulationNecessaryOrRequiredForImplementation)
    (hMismatch :
      link.ministerIdentity ≠ link.facts.responsibleMinisterIdentity) : False :=
  hMismatch (section19a_regulation_reporting_requires_same_minister_identity link h scope)

theorem section19a_regulation_reporting_preserves_continuing_reports
    (link : Section19ARegulationReportingDefinitionLink)
    (h : Section19ARegulationReportingDefinitionLinkedCompliant link)
    (scope : link.facts.regulationNecessaryOrRequiredForImplementation)
    (late : ¬ link.facts.submittedToParliamentWithinTwelveMonths)
    (intervals : link.facts.laterReportIntervalsDeterminedByParliament) :
    link.facts.reportsAtEachParliamentDeterminedIntervalSubmitted :=
  (h.1 scope).resolve_left (fun timely => False.elim (late timely)) |>.2 intervals


/-- Section 19A(1)(b) assigns the failure-report duty for section 18A
directives to the Director-General responsible for issuing them. The
responsible office-holder is linked to the DVA section 1 definition; the
model does not infer identity from an office label alone. -/
structure Section19A18AReportingDefinitionLink where
  qualification : DirectorGeneralQualification
  qualificationIdentity : Nat
  facts : Section19AFailureReportFacts

def Section19A18AReportingDefinitionLinkedCompliant
    (link : Section19A18AReportingDefinitionLink) : Prop :=
  Section19AInitialFailureReportCompliant link.facts ∧
    Section19AContinuingReportsCompliant link.facts ∧
    (link.facts.failedToSubmitWithinTwelveMonths →
      (link.facts.office = .directorGeneralJustice18A ∧
        link.qualificationIdentity = link.facts.reportingDirectorGeneralIdentity ∧
        IsDvaDirectorGeneral link.qualification))

theorem section19a_18a_failure_report_requires_statutory_director_general
    (link : Section19A18AReportingDefinitionLink)
    (h : Section19A18AReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths) :
    IsDvaDirectorGeneral link.qualification :=
  (h.2.2 missed).2.2

theorem section19a_18a_reporting_requires_same_director_general_identity
    (link : Section19A18AReportingDefinitionLink)
    (h : Section19A18AReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths) :
    link.qualificationIdentity = link.facts.reportingDirectorGeneralIdentity :=
  (h.2.2 missed).2.1

theorem section19a_18a_reporting_rejects_identity_mismatch
    (link : Section19A18AReportingDefinitionLink)
    (h : Section19A18AReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths)
    (hMismatch :
      link.qualificationIdentity ≠ link.facts.reportingDirectorGeneralIdentity) : False :=
  hMismatch (section19a_18a_reporting_requires_same_director_general_identity link h missed)

theorem section19a_18a_reporting_link_preserves_initial_report_duty
    (link : Section19A18AReportingDefinitionLink)
    (h : Section19A18AReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths) :
    link.facts.reportOfFailureAndReasonsSubmittedBy28February2023 :=
  h.1 missed

theorem section19a_18a_reporting_link_preserves_continuing_reports
    (link : Section19A18AReportingDefinitionLink)
    (h : Section19A18AReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths)
    (intervals : link.facts.laterReportIntervalsDeterminedByParliament) :
    link.facts.reportsAtEachParliamentDeterminedIntervalSubmitted :=
  h.2.1 missed intervals


/-!
## Section 19A(1)(b) — section 18B departmental reporting actors

The five Directors-General named in section 18B are distinct departmental
office-holders. They must not be collapsed into the section 1 defined
“Director-General”, which is specifically the Justice and Constitutional
Development office-holder.
-/

/-- The five departmental offices expressly responsible for section 18B
directives and the corresponding section 19A(1)(b) reporting route. -/
inductive Section18BDepartmentalDirectorGeneral
  | health
  | socialDevelopment
  | basicEducation
  | higherEducationAndTraining
  | communicationsAndDigitalTechnologies
  deriving DecidableEq, Repr

/-- Evidence that a person holds one or more of the five named departmental
Director-General offices. These qualifications are kept separate from the
Act's defined Justice Director-General qualification. -/
structure Section18BDepartmentalDirectorGeneralQualification where
  isDirectorGeneralHealth : Prop
  isDirectorGeneralSocialDevelopment : Prop
  isDirectorGeneralBasicEducation : Prop
  isDirectorGeneralHigherEducationAndTraining : Prop
  isDirectorGeneralCommunicationsAndDigitalTechnologies : Prop

def Section18BDepartmentalDirectorGeneralQualified
    (q : Section18BDepartmentalDirectorGeneralQualification) :
    Section18BDepartmentalDirectorGeneral → Prop
  | .health => q.isDirectorGeneralHealth
  | .socialDevelopment => q.isDirectorGeneralSocialDevelopment
  | .basicEducation => q.isDirectorGeneralBasicEducation
  | .higherEducationAndTraining => q.isDirectorGeneralHigherEducationAndTraining
  | .communicationsAndDigitalTechnologies =>
      q.isDirectorGeneralCommunicationsAndDigitalTechnologies

def Section19A18BOfficeQualificationMatches
    (q : Section18BDepartmentalDirectorGeneralQualification) :
    Section19AReportingOffice → Prop
  | .directorGeneralHealth18B =>
      Section18BDepartmentalDirectorGeneralQualified q .health
  | .directorGeneralSocialDevelopment18B =>
      Section18BDepartmentalDirectorGeneralQualified q .socialDevelopment
  | .directorGeneralBasicEducation18B =>
      Section18BDepartmentalDirectorGeneralQualified q .basicEducation
  | .directorGeneralHigherEducation18B =>
      Section18BDepartmentalDirectorGeneralQualified q .higherEducationAndTraining
  | .directorGeneralCommunications18B =>
      Section18BDepartmentalDirectorGeneralQualified q .communicationsAndDigitalTechnologies
  | _ => False

/-- The section 18B reporting actor must correspond to one of the five
departmental offices and the same office-holder responsible for the report.
The initial and Parliament-determined continuing reporting conditions remain
those defined for section 19A(1)(b). -/
structure Section19A18BReportingDefinitionLink where
  qualification : Section18BDepartmentalDirectorGeneralQualification
  qualificationIdentity : Nat
  facts : Section19AFailureReportFacts

def Section19A18BReportingDefinitionLinkedCompliant
    (link : Section19A18BReportingDefinitionLink) : Prop :=
  Section19AInitialFailureReportCompliant link.facts ∧
    Section19AContinuingReportsCompliant link.facts ∧
    (link.facts.failedToSubmitWithinTwelveMonths →
      (link.qualificationIdentity = link.facts.reportingDirectorGeneralIdentity ∧
        Section19A18BOfficeQualificationMatches
          link.qualification link.facts.office))

theorem section19a_18b_reporting_requires_matching_departmental_director_general
    (link : Section19A18BReportingDefinitionLink)
    (h : Section19A18BReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths) :
    Section19A18BOfficeQualificationMatches
      link.qualification link.facts.office :=
  (h.2.2 missed).2

theorem section19a_18b_reporting_requires_same_director_general_identity
    (link : Section19A18BReportingDefinitionLink)
    (h : Section19A18BReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths) :
    link.qualificationIdentity = link.facts.reportingDirectorGeneralIdentity :=
  (h.2.2 missed).1

theorem section19a_18b_reporting_rejects_identity_mismatch
    (link : Section19A18BReportingDefinitionLink)
    (h : Section19A18BReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths)
    (hMismatch :
      link.qualificationIdentity ≠ link.facts.reportingDirectorGeneralIdentity) : False :=
  hMismatch (section19a_18b_reporting_requires_same_director_general_identity link h missed)

theorem section19a_18b_reporting_link_preserves_initial_report_duty
    (link : Section19A18BReportingDefinitionLink)
    (h : Section19A18BReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths) :
    link.facts.reportOfFailureAndReasonsSubmittedBy28February2023 :=
  h.1 missed

theorem section19a_18b_reporting_link_preserves_continuing_reports
    (link : Section19A18BReportingDefinitionLink)
    (h : Section19A18BReportingDefinitionLinkedCompliant link)
    (missed : link.facts.failedToSubmitWithinTwelveMonths)
    (intervals : link.facts.laterReportIntervalsDeterminedByParliament) :
    link.facts.reportsAtEachParliamentDeterminedIntervalSubmitted :=
  h.2.1 missed intervals


/-- Section 9(3)(b): a forfeiture decision is attached to the very weapon
seized under the protection order. The paragraph (b) classification is
required; the low-value limb requires both the court's opinion and a strict
comparison against the dated R.3283 amount. The twelve-month and safety limbs
remain independent alternatives. This predicate constrains an order if made;
it does not require the court to exercise its discretion. -/
structure Section9ForfeitureDecisionFacts where
  weaponIdentity : Nat
  seizedWeaponIdentity : Nat
  weaponFallsWithinDefinitionParagraphB : Prop
  weaponValueRand : Nat
  courtConsidersValueBelowThreshold : Prop
  noReturnOrderWithinTwelveMonths : Prop
  forfeitureInInterestOfSafety : Prop
  courtOrdersForfeitureToState : Prop

def Section9ForfeitureGroundsSatisfied
    (f : Section9ForfeitureDecisionFacts) : Prop :=
  (f.courtConsidersValueBelowThreshold ∧
    f.weaponValueRand < weaponForfeitureValueThresholdRand) ∨
  f.noReturnOrderWithinTwelveMonths ∨
  f.forfeitureInInterestOfSafety

def Section9ForfeitureDecisionCompliant
    (f : Section9ForfeitureDecisionFacts) : Prop :=
  f.weaponIdentity = f.seizedWeaponIdentity ∧
  f.weaponFallsWithinDefinitionParagraphB ∧
  (f.courtOrdersForfeitureToState → Section9ForfeitureGroundsSatisfied f)

theorem section9_forfeiture_requires_same_seized_weapon
    (f : Section9ForfeitureDecisionFacts)
    (h : Section9ForfeitureDecisionCompliant f) :
    f.weaponIdentity = f.seizedWeaponIdentity := h.1

theorem section9_forfeiture_requires_definition_paragraph_b_weapon
    (f : Section9ForfeitureDecisionFacts)
    (h : Section9ForfeitureDecisionCompliant f) :
    f.weaponFallsWithinDefinitionParagraphB := h.2.1

theorem section9_forfeiture_order_requires_a_statutory_ground
    (f : Section9ForfeitureDecisionFacts)
    (h : Section9ForfeitureDecisionCompliant f)
    (hOrder : f.courtOrdersForfeitureToState) :
    Section9ForfeitureGroundsSatisfied f := h.2.2 hOrder

theorem section9_forfeiture_is_not_mandatory
    (f : Section9ForfeitureDecisionFacts)
    (hNoOrder : ¬ f.courtOrdersForfeitureToState)
    (hWeapon : f.weaponIdentity = f.seizedWeaponIdentity)
    (hClass : f.weaponFallsWithinDefinitionParagraphB) :
    Section9ForfeitureDecisionCompliant f := by
  exact ⟨hWeapon, hClass, False.elim ∘ hNoOrder⟩

end DomesticViolenceAct
