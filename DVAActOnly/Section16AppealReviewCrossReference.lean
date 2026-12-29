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

/-- The amending Act substitutes the external statute reference, but the
permitted source corpus does not establish the proclamation-dependent
commencement interval. The text version is therefore an explicit input, not
a date inferred from an excluded proclamation. -/
inductive DVASection16TextVersion
  | originalAct116
  | substitutedByAct14Of2021
  deriving DecidableEq, Repr

def dvaSection16OriginalAppealReviewSources :
    List DVASection16AppealReviewSource :=
  [ .magistratesCourtsAct1944, .supremeCourtAct1959 ]

def dvaSection16CurrentAppealReviewSources :
    List DVASection16AppealReviewSource :=
  [ .magistratesCourtsAct1944, .superiorCourtsAct2013 ]

/-- Return the enacted reference set for an explicitly selected text
version. This does not determine when the substituted version commenced. -/
def DVASection16ApplicableAppealReviewSources
    (version : DVASection16TextVersion) : List DVASection16AppealReviewSource :=
  match version with
  | .originalAct116 => dvaSection16OriginalAppealReviewSources
  | .substitutedByAct14Of2021 => dvaSection16CurrentAppealReviewSources

structure DVASection16AppealReviewFacts where
  proceedingsUnderThisAct : Prop
  proceedingIdentity : Nat
  appealReviewProceedingIdentity : Nat
  textVersion : DVASection16TextVersion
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
        source ∈ DVASection16ApplicableAppealReviewSources f.textVersion →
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
      textVersion := .originalAct116
      externalAppealReviewSourcesApplied :=
        dvaSection16OriginalAppealReviewSources } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    DVASection16ApplicableAppealReviewSources,
    dvaSection16OriginalAppealReviewSources]

example : DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := True
      proceedingIdentity := 160
      appealReviewProceedingIdentity := 160
      textVersion := .substitutedByAct14Of2021
      externalAppealReviewSourcesApplied :=
        dvaSection16CurrentAppealReviewSources } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    DVASection16ApplicableAppealReviewSources,
    dvaSection16CurrentAppealReviewSources]

example : ¬ DVASection16AppealReviewCrossReferenceCompliant
    { proceedingsUnderThisAct := True
      proceedingIdentity := 160
      appealReviewProceedingIdentity := 160
      textVersion := .substitutedByAct14Of2021
      externalAppealReviewSourcesApplied :=
        dvaSection16OriginalAppealReviewSources } := by
  simp [DVASection16AppealReviewCrossReferenceCompliant,
    DVASection16ApplicableAppealReviewSources,
    dvaSection16OriginalAppealReviewSources,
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
