namespace DomesticViolenceAct

/-!
# DVA section 16: appeal and review cross-references

This module formalises only the DVA's versioned cross-reference. The named
external enactments remain opaque: no provision, definition, jurisdictional
test or procedure from them is imported.
-/

inductive DVASection16AppealReviewSource
  | magistratesCourtsAct1944
  | superiorCourtsAct2013
  deriving DecidableEq, Repr

/-- The current amended s 16 names the Magistrates' Courts Act 1944 and
Superior Courts Act 2013. No earlier wording or external procedural rules
are part of this current-Act model. -/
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

/-- Section 16 requires the applicable version's appeal/review cross-
references to apply to proceedings under the DVA. Only the names of the
referenced Acts are represented. -/
def DVASection16AppealReviewCrossReferenceCompliant
    (f : DVASection16AppealReviewFacts) : Prop :=
  f.proceedingsUnderThisAct →
    (f.appealReviewProceedingIdentity = f.proceedingIdentity ∧
      ∀ source,
        source ∈ dvaSection16CurrentAppealReviewSources →
        source ∈ f.externalAppealReviewSourcesApplied)

theorem dva_s16_original_cross_references_are_two :
    dvaSection16OriginalAppealReviewSources.length = 2 := by decide

theorem dva_s16_current_cross_references_are_two :
    dvaSection16CurrentAppealReviewSources.length = 2 := by decide

theorem dva_s16_cross_references_apply_to_DVA_proceedings
    (f : DVASection16AppealReviewFacts)
    (h : DVASection16AppealReviewCrossReferenceCompliant f)
    (hProceedings : f.proceedingsUnderThisAct) :
    f.appealReviewProceedingIdentity = f.proceedingIdentity ∧
      ∀ source,
        source ∈ DVASection16ApplicableAppealReviewSources f.textVersion →
        source ∈ f.externalAppealReviewSourcesApplied :=
  h hProceedings

example : DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := True
      proceedingIdentity := 160
      appealReviewProceedingIdentity := 160
      externalAppealReviewSourcesApplied :=
        dvaSection16OriginalAppealReviewSources } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    dvaSection16CurrentAppealReviewSources]

example : DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := True
      proceedingIdentity := 160
      appealReviewProceedingIdentity := 160
      externalAppealReviewSourcesApplied :=
        dvaSection16CurrentAppealReviewSources } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    DVASection16ApplicableAppealReviewSources,
    dvaSection16CurrentAppealReviewSources]


example : DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := False
      proceedingIdentity := 160
      appealReviewProceedingIdentity := 161
      textVersion := .substitutedByAct14Of2021
      externalAppealReviewSourcesApplied := [] } := by
  intro hProceedings
  exact False.elim hProceedings


example : ¬ DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := True
      proceedingIdentity := 160
      appealReviewProceedingIdentity := 161
      textVersion := .substitutedByAct14Of2021
      externalAppealReviewSourcesApplied :=
        dvaSection16CurrentAppealReviewSources } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    DVASection16ApplicableAppealReviewSources,
    dvaSection16CurrentAppealReviewSources]

end DomesticViolenceAct
