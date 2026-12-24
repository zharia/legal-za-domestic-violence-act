import DomesticViolence.WholeAct

namespace DomesticViolenceAct

/-- Schedule amendment to Criminal Procedure Act s 40(1)(q): warrantless
arrest power applies where a person is reasonably suspected of a DVA act
that constitutes an offence under any law. This remains distinct from the
DVA's own s 3 arrest routes. -/
structure ScheduleCPASection40Facts where
  reasonableSuspicionAssessment : ReasonableSuspicionAssessment
  suspectedPersonIdentity : Nat
  assessmentSubjectIdentity : Nat
  suspectedActIdentity : Nat
  assessmentActIdentity : Nat
  actContemplatedInSection1OfDomesticViolenceAct : Prop
  actConstitutesOffenceUnderAnyLaw : Prop

/-- CPA s 40(1)(q) is a suspicion-based arrest ground. The assessment must
concern the same person and the same alleged act represented by the statutory
DVA/offence predicates; the model does not require proof that the person
actually committed the act. -/
def ScheduleCPASection40Ground (f : ScheduleCPASection40Facts) : Prop :=
  f.reasonableSuspicionAssessment.Determined ∧
    f.reasonableSuspicionAssessment.decisionMaker = .peaceOfficer ∧
    f.assessmentSubjectIdentity = f.suspectedPersonIdentity ∧
    f.assessmentActIdentity = f.suspectedActIdentity ∧
    f.actContemplatedInSection1OfDomesticViolenceAct ∧
    f.actConstitutesOffenceUnderAnyLaw

/-- Schedule amendment to Firearms Control Act Schedule 2 item 7(e):
the Schedule 2 class of crimes/offences includes offences under either the
Domestic Violence Act or Protection from Harassment Act. -/
inductive ScheduleFirearmsOffenceBasis
  | domesticViolenceAct
  | protectionFromHarassmentAct
  deriving DecidableEq, Repr

structure ScheduleFirearmsUnfitnessEnquiryFacts where
  offenceBasis : ScheduleFirearmsOffenceBasis
  offenceIsCrimeOrOffence : Prop
  personConvictedOfOffence : Prop
  convictedPersonIdentity : Nat
  personSubjectToEnquiryIdentity : Nat
  offenceNotContemplatedInSection103Subsection1 : Prop

/-- DVA Schedule 2 item 7(e) places a crime or offence under either the
DVA or PHA within the FCA Schedule 2 list. FCA s 103(2)(a) applies only
where the court convicts the person of that offence and it is not already
an offence contemplated by s 103(1). The convicted person and enquiry
subject must be identical. This is not a protection-order ground and item
7(e) does not import the separate sentence qualifier in Schedule 2
item 7(a)–(d). -/
def ScheduleFirearmsUnfitnessEnquiryGround
    (f : ScheduleFirearmsUnfitnessEnquiryFacts) : Prop :=
  f.offenceIsCrimeOrOffence ∧
    f.personConvictedOfOffence ∧
    f.convictedPersonIdentity = f.personSubjectToEnquiryIdentity ∧
    f.offenceNotContemplatedInSection103Subsection1

theorem schedule_firearms_offence_person_is_enquiry_subject
    (f : ScheduleFirearmsUnfitnessEnquiryFacts)
    (h : ScheduleFirearmsUnfitnessEnquiryGround f) :
    f.convictedPersonIdentity = f.personSubjectToEnquiryIdentity := h.2.2.1

theorem schedule_firearms_rejects_substituted_offence_accused
    (f : ScheduleFirearmsUnfitnessEnquiryFacts)
    (hMismatch : f.convictedPersonIdentity ≠ f.personSubjectToEnquiryIdentity) :
    ¬ ScheduleFirearmsUnfitnessEnquiryGround f := by
  intro h
  exact hMismatch h.2.2.1

theorem schedule_firearms_rejects_without_conviction
    (f : ScheduleFirearmsUnfitnessEnquiryFacts)
    (hNoConviction : ¬ f.personConvictedOfOffence) :
    ¬ ScheduleFirearmsUnfitnessEnquiryGround f := by
  intro h
  exact hNoConviction h.2.1

theorem schedule_firearms_rejects_s103_1_offence
    (f : ScheduleFirearmsUnfitnessEnquiryFacts)
    (hCoveredBy103_1 : ¬ f.offenceNotContemplatedInSection103Subsection1) :
    ¬ ScheduleFirearmsUnfitnessEnquiryGround f := by
  intro h
  exact hCoveredBy103_1 h.2.2.2

/-- Schedule amendment to Protection from Harassment Act s 1(2): a person
who may apply for harassment relief under the DVA is not barred from also
applying for relief under the PHA. -/
structure SchedulePHASection1Facts where
  mayApplyForHarassmentReliefUnderDVA : Prop
  notBarredFromApplyingForReliefUnderPHA : Prop
  dvaEligiblePersonIdentity : Nat
  phaApplicantIdentity : Nat

/-- The amended PHA s 1(2) preserves the same person's eligibility to apply
under the PHA where that person may apply under the DVA. It neither compels
a second application nor deems one actually made. -/
def SchedulePHAConcurrentApplicationPermitted
    (f : SchedulePHASection1Facts) : Prop :=
  f.mayApplyForHarassmentReliefUnderDVA →
    (f.notBarredFromApplyingForReliefUnderPHA ∧
      f.dvaEligiblePersonIdentity = f.phaApplicantIdentity)

theorem schedule_pha_concurrent_application_is_permitted
    (f : SchedulePHASection1Facts)
    (hDVA : f.mayApplyForHarassmentReliefUnderDVA)
    (h : SchedulePHAConcurrentApplicationPermitted f) :
    f.notBarredFromApplyingForReliefUnderPHA :=
  (h hDVA).1

theorem schedule_pha_concurrent_application_preserves_same_person
    (f : SchedulePHASection1Facts)
    (hDVA : f.mayApplyForHarassmentReliefUnderDVA)
    (h : SchedulePHAConcurrentApplicationPermitted f) :
    f.dvaEligiblePersonIdentity = f.phaApplicantIdentity :=
  (h hDVA).2

theorem schedule_pha_concurrent_application_rejects_substituted_person
    (f : SchedulePHASection1Facts)
    (hDVA : f.mayApplyForHarassmentReliefUnderDVA)
    (hMismatch : f.dvaEligiblePersonIdentity ≠ f.phaApplicantIdentity) :
    ¬ SchedulePHAConcurrentApplicationPermitted f := by
  intro h
  exact hMismatch (h hDVA).2

/-- Schedule amendment to PHA s 10(5)(a). The identity fields preserve
the statutory referent "the complainant" across the DVA-order status, the
other-remedy fact and both PHA refusal outcomes. -/
structure SchedulePHASection10Facts where
  complainantIdentity : Nat
  dvaOrderStatusComplainantIdentity : Nat
  otherLegalRemedyComplainantIdentity : Nat
  protectionOrderRefusalComplainantIdentity : Nat
  conditionOrOrderRefusalComplainantIdentity : Nat
  notInPossessionOfDVAHarassmentOrder : Prop
  notInProcessOfApplyingForDVAHarassmentOrder : Prop
  otherLegalRemedyAvailableToComplainant : Prop
  conditionOrOtherOrderWithinSection10Competence : Prop
  protectionOrderRefusedSolelyBecauseOtherRemedy : Prop
  conditionOrOtherOrderRefusedSolelyBecauseOtherRemedy : Prop

/-- All uses of "the complainant" in the substituted PHA s 10(5)(a) refer
to the same person: the DVA-order status, other-remedy beneficiary, and
both PHA refusal decisions cannot be borrowed from different persons. -/
def SchedulePHASection10ComplainantLinked
    (f : SchedulePHASection10Facts) : Prop :=
  f.dvaOrderStatusComplainantIdentity = f.complainantIdentity ∧
  f.otherLegalRemedyComplainantIdentity = f.complainantIdentity ∧
  f.protectionOrderRefusalComplainantIdentity = f.complainantIdentity ∧
  f.conditionOrOrderRefusalComplainantIdentity = f.complainantIdentity

/-- The proviso separately protects refusal to issue a PHA protection order
and refusal to impose a condition or make another order within the court's
competence under PHA s 10. The competence qualifier is not extended to the
protection-order limb. -/
def SchedulePHARefusalProhibited (f : SchedulePHASection10Facts) : Prop :=
  SchedulePHASection10ComplainantLinked f ∧
    (((f.notInPossessionOfDVAHarassmentOrder ∨
      f.notInProcessOfApplyingForDVAHarassmentOrder) ∧
      f.otherLegalRemedyAvailableToComplainant) →
        (¬ f.protectionOrderRefusedSolelyBecauseOtherRemedy ∧
          (f.conditionOrOtherOrderWithinSection10Competence →
            ¬ f.conditionOrOtherOrderRefusedSolelyBecauseOtherRemedy)))

theorem schedule_pha_refusal_requires_same_complainant
    (f : SchedulePHASection10Facts)
    (h : SchedulePHARefusalProhibited f) :
    SchedulePHASection10ComplainantLinked f := h.1

theorem schedule_pha_refusal_protection_applies_to_both_outcomes
    (f : SchedulePHASection10Facts)
    (h : SchedulePHARefusalProhibited f)
    (hDvaOrderGateway :
      f.notInPossessionOfDVAHarassmentOrder ∨
      f.notInProcessOfApplyingForDVAHarassmentOrder)
    (hOtherRemedy : f.otherLegalRemedyAvailableToComplainant) :
    ¬ f.protectionOrderRefusedSolelyBecauseOtherRemedy ∧
      (f.conditionOrOtherOrderWithinSection10Competence →
        ¬ f.conditionOrOtherOrderRefusedSolelyBecauseOtherRemedy) :=
  h.2 ⟨hDvaOrderGateway, hOtherRemedy⟩

/-- The capacity of the judge on whom civil process is to be served.
The Schedule's consent authority differs for an ordinary judge, a head of
court, and the Chief Justice. -/
inductive ScheduleSuperiorCourtsActJudgeCapacity
  | ordinaryJudge
  | headOfCourt
  | chiefJustice
  deriving DecidableEq, Repr

/-- The three consent authorities named by the substituted SCA s 47(1). -/
inductive ScheduleSuperiorCourtsActConsentAuthority
  | headOfCourt
  | chiefJustice
  | presidentOfSupremeCourtOfAppeal
  deriving DecidableEq, Repr

/-- The statutory consent authority for a civil subpoena served on the
relevant judge: the head of that court for an ordinary judge; the Chief
Justice for a head of court; and the President of the Supreme Court of
Appeal for the Chief Justice. -/
def ScheduleSuperiorCourtsActRequiredConsentAuthority
    (capacity : ScheduleSuperiorCourtsActJudgeCapacity) :
    ScheduleSuperiorCourtsActConsentAuthority :=
  match capacity with
  | .ordinaryJudge => .headOfCourt
  | .headOfCourt => .chiefJustice
  | .chiefJustice => .presidentOfSupremeCourtOfAppeal

/-- Schedule amendment to Superior Courts Act s 47(1), DVA Schedule
source unit DVA:schedule:SCA:s47(1):L2209 (Act 14/2021 s 27, effective
14 April 2023). The DVA exception qualifies only the summons/notice-of-motion
prohibition. A civil subpoena remains subject to the role-specific consent
requirement, even in a DVA application. -/
structure ScheduleSuperiorCourtsActSection47Facts where
  proceedingIsDomesticViolenceActApplication : Prop
  civilSummonsOrNoticeOfMotionAgainstJudge : Prop
  subpoenaInCivilProceedingsServedOnJudge : Prop
  judgeCapacity : ScheduleSuperiorCourtsActJudgeCapacity
  subpoenaConsentAuthority : Option ScheduleSuperiorCourtsActConsentAuthority

/-- Section 47 compliance constraints only: this predicate identifies
whether the process falls outside the statutory bar or has the required
subpoena consent. It does not establish that a proceeding is otherwise
authorised by law. The DVA exception does not waive subpoena consent. -/
def ScheduleSuperiorCourtsActSection47Compliant
    (f : ScheduleSuperiorCourtsActSection47Facts) : Prop :=
  (f.civilSummonsOrNoticeOfMotionAgainstJudge →
    f.proceedingIsDomesticViolenceActApplication) ∧
  (f.subpoenaInCivilProceedingsServedOnJudge →
    f.subpoenaConsentAuthority =
      some (ScheduleSuperiorCourtsActRequiredConsentAuthority f.judgeCapacity))

theorem schedule_sca_dva_application_is_excepted_from_summons_motion_bar
    (f : ScheduleSuperiorCourtsActSection47Facts)
    (h : ScheduleSuperiorCourtsActSection47Compliant f)
    (hProcess : f.civilSummonsOrNoticeOfMotionAgainstJudge) :
    f.proceedingIsDomesticViolenceActApplication :=
  h.1 hProcess

theorem schedule_sca_subpoena_requires_role_specific_consent
    (f : ScheduleSuperiorCourtsActSection47Facts)
    (h : ScheduleSuperiorCourtsActSection47Compliant f)
    (hSubpoena : f.subpoenaInCivilProceedingsServedOnJudge) :
    f.subpoenaConsentAuthority =
      some (ScheduleSuperiorCourtsActRequiredConsentAuthority f.judgeCapacity) :=
  h.2 hSubpoena

theorem schedule_cpa40_requires_suspicion_actor_subject_act_and_legal_classification
    (f : ScheduleCPASection40Facts)
    (h : ScheduleCPASection40Ground f) :
    f.reasonableSuspicionAssessment.Determined ∧
      f.reasonableSuspicionAssessment.decisionMaker = .peaceOfficer ∧
      f.assessmentSubjectIdentity = f.suspectedPersonIdentity ∧
      f.assessmentActIdentity = f.suspectedActIdentity ∧
      f.actContemplatedInSection1OfDomesticViolenceAct ∧
      f.actConstitutesOffenceUnderAnyLaw := h

theorem schedule_cpa40_rejects_substituted_suspected_person
    (f : ScheduleCPASection40Facts)
    (hMismatch : f.assessmentSubjectIdentity ≠ f.suspectedPersonIdentity) :
    ¬ ScheduleCPASection40Ground f := by
  intro h
  exact hMismatch h.2.2.1

theorem schedule_cpa40_rejects_substituted_suspected_act
    (f : ScheduleCPASection40Facts)
    (hMismatch : f.assessmentActIdentity ≠ f.suspectedActIdentity) :
    ¬ ScheduleCPASection40Ground f := by
  intro h
  exact hMismatch h.2.2.2.1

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

/-- The five Schedule amendment provisions are distinct even though they
affect only four external enactments. -/
theorem schedule_amendment_targets_are_distinct :
    allScheduleAmendmentTargets.eraseDups.length = 5 := by decide

end DomesticViolenceAct
