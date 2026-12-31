import DVAActOnly.Court

namespace DomesticViolenceAct

/-!
# DVA section 5A(1)–(3): witness compulsion, warning and offence

The active DVA-only model preserves the distinction between a subpoena and
a warning to an attendee who was not subpoenaed as a witness. Each route is
bound to a DVA-defined court, the same proceeding and the same person. A
failure to produce specified material is available only on the subpoena
route and is bound to the material actually specified in that subpoena.
The prescribed manner and the contents of external process remain opaque.
-/

/-- Section 5A(1): the court's subpoena power in DVA proceedings. -/
structure DVASection5ASubpoenaFacts where
  proceedingsUnderThisAct : Prop
  subpoenaIssuedInPrescribedManner : Prop
  /-- Identity of the particular s 5A(1) subpoena issuance event. -/
  subpoenaIdentity : Nat
  /-- Identity of the DVA proceeding in which the subpoena is issued. -/
  proceedingsIdentity : Nat
  /-- Identity of the person to whom the subpoena is directed. -/
  subpoenaedPersonIdentity : Nat
  /-- Present only when the subpoena requires production of specified material. -/
  subpoenaedMaterialIdentity : Option Nat
  courtFacts : DVASection1CourtFacts
  subpoenaCourtIdentity : Nat
  personOrMaterialEvidence : Prop
  appearsEssentialToJustDecision : Prop
  courtIssuesSubpoena : Prop

def DVASection5ASubpoenaPermitted
    (f : DVASection5ASubpoenaFacts) : Prop :=
  DVASection1CourtQualifies f.courtFacts ∧
  f.subpoenaCourtIdentity = f.courtFacts.courtIdentity ∧
  f.proceedingsUnderThisAct ∧
  f.subpoenaIssuedInPrescribedManner ∧
  0 < f.subpoenaIdentity ∧
  0 < f.proceedingsIdentity ∧
  0 < f.subpoenaedPersonIdentity ∧
  f.personOrMaterialEvidence ∧
  f.appearsEssentialToJustDecision ∧
  f.courtIssuesSubpoena

/-- Section 5A(2)(b): the court may warn a person attending DVA proceedings,
who is not subpoenaed as a witness, to remain in attendance. A warning route
exists only where the court actually gives the warning. -/
structure DVASection5AWitnessWarningFacts where
  proceedingsUnderThisAct : Prop
  personPresentAtProceedings : Prop
  personSubpoenaedAsWitness : Prop
  courtWarnsPersonToRemain : Prop
  courtFacts : DVASection1CourtFacts
  warningCourtIdentity : Nat
  proceedingsIdentity : Nat
  warnedPersonIdentity : Nat
  warningIdentity : Nat

def DVASection5AWitnessWarningPermitted
    (f : DVASection5AWitnessWarningFacts) : Prop :=
  f.courtWarnsPersonToRemain ∧
  DVASection1CourtQualifies f.courtFacts ∧
  f.warningCourtIdentity = f.courtFacts.courtIdentity ∧
  f.proceedingsUnderThisAct ∧
  f.personPresentAtProceedings ∧
  ¬ f.personSubpoenaedAsWitness ∧
  0 < f.proceedingsIdentity ∧
  0 < f.warnedPersonIdentity ∧
  0 < f.warningIdentity

/-- Sections 5A(2)–(3): the offence subject, proceeding and operative process
are explicit. The material identity is present only for the production-failure
route. -/
structure DVASection5AWitnessOffenceFacts where
  subpoenaFacts : DVASection5ASubpoenaFacts
  warningFacts : DVASection5AWitnessWarningFacts
  offenceSubjectIdentity : Nat
  failureProceedingsIdentity : Nat
  failureSubpoenaIdentity : Option Nat
  failureWarningIdentity : Option Nat
  failedMaterialIdentity : Option Nat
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

/-- The s 5A(1) subpoena route binds the person, proceeding, subpoena event
and, where production fails, the exact material specified in the subpoena. -/
def DVASection5ASubpoenaOffenceIdentityLinked
    (f : DVASection5AWitnessOffenceFacts) : Prop :=
  DVASection5ASubpoenaPermitted f.subpoenaFacts ∧
  f.offenceSubjectIdentity = f.subpoenaFacts.subpoenaedPersonIdentity ∧
  f.failureProceedingsIdentity = f.subpoenaFacts.proceedingsIdentity ∧
  f.failureSubpoenaIdentity = some f.subpoenaFacts.subpoenaIdentity ∧
  f.failureWarningIdentity = none ∧
  (f.failsToProduceSpecifiedSubpoenaedMaterial →
    ∃ material,
      f.subpoenaFacts.subpoenaedMaterialIdentity = some material ∧
      f.failedMaterialIdentity = some material)

/-- The s 5A(2)(b) warning route binds the warned attendee, proceeding and
warning event. A warning alone cannot support the material-production limb,
which requires a subpoena. -/
def DVASection5AWarningOffenceIdentityLinked
    (f : DVASection5AWitnessOffenceFacts) : Prop :=
  DVASection5AWitnessWarningPermitted f.warningFacts ∧
  f.offenceSubjectIdentity = f.warningFacts.warnedPersonIdentity ∧
  f.failureProceedingsIdentity = f.warningFacts.proceedingsIdentity ∧
  f.failureWarningIdentity = some f.warningFacts.warningIdentity ∧
  f.failureSubpoenaIdentity = none ∧
  ¬ f.failsToProduceSpecifiedSubpoenaedMaterial

def DVASection5AWitnessOffence
    (f : DVASection5AWitnessOffenceFacts) : Prop :=
  (DVASection5ASubpoenaOffenceIdentityLinked f ∨
    DVASection5AWarningOffenceIdentityLinked f) ∧
  DVASection5AWitnessFailureRoutes f

theorem dva_s5a_witness_offence_requires_subpoena_or_warning
    (f : DVASection5AWitnessOffenceFacts)
    (h : DVASection5AWitnessOffence f) :
    DVASection5ASubpoenaPermitted f.subpoenaFacts ∨
      DVASection5AWitnessWarningPermitted f.warningFacts := by
  rcases h.1 with hSubpoena | hWarning
  · exact Or.inl hSubpoena.1
  · exact Or.inr hWarning.1

theorem dva_s5a_subpoena_offence_binds_same_person_proceeding_and_event
    (f : DVASection5AWitnessOffenceFacts)
    (h : DVASection5ASubpoenaOffenceIdentityLinked f) :
    f.offenceSubjectIdentity = f.subpoenaFacts.subpoenaedPersonIdentity ∧
      f.failureProceedingsIdentity = f.subpoenaFacts.proceedingsIdentity ∧
      f.failureSubpoenaIdentity = some f.subpoenaFacts.subpoenaIdentity :=
  ⟨h.2.1,h.2.2.1,h.2.2.2.1⟩

theorem dva_s5a_subpoena_material_failure_binds_same_material
    (f : DVASection5AWitnessOffenceFacts)
    (h : DVASection5ASubpoenaOffenceIdentityLinked f)
    (hProduce : f.failsToProduceSpecifiedSubpoenaedMaterial) :
    ∃ material,
      f.subpoenaFacts.subpoenaedMaterialIdentity = some material ∧
      f.failedMaterialIdentity = some material :=
  h.2.2.2.2.2 hProduce

theorem dva_s5a_warning_offence_binds_same_person_proceeding_and_event
    (f : DVASection5AWitnessOffenceFacts)
    (h : DVASection5AWarningOffenceIdentityLinked f) :
    f.offenceSubjectIdentity = f.warningFacts.warnedPersonIdentity ∧
      f.failureProceedingsIdentity = f.warningFacts.proceedingsIdentity ∧
      f.failureWarningIdentity = some f.warningFacts.warningIdentity :=
  ⟨h.2.1,h.2.2.1,h.2.2.2.1⟩

theorem dva_s5a_warning_route_cannot_establish_material_production_failure
    (f : DVASection5AWitnessOffenceFacts)
    (h : DVASection5AWarningOffenceIdentityLinked f) :
    ¬ f.failsToProduceSpecifiedSubpoenaedMaterial :=
  h.2.2.2.2.2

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
  · exact hNoSubpoena hSubpoena.1
  · exact hNoWarning hWarning.1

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

private def s5aCourtFixture : DVASection1CourtFacts :=
  { courtIdentity := 10
    magistratesCourtForDistrictContemplatedUnderReferencedAct := True }

private def s5aSubpoenaFixture : DVASection5ASubpoenaFacts :=
  { proceedingsUnderThisAct := True
    subpoenaIssuedInPrescribedManner := True
    subpoenaIdentity := 20
    proceedingsIdentity := 30
    subpoenaedPersonIdentity := 40
    subpoenaedMaterialIdentity := some 50
    courtFacts := s5aCourtFixture
    subpoenaCourtIdentity := 10
    personOrMaterialEvidence := True
    appearsEssentialToJustDecision := True
    courtIssuesSubpoena := True }

private def s5aWarningFixture : DVASection5AWitnessWarningFacts :=
  { proceedingsUnderThisAct := True
    personPresentAtProceedings := True
    personSubpoenaedAsWitness := False
    courtWarnsPersonToRemain := True
    courtFacts := s5aCourtFixture
    warningCourtIdentity := 10
    proceedingsIdentity := 30
    warnedPersonIdentity := 40
    warningIdentity := 21 }

private def s5aNoWarningFixture : DVASection5AWitnessWarningFacts :=
  { s5aWarningFixture with courtWarnsPersonToRemain := False }

private def s5aNoSubpoenaFixture : DVASection5ASubpoenaFacts :=
  { s5aSubpoenaFixture with courtIssuesSubpoena := False }

private def s5aSubpoenaOffenceFixture : DVASection5AWitnessOffenceFacts :=
  { subpoenaFacts := s5aSubpoenaFixture
    warningFacts := s5aNoWarningFixture
    offenceSubjectIdentity := 40
    failureProceedingsIdentity := 30
    failureSubpoenaIdentity := some 20
    failureWarningIdentity := none
    failedMaterialIdentity := some 50
    failsToAttendOrRemainAtProceedings := False
    failsToAppearAtAdjournedProceedings := False
    failsToRemainAtAdjournedProceedings := False
    failsToProduceSpecifiedSubpoenaedMaterial := True }

private def s5aWarningOffenceFixture : DVASection5AWitnessOffenceFacts :=
  { subpoenaFacts := s5aNoSubpoenaFixture
    warningFacts := s5aWarningFixture
    offenceSubjectIdentity := 40
    failureProceedingsIdentity := 30
    failureSubpoenaIdentity := none
    failureWarningIdentity := some 21
    failedMaterialIdentity := none
    failsToAttendOrRemainAtProceedings := True
    failsToAppearAtAdjournedProceedings := False
    failsToRemainAtAdjournedProceedings := False
    failsToProduceSpecifiedSubpoenaedMaterial := False }

example : DVASection5AWitnessOffence s5aSubpoenaOffenceFixture := by
  simp [DVASection5AWitnessOffence,
    DVASection5ASubpoenaOffenceIdentityLinked,
    DVASection5AWarningOffenceIdentityLinked,
    DVASection5ASubpoenaPermitted,DVASection5AWitnessWarningPermitted,
    DVASection1CourtQualifies,DVASection5AWitnessFailureRoutes,
    s5aSubpoenaOffenceFixture,s5aSubpoenaFixture,s5aWarningFixture,s5aCourtFixture]

example : DVASection5AWitnessOffence s5aWarningOffenceFixture := by
  simp [DVASection5AWitnessOffence,
    DVASection5ASubpoenaOffenceIdentityLinked,
    DVASection5AWarningOffenceIdentityLinked,
    DVASection5ASubpoenaPermitted,DVASection5AWitnessWarningPermitted,
    DVASection1CourtQualifies,DVASection5AWitnessFailureRoutes,
    s5aWarningOffenceFixture,s5aNoSubpoenaFixture,
    s5aSubpoenaFixture,s5aWarningFixture,s5aCourtFixture]

example : ¬ DVASection5AWitnessOffence
    { s5aWarningOffenceFixture with offenceSubjectIdentity := 99 } := by
  simp [DVASection5AWitnessOffence,
    DVASection5ASubpoenaOffenceIdentityLinked,
    DVASection5AWarningOffenceIdentityLinked,
    DVASection5ASubpoenaPermitted,DVASection5AWitnessWarningPermitted,
    DVASection1CourtQualifies,DVASection5AWitnessFailureRoutes,
    s5aWarningOffenceFixture,s5aNoSubpoenaFixture,
    s5aSubpoenaFixture,s5aWarningFixture,s5aCourtFixture]

example : ¬ DVASection5AWitnessOffence
    { s5aWarningOffenceFixture with failureWarningIdentity := some 99 } := by
  simp [DVASection5AWitnessOffence,
    DVASection5ASubpoenaOffenceIdentityLinked,
    DVASection5AWarningOffenceIdentityLinked,
    DVASection5ASubpoenaPermitted,DVASection5AWitnessWarningPermitted,
    DVASection1CourtQualifies,DVASection5AWitnessFailureRoutes,
    s5aWarningOffenceFixture,s5aNoSubpoenaFixture,
    s5aSubpoenaFixture,s5aWarningFixture,s5aCourtFixture]

example : ¬ DVASection5AWitnessOffence
    { s5aSubpoenaOffenceFixture with failedMaterialIdentity := some 99 } := by
  simp [DVASection5AWitnessOffence,
    DVASection5ASubpoenaOffenceIdentityLinked,
    DVASection5AWarningOffenceIdentityLinked,
    DVASection5ASubpoenaPermitted,DVASection5AWitnessWarningPermitted,
    DVASection1CourtQualifies,DVASection5AWitnessFailureRoutes,
    s5aSubpoenaOffenceFixture,s5aSubpoenaFixture,
    s5aWarningFixture,s5aCourtFixture]

example : ¬ DVASection5AWitnessOffence
    { s5aWarningOffenceFixture with
      failsToProduceSpecifiedSubpoenaedMaterial := True } := by
  simp [DVASection5AWitnessOffence,
    DVASection5ASubpoenaOffenceIdentityLinked,
    DVASection5AWarningOffenceIdentityLinked,
    DVASection5ASubpoenaPermitted,DVASection5AWitnessWarningPermitted,
    DVASection1CourtQualifies,DVASection5AWitnessFailureRoutes,
    s5aWarningOffenceFixture,s5aNoSubpoenaFixture,
    s5aSubpoenaFixture,s5aWarningFixture,s5aCourtFixture]

example :
    DVASection5ASubpoenaPermitted
      { s5aSubpoenaFixture with
        subpoenaedMaterialIdentity := none
        personOrMaterialEvidence := True
        courtIssuesSubpoena := True } := by
  simp [DVASection5ASubpoenaPermitted,DVASection1CourtQualifies,
    s5aSubpoenaFixture,s5aCourtFixture]

example : ¬ DVASection5AWitnessWarningPermitted
    { s5aWarningFixture with courtWarnsPersonToRemain := False } := by
  simp [DVASection5AWitnessWarningPermitted,DVASection1CourtQualifies,
    s5aWarningFixture,s5aCourtFixture]


example : ¬ DVASection5AWitnessOffence
    { s5aSubpoenaOffenceFixture with
      offenceSubjectIdentity := 99 } := by
  simp [DVASection5AWitnessOffence,
    DVASection5ASubpoenaOffenceIdentityLinked,
    DVASection5AWarningOffenceIdentityLinked,
    DVASection5ASubpoenaPermitted,DVASection5AWitnessWarningPermitted,
    DVASection1CourtQualifies,DVASection5AWitnessFailureRoutes,
    s5aSubpoenaOffenceFixture,s5aSubpoenaFixture,
    s5aWarningFixture,s5aCourtFixture]

example : ¬ DVASection5AWitnessOffence
    { s5aSubpoenaOffenceFixture with
      failureSubpoenaIdentity := some 99 } := by
  simp [DVASection5AWitnessOffence,
    DVASection5ASubpoenaOffenceIdentityLinked,
    DVASection5AWarningOffenceIdentityLinked,
    DVASection5ASubpoenaPermitted,DVASection5AWitnessWarningPermitted,
    DVASection1CourtQualifies,DVASection5AWitnessFailureRoutes,
    s5aSubpoenaOffenceFixture,s5aSubpoenaFixture,
    s5aWarningFixture,s5aCourtFixture]

example : ¬ DVASection5AWitnessOffence
    { s5aSubpoenaOffenceFixture with
      subpoenaFacts := {
        s5aSubpoenaOffenceFixture.subpoenaFacts with
        subpoenaCourtIdentity := 99 } } := by
  simp [DVASection5AWitnessOffence,
    DVASection5ASubpoenaOffenceIdentityLinked,
    DVASection5AWarningOffenceIdentityLinked,
    DVASection5ASubpoenaPermitted,DVASection5AWitnessWarningPermitted,
    DVASection1CourtQualifies,DVASection5AWitnessFailureRoutes,
    s5aSubpoenaOffenceFixture,s5aSubpoenaFixture,
    s5aWarningFixture,s5aCourtFixture]

example : ¬ DVASection5AWitnessOffence
    { s5aSubpoenaOffenceFixture with
      subpoenaFacts := {
        s5aSubpoenaOffenceFixture.subpoenaFacts with
        subpoenaedMaterialIdentity := none } } := by
  simp [DVASection5AWitnessOffence,
    DVASection5ASubpoenaOffenceIdentityLinked,
    DVASection5AWarningOffenceIdentityLinked,
    DVASection5ASubpoenaPermitted,DVASection5AWitnessWarningPermitted,
    DVASection1CourtQualifies,DVASection5AWitnessFailureRoutes,
    s5aSubpoenaOffenceFixture,s5aSubpoenaFixture,
    s5aWarningFixture,s5aCourtFixture]

example : ¬ DVASection5AWitnessOffence
    { s5aWarningOffenceFixture with
      warningFacts := {
        s5aWarningOffenceFixture.warningFacts with
        warningCourtIdentity := 99 } } := by
  simp [DVASection5AWitnessOffence,
    DVASection5ASubpoenaOffenceIdentityLinked,
    DVASection5AWarningOffenceIdentityLinked,
    DVASection5ASubpoenaPermitted,DVASection5AWitnessWarningPermitted,
    DVASection1CourtQualifies,DVASection5AWitnessFailureRoutes,
    s5aWarningOffenceFixture,s5aNoSubpoenaFixture,
    s5aSubpoenaFixture,s5aWarningFixture,s5aCourtFixture]

end DomesticViolenceAct
