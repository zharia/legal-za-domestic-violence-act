# Section 7(2)(a)(i)–(ii) — current-text conjunction disposition

**Date:** 31 December 2026  
**Status:** Current-text interpretation and exact-head CI accepted.  
**Source:** Act 116 of 1998, s 7(2)(a)(i)–(ii), current text in `source/domestic-violence-act-116-of-1998.md`, lines 1506–1515.

## Textual disposition

When the court selects the paragraph (a) additional-condition route, the enacted text describes **one order** with two numbered components: (i) weapon seizure as contemplated in s 9; **and** (ii) peace-officer accompaniment of the complainant to a specified place to assist with personal-property collection. The semicolon separates the numbered components; the express coordinating conjunction is “and”. On the ordinary grammatical reading of this sentence, both components form the paragraph (a) order.

This does not mean that every s 7(2) additional condition must be a paragraph (a) order. Paragraph (b) remains a distinct recommendation route, and the opening words retain the court's discretion to impose any additional condition it deems reasonably necessary. The cumulative requirement applies only when the paragraph (a) order is imposed.

## Model correction

Removed the interpretation selector that allowed either subparagraph to be imposed alone. `DVASection7_2OrderTermsCompliant` now requires both `weaponSeizureTerm.termImposed` and `peaceOfficerAccompanimentTerm.termImposed` whenever the paragraph (a) order is imposed. The projection theorem `dva_s7_2_order_requires_both_subparagraph_terms` exposes both requirements.

Regression coverage retains a positive paragraph (a) order with both terms and independent negative cases rejecting omission of the weapon-seizure term and omission of the peace-officer accompaniment term. Existing identity, DVA weapon definition, section 9 linkage, peace-officer qualification, complainant and specified-place checks remain. Paragraph (b) remains independently modelled.

**Verification:** exact-head full CI [52953197705](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52953197705) passed at code head `0d35d4a31e7baf27d9cbbfc66f854b367d6d1a20`, including full Lean build and executable model inventory.

## Scope and limitation

This disposition uses only the enacted DVA wording. No external law, case law, commentary or historical version is used to select the reading. It is a textual formalisation of the printed conjunction, not a claim that every conceivable interpretive question about s 7(2) is closed. AR-050's broader nested-unit/source/reverse-traceability work remains separate.

