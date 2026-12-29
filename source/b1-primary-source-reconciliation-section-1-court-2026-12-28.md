# B1 primary-source reconciliation — DVA section 1(1) "court" — 28 December 2026

**DVA anchor:** s 1(1), definition of "court"  
**Source lineage:** original Act 116/1998 s 1(iv); Act 31/2008 Schedule 1 item 1; Act 14/2021 s 2  
**Exact source records:** `source/section-1-court-definition-exact-gazette-collation.md`; `source/section-1-court-definition-exact-lineage.md`  
**Hierarchy:** one retained, unnumbered definition parent; no labelled paragraph children.  
**Status:** three-version source lineage reconciled; amendment-aware Act-only Lean model accepted by exact-head full CI 52198069379.

## Enacted hierarchy and text states

The definition is one unnumbered parent. Its version history is material:

1. Original Act 116/1998 s 1(iv): any court contemplated in the Magistrates' Courts Act OR any family court established in terms of an Act of Parliament.
2. Act 31/2008 Schedule 1 item 1: substitutes the district magistrates' court formulation and omits the family-court alternative.
3. Act 14/2021 s 2: retains the district magistrates' court formulation and removes the parenthetical Act citation. This is a citation-only deletion; the substantive institutional class is unchanged from the 2008 text.

The original family-court route must not be carried into the post-9 August 2010 text. The 2008 and 2021 predicates are extensionally equal, although the text versions remain distinct.

## Act-only formalisation

`DVAActOnly/Court.lean` defines `DVASection1CourtTextVersion` with three constructors and a version-sensitive qualification predicate. All institutional classification facts remain opaque. The current `DVASection1CourtQualifies` selects the Act 14/2021 text. No Magistrates' Courts Act definition, district map or external jurisdiction rule is imported.

## Consumer boundary

Existing repository work maps the DVA court definition to numerous operative provisions. The new module preserves the definition and amendment lineage in the isolated core. The bounded Act-only consumer-by-consumer identity-link audit is closed for the identified operative uses in the 3 April 2024 comparison snapshot. See `source/section-1-court-definition-consumer-closure-2026-12-25.md`, including its expanded current code-search reconciliation. This does not certify that the comparison snapshot is a complete authoritative current consolidation or close A1/B1 source verification.

## Verification

A previous single-current-definition version passed CI, but it does not verify this amendment-aware replacement. The current three-state module's exact-head full CI is pending.


Exact-head full CI [52198069379](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52198069379) passed at `4c2a445695fc59b69b3dcda35fc280c162ade22a`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
