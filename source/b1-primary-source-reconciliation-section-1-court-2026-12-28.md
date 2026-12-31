# Current Act section 1 — court definition

**Scope:** current amended Domestic Violence Act 116 of 1998, s 1(1), definition of “court”. Superseded definitions are not model targets.

## Current rule

The current DVA definition identifies a magistrates' court for a district as contemplated under the referenced Magistrates' Courts Act. The active predicate therefore requires the current district-magistrates-court classification. Family-court alternatives and earlier definition states are not selectable in the current model.

## Active model

DVAActOnly/Court.lean defines DVASection1CourtFacts with an opaque court identity and the current district-magistrates-court classification. DVASection1CourtQualifies is exactly that current statutory qualification. No external Magistrates' Courts Act content, court map or general jurisdiction rule is imported.

All DVA-only consumers now use DVASection1CourtQualifies. Section 12 uses it directly; the previous court-text version type and version-sensitive predicate have been removed from the active model. Superseded court-classification fixture fields have also been removed from the DVA-only consumers.

## Verification

Current-only rewrite committed on main. Exact-head full CI pending; the current court predicate must pass the full Lean build and executable model inventory before acceptance.
