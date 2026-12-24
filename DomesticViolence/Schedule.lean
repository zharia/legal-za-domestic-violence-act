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
  personSubjectToEnquiryIdentity : Nat
  offenceAccusedIdentity : Nat

/-- DVA Schedule 2 item 7(e) places a crime or offence under either the
DVA or PHA within the Firearms Control Act Schedule 2 list of offences
giving rise to an unfitness enquiry. The offence must concern the same
accused person who is the subject of that enquiry. It is not a protection-
order ground and does not import the separate sentencing qualification
used in Schedule 2 item 7(a)–(d). -/
def ScheduleFirearmsUnfitnessEnquiryGround
    (f : ScheduleFirearmsUnfitnessEnquiryFacts) : Prop :=
  f.offenceIsCrimeOrOffence ∧
    f.offenceAccusedIdentity = f.personSubjectToEnquiryIdentity

theorem schedule_firearms_offence_person_is_enquiry_subject
    (f : ScheduleFirearmsUnfitnessEnquiryFacts)
    (h : ScheduleFirearmsUnfitnessEnquiryGround f) :
    f.offenceAccusedIdentity = f.personSubjectToEnquiryIdentity := h.2

theorem schedule_firearms_rejects_substituted_offence_accused
    (f : ScheduleFirearmsUnfitnessEnquiryFacts)
    (hMismatch : f.offenceAccusedIdentity ≠ f.personSubjectToEnquiryIdentity) :
    ¬ ScheduleFirearmsUnfitnessEnquiryGround f := by
  intro h
  exact hMismatch h.2

/-- Schedule amendment to Protection from Harassment Act s 1(2): a person
who may apply for harassment relief under the DVA is not barred from also
applying for relief under the PHA. -/
structure SchedulePHASection1Facts where
  mayApplyForHarassmentReliefUnderDVA : Prop
  notBarredFromApplyingForReliefUnderPHA : Prop

/-- The amended PHA s 1(2) preserves eligibility to apply under the PHA;
it does not compel a second application or deem one actually made. -/
def SchedulePHAConcurrentApplicationPermitted
    (f : SchedulePHASection1Facts) : Prop :=
  f.mayApplyForHarassmentReliefUnderDVA →
    f.notBarredFromApplyingForReliefUnderPHA

/-- Schedule amendment to PHA s 10(5)(a): where the complainant is not in
possession of, or not in the process of applying for, a DVA harassment
protection order, other available remedies alone cannot justify refusing
PHA relief. -/
structure SchedulePHASection10Facts where
  notInPossessionOfDVAHarassmentOrder : Prop
  notInProcessOfApplyingForDVAHarassmentOrder : Prop
  otherLegalRemedyAvailable : Prop
  protectionOrderRefusedSolelyBecauseOtherRemedy : Prop
  conditionOrOtherOrderRefusedSolelyBecauseOtherRemedy : Prop

/-- The proviso separately protects both the issue of a PHA protection order
and the imposition of a condition or other order. -/
def SchedulePHARefusalProhibited (f : SchedulePHASection10Facts) : Prop :=
  ((f.notInPossessionOfDVAHarassmentOrder ∨
    f.notInProcessOfApplyingForDVAHarassmentOrder) ∧
    f.otherLegalRemedyAvailable) →
      (¬ f.protectionOrderRefusedSolelyBecauseOtherRemedy ∧
       ¬ f.conditionOrOtherOrderRefusedSolelyBecauseOtherRemedy)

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

theorem schedule_pha_concurrent_application_is_permitted
    (f : SchedulePHASection1Facts)
    (hDVA : f.mayApplyForHarassmentReliefUnderDVA)
    (h : SchedulePHAConcurrentApplicationPermitted f) :
    f.notBarredFromApplyingForReliefUnderPHA := h hDVA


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
