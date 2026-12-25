# Section 5(2) — prima facie domestic-violence evidence and the section 1 residual threshold

**Date:** 25 December 2026  
**Source:** DVA s 5(2), read with s 1(1), definition of “domestic violence”  
**Primary amendment source:** Act 14 of 2021 s 2, GG 45824, printed pp. 6–8  
**Status:** bounded semantic correction implemented; exact-head CI pending.

## Statutory separation

Section 5(2)(a) requires prima facie evidence that the respondent is committing or has committed an act of domestic violence. The selected act must satisfy the constituent definition of its selected form. The final harm/reasonable-belief phrase in the s 1 “domestic violence” definition is part of paragraph (j), the residual “any other behaviour” limb; it is not a separate condition imposed on all paragraphs (a)–(i).

Section 5(2)(b) separately requires that undue hardship/harm may be suffered by the complainant if a protection order is not issued immediately, and the statutory immediate-necessity condition remains distinct. These s 5(2) conditions must not be conflated with paragraph (j)'s internal qualification.

## Formal model correction

`Section5InterimDomesticViolenceEvidenceLink` now binds:
- the incident's target to the same complainant identity;
- the incident's form classification to the typed form evidence;
- the actual respondent actor or a separately satisfied statutory third-party attribution route; and
- the prima facie evidence of the **complete selected constituent form**, including any qualification internal to that form.

The removed `primaFacieEvidenceOfUmbrellaHarmCondition` field had required a separate harm proposition for every form. That duplicated and broadened paragraph (j)'s condition. It is no longer part of the section 5(2)(a) composition.

The separate s 5(2)(b) complainant-harm and immediate-necessity fields remain in `Section5InterimThresholdFacts`; their requirements and proofs are unchanged.

## Regressions and limits

The existing positive, wrong-target and third-party-attribution cases now run without a global harm field. The constituent-form evidence proposition is expressly scoped to the full selected form, so paragraph (j)'s own harm qualification remains within that form's evidential burden. The s 5(2)(b) harm and necessity conditions are independently tested and are not supplied by the section 1 form link.

This is a formal representation of statutory element placement, not a determination that particular evidence is sufficient or that a court should issue an order. Independent South African legal review remains required.

**This closes the identified s 5(2)(a) global-harm over-constraint only.**
