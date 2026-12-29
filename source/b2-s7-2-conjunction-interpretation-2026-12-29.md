# Section 7(2)(a)(i)–(ii) conjunction interpretation — 29 December 2026

**Status:** Explicitly parameterised; legal construction remains unresolved.  
**Scope:** DVA Act 116 of 1998 and its own amendment text only. No external law, case law, regulations or commentary is used to select a reading.

## Source and structural position

The B1 reconciliation records subparagraphs (i) and (ii) as sibling terms beneath the single paragraph (a) order: weapon surrender under the opaque DVA section 9 interface, and peace-officer accompaniment to a specified place to assist with personal-property collection. The printed conjunction “and” is preserved. The source locator hierarchy alone does not decide whether both terms must be imposed together whenever paragraph (a) is selected, or whether either may be selected independently. See `source/b1-primary-source-reconciliation-section-7-2026-12-24.md`, especially its s 7(2) source-unit note.

## Active model

`DVAActOnly.Section7AdditionalConditions` represents the two readings explicitly:

- `DVASection7_2OrderConjunctionReading.bothTermsRequired`
- `DVASection7_2OrderConjunctionReading.eitherTermMayBeSelected`

`DVASection7_2OrderTermsCompliant` preserves the selected reading as an input; it does not silently select one interpretation. The `bothTermsRequired` branch requires both subparagraph terms. The `eitherTermMayBeSelected` branch requires at least one and allows both. The separate paragraph (b) police-station recommendation remains a sibling route, not an exception to paragraph (a). The general s 7(2) condition remains discretionary and each imposed condition must be reasonably necessary to protect and provide for the complainant's safety, health or wellbeing.

## Regression coverage

Existing proofs cover:
- positive paragraph (a) order with both terms under `bothTermsRequired`;
- positive order with weapon surrender only under `eitherTermMayBeSelected`;
- negative `bothTermsRequired` case when the peace-officer term is absent;
- weapon identity and peace-officer identity mismatches;
- positive paragraph (b) recommendation;
- recommendation missing the criminal-investigation purpose;
- discretionary non-imposition and reasonable-necessity boundary.

Additional regressions now cover:
- positive order with peace-officer accompaniment only under `eitherTermMayBeSelected`;
- negative `eitherTermMayBeSelected` case when neither subparagraph term is imposed.

The two additional tests were added in code commit `7e6f52be4df28080c6ca31b21f5f173a52bc6444`. Exact-head full CI [52615651022](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52615651022) passed all gates, including executable model inventory, at code head `7e6f52be4df28080c6ca31b21f5f173a52bc6444`.

## Closure

This is an interpretation issue, not a source-transcription defect. The active model faithfully preserves both possible readings pending a qualified independent South African legal construction review. Closure requires:
1. record the chosen reading and its textual reasoning, or expressly retain a dual/parameterised interpretation if the permitted statutory text cannot resolve it;
2. make the accepted interpretation the canonical default only if justified;
3. preserve regressions for the rejected reading or the dual boundary;
4. update the B2 crosswalk, unresolved-issues register and aggregate completion plan.

No reading is selected by this document. U-108 remains open. This issue is distinct from AR-050/AR-051 source/version/semantic and reverse-traceability closure.


## Regression tranche accepted

The complementary peace-officer-only positive case and neither-term negative case passed exact-head full CI [52615651022](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52615651022) at code head `7e6f52be4df28080c6ca31b21f5f173a52bc6444`. This accepts the bounded regression tranche only. The interpretation remains open under U-108 pending independent legal construction review; the model continues to expose both readings.


## Paragraph (a)/(b) evidence-branch activation correction — 29 December 2026

A further semantic-vacuity review found that selecting `.orderUnderParagraphA` or `.recommendationUnderParagraphB` could previously pass when the corresponding nested `orderImposed` or `recommendationMade` proposition was false, because the nested compliance predicates were implication-shaped. `DVASection7_2ConditionEvidenceQualifies` now explicitly requires the selected branch's order/recommendation to have been made before evaluating its detailed compliance. Added negative regressions for a paragraph (a) evidence record with no order and a paragraph (b) evidence record with no recommendation. Code commit `5b3031728018492179b2e285cd5cd1d8b5f5cbb7`; exact-head full CI [52616487008](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52616487008) passed at code head `5b3031728018492179b2e285cd5cd1d8b5f5cbb7`. This is a bounded activation-gate correction; the conjunction interpretation remains unresolved under U-108.


## Selected branch activation accepted

Exact-head full CI [52616487008](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52616487008) passed all gates, including executable model inventory, at `5b3031728018492179b2e285cd5cd1d8b5f5cbb7`. The selected paragraph (a) order and paragraph (b) recommendation branches now require their nested order/recommendation to exist. This closes the identified vacuity defect only; U-108 remains open for the conjunction's legal construction.


## Selected-branch activation and identity regressions — accepted

The paragraph (a) and paragraph (b) evidence branches require affirmative `orderImposed` and `recommendationMade` facts. Negative regressions reject an unmade order and an unmade recommendation; exact-head full CI [52616487008](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52616487008) passed all gates at `5b3031728018492179b2e285cd5cd1d8b5f5cbb7`. A further set of negative regressions rejects weapon-term respondent mismatch, accompaniment beneficiary mismatch, paragraph (a) protection-order identity mismatch and paragraph (b) recommendation complainant mismatch. Exact-head full CI [52617134158](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52617134158) passed all gates at `fc01ac5c15d98914df2b06327a64f51faafd4b85`, including executable model inventory. These are bounded code/test acceptances only. The printed-conjunction legal construction remains open under U-108; neither reading has been selected.
