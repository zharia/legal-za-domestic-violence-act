# DVA section 16 — current appeal and review cross-reference

**Date:** 2 January 2027  
**Provision:** Current amended DVA s 16, substituted by Domestic Violence Amendment Act 14 of 2021, s 21.  
**Status:** ACCEPTED — current-only DVA cross-reference and same-proceeding identity join.  
**Verification:** exact-head full CI [53346817749](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53346817749) passed at `a38450628ebb5b87d53c54f7f6c5254933491b82`.

## Current statutory rule

The current s 16 names the Magistrates' Courts Act 1944 and the Superior Courts Act 2013 as the appeal/review cross-references applying to proceedings under the DVA. The superseded Supreme Court Act 1959 reference is not a current model target and is not retained as a selectable alternative.

## Active DVA-only model

`DVAActOnly/Section16AppealReviewCrossReference.lean` defines the two current referents as opaque constructors. `DVASection16AppealReviewFacts` carries whether the proceedings are under the DVA, the DVA proceeding identity, the appeal/review proceeding identity and the external cross-reference referents applied.

`DVASection16AppealReviewCrossReferenceCompliant` requires, when proceedings are under the DVA, that the appeal/review proceeding identity equals the DVA proceeding identity and that both current cross-reference referents are present. `DomesticViolenceActCore.lean` imports this module and exposes `act_only_core_s16_current_appeal_review_cross_references_apply`.

## Regressions

- Positive current DVA proceeding with both current referents.
- Non-DVA proceedings do not activate the DVA cross-reference requirement.
- A different appeal/review proceeding identity is rejected.
- Omitting either current cross-reference is rejected.

## Scope and commencement boundary

The external Acts remain opaque. No appeal grounds, review tests, procedures, definitions or jurisdictional rules from those Acts are imported. The commencement interval for the substituted s 16 text remains unresolved where the permitted Act/amending-Act text does not establish a date; no proclamation-derived date is used.

## Acceptance

The current-only same-proceeding identity join is compiled and exercised by the executable model inventory in exact-head CI [53346817749](https://github.com/zharia/legal-za-domestic-violence-act). The old source note's original-versus-substituted historical selector description is superseded; this project models only the current amended Act.

**Disposition:** s 16's DVA-side cross-reference and proceeding-identity requirement are accepted. External appeal/review law and the commencement interval remain outside the accepted proposition.

