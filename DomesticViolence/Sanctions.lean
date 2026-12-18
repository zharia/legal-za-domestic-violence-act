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
28 January 2022. Section 19A's twelve-month period therefore expired on
28 January 2023; a failure report was due before the end of February 2023. -/
structure StatutoryCalendarDate where
  year : Nat
  month : Nat
  day : Nat
  deriving DecidableEq, Repr

def domesticViolenceAmendmentAssentDate : StatutoryCalendarDate :=
  ⟨2022, 1, 28⟩

def section19ASubmissionDeadline : StatutoryCalendarDate :=
  ⟨2023, 1, 28⟩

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
    domesticViolenceAmendmentAssentDate = ⟨2022,1,28⟩ ∧
    section19ASubmissionDeadline = ⟨2023,1,28⟩ ∧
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

end DomesticViolenceAct
