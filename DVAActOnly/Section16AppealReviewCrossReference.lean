namespace DomesticViolenceAct

/-!
# DVA section 16 — current amended appeal and review cross-references

This module formalises only the current amended s 16 wording. The named
external enactments remain opaque: no provision, definition, jurisdictional
test or procedure from them is imported. Superseded wording is not modelled.
-/

inductive DVASection16AppealReviewSource
  | magistratesCourtsAct1944
  | superiorCourtsAct2013
  deriving DecidableEq, Repr

/-- The current amended s 16 names these two Acts. -/
def dvaSection16CurrentAppealReviewSources :
    List DVASection16AppealReviewSource :=
  [ .magistratesCourtsAct1944, .superiorCourtsAct2013 ]

theorem dva_s16_current_cross_references_are_two :
    dvaSection16CurrentAppealReviewSources.length = 2 := by decide

structure DVASection16AppealReviewFacts where
  proceedingsUnderThisAct : Prop
  proceedingIdentity : Nat
  appealReviewProceedingIdentity : Nat
  externalAppealReviewSourcesApplied :
    List DVASection16AppealReviewSource

/-- Section 16 requires the current appeal/review cross-references to apply
to proceedings under the DVA, joined to the same proceeding identity. -/
def DVASection16AppealReviewCrossReferenceCompliant
    (f : DVASection16AppealReviewFacts) : Prop :=
  f.proceedingsUnderThisAct →
    (f.appealReviewProceedingIdentity = f.proceedingIdentity ∧
      ∀ source,
        source ∈ dvaSection16CurrentAppealReviewSources →
        source ∈ f.externalAppealReviewSourcesApplied)

theorem dva_s16_current_cross_references_apply_to_DVA_proceedings
    (f : DVASection16AppealReviewFacts)
    (h : DVASection16AppealReviewCrossReferenceCompliant f)
    (hProceedings : f.proceedingsUnderThisAct) :
    f.appealReviewProceedingIdentity = f.proceedingIdentity ∧
      ∀ source,
        source ∈ dvaSection16CurrentAppealReviewSources →
        source ∈ f.externalAppealReviewSourcesApplied :=
  h hProceedings

example : DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := True
      proceedingIdentity := 160
      appealReviewProceedingIdentity := 160
      externalAppealReviewSourcesApplied :=
        dvaSection16CurrentAppealReviewSources } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    dvaSection16CurrentAppealReviewSources]

example : DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := False
      proceedingIdentity := 160
      appealReviewProceedingIdentity := 161
      externalAppealReviewSourcesApplied := [] } := by
  intro hProceedings
  exact False.elim hProceedings

example : ¬ DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := True
      proceedingIdentity := 160
      appealReviewProceedingIdentity := 161
      externalAppealReviewSourcesApplied :=
        dvaSection16CurrentAppealReviewSources } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    dvaSection16CurrentAppealReviewSources]

example : ¬ DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := True
      proceedingIdentity := 160
      appealReviewProceedingIdentity := 160
      externalAppealReviewSourcesApplied :=
        [.magistratesCourtsAct1944] } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    dvaSection16CurrentAppealReviewSources]

end DomesticViolenceAct
