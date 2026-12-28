namespace DomesticViolenceAct

/-!
# DVA section 16: appeal and review cross-references

This module formalises only the DVA's versioned cross-reference. The named
external enactments remain opaque: no provision, definition, jurisdictional
test or procedure from them is imported.
-/

inductive DVASection16AppealReviewSource
  | magistratesCourtsAct1944
  | supremeCourtAct1959
  | superiorCourtsAct2013
  deriving DecidableEq, Repr

def dvaSection16OriginalAppealReviewSources :
    List DVASection16AppealReviewSource :=
  [ .magistratesCourtsAct1944, .supremeCourtAct1959 ]

def dvaSection16CurrentAppealReviewSources :
    List DVASection16AppealReviewSource :=
  [ .magistratesCourtsAct1944, .superiorCourtsAct2013 ]

/-- The DVA's original section 16 reference applies until the substitution
commenced; the substituted reference applies from 14 April 2023. -/
def DVASection16ApplicableAppealReviewSources
    (dateYYYYMMDD : Nat) : List DVASection16AppealReviewSource :=
  if dateYYYYMMDD < 20230414 then
    dvaSection16OriginalAppealReviewSources
  else
    dvaSection16CurrentAppealReviewSources

structure DVASection16AppealReviewFacts where
  proceedingsUnderThisAct : Prop
  dateYYYYMMDD : Nat
  externalAppealReviewSourcesApplied :
    List DVASection16AppealReviewSource

/-- Section 16 requires the applicable version's appeal/review cross-
references to apply to proceedings under the DVA. Only the names of the
referenced Acts are represented. -/
def DVASection16AppealReviewCrossReferenceCompliant
    (f : DVASection16AppealReviewFacts) : Prop :=
  f.proceedingsUnderThisAct →
    ∀ source,
      source ∈ DVASection16ApplicableAppealReviewSources f.dateYYYYMMDD →
      source ∈ f.externalAppealReviewSourcesApplied

theorem dva_s16_original_cross_references_are_two :
    dvaSection16OriginalAppealReviewSources.length = 2 := by decide

theorem dva_s16_current_cross_references_are_two :
    dvaSection16CurrentAppealReviewSources.length = 2 := by decide

theorem dva_s16_cross_references_apply_to_DVA_proceedings
    (f : DVASection16AppealReviewFacts)
    (h : DVASection16AppealReviewCrossReferenceCompliant f)
    (hProceedings : f.proceedingsUnderThisAct) :
    ∀ source,
      source ∈ DVASection16ApplicableAppealReviewSources f.dateYYYYMMDD →
      source ∈ f.externalAppealReviewSourcesApplied :=
  h hProceedings

example : DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := True
      dateYYYYMMDD := 20230413
      externalAppealReviewSourcesApplied :=
        dvaSection16OriginalAppealReviewSources } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    DVASection16ApplicableAppealReviewSources,
    dvaSection16OriginalAppealReviewSources]

example : DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := True
      dateYYYYMMDD := 20230414
      externalAppealReviewSourcesApplied :=
        dvaSection16CurrentAppealReviewSources } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    DVASection16ApplicableAppealReviewSources,
    dvaSection16CurrentAppealReviewSources]

example : ¬ DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := True
      dateYYYYMMDD := 20230414
      externalAppealReviewSourcesApplied :=
        dvaSection16OriginalAppealReviewSources } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    DVASection16ApplicableAppealReviewSources,
    dvaSection16OriginalAppealReviewSources,
    dvaSection16CurrentAppealReviewSources]

example : DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := False
      dateYYYYMMDD := 20230414
      externalAppealReviewSourcesApplied := [] } := by
  intro hProceedings
  exact False.elim hProceedings

end DomesticViolenceAct
