namespace DomesticViolenceAct

/-!
# DVA section 5A(2)–(3): witness duty and offence

This module formalises only the witness duty and offence stated in the DVA.
It does not model subpoenas under the Magistrates' Courts Act or import any
external procedural rules. The existence of a valid DVA subpoena or judicial
warning is represented as an explicit DVA-internal condition.
-/

structure DVASection5AWitnessOffenceFacts where
  personSubpoenaedUnderSection5A1 : Prop
  personWarnedByCourtUnderSection5A2 : Prop
  failsToAttendOrRemainAtProceedings : Prop
  failsToAppearAtAdjournedProceedings : Prop
  failsToRemainAtAdjournedProceedings : Prop
  failsToProduceSpecifiedSubpoenaedMaterial : Prop

def DVASection5AWitnessOffence
    (f : DVASection5AWitnessOffenceFacts) : Prop :=
  (f.personSubpoenaedUnderSection5A1 ∨ f.personWarnedByCourtUnderSection5A2) ∧
    (f.failsToAttendOrRemainAtProceedings ∨
      f.failsToAppearAtAdjournedProceedings ∨
      f.failsToRemainAtAdjournedProceedings ∨
      f.failsToProduceSpecifiedSubpoenaedMaterial)

theorem dva_s5a_witness_offence_requires_subpoena_or_warning
    (f : DVASection5AWitnessOffenceFacts)
    (h : DVASection5AWitnessOffence f) :
    f.personSubpoenaedUnderSection5A1 ∨ f.personWarnedByCourtUnderSection5A2 :=
  h.1

theorem dva_s5a_witness_offence_requires_one_of_four_failures
    (f : DVASection5AWitnessOffenceFacts)
    (h : DVASection5AWitnessOffence f) :
    f.failsToAttendOrRemainAtProceedings ∨
      f.failsToAppearAtAdjournedProceedings ∨
      f.failsToRemainAtAdjournedProceedings ∨
      f.failsToProduceSpecifiedSubpoenaedMaterial :=
  h.2

theorem dva_s5a_witness_offence_not_established_by_failure_without_process
    (f : DVASection5AWitnessOffenceFacts)
    (hNoSubpoena : ¬ f.personSubpoenaedUnderSection5A1)
    (hNoWarning : ¬ f.personWarnedByCourtUnderSection5A2) :
    ¬ DVASection5AWitnessOffence f := by
  intro h
  exact hNoSubpoena (h.1.resolve_right hNoWarning)

theorem dva_s5a_witness_offence_not_established_without_enumerated_failure
    (f : DVASection5AWitnessOffenceFacts)
    (hNoAttend : ¬ f.failsToAttendOrRemainAtProceedings)
    (hNoAppearAdjourned : ¬ f.failsToAppearAtAdjournedProceedings)
    (hNoRemainAdjourned : ¬ f.failsToRemainAtAdjournedProceedings)
    (hNoProduce : ¬ f.failsToProduceSpecifiedSubpoenaedMaterial) :
    ¬ DVASection5AWitnessOffence f := by
  intro h
  rcases h.2 with hAttend | hAdjourned
  · exact hNoAttend hAttend
  · rcases hAdjourned with hAppear | hRemain
    · exact hNoAppearAdjourned hAppear
    · rcases hRemain with hRemain | hProduce
      · exact hNoRemainAdjourned hRemain
      · exact hNoProduce hProduce

def dvaSection5AWitnessFailureRoutes : List (DVASection5AWitnessOffenceFacts → Prop) :=
  [ (fun f => f.failsToAttendOrRemainAtProceedings)
  , (fun f => f.failsToAppearAtAdjournedProceedings)
  , (fun f => f.failsToRemainAtAdjournedProceedings)
  , (fun f => f.failsToProduceSpecifiedSubpoenaedMaterial)
  ]

theorem dva_s5a_witness_offence_has_four_failure_routes :
    dvaSection5AWitnessFailureRoutes.length = 4 := by decide

end DomesticViolenceAct
