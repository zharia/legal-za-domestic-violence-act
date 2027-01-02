# U-369 — U-083 close-relationship criteria interpretation alternatives

**Date:** 2 January 2027  
**Status:** FORMAL ALTERNATIVES IMPLEMENTED; LEGAL INTERPRETATION HOLD REMAINS OPEN  
**DVA anchor:** s 1(1), definition of “close relationship”, paragraphs (a)–(e) and concluding phrase  
**Related work:** U-083, U-251, U-276, U-343  
**Implementation head:** `d632eb60ab2390bb7ccf0f5579e1caedc6e27bf9`  
**Exact-head full CI:** [53338575465](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53338575465) — SUCCESS, including the DVA-only import boundary, proof-hole scan, complete Lean build and executable model inventory.

## 1. Issue

The DVA states that the court, “with regard to the following criteria”, may consider the relationship to be a close relationship, then lists five criteria joined by a terminal “or”. U-083 asks whether the court must consider all five, may consider a relevant subset, or may treat the listed criteria as alternatives. The text also leaves the court's evaluative conclusion distinct from the underlying evidence relating to each factor.

The model must not silently convert this unresolved construction into a settled legal rule.

## 2. Formal changes

`DVAActOnly/Relationships.lean` now defines:

- `DVASection1CloseRelationshipCriteriaInterpretation`:
  - `.allFiveCriteriaConsidered`
  - `.oneOrMoreCriteriaConsidered`
- `dvaSection1CloseRelationshipCriteriaInterpretations`: exact two-entry, duplicate-free inventory.
- `DVASection1CloseRelationshipCriteriaScopeSatisfied`: interpretation-specific scope predicate.
- `DVASection1CloseRelationshipAssessmentValidUnder`: interpretation-parameterised assessment.
- `DVASection1CloseRelationshipAssessmentValid`: compatibility alias retaining the existing provisional one-or-more reading.

The all-five reading requires each of the five statutory criteria to appear in the considered-criteria list. The one-or-more reading requires a non-empty list. Both require the court's evaluative determination. Neither requires positive evidence for every criterion: evidence relating to a criterion, consideration of that criterion, and the court's conclusion remain separate.

The five source units and five criterion constructors are unchanged. Paragraph (b) remains one combined dependence-and-commitment criterion. The existing same-party binding remains intact. Domestic-relationship paragraph (f) still separately requires shared/former shared residence; the related-person route does not inherit that condition.

The active core now proves the two interpretation alternatives are distinct and exposes that the compatibility alias remains the provisional one-or-more reading. `Main.lean` prints the alternative count and names.

## 3. Regressions

- [x] All-five interpretation accepts a complete five-criterion consideration list.
- [x] One-or-more interpretation accepts a single criterion.
- [x] All-five interpretation rejects a single-criterion list.
- [x] One-or-more interpretation rejects an empty list.
- [x] Both interpretations require the court's evaluative conclusion.
- [x] Existing domestic-relationship and related-person consumer regressions continue to use the compatibility alias.
- [x] Downstream source consumers compile against the explicit interpretation helper predicates.

## 4. CI repair record

Three initial exact-head runs exposed integration issues and were not accepted:
- [53337748981](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53337748981): old regression simplification sets did not unfold the new interpretation helper definitions in `Relationships.lean`.
- [53338031336](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53338031336): downstream regressions in `Section1DomesticRelationshipResidenceLink.lean` and `RespondentAttribution.lean` also required the new helper definitions in their simplification sets.
- [53338316204](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53338316204): the executable inventory attempted to stringify a list without a `ToString` instance. Main now emits the inventory count and human-readable alternative labels.

The corrected exact-head workflow [53338575465](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53338575465) passed all gates, including the executable model inventory.

## 5. Legal boundary and disposition

U-369 does **not** resolve U-083. It makes the two principal candidate readings explicit, testable and visible while preserving the existing provisional default. No external case law, secondary statute or legal commentary has been imported. The statutory source and effective-interval question remains separately qualified where commencement is not established by the permitted corpus.

- [x] Five statutory criteria and source-unit mappings retained.
- [x] Both candidate consideration scopes represented.
- [x] Provisional default labelled and exposed.
- [x] Positive/negative regressions and active-core projections added.
- [x] Exact-head full CI passed.
- [ ] Qualified South African legal determination of U-083 remains open.
- [ ] Independent qualified South African legal review remains a whole-project release gate.

**A5 effect:** no numerator change. The close-relationship term remains one of the two open A5 dispositions, together with harassment. A5 remains **50/52 accepted; 2/52 open**. This is not a whole-project completion percentage.
