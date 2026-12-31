namespace DomesticViolenceAct

/-!
# DVA section 5A(1)–(3): witness compulsion, warning and offence

Only the DVA's own subpoena/warning gateways and enumerated failure offence
are represented. The manner in which a subpoena is issued and the status of
the court as defined by the DVA are retained as opaque statutory interfaces;
no external procedural enactment is imported.
-/

/-- Section 5A(1): the court's subpoena power in DVA proceedings. -/
structure DVASection5ASubpoenaFacts where
  proceedingsUnderThisAct : Prop
  subpoenaIssuedInPrescribedManner : Prop
  /-- Identity of the s 5A(1) subpoena issuance event. -/
  subpoenaIdentity : Nat := 0
  personOrMaterialEvidence : Prop
  appearsEssentialToJustDecision : Prop
  courtIssuesSubpoena : Prop

def DVASection5ASubpoenaPermitted
    (f : DVASection5ASubpoenaFacts) : Prop :=
  f.proceedingsUnderThisAct ∧
    f.subpoenaIssuedInPrescribedManner ∧
    f.personOrMaterialEvidence ∧
    f.appearsEssentialToJustDecision ∧
    f.courtIssuesSubpoena

/-- Section 5A(2)(b): the court may warn a person attending DVA proceedings,
who is not subpoenaed as a witness, to remain in attendance. -/
structure DVASection5AWitnessWarningFacts where
  proceedingsUnderThisAct : Prop
  personPresentAtProceedings : Prop
  personSubpoenaedAsWitness : Prop
  courtWarnsPersonToRemain : Prop

def DVASection5AWitnessWarningPermitted
    (f : DVASection5AWitnessWarningFacts) : Prop :=
  f.courtWarnsPersonToRemain →
    (f.proceedingsUnderThisAct ∧
      f.personPresentAtProceedings ∧
      ¬ f.personSubpoenaedAsWitness)

/-- Sections 5A(2)–(3): a subpoenaed or warned person commits the stated
failure offence only through one of the four enumerated failure routes. -/
structure DVASection5AWitnessOffenceFacts where
  subpoenaFacts : DVASection5ASubpoenaFacts
  warningFacts : DVASection5AWitnessWarningFacts
  failsToAttendOrRemainAtProceedings : Prop
  failsToAppearAtAdjournedProceedings : Prop
  failsToRemainAtAdjournedProceedings : Prop
  failsToProduceSpecifiedSubpoenaedMaterial : Prop

def DVASection5AWitnessFailureRoutes
    (f : DVASection5AWitnessOffenceFacts) : Prop :=
  f.failsToAttendOrRemainAtProceedings ∨
    f.failsToAppearAtAdjournedProceedings ∨
    f.failsToRemainAtAdjournedProceedings ∨
    f.failsToProduceSpecifiedSubpoenaedMaterial

def DVASection5AWitnessOffence
    (f : DVASection5AWitnessOffenceFacts) : Prop :=
  (DVASection5ASubpoenaPermitted f.subpoenaFacts ∨
    DVASection5AWitnessWarningPermitted f.warningFacts) ∧
    DVASection5AWitnessFailureRoutes f

theorem dva_s5a_witness_offence_requires_subpoena_or_warning
    (f : DVASection5AWitnessOffenceFacts)
    (h : DVASection5AWitnessOffence f) :
    DVASection5ASubpoenaPermitted f.subpoenaFacts ∨
      DVASection5AWitnessWarningPermitted f.warningFacts :=
  h.1

theorem dva_s5a_witness_offence_requires_one_of_four_failures
    (f : DVASection5AWitnessOffenceFacts)
    (h : DVASection5AWitnessOffence f) :
    DVASection5AWitnessFailureRoutes f :=
  h.2

theorem dva_s5a_witness_offence_not_established_without_process
    (f : DVASection5AWitnessOffenceFacts)
    (hNoSubpoena : ¬ DVASection5ASubpoenaPermitted f.subpoenaFacts)
    (hNoWarning : ¬ DVASection5AWitnessWarningPermitted f.warningFacts) :
    ¬ DVASection5AWitnessOffence f := by
  intro h
  rcases h.1 with hSubpoena | hWarning
  · exact hNoSubpoena hSubpoena
  · exact hNoWarning hWarning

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

def dvaSection5AWitnessFailureRouteLabels : List String :=
  ["s5A(3)(a): attend/remain at proceedings",
   "s5A(3)(b): appear at adjourned proceedings",
   "s5A(3)(c): remain at adjourned proceedings",
   "s5A(3)(d): produce specified subpoenaed material"]

theorem dva_s5a_witness_offence_has_four_failure_routes :
    dvaSection5AWitnessFailureRouteLabels.length = 4 := by decide

example :
    DVASection5ASubpoenaPermitted
      { proceedingsUnderThisAct := True
        subpoenaIssuedInPrescribedManner := True
        personOrMaterialEvidence := True
        appearsEssentialToJustDecision := True
        courtIssuesSubpoena := True } := by
  simp [DVASection5ASubpoenaPermitted]

example :
    ¬ DVASection5ASubpoenaPermitted
      { proceedingsUnderThisAct := True
        subpoenaIssuedInPrescribedManner := True
        personOrMaterialEvidence := True
        appearsEssentialToJustDecision := False
        courtIssuesSubpoena := True } := by
  simp [DVASection5ASubpoenaPermitted]

example :
    DVASection5AWitnessWarningPermitted
      { proceedingsUnderThisAct := True
        personPresentAtProceedings := True
        personSubpoenaedAsWitness := False
        courtWarnsPersonToRemain := True } := by
  simp [DVASection5AWitnessWarningPermitted]

example :
    ¬ DVASection5AWitnessWarningPermitted
      { proceedingsUnderThisAct := True
        personPresentAtProceedings := True
        personSubpoenaedAsWitness := True
        courtWarnsPersonToRemain := True } := by
  simp [DVASection5AWitnessWarningPermitted]

end DomesticViolenceAct
