namespace DomesticViolenceAct

/-!
# Schedule — text of the DVA Schedule inserted by Act 14 of 2021

This module records only the four entries and amendment instructions printed
in the Schedule to the Domestic Violence Amendment Act, 2021, which substitutes
DVA section 20 and inserts the Schedule. It does not model, interpret or apply
the resulting law of the Criminal Procedure Act, Firearms Control Act,
Protection from Harassment Act or Superior Courts Act. Those enactments are
named here only because the DVA Schedule itself names them.
-/ 

structure DVAScheduleEntry where
  targetActNumber : Nat
  targetActYear : Nat
  targetActShortTitle : String
  targetProvision : String
  amendmentInstruction : String
  deriving DecidableEq, Repr

/-- Literal inventory of the four rows in the DVA Schedule. Each instruction
is text from the third column; it is not an executable rule about the target
Act. -/
def dvaScheduleEntries : List DVAScheduleEntry :=
  [ ⟨51, 1977, "Criminal Procedure Act, 1977", "section 40(1)(q)",
      "Section 40 of the Criminal Procedure Act, 1977, is hereby amended by the substitution in subsection (1) for paragraph (q) of the following paragraph: “(q) who is reasonably suspected of having committed an act of domestic violence, as contemplated in section 1 of the Domestic Violence Act, 1998 and which constitutes an offence in [respect of which violence is an element] terms of any law.”."⟩
  , ⟨60, 2000, "Firearms Control Act, 2000", "Schedule 2, item 7(e)",
      "Schedule 2 to the Firearms Control Act, 2000, is hereby amended by the substitution for paragraph (e) of Item 7 of the following paragraph: “(e) in terms of [section 18(1)(a) of] the Domestic Violence Act, 1998 (Act No. 116 of 1998) or the Protection from Harassment Act, 2011 (Act No. 17 of 2011).”."⟩
  , ⟨17, 2011, "Protection from Harassment Act, 2011", "sections 1(2) and 10(5)(a)",
      "The Protection from Harassment Act, 2011, is hereby amended— (a) by the substitution for subsection (2) of section 1 of the following subsection: “(2) This Act does not prevent a person who may apply for relief against harassment [or stalking] in terms of the Domestic Violence Act, 1998 (Act No. 116 of 1998), from applying for relief in terms of this Act.”; and (b) by the substitution in subsection (5) of section 10 for paragraph (a) of the following paragraph: “(a) Provided that the complainant is not in possession of or not in the process of applying for a protection order against harassment [or stalking] as provided for in the Domestic Violence Act, 1998 (Act No. 116 of 1998), the court may not refuse— (i) to issue a protection order; or (ii) to impose any condition or make any order, which it is competent to impose or make under this section, merely on the grounds that other legal remedies are available to the complainant.”."⟩
  , ⟨10, 2013, "Superior Courts Act, 2013", "section 47(1)",
      "The Superior Courts Act, 2013, is hereby amended by the substitution for subsection (1) of section 47 of the following subsection: “(1) [Notwithstanding any other law] Except for an application made in terms of the Domestic Violence Act, 1998 (Act No. 116 of 1998), no civil proceedings by way of summons or notice of motion may be instituted against any judge of a Superior Court, and no subpoena in respect of civil proceedings may be served on any judge of a Superior Court, except with the consent of the head of that court or, in the case of a head of court or the Chief Justice, with the consent of the Chief Justice or the President of the Supreme Court of Appeal, as the case may be.”."⟩
  ]

theorem dva_schedule_has_four_entries :
    dvaScheduleEntries.length = 4 := by decide

theorem dva_schedule_target_provisions_are_four :
    (dvaScheduleEntries.map DVAScheduleEntry.targetProvision).length = 4 := by decide


/-!
## DVA Schedule amendment interfaces

The five provision-level interfaces below formalise only the legal contribution
made by the DVA Schedule. They do not formalise the CPA, FCA, PHA or SCA
generally. Facts belonging to those external enactments remain opaque inputs
unless they are part of the text expressly inserted by the DVA Schedule.
-/

/-- Five provision-level amendment targets are contained in the Schedule's
four enactment groupings; the PHA grouping contains two targets. -/
def dvaScheduleProvisionTargets : List String :=
  [ "CPA s 40(1)(q)"
  , "FCA Schedule 2 item 7(e)"
  , "PHA s 1(2)"
  , "PHA s 10(5)(a)"
  , "SCA s 47(1)"
  ]


set_option maxRecDepth 10000 in
/-- Exact source-row metadata projection. The four-row count alone
cannot detect a substituted year, short title, Act number or target provision. -/
theorem dva_schedule_entry_metadata_is_exact_and_ordered :
    dvaScheduleEntries.map
      (fun entry =>
        (entry.targetActNumber, entry.targetActYear,
          entry.targetActShortTitle, entry.targetProvision)) =
    [ (51, 1977, "Criminal Procedure Act, 1977", "section 40(1)(q)")
    , (60, 2000, "Firearms Control Act, 2000", "Schedule 2, item 7(e)")
    , (17, 2011, "Protection from Harassment Act, 2011", "sections 1(2) and 10(5)(a)")
    , (10, 2013, "Superior Courts Act, 2013", "section 47(1)")
    ] := by decide

theorem dva_schedule_provision_targets_are_exact_and_ordered :
    dvaScheduleProvisionTargets =
    [ "CPA s 40(1)(q)"
    , "FCA Schedule 2 item 7(e)"
    , "PHA s 1(2)"
    , "PHA s 10(5)(a)"
    , "SCA s 47(1)"
    ] := by decide

theorem dva_schedule_has_five_provision_level_targets :
    dvaScheduleProvisionTargets.length = 5 := by decide

/-!
## DVA section 20 — incorporation of the Schedule's third-column instructions

Section 20 gives the four Schedule rows operative effect to the extent stated
in each row's third column. The interface below binds an incorporated row to
its own literal third-column instruction. It does not claim to execute or
formalise the resulting law of any external enactment.
-/

structure DVASection20ScheduleIncorporationFacts where
  entry : DVAScheduleEntry
  thirdColumnInstruction : String

def DVASection20ScheduleEntryIncorporated
    (f : DVASection20ScheduleIncorporationFacts) : Prop :=
  f.entry ∈ dvaScheduleEntries ∧
    f.thirdColumnInstruction = f.entry.amendmentInstruction ∧
    f.thirdColumnInstruction ≠ ""

theorem dva_s20_schedule_entry_instruction_is_nonempty
    (entry : DVAScheduleEntry)
    (hEntry : entry ∈ dvaScheduleEntries) :
    entry.amendmentInstruction ≠ "" := by
  simp [dvaScheduleEntries] at hEntry
  rcases hEntry with h | h | h | h <;> cases h <;> decide

theorem dva_s20_every_listed_entry_uses_its_third_column_instruction
    (entry : DVAScheduleEntry)
    (hEntry : entry ∈ dvaScheduleEntries) :
    DVASection20ScheduleEntryIncorporated
      { entry := entry
        thirdColumnInstruction := entry.amendmentInstruction } :=
  ⟨hEntry, rfl, dva_s20_schedule_entry_instruction_is_nonempty entry hEntry⟩

private def s20CPAEntry : DVAScheduleEntry :=
  ⟨51, 1977, "Criminal Procedure Act, 1977", "section 40(1)(q)",
    "Section 40 of the Criminal Procedure Act, 1977, is hereby amended by the substitution in subsection (1) for paragraph (q) of the following paragraph: “(q) who is reasonably suspected of having committed an act of domestic violence, as contemplated in section 1 of the Domestic Violence Act, 1998 and which constitutes an offence in [respect of which violence is an element] terms of any law.”."⟩

example : DVASection20ScheduleEntryIncorporated
    { entry := s20CPAEntry
      thirdColumnInstruction := s20CPAEntry.amendmentInstruction } := by
  apply dva_s20_every_listed_entry_uses_its_third_column_instruction
  simp [s20CPAEntry,dvaScheduleEntries]

example : ¬ DVASection20ScheduleEntryIncorporated
    { entry := s20CPAEntry
      thirdColumnInstruction := "an unrelated amendment instruction" } := by
  simp [DVASection20ScheduleEntryIncorporated,s20CPAEntry,dvaScheduleEntries]

example : ¬ DVASection20ScheduleEntryIncorporated
    { entry := { s20CPAEntry with targetActNumber := 999 }
      thirdColumnInstruction := s20CPAEntry.amendmentInstruction } := by
  simp [DVASection20ScheduleEntryIncorporated,s20CPAEntry,dvaScheduleEntries]

/-! ### CPA s 40(1)(q) — DVA act / offence / reasonable-suspicion ground -/

/-- The DVA Schedule's contribution to the amended CPA arrest ground.
The suspicion, person and act must concern the same suspected person and act;
the act must be contemplated by DVA s 1 and constitute an offence under law.
The existence of reasonable suspicion and offence classification are evidence
inputs, not findings generated by this DVA interface. -/
structure DVAActOnlyScheduleCPAS40Facts where
  suspectedPersonIdentity : Nat
  assessmentSubjectIdentity : Nat
  suspectedActIdentity : Nat
  assessmentActIdentity : Nat
  reasonableSuspicionOfAct : Prop
  actContemplatedInDVASection1 : Prop
  actConstitutesOffenceUnderAnyLaw : Prop

/-- Exact DVA Schedule s 40(1)(q) ground, without importing the wider CPA
warrantless-arrest regime. -/
def DVAActOnlyScheduleCPAS40Ground
    (f : DVAActOnlyScheduleCPAS40Facts) : Prop :=
  f.reasonableSuspicionOfAct ∧
    f.suspectedPersonIdentity = f.assessmentSubjectIdentity ∧
    f.suspectedActIdentity = f.assessmentActIdentity ∧
    f.actContemplatedInDVASection1 ∧
    f.actConstitutesOffenceUnderAnyLaw

theorem dva_schedule_cpa_s40_binds_same_person_and_act
    (f : DVAActOnlyScheduleCPAS40Facts)
    (h : DVAActOnlyScheduleCPAS40Ground f) :
    f.suspectedPersonIdentity = f.assessmentSubjectIdentity ∧
      f.suspectedActIdentity = f.assessmentActIdentity := by
  exact ⟨h.2.1, h.2.2.1⟩

theorem dva_schedule_cpa_s40_rejects_non_offence
    (f : DVAActOnlyScheduleCPAS40Facts)
    (hNoOffence : ¬ f.actConstitutesOffenceUnderAnyLaw) :
    ¬ DVAActOnlyScheduleCPAS40Ground f := by
  intro h
  exact hNoOffence h.2.2.2.2

/-! ### FCA Schedule 2 item 7(e) — DVA / PHA offence class -/

/-- The DVA Schedule names two offence classes for FCA Schedule 2 item 7(e).
The third constructor is a negative control; the DVA interface does not
classify unrelated offences. FCA conviction and enquiry procedure remain
external inputs and are not imported into this Act-only predicate. -/
inductive DVAActOnlyScheduleFCAOffenceBasis
  | domesticViolenceAct
  | protectionFromHarassmentAct
  | other
  deriving DecidableEq, Repr

structure DVAActOnlyScheduleFCAItem7EFacts where
  offenceBasis : DVAActOnlyScheduleFCAOffenceBasis
  offenceIsCrimeOrOffence : Prop

/-- DVA Schedule item 7(e) recognises a crime or offence in terms of the DVA
or the PHA; it does not create a protection-order requirement. -/
def DVAActOnlyScheduleFCAItem7EClass
    (f : DVAActOnlyScheduleFCAItem7EFacts) : Prop :=
  f.offenceIsCrimeOrOffence ∧
    (f.offenceBasis = .domesticViolenceAct ∨
      f.offenceBasis = .protectionFromHarassmentAct)

theorem dva_schedule_fca_item7e_requires_named_offence_class
    (f : DVAActOnlyScheduleFCAItem7EFacts)
    (h : DVAActOnlyScheduleFCAItem7EClass f) :
    f.offenceBasis = .domesticViolenceAct ∨
      f.offenceBasis = .protectionFromHarassmentAct := h.2

theorem dva_schedule_fca_item7e_rejects_other_offence_class
    (f : DVAActOnlyScheduleFCAItem7EFacts)
    (hOther : f.offenceBasis = .other) :
    ¬ DVAActOnlyScheduleFCAItem7EClass f := by
  intro h
  rcases h.2 with hDVA | hPHA
  · rw [hOther] at hDVA
    cases hDVA
  · rw [hOther] at hPHA
    cases hPHA

/-! ### PHA s 1(2) — no exclusion of the same person's alternative application -/

structure DVAActOnlySchedulePHAS1Facts where
  personMayApplyForDVAHarassmentRelief : Prop
  dvaEligiblePersonIdentity : Nat
  phaApplicantIdentity : Nat

/-- The DVA Schedule's non-exclusion applies to the same person who may apply
for harassment relief under the DVA. It does not deem a PHA application filed
or decide the PHA's independent eligibility requirements. -/
def DVAActOnlySchedulePHAS1NoExclusion
    (f : DVAActOnlySchedulePHAS1Facts) : Prop :=
  f.personMayApplyForDVAHarassmentRelief ∧
    f.dvaEligiblePersonIdentity = f.phaApplicantIdentity

theorem dva_schedule_pha_s1_2_preserves_same_applicant
    (f : DVAActOnlySchedulePHAS1Facts)
    (h : DVAActOnlySchedulePHAS1NoExclusion f) :
    f.dvaEligiblePersonIdentity = f.phaApplicantIdentity := h.2

/-! ### PHA s 10(5)(a) — two protected refusal outcomes -/

inductive DVAActOnlySchedulePHARefusalOutcome
  | refuseProtectionOrder
  | refuseConditionOrOtherOrder
  deriving DecidableEq, Repr

structure DVAActOnlySchedulePHAS10Facts where
  complainantHasDVAHarassmentProtectionOrder : Prop
  complainantApplyingForDVAHarassmentProtectionOrder : Prop
  otherLegalRemediesAvailable : Prop
  refusalSolelyBecauseOtherLegalRemediesAvailable : Prop
  courtCompetentForConditionOrOtherOrder : Prop
  refusalOutcome : DVAActOnlySchedulePHARefusalOutcome

/-- The literal proviso is disjunctive: the complainant is not in possession
of, OR is not in the process of applying for, a DVA harassment protection
order. The competence qualifier applies to the condition/other-order limb,
not to refusal to issue a protection order. -/
def DVAActOnlySchedulePHARefusalProhibited
    (f : DVAActOnlySchedulePHAS10Facts) : Prop :=
  (¬ f.complainantHasDVAHarassmentProtectionOrder ∨
    ¬ f.complainantApplyingForDVAHarassmentProtectionOrder) ∧
  f.otherLegalRemediesAvailable ∧
  f.refusalSolelyBecauseOtherLegalRemediesAvailable ∧
  (match f.refusalOutcome with
    | .refuseProtectionOrder => True
    | .refuseConditionOrOtherOrder =>
        f.courtCompetentForConditionOrOtherOrder)

theorem dva_schedule_pha_s10_5a_preserves_disjunctive_proviso
    (f : DVAActOnlySchedulePHAS10Facts)
    (h : DVAActOnlySchedulePHARefusalProhibited f) :
    ¬ f.complainantHasDVAHarassmentProtectionOrder ∨
      ¬ f.complainantApplyingForDVAHarassmentProtectionOrder := h.1

theorem dva_schedule_pha_s10_5a_protection_order_limb_has_no_extra_competence_gate
    (f : DVAActOnlySchedulePHAS10Facts)
    (h : DVAActOnlySchedulePHARefusalProhibited f) :
    f.otherLegalRemediesAvailable ∧
      f.refusalSolelyBecauseOtherLegalRemediesAvailable := by
  rcases h with ⟨_, hRemedies, hSoleReason, _⟩
  exact ⟨hRemedies, hSoleReason⟩

theorem dva_schedule_pha_s10_5a_condition_limb_requires_competence
    (f : DVAActOnlySchedulePHAS10Facts)
    (h : DVAActOnlySchedulePHARefusalProhibited f)
    (hOutcome : f.refusalOutcome = .refuseConditionOrOtherOrder) :
    f.courtCompetentForConditionOrOtherOrder := by
  have hCompetence := h.2.2.2
  rw [hOutcome] at hCompetence
  exact hCompetence

/-! ### SCA s 47(1) — DVA summons exception; subpoena consent remains -/

inductive DVAActOnlyScheduleSCAProceedingKind
  | summonsOrNoticeOfMotion
  | civilSubpoena
  deriving DecidableEq, Repr

inductive DVAActOnlyScheduleSCAJudgeCapacity
  | ordinaryJudge
  | headOfCourt
  | chiefJustice
  deriving DecidableEq, Repr

inductive DVAActOnlyScheduleSCAConsentAuthority
  | headOfCourt
  | chiefJustice
  | presidentOfSupremeCourtOfAppeal
  deriving DecidableEq, Repr

def DVAActOnlyScheduleSCARequiredConsentAuthority
    (capacity : DVAActOnlyScheduleSCAJudgeCapacity) :
    DVAActOnlyScheduleSCAConsentAuthority :=
  match capacity with
  | .ordinaryJudge => .headOfCourt
  | .headOfCourt => .chiefJustice
  | .chiefJustice => .presidentOfSupremeCourtOfAppeal

structure DVAActOnlyScheduleSCAS47Facts where
  proceedingKind : DVAActOnlyScheduleSCAProceedingKind
  isDVAApplication : Prop
  judgeCapacity : DVAActOnlyScheduleSCAJudgeCapacity
  judgeIdentity : Nat
  consentJudgeIdentity : Nat
  consentAuthority : Option DVAActOnlyScheduleSCAConsentAuthority

/-- DVA Schedule s 47(1) restriction interface. A DVA application satisfies
the summons/notice-of-motion exception. A civil subpoena always retains the
role-specific consent requirement, even in a DVA application. This is not a
general authorisation of proceedings against a judge. -/
def DVAActOnlyScheduleSCAS47RestrictionSatisfied
    (f : DVAActOnlyScheduleSCAS47Facts) : Prop :=
  match f.proceedingKind with
  | .summonsOrNoticeOfMotion => f.isDVAApplication
  | .civilSubpoena =>
      f.consentJudgeIdentity = f.judgeIdentity ∧
        f.consentAuthority =
          some (DVAActOnlyScheduleSCARequiredConsentAuthority f.judgeCapacity)

theorem dva_schedule_sca_s47_dva_application_exception
    (f : DVAActOnlyScheduleSCAS47Facts)
    (hKind : f.proceedingKind = .summonsOrNoticeOfMotion)
    (hDVA : f.isDVAApplication) :
    DVAActOnlyScheduleSCAS47RestrictionSatisfied f := by
  simp [DVAActOnlyScheduleSCAS47RestrictionSatisfied, hKind, hDVA]

theorem dva_schedule_sca_s47_rejects_non_dva_summons
    (f : DVAActOnlyScheduleSCAS47Facts)
    (hKind : f.proceedingKind = .summonsOrNoticeOfMotion)
    (hNotDVA : ¬ f.isDVAApplication) :
    ¬ DVAActOnlyScheduleSCAS47RestrictionSatisfied f := by
  simp [DVAActOnlyScheduleSCAS47RestrictionSatisfied, hKind, hNotDVA]

theorem dva_schedule_sca_s47_subpoena_requires_role_specific_consent
    (f : DVAActOnlyScheduleSCAS47Facts)
    (hKind : f.proceedingKind = .civilSubpoena)
    (h : DVAActOnlyScheduleSCAS47RestrictionSatisfied f) :
    f.consentJudgeIdentity = f.judgeIdentity ∧
      f.consentAuthority =
        some (DVAActOnlyScheduleSCARequiredConsentAuthority f.judgeCapacity) := by
  simpa [DVAActOnlyScheduleSCAS47RestrictionSatisfied, hKind] using h

theorem dva_schedule_sca_s47_dva_application_does_not_waive_subpoena_consent
    (f : DVAActOnlyScheduleSCAS47Facts)
    (hKind : f.proceedingKind = .civilSubpoena)
    (hDVA : f.isDVAApplication)
    (hNoConsent :
      f.consentAuthority ≠
        some (DVAActOnlyScheduleSCARequiredConsentAuthority f.judgeCapacity)) :
    f.isDVAApplication ∧
      ¬ DVAActOnlyScheduleSCAS47RestrictionSatisfied f := by
  constructor
  · exact hDVA
  · simp [DVAActOnlyScheduleSCAS47RestrictionSatisfied, hKind, hNoConsent]

theorem dva_schedule_sca_s47_required_consent_authorities_are_role_specific :
    DVAActOnlyScheduleSCARequiredConsentAuthority .ordinaryJudge = .headOfCourt ∧
      DVAActOnlyScheduleSCARequiredConsentAuthority .headOfCourt = .chiefJustice ∧
      DVAActOnlyScheduleSCARequiredConsentAuthority .chiefJustice =
        .presidentOfSupremeCourtOfAppeal := by
  exact ⟨rfl, rfl, rfl⟩


/-! ## Negative and positive boundary regressions for all five interfaces -/

theorem dva_schedule_cpa_s40_rejects_mismatched_person
    (f : DVAActOnlyScheduleCPAS40Facts)
    (hMismatch :
      f.suspectedPersonIdentity ≠ f.assessmentSubjectIdentity) :
    ¬ DVAActOnlyScheduleCPAS40Ground f := by
  intro h
  exact hMismatch h.2.1

theorem dva_schedule_cpa_s40_rejects_mismatched_act
    (f : DVAActOnlyScheduleCPAS40Facts)
    (hMismatch : f.suspectedActIdentity ≠ f.assessmentActIdentity) :
    ¬ DVAActOnlyScheduleCPAS40Ground f := by
  intro h
  exact hMismatch h.2.2.1

theorem dva_schedule_fca_item7e_rejects_non_crime_or_offence
    (f : DVAActOnlyScheduleFCAItem7EFacts)
    (hNoOffence : ¬ f.offenceIsCrimeOrOffence) :
    ¬ DVAActOnlyScheduleFCAItem7EClass f := by
  intro h
  exact hNoOffence h.1

theorem dva_schedule_pha_s1_2_rejects_substituted_applicant
    (f : DVAActOnlySchedulePHAS1Facts)
    (hMismatch : f.dvaEligiblePersonIdentity ≠ f.phaApplicantIdentity) :
    ¬ DVAActOnlySchedulePHAS1NoExclusion f := by
  intro h
  exact hMismatch h.2

theorem dva_schedule_pha_s10_5a_rejects_when_both_dva_order_routes_active
    (f : DVAActOnlySchedulePHAS10Facts)
    (hHasOrder : f.complainantHasDVAHarassmentProtectionOrder)
    (hApplying : f.complainantApplyingForDVAHarassmentProtectionOrder) :
    ¬ DVAActOnlySchedulePHARefusalProhibited f := by
  intro h
  rcases h.1 with hNotHasOrder | hNotApplying
  · exact hNotHasOrder hHasOrder
  · exact hNotApplying hApplying

theorem dva_schedule_pha_s10_5a_rejects_no_other_remedy
    (f : DVAActOnlySchedulePHAS10Facts)
    (hNoRemedy : ¬ f.otherLegalRemediesAvailable) :
    ¬ DVAActOnlySchedulePHARefusalProhibited f := by
  intro h
  exact hNoRemedy h.2.1

theorem dva_schedule_pha_s10_5a_rejects_nonexclusive_reason
    (f : DVAActOnlySchedulePHAS10Facts)
    (hNotSole : ¬ f.refusalSolelyBecauseOtherLegalRemediesAvailable) :
    ¬ DVAActOnlySchedulePHARefusalProhibited f := by
  intro h
  exact hNotSole h.2.2.1

theorem dva_schedule_pha_s10_5a_protection_order_outcome_positive
    (f : DVAActOnlySchedulePHAS10Facts)
    (hGateway :
      ¬ f.complainantHasDVAHarassmentProtectionOrder ∨
        ¬ f.complainantApplyingForDVAHarassmentProtectionOrder)
    (hRemedies : f.otherLegalRemediesAvailable)
    (hSole : f.refusalSolelyBecauseOtherLegalRemediesAvailable) :
    DVAActOnlySchedulePHARefusalProhibited
      { f with refusalOutcome := .refuseProtectionOrder } := by
  exact ⟨hGateway, hRemedies, hSole, True.intro⟩

theorem dva_schedule_pha_s10_5a_condition_outcome_positive
    (f : DVAActOnlySchedulePHAS10Facts)
    (hGateway :
      ¬ f.complainantHasDVAHarassmentProtectionOrder ∨
        ¬ f.complainantApplyingForDVAHarassmentProtectionOrder)
    (hRemedies : f.otherLegalRemediesAvailable)
    (hSole : f.refusalSolelyBecauseOtherLegalRemediesAvailable)
    (hCompetent : f.courtCompetentForConditionOrOtherOrder) :
    DVAActOnlySchedulePHARefusalProhibited
      { f with refusalOutcome := .refuseConditionOrOtherOrder } := by
  exact ⟨hGateway, hRemedies, hSole, hCompetent⟩

theorem dva_schedule_sca_s47_rejects_consent_for_different_judge
    (f : DVAActOnlyScheduleSCAS47Facts)
    (hKind : f.proceedingKind = .civilSubpoena)
    (hMismatch : f.consentJudgeIdentity ≠ f.judgeIdentity) :
    ¬ DVAActOnlyScheduleSCAS47RestrictionSatisfied f := by
  simp [DVAActOnlyScheduleSCAS47RestrictionSatisfied, hKind, hMismatch]

theorem dva_schedule_sca_s47_ordinary_judge_subpoena_positive
    (judgeIdentity : Nat) :
    DVAActOnlyScheduleSCAS47RestrictionSatisfied
      { proceedingKind := .civilSubpoena
        isDVAApplication := False
        judgeCapacity := .ordinaryJudge
        judgeIdentity := judgeIdentity
        consentJudgeIdentity := judgeIdentity
        consentAuthority := some .headOfCourt } := by
  simp [DVAActOnlyScheduleSCAS47RestrictionSatisfied,
    DVAActOnlyScheduleSCARequiredConsentAuthority]

theorem dva_schedule_sca_s47_head_of_court_subpoena_positive
    (judgeIdentity : Nat) :
    DVAActOnlyScheduleSCAS47RestrictionSatisfied
      { proceedingKind := .civilSubpoena
        isDVAApplication := False
        judgeCapacity := .headOfCourt
        judgeIdentity := judgeIdentity
        consentJudgeIdentity := judgeIdentity
        consentAuthority := some .chiefJustice } := by
  simp [DVAActOnlyScheduleSCAS47RestrictionSatisfied,
    DVAActOnlyScheduleSCARequiredConsentAuthority]

theorem dva_schedule_sca_s47_chief_justice_subpoena_positive
    (judgeIdentity : Nat) :
    DVAActOnlyScheduleSCAS47RestrictionSatisfied
      { proceedingKind := .civilSubpoena
        isDVAApplication := False
        judgeCapacity := .chiefJustice
        judgeIdentity := judgeIdentity
        consentJudgeIdentity := judgeIdentity
        consentAuthority := some .presidentOfSupremeCourtOfAppeal } := by
  simp [DVAActOnlyScheduleSCAS47RestrictionSatisfied,
    DVAActOnlyScheduleSCARequiredConsentAuthority]

end DomesticViolenceAct
