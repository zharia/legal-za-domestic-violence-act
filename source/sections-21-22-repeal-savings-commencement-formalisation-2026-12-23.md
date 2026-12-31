# Sections 21–22 — repeal, savings and commencement formalisation (23 December 2026)

## Permitted source basis

The active DVA-only model is grounded in the enacted text of Act 116 of 1998, Government Gazette 19537 of 2 December 1998, sections 21–22, as recorded in the repository's primary-source manifest and section-level source locator. Only the enacted DVA text supplies the propositions formalised in `DVAActOnly.ClosingProvisions`.

The Department of Justice consolidation, the later Government Gazette 48419 consolidation marker, and the general South African Government amendment-history page that appeared in the earlier historical audit are **not admitted sources for this formalisation**. They are not used to establish DVA wording, statutory meaning, source lineage, or any commencement date. The active model does not import a proclamation or assign an actual s 22 commencement date.

## Section 21 — repeal and savings

### Section 21(1)

The model enumerates the five provisions repealed from the Prevention of Family Violence Act 133 of 1993: sections 1, 2, 3, 6 and 7. The enumeration is typed and machine-checked for cardinality.

### Section 21(2)

The savings rule preserves three distinct kinds of predecessor-Act matter:
- an application made under the Prevention of Family Violence Act;
- proceedings instituted under that Act; and
- an interdict granted under that Act.

For each class, the model requires predecessor-Act origin before applying the statutory deeming consequence under the Domestic Violence Act. It does not invent the procedural history or merits of any saved matter, and it does not purport to formalise the repealed Act's substantive law.

## Section 22 — short title and commencement

The short title is represented as the constant Domestic Violence Act, 1998. The commencement predicate requires (i) a date fixed by the President by proclamation, (ii) publication of that proclamation in the Gazette, and (iii) an identified commencement date. The historical date is deliberately an input rather than hard-coded into the general rule.

## Lean implementation and regressions

- DomesticViolence/TransitionAndCommencement.lean
  - PreventionFamilyViolenceProvision
  - section21RepealedProvisions
  - Section21SavedMatter
  - Section21SavingsFacts and Section21SavingsRule
  - Section22CommencementFacts and Section22CommencementAuthorised
- DomesticViolence/WholeAct.lean imports the new module.
- DomesticViolence/Verification.lean tests the repeal inventory, three savings classes, predecessor-origin condition, non-origin boundary, complete commencement gateway and absence-of-proclamation boundary.

The regressions prove the encoded implications and exclusions. They do not prove historical facts about any individual saved proceeding, and they do not decide the legality or merits of a specific proclamation.

## Status and remaining dependencies

Sections 21 and 22 now have typed semantic predicates and focused regressions. This closes a previously catalogue-only semantic gap for these two sections, subject to exact-head CI and independent legal review.

This is not whole-Act completion. A1 source reconstruction, A3 commencement/version qualification, B1 paragraph-level disposition and B2 semantics for every remaining operative paragraph remain open. The Preamble, all remaining sections, the complete Schedule, and cross-cutting definition-to-use links still require the whole-Act acceptance criteria in the whole-Act formalisation gap audit.

## Section 21 savings condition correction — 23 December 2026

A second semantic review of the transition model found that the earlier predicate required predecessor-Act origin but omitted the statutory requirement that the application, proceedings or interdict be **pending at commencement of the Domestic Violence Act**. This is a material condition in s 21(2), not an optional fact. `Section21TransitionSavingsFacts` now includes `pendingAtCommencementOfDomesticViolenceAct`; the deeming predicate requires both predecessor-Act origin and pending status. The model has explicit negative treatment for matters not originating under the predecessor Act and matters not pending at commencement. Regressions now cover all three saved matter classes (application, instituted proceedings, granted interdict), distinctness of the five repealed provisions and three saved classes, and the s 22 short title/commencement gates. The `WholeAct.lean` descriptive s 21 catalogue row has also been corrected to state the pending-at-commencement trigger. Exact-head CI for the final integrated code revision is pending at the time of this record; no pass is claimed yet.


### Integration regression found and corrected — 23 December 2026

The first CI run after adding the pending-at-commencement condition exposed one older Verification example at line 3096 that still supplied only predecessor-Act origin. The Lean build succeeded; the executable verification build failed on that stale example. It has now been updated to supply both origin and pending-at-commencement facts in commit `453ef51d753d3fab57f4875a773ac75e8c5f2542`. The exact-head run for that correction is [51394740990](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51394740990), in progress at documentation time. The failure is retained in the audit history; no pass is claimed until the corrected head completes.


### Corrected section 21 condition — exact-head CI passed (23 December 2026)

The transition model now requires both (i) origin under the repealed Prevention of Family Violence Act and (ii) the application, proceedings or interdict being pending at commencement of the DVA. The positive regressions cover applications, instituted proceedings and granted interdicts; negative coverage rejects non-originating and non-pending matters. Section 21's five repeal targets and three savings classes are also proven distinct. Section 22 regressions cover the short title and all three commencement gateway limbs. The descriptive `WholeAct.lean` s 21 row was aligned with the pending-at-commencement trigger. Corrected exact-head CI [51394740990](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51394740990) passed for code head `453ef51d753d3fab57f4875a773ac75e8c5f2542`, including full Lean build and executable model inventory. This closes the narrow s 21/22 code-verification increment only; source review and whole-Act completeness remain open.

## Active DVA-only implementation correction — 29 December 2026

The active Lake target is now `DVAActOnly.ClosingProvisions`, imported by `DomesticViolenceActCore`. This supersedes the legacy `DomesticViolence/TransitionAndCommencement.lean` references for active-build purposes.

The active s 21 model enumerates exactly the five repealed predecessor-Act provisions (ss 1, 2, 3, 6 and 7). Its s 21(2) savings predicate covers an application made, proceedings instituted or an interdict granted under the predecessor Act. **It does not require the matter to have been pending at commencement**: the enacted s 21(2) text contains no such condition. The earlier 23 December “pending-at-commencement” model was an over-narrow legacy interpretation and is not active-build evidence. This aligns the active model with the source-only U-081 disposition in `source/b1-primary-source-reconciliation-sections-21-and-22-2026-12-24.md`.

The active s 22 model records the exact short title and requires both a date fixed by the President by proclamation and publication in the Gazette. The date remains an optional input because the permitted Act text requires a presidential proclamation and Gazette publication but does not supply the actual date. No proclamation-derived date is imported or inferred.

Exact-head full CI [52488202835](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52488202835) passed at code head `9f435adbd915e12d35c129a820ccbc71760aeac0`, including the full Lean build and executable model inventory. The active s 21–22 code increment is verified; independent legal review and global source/version acceptance remain open.


## Section 22 date-evidence correction — 29 December 2026

The active DVA-only model has been tightened. `DVASection22CommencementFacts.fixedCommencementDate` is now `Option Nat`, and `DVASection22CommencementSatisfied` requires that a date be present as well as the statutory presidential-fixing and Gazette-publication conditions. `DVASection22CommencementDate` returns `none` unless both statutory gateway facts are true; the model does not return an unqualified date from an invalid commencement record. Positive parameterised and negative missing-date regressions are included.

No actual proclamation date is supplied or sourced. The earlier statement that historical proclamation evidence was separately recorded in `DVAActOnly.AmendmentChronology` was inaccurate: that module records only commencement rules and dates stated in permitted Acts, and it records no date for s 22. The section 22 date therefore remains unresolved under the binding source boundary. Exact-head full CI [52554837491](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52554837491) passed at code head `91cb448ef8d72dd81c89c3aed57950eca39adf77`, including the DVA-only import boundary, proof-hole scan, full Lean build and executable model inventory. **Accepted.**


## Stage 1 source-boundary correction and s 22 semantic acceptance — 29 December 2026

The historical source list above has been narrowed to the permitted primary enacted DVA text. The former references to a Department of Justice consolidation and a general legislation-history page are explicitly excluded and are not used as proof or commencement evidence. The active source basis is Act 116 of 1998, Government Gazette 19537 of 2 December 1998, ss 21–22, with exact source locator/reverse-traceability work remaining part of Stage 1/A1.

The active `DVAActOnly.ClosingProvisions` model now has bounded semantic coverage for s 22: exact short title; presidential proclamation gateway; Gazette publication gateway; explicit date-presence requirement; and an optional date projection that returns `none` when either statutory gateway fails. Parameterised positive and missing-date/absent-gateway negative regressions are present. No actual proclamation date is imported. Exact-head full CI [52554837491](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52554837491) passed at code head `91cb448ef8d72dd81c89c3aed57950eca39adf77`; the later exact-head full CI [52563347989](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52563347989) also built and executed this module. **Bounded s 22 semantic/model acceptance: accepted.** Source-path mapping, bidirectional traceability and independent legal review remain open; Stage 1 is not closed.


## Current-Act s 21(2) semantic correction — 31 December 2026

The active current-Act implementation is `DVAActOnly.ClosingProvisions`; the legacy `DomesticViolence/TransitionAndCommencement.lean` model is not part of the active formalisation. The active predicate `DVASection21SavingsApplies` follows the enacted s 21(2) wording: predecessor-Act origin, one of the three named matter classes, and the corresponding verb condition (application made, proceedings instituted, interdict granted). It does **not** require that the matter was pending at commencement. That extra condition was not stated in s 21(2) and is not imported from a historical interpretation. The exact current source text is in `source/domestic-violence-act-116-of-1998.md`, s 21(2). Positive fixtures cover all three classes; negative regressions cover other matter, non-origin, and class/verb mismatch. A core projection now exposes the actual origin/class/verb conjunction rather than the deleted legacy field.

The first exact-head run after the regression simplifier correction exposed a stale `DomesticViolenceActCore` projection referencing a field absent from the active facts record. The projection was corrected to the actual predicate tuple. Full exact-head CI [52951989926](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52951989926) is the acceptance gate; do not claim completion until its executable model inventory passes. U-081 is marked resolved as a semantic correction, with CI acceptance tracked separately.
