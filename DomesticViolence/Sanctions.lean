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

theorem parliamentary_submission_twelve_month_limit
    (d : ParliamentaryInstrumentDeadline)
    (h : InstrumentSubmittedWithinTwelveMonths d) :
    d.monthsFromAssent ≤ 12 := h

/-- Section 9(3) makes forfeiture a judicial discretion where a listed ground
exists; forfeiture is not automatic. -/
structure DangerousObjectDisposition where
  belowGazettedValueThreshold : Prop
  noReturnOrderedWithinTwelveMonths : Prop
  forfeitureNecessaryForSafety : Prop
  courtOrdersReturn : Prop
  returnConditionsSatisfied : Prop

def CourtMayOrderForfeiture (d : DangerousObjectDisposition) : Prop :=
  d.belowGazettedValueThreshold ∨ d.noReturnOrderedWithinTwelveMonths ∨
  d.forfeitureNecessaryForSafety

def CourtMayReturnDangerousObject (d : DangerousObjectDisposition) : Prop :=
  d.courtOrdersReturn ∧ d.returnConditionsSatisfied ∧
  ¬ CourtMayOrderForfeiture d

theorem forfeiture_requires_one_statutory_ground
    (d : DangerousObjectDisposition) (h : CourtMayOrderForfeiture d) :
    d.belowGazettedValueThreshold ∨ d.noReturnOrderedWithinTwelveMonths ∨
    d.forfeitureNecessaryForSafety := h

end DomesticViolenceAct
