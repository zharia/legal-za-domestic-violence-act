namespace DomesticViolenceAct

/-!
# DVA ss 21–22 — repeal/savings and short title/commencement

These predicates formalise the DVA's own repeal, savings and commencement
provisions. They do not formalise the repealed Prevention of Family Violence
Act or the general law governing commencement proclamations.
-/

/-! ## Section 21(1) — specified repeal -/

/-- Section 21(1) repeals these five specified provisions of the Prevention of
Family Violence Act, 1993. The list is exhaustive for the DVA repeal clause. -/
def DVASection21RepealedPFVASections : List Nat := [1, 2, 3, 6, 7]

def DVASection21RepealsPFVASection (sectionNumber : Nat) : Prop :=
  sectionNumber ∈ DVASection21RepealedPFVASections

theorem dva_s21_repeal_list_is_exact :
    DVASection21RepealedPFVASections = [1, 2, 3, 6, 7] := rfl

theorem dva_s21_repeals_five_specified_sections :
    DVASection21RepealedPFVASections.length = 5 := by decide

theorem dva_s21_repeals_section_1 : DVASection21RepealsPFVASection 1 := by
  simp [DVASection21RepealsPFVASection, DVASection21RepealedPFVASections]
theorem dva_s21_repeals_section_2 : DVASection21RepealsPFVASection 2 := by
  simp [DVASection21RepealsPFVASection, DVASection21RepealedPFVASections]
theorem dva_s21_repeals_section_3 : DVASection21RepealsPFVASection 3 := by
  simp [DVASection21RepealsPFVASection, DVASection21RepealedPFVASections]
theorem dva_s21_repeals_section_6 : DVASection21RepealsPFVASection 6 := by
  simp [DVASection21RepealsPFVASection, DVASection21RepealedPFVASections]
theorem dva_s21_repeals_section_7 : DVASection21RepealsPFVASection 7 := by
  simp [DVASection21RepealsPFVASection, DVASection21RepealedPFVASections]

theorem dva_s21_does_not_list_section_4_for_repeal :
    ¬ DVASection21RepealsPFVASection 4 := by
  simp [DVASection21RepealsPFVASection, DVASection21RepealedPFVASections]

theorem dva_s21_does_not_list_section_5_for_repeal :
    ¬ DVASection21RepealsPFVASection 5 := by
  simp [DVASection21RepealsPFVASection, DVASection21RepealedPFVASections]

/-! ## Section 21(2) — deeming of legacy applications, proceedings and interdicts -/

inductive DVASection21LegacyMatterKind
  | application
  | proceeding
  | interdict
  | other
  deriving DecidableEq, Repr

/-- Inputs for the savings/deeming rule. Whether the matter was made,
instituted or granted under the repealed Act is an evidence input; the DVA
rule itself supplies the deeming effect. -/
structure DVASection21SavingsFacts where
  sourceMatterIdentity : Nat
  sourceMatterKind : DVASection21LegacyMatterKind
  sourceActIsPreventionOfFamilyViolenceAct : Prop
  matterMadeInstitutedOrGrantedUnderThatAct : Prop

/-- Only an application, proceeding or interdict under the repealed Act falls
within the express s 21(2) deeming classes. -/
def DVASection21SavingsApplies
    (f : DVASection21SavingsFacts) : Prop :=
  f.sourceActIsPreventionOfFamilyViolenceAct ∧
  f.matterMadeInstitutedOrGrantedUnderThatAct ∧
  f.sourceMatterKind ≠ .other

/-- The kind is preserved by the deeming rule; the DVA does not silently
convert an application or proceeding into an interdict/protection order. -/
def DVASection21DeemedMatterKind
    (kind : DVASection21LegacyMatterKind) :
    Option DVASection21LegacyMatterKind :=
  match kind with
  | .application => some .application
  | .proceeding => some .proceeding
  | .interdict => some .interdict
  | .other => none

/-- The original matter identity is retained through the statutory deeming. -/
def DVASection21DeemedMatterIdentity
    (f : DVASection21SavingsFacts) : Nat :=
  f.sourceMatterIdentity

theorem dva_s21_savings_requires_repealed_act_and_qualifying_matter
    (f : DVASection21SavingsFacts)
    (h : DVASection21SavingsApplies f) :
    f.sourceActIsPreventionOfFamilyViolenceAct ∧
      f.matterMadeInstitutedOrGrantedUnderThatAct ∧
      f.sourceMatterKind ≠ .other := h

theorem dva_s21_savings_preserves_matter_identity
    (f : DVASection21SavingsFacts) :
    DVASection21DeemedMatterIdentity f = f.sourceMatterIdentity := rfl

theorem dva_s21_application_is_deemed_as_application :
    DVASection21DeemedMatterKind .application = some .application := rfl

theorem dva_s21_proceeding_is_deemed_as_proceeding :
    DVASection21DeemedMatterKind .proceeding = some .proceeding := rfl

theorem dva_s21_interdict_is_deemed_as_interdict :
    DVASection21DeemedMatterKind .interdict = some .interdict := rfl

theorem dva_s21_other_matter_is_not_in_deeming_classes :
    DVASection21DeemedMatterKind .other = none := rfl

theorem dva_s21_savings_rejects_non_predecessor_act_origin
    (f : DVASection21SavingsFacts)
    (hNoOrigin : ¬ f.sourceActIsPreventionOfFamilyViolenceAct) :
    ¬ DVASection21SavingsApplies f := by
  intro h
  exact hNoOrigin h.1

theorem dva_s21_savings_rejects_matter_not_made_under_predecessor_act
    (f : DVASection21SavingsFacts)
    (hNoMatter : ¬ f.matterMadeInstitutedOrGrantedUnderThatAct) :
    ¬ DVASection21SavingsApplies f := by
  intro h
  exact hNoMatter h.2.1

theorem dva_s21_savings_always_maps_to_one_of_three_deemed_classes
    (f : DVASection21SavingsFacts)
    (h : DVASection21SavingsApplies f) :
    DVASection21DeemedMatterKind f.sourceMatterKind ≠ none := by
  cases hKind : f.sourceMatterKind with
  | application => simp [DVASection21DeemedMatterKind, hKind]
  | proceeding => simp [DVASection21DeemedMatterKind, hKind]
  | interdict => simp [DVASection21DeemedMatterKind, hKind]
  | other => exact False.elim (h.2.2 hKind)

theorem dva_s21_savings_excludes_other_matter
    (f : DVASection21SavingsFacts)
    (hOther : f.sourceMatterKind = .other) :
    ¬ DVASection21SavingsApplies f := by
  intro h
  exact h.2.2 hOther

private def s21ApplicationFixture : DVASection21SavingsFacts :=
  { sourceMatterIdentity := 101
    sourceMatterKind := .application
    sourceActIsPreventionOfFamilyViolenceAct := True
    matterMadeInstitutedOrGrantedUnderThatAct := True }

private def s21ProceedingFixture : DVASection21SavingsFacts :=
  { sourceMatterIdentity := 102
    sourceMatterKind := .proceeding
    sourceActIsPreventionOfFamilyViolenceAct := True
    matterMadeInstitutedOrGrantedUnderThatAct := True }

private def s21InterdictFixture : DVASection21SavingsFacts :=
  { sourceMatterIdentity := 103
    sourceMatterKind := .interdict
    sourceActIsPreventionOfFamilyViolenceAct := True
    matterMadeInstitutedOrGrantedUnderThatAct := True }

example : DVASection21SavingsApplies s21ApplicationFixture := by
  simp [DVASection21SavingsApplies,s21ApplicationFixture]

example : DVASection21SavingsApplies s21ProceedingFixture := by
  simp [DVASection21SavingsApplies,s21ProceedingFixture]

example : DVASection21SavingsApplies s21InterdictFixture := by
  simp [DVASection21SavingsApplies,s21InterdictFixture]

example : DVASection21DeemedMatterKind .application = some .application := rfl

example : DVASection21DeemedMatterKind .proceeding = some .proceeding := rfl

example : DVASection21DeemedMatterKind .interdict = some .interdict := rfl

example : ¬ DVASection21SavingsApplies
    { s21ApplicationFixture with sourceMatterKind := .other } := by
  simp [DVASection21SavingsApplies,s21ApplicationFixture]

example : ¬ DVASection21SavingsApplies
    { s21ApplicationFixture with
      sourceActIsPreventionOfFamilyViolenceAct := False } := by
  simp [DVASection21SavingsApplies,s21ApplicationFixture]

example : ¬ DVASection21SavingsApplies
    { s21ApplicationFixture with
      matterMadeInstitutedOrGrantedUnderThatAct := False } := by
  simp [DVASection21SavingsApplies,s21ApplicationFixture]

example : DVASection21DeemedMatterIdentity s21ApplicationFixture = 101 := rfl

/-! ## Section 22 — short title and commencement -/

/-- The enacted short title in s 22. -/
def DVASection22ShortTitle : String := "Domestic Violence Act, 1998"

structure DVASection22CommencementFacts where
  dateFixedByPresidentByProclamation : Prop
  proclamationPublishedInGazette : Prop
  fixedCommencementDate : Option Nat

/-- Section 22 requires a date fixed by the President by proclamation in the
Gazette. The date remains optional evidence and is not populated from an
excluded proclamation or external commencement record. -/
def DVASection22CommencementSatisfied
    (f : DVASection22CommencementFacts) : Prop :=
  f.dateFixedByPresidentByProclamation ∧
    f.proclamationPublishedInGazette ∧
    f.fixedCommencementDate.isSome

noncomputable def DVASection22CommencementDate
    (f : DVASection22CommencementFacts) : Option Nat := by
  classical
  exact if f.dateFixedByPresidentByProclamation then
    if f.proclamationPublishedInGazette then f.fixedCommencementDate else none
  else none

theorem dva_s22_short_title_is_exact :
    DVASection22ShortTitle = "Domestic Violence Act, 1998" := rfl

theorem dva_s22_commencement_requires_presidential_proclamation
    (f : DVASection22CommencementFacts)
    (h : DVASection22CommencementSatisfied f) :
    f.dateFixedByPresidentByProclamation := h.1

theorem dva_s22_commencement_requires_gazette_publication
    (f : DVASection22CommencementFacts)
    (h : DVASection22CommencementSatisfied f) :
    f.proclamationPublishedInGazette := h.2.1

theorem dva_s22_no_presidential_proclamation_no_commencement
    (f : DVASection22CommencementFacts)
    (hNoProclamation : ¬ f.dateFixedByPresidentByProclamation) :
    ¬ DVASection22CommencementSatisfied f := by
  intro h
  exact hNoProclamation h.1

theorem dva_s22_no_gazette_publication_no_commencement
    (f : DVASection22CommencementFacts)
    (hNoGazette : ¬ f.proclamationPublishedInGazette) :
    ¬ DVASection22CommencementSatisfied f := by
  intro h
  exact hNoGazette h.2.1


theorem dva_s22_commencement_satisfied_requires_recorded_date
    (f : DVASection22CommencementFacts)
    (h : DVASection22CommencementSatisfied f) :
    f.fixedCommencementDate.isSome :=
  h.2.2

theorem dva_s22_commencement_date_is_absent_without_proclamation
    (f : DVASection22CommencementFacts)
    (h : ¬ f.dateFixedByPresidentByProclamation) :
    DVASection22CommencementDate f = none := by
  simp [DVASection22CommencementDate,h]

theorem dva_s22_commencement_date_is_absent_without_gazette_publication
    (f : DVASection22CommencementFacts)
    (h : ¬ f.proclamationPublishedInGazette) :
    DVASection22CommencementDate f = none := by
  simp [DVASection22CommencementDate,h]

example (date : Nat) :
    DVASection22CommencementSatisfied
      { dateFixedByPresidentByProclamation := True
        proclamationPublishedInGazette := True
        fixedCommencementDate := some date } := by
  simp [DVASection22CommencementSatisfied]

example :
    ¬ DVASection22CommencementSatisfied
      { dateFixedByPresidentByProclamation := True
        proclamationPublishedInGazette := True
        fixedCommencementDate := none } := by
  simp [DVASection22CommencementSatisfied]

end DomesticViolenceAct
