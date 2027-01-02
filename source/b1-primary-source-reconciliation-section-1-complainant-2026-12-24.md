# Section 1 “complainant” — B1 source hierarchy and model boundary

**Date:** 24 December 2026  
**Primary sources:** Domestic Violence Act 116 of 1998, GG 19537, printed p. 2; Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed p. 6.  
**Existing exact-text record:** `source/section-1-historical-definition-identity-ledger.md`; existing model/consumer note: `source/section-1-child-and-caregiver-definitions.md`.

## 1. B1 hierarchy

Canonical parent: `DVA:s1-def:L142:complainant`.

The “complainant” definition is one unnumbered definition parent under s 1(1). It has no enacted lettered paragraph children. The closing phrase “including any child in the care of the complainant” is part of the same definition parent; it is not a separately labelled source unit. The existing historical identity ledger records the original Act text at GG 19537, printed p. 2, and the 2021 substituted-section text at GG 45824, printed p. 6, as word-for-word retained for this defined-term identity. The definition was not amended by Act 31 of 2008 and has no substantive 2021 amendment marking.

The existing B1 locator is validated; no new source-unit rows are added. No fresh page-image inspection is claimed; this note relies on the existing original-Gazette and Act 14 page-image collation recorded in the historical identity ledger.

## 2. Existing B2 model and section 4 consumer

`ComplainantDefinitionAssessment.Qualifies` in `DomesticViolence/Model.lean` requires:
- the principal complainant identity to match the complainant in the supplied domestic-relationship record;
- the assessed person to be the principal complainant, OR a child in that complainant’s care who is under 18; and
- the principal complainant to have been or allegedly been subjected to an act of domestic violence.

The child-in-care extension therefore does not require the child independently to satisfy the subjected/allegedly-subjected limb, but it does consume the strict under-18 `IsChild` predicate. The s 4(1) link in `DomesticViolence/Application.lean` binds the applicant identity to the assessed person and preserves the ordinary ex parte, prescribed-form, prescribed-manner and jurisdiction conditions. Existing regressions cover the principal complainant, a 17-year-old child in care, mismatched applicant identity, age 18 and missing principal-complainant status. This is a bounded existing model/consumer result; no Lean changes are made in this source-hierarchy tranche.

## 3. U-085 — relationship qualification boundary

The current complainant assessment accepts a `DomesticRelationship` record from `Model.lean`, whose `basis` is one of six statutory route labels. It does not itself consume `DomesticRelationshipEvidence` / `DomesticRelationshipEstablished` from `Definitions.lean`. In particular, the close-relationship-and-shared-residence basis can be represented without requiring the court-evaluative close-relationship condition and shared/former-shared residence in the same assessment. It is not yet clear whether `principalRelationship` is intended as an already-established legal fact supplied by a prior process, or whether the complainant-definition predicate is meant to validate the underlying relationship.

U-085 records this model boundary. If the relationship is an assumed prequalified input, document that contract and ensure the producer supplies a valid statutory relationship. Otherwise, link the complainant assessment to same-party `DomesticRelationshipEvidence` and `DomesticRelationshipEstablished`, preserving the court-assessment and shared-residence requirements for route (f). Do not duplicate or weaken the six statutory routes.

## 4. Scope

This note validates the complainant definition’s B1 parent and records the existing child-in-care semantics. It does not close U-085, the full 52-term A5 use audit, A1 source currency, A3 s 6A commencement evidence or independent South African legal review.


## U-085 implementation — evidence-backed complainant relationship (24 December 2026)

DomesticRelationshipResidenceDefinitionLink is now consumed by the section 4(1) complainant-definition link. RelationshipBasis.toStatutoryRoute maps each of the six core relationship labels one-to-one to the six statutory s 1(1)(a)–(f) evidence routes. The s 4 link requires the evidence's complainant and respondent identities to match the principal relationship, the route to match the selected basis, and DomesticRelationshipResidenceDefinitionLinked to hold. For route (f), that predicate requires the court's close-relationship assessment, shared/formerly-shared residence, a qualifying Residence, and a same-party ResidenceRelation tied to the same residence identity.

The s 4 regression fixtures now supply an evidence-backed marriage relationship. Further regressions cover all six route mappings and reject the close-relationship route when either the court assessment or shared-residence condition is absent. The existing principal-applicant, child-in-care, age-18, applicant-identity and principal-subjection tests remain in place. The first integration runs exposed a theorem projection error and then malformed regression record nesting (an inner assessment brace and redundant outer brace); both were corrected. Exact-head CI [51650628753](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650628753) is now running against code head `17644fb6184aa5f36a69d9e77d16cea354eb0f71`; no pass is claimed yet. U-085 remains open pending exact-head full CI acceptance.


**Disposition — RESOLVED (bounded section 4 complainant consumer), 24 December 2026.** Exact-head full CI [51650965786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51650965786) passed at code head `83f370734b3e3d0d7d2e1ed8812ed1bc47c79cf2`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The section 4(1) complainant consumer now requires a same-party, route-matched, evidence-backed domestic relationship; all six statutory route branches have positive evidence regressions, and the close-relationship route has negative court-assessment and shared-residence boundary regressions. U-085 is closed for this bounded consumer. This does not close the full s 1 consumer audit, independent legal review or the distinct third-party actor outsider-evidence issue U-086.


## U-273 source-unit mapping — 2 January 2027

The complainant definition remains one unnumbered source unit. The model's direct complainant and child-in-care routes are two interpretations of that single definition, not enacted paragraph children. The child-in-care extension requires the child to be under 18 and in the complainant's care, and requires the primary complainant to qualify. It does not impose a separate domestic-relationship or domestic-violence qualification on the child.

Implementation: `DVAActOnly/ComplainantSourceUnits.lean`, one-entry source inventory, two-route inventory, child-in-care qualification projection and executable Main inventory. Exact-head full CI pending.
