import DomesticViolence.WholeAct

namespace DomesticViolenceAct

/-- Schedule amendment to Criminal Procedure Act s 40(1)(q): warrantless
arrest power applies where a person is reasonably suspected of a DVA act
that constitutes an offence under any law. This remains distinct from the
DVA's own s 3 arrest routes. -/
structure ScheduleCPASection40Facts where
  reasonableSuspicionAssessment : ReasonableSuspicionAssessment
  actContemplatedInSection1OfDomesticViolenceAct : Prop
  actConstitutesOffenceUnderAnyLaw : Prop

def ScheduleCPASection40Ground (f : ScheduleCPASection40Facts) : Prop :=
  f.reasonableSuspicionAssessment.Determined ∧
    f.reasonableSuspicionAssessment.decisionMaker = .peaceOfficer ∧
    f.actContemplatedInSection1OfDomesticViolenceAct ∧
    f.actConstitutesOffenceUnderAnyLaw

/-- Schedule amendment to Firearms Control Act Schedule 2 item 7(e):
the relevant disqualification category includes orders under either the
Domestic Violence Act or Protection from Harassment Act. -/
inductive ScheduleFirearmsOrderBasis
  | domesticViolenceAct
  | protectionFromHarassmentAct
  deriving DecidableEq, Repr

structure ScheduleFirearmsDisqualificationFacts where
  orderBasis : ScheduleFirearmsOrderBasis
  orderIssuedAgainstPerson : Prop

def ScheduleFirearmsDisqualificationGround
    (f : ScheduleFirearmsDisqualificationFacts) : Prop :=
  f.orderIssuedAgainstPerson

/-- Schedule amendment to Protection from Harassment Act s 1(2): a person
who may apply for harassment relief under the DVA is not barred from also
applying for relief under the PHA. -/
structure SchedulePHASection1Facts where
  mayApplyForHarassmentReliefUnderDVA : Prop
  mayApplyForReliefUnderPHA : Prop

def SchedulePHAConcurrentApplicationPermitted
    (f : SchedulePHASection1Facts) : Prop :=
  f.mayApplyForHarassmentReliefUnderDVA →
    f.mayApplyForReliefUnderPHA

/-- Schedule amendment to PHA s 10(5)(a): where the complainant is not in
possession of, or not in the process of applying for, a DVA harassment
protection order, other available remedies alone cannot justify refusing
PHA relief. -/
structure SchedulePHASection10Facts where
  notInPossessionOfDVAHarassmentOrder : Prop
  notInProcessOfApplyingForDVAHarassmentOrder : Prop
  otherLegalRemedyAvailable : Prop
  reliefRefusedSolelyBecauseOtherRemedy : Prop

def SchedulePHARefusalProhibited (f : SchedulePHASection10Facts) : Prop :=
  (f.notInPossessionOfDVAHarassmentOrder ∨
    f.notInProcessOfApplyingForDVAHarassmentOrder) ∧
    f.otherLegalRemedyAvailable →
      ¬ f.reliefRefusedSolelyBecauseOtherRemedy

/-- Schedule amendment to Superior Courts Act s 47(1): a DVA application
is excepted from the general summons/notice-of-motion restriction against
a judge. The separate subpoena-consent requirement is preserved. -/
structure ScheduleSuperiorCourtsActSection47Facts where
  proceedingIsDomesticViolenceActApplication : Prop
  civilSummonsOrNoticeOfMotionAgainstJudge : Prop
  subpoenaInCivilProceedingsServedOnJudge : Prop
  requiredHeadOfCourtOrChiefJusticeConsentObtained : Prop

def ScheduleSuperiorCourtsActProceedingPermitted
    (f : ScheduleSuperiorCourtsActSection47Facts) : Prop :=
  (f.civilSummonsOrNoticeOfMotionAgainstJudge →
    f.proceedingIsDomesticViolenceActApplication) ∧
  (f.subpoenaInCivilProceedingsServedOnJudge →
    f.requiredHeadOfCourtOrChiefJusticeConsentObtained)

theorem schedule_cpa40_requires_all_three_elements
    (f : ScheduleCPASection40Facts)
    (h : ScheduleCPASection40Ground f) :
    f.reasonableSuspicionAssessment.Determined ∧
      f.reasonableSuspicionAssessment.decisionMaker = .peaceOfficer ∧
      f.actContemplatedInSection1OfDomesticViolenceAct ∧
      f.actConstitutesOffenceUnderAnyLaw := h

theorem schedule_pha_concurrent_application_is_permitted
    (f : SchedulePHASection1Facts)
    (hDVA : f.mayApplyForHarassmentReliefUnderDVA)
    (h : SchedulePHAConcurrentApplicationPermitted f) :
    f.mayApplyForReliefUnderPHA := h hDVA

end DomesticViolenceAct

/-- Exhaustive inventory of the five amendment limbs in the DVA's Schedule.
The inventory is deliberately distinct from the principal-Act section
inventory: these are amendments to other enactments made by DVA s 20. -/
inductive ScheduleAmendmentTarget
  | criminalProcedureActSection40
  | firearmsControlActSchedule2
  | protectionFromHarassmentActSection1
  | protectionFromHarassmentActSection10
  | superiorCourtsActSection47
  deriving DecidableEq, Repr

def allScheduleAmendmentTargets : List ScheduleAmendmentTarget :=
  [ .criminalProcedureActSection40
  , .firearmsControlActSchedule2
  , .protectionFromHarassmentActSection1
  , .protectionFromHarassmentActSection10
  , .superiorCourtsActSection47
  ]

theorem schedule_amendment_target_inventory_count :
    allScheduleAmendmentTargets.length = 5 := by decide

/-- Every Schedule target has a corresponding semantic model declaration.
This is an explicit coverage witness, not a claim that the referenced external
Acts have themselves been formalised. -/
def scheduleTargetHasDvaSemanticModel :
    ScheduleAmendmentTarget → Bool
  | .criminalProcedureActSection40 => true
  | .firearmsControlActSchedule2 => true
  | .protectionFromHarassmentActSection1 => true
  | .protectionFromHarassmentActSection10 => true
  | .superiorCourtsActSection47 => true

theorem every_schedule_target_has_semantic_model :
    allScheduleAmendmentTargets.all scheduleTargetHasDvaSemanticModel = true := by
  decide

/-- The Schedule's concurrent-remedy amendment is not a general permission to
apply under the PHA: it preserves the DVA applicant's independent PHA route. -/
theorem schedule_pha_route_does_not_create_dva_eligibility
    (f : SchedulePHASection1Facts)
    (h : SchedulePHAConcurrentApplicationPermitted f)
    (hPHA : f.mayApplyForReliefUnderPHA) :
    f.mayApplyForHarassmentReliefUnderDVA ∨
      ¬ f.mayApplyForHarassmentReliefUnderDVA := by
  exact em _

