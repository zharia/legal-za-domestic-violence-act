# Current Act section 1 — court definition

**Scope:** current amended Domestic Violence Act 116 of 1998, s 1(1), definition of “court”. Superseded definitions are not model targets.

## Current rule

The current DVA definition identifies a magistrates' court for a district as contemplated under the referenced Magistrates' Courts Act. The active predicate therefore requires the current district-magistrates-court classification. Family-court alternatives and earlier definition states are not selectable in the current model.

## Active model

DVAActOnly/Court.lean defines DVASection1CourtFacts with an opaque court identity and the current district-magistrates-court classification. DVASection1CourtQualifies is exactly that current statutory qualification. No external Magistrates' Courts Act content, court map or general jurisdiction rule is imported.

All DVA-only consumers now use DVASection1CourtQualifies. Section 12 uses it directly; the previous court-text version type and version-sensitive predicate have been removed from the active model. Superseded court-classification fixture fields have also been removed from the DVA-only consumers.

## Verification

Current-only rewrite accepted on `main`. The active predicate is the sole current DVA definition; no superseded court-definition state or selector remains in the active module. Section 4, section 4 capture/lodgement and section 12 consumers use the same current court predicate. The obsolete respondent-residence jurisdiction constructor and impossible out-of-catalogue test were removed; the replacement regression rejects a selected statutory connection that does not match the court-area evidence.

Exact-head full CI [52992231847](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52992231847) passed at code head `ee955c74886ebf6c15461c79c285b21095eb9e9a`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
