# B1 primary-source reconciliation — section 1 “domestic violence” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “domestic violence”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed folios 6–8; original Act 116 of 1998, GG 19537, printed folios 4–5  
**Commencement:** unresolved within the permitted source corpus; Act 14/2021 s 28(1) makes commencement proclamation-dependent, and proclamations are excluded from substantive source use  
**Status:** source hierarchy and version operation reconciled; semantic over-constraint identified and corrected in the model; exact-head CI pending.

## 1. Controlling source and version operation

The existing exact collation in `source/section-1-domestic-relationship-domestic-violence-exact-collation.md` compares the original and substituted Gazette text and records the current transcription disposition. Act 14/2021 s 2 substitutes section 1 in full. The current definition adds and revises several forms, including sexual harassment, related-person abuse, spiritual abuse, elder abuse, coercive behaviour, controlling behaviour and exposing a child to domestic violence. It replaces the former stalking limb with spiritual abuse and revises the unauthorised-entry and residual-conduct limbs.

The original and substituted wording are recorded in the historical source/version collation. The operative effective interval for the Act 14/2021 substitution is unresolved in this project because the commencement date depends on a proclamation, which is outside the permitted substantive source corpus. Do not import Proclamation R.117 to establish the effective date. This note reuses the existing page-image and exact-text collation; it does not claim a fresh image inspection.

## 2. Canonical B1 hierarchy

Canonical parent: `DVA:s1-def:L206:domestic-violence`.

The definition is one unnumbered parent beneath s 1(1), with sixteen top-level paragraph children:

`(a)`, `(b)`, `(c)`, `(d)`, `(e)`, `(f)`, `(fA)`, `(fB)`, `(g)`, `(h)`, `(hA)`, `(hB)`, `(hC)`, `(hD)`, `(i)` and `(j)`.

Paragraph (i) is itself a parent with two nested subparagraphs, (i) and (ii): unauthorised entry into the complainant's permanent/temporary residence, or into the complainant's workplace/place of study, each with its own non-shared-premises condition. Those two units are not siblings of the top-level paragraph (i).

The list is disjunctive. The constituent forms have their own definition-specific qualifiers. The concluding “where such conduct harms, or inspires the reasonable belief that harm may be caused to the complainant” phrase is textually attached to paragraph (j), the residual “any other behaviour” limb. It is not a separate section-wide proviso and must not be imposed as an additional threshold on paragraphs (a)–(i). The original wording likewise placed its harm qualification inside the residual paragraph (j).

## 3. Semantic composition and correction

The previous `DomesticViolenceDefinitionQualifies` predicate required:
1. agreement between the incident's classified form and the typed evidence form;
2. satisfaction of that form's constituent definition; and
3. a further harm/reasonable-belief proposition for every form.

The third requirement over-restricted paragraphs (a)–(i). The enacted text places the express harm/reasonable-belief condition in the residual paragraph (j), and `ResidualConductQualifies` already represents it. The general composition now requires only form agreement and the relevant constituent predicate. The residual constructor continues to require its own harm/reasonable-belief condition. `HarmBasis.notRequired` permits a listed form to be represented without inventing a general statutory harm threshold.

Regressions now cover:
- a listed physical-abuse form with `HarmBasis.notRequired`;
- rejection where the typed form does not match the incident classification;
- a qualifying residual-conduct case with the paragraph (j) harm condition; and
- rejection of residual conduct when that condition is absent.

The section 2A report-definition link continues to consume the same typed form/incident facts. Its positive case no longer depends on a separate global harm predicate.

## 4. Source and model boundaries

This reconciliation does not remove constituent thresholds that are expressly part of individual forms. For example, the constituent definitions of intimidation, harassment, sexual harassment, spiritual abuse, related-person abuse, coercive behaviour and controlling behaviour retain their own distinct requirements. The paragraph (j) threshold is not a substitute for those requirements.

The model does not determine whether evidence is true, whether conduct occurred, or whether a court should find the statutory elements established. Those questions remain fact-finding and legal-review matters. The precise scope of the final residual phrase should be independently reviewed, but the B1 source hierarchy does not support applying it as a free-standing threshold to every listed paragraph.

## 5. Acceptance

- [x] Validate one unnumbered definition parent and sixteen top-level paragraph children.
- [x] Preserve paragraph (i)'s two nested subparagraphs.
- [x] Record the 2021 replacement and 14 April 2023 version boundary.
- [x] Distinguish constituent-specific qualifiers from paragraph (j)'s residual threshold.
- [x] Remove the model's unsupported global harm over-constraint.
- [x] Add positive, negative, mismatch and residual-boundary regressions.
- [x] Exact-head pinned Lean CI for the prior semantic composition passed in subsequent whole-core runs; U-257 adds explicit source-unit mappings and must receive its own exact-head CI.
- [ ] Complete the full A5 consumer audit and independent South African legal review.
- [ ] Complete the full A5 consumer audit and independent South African legal review.

**This closes one bounded B1 hierarchy/model-correction tranche only. It does not close A1, B1, B2, A5 or the Act as a whole.**

## U-257 source-unit mapping — 2 January 2027

The parent `DVA:s1-def:L206:domestic-violence` and its sixteen top-level paragraph units are now mapped to the sixteen existing `DVASection1DomesticViolenceForm` constructors. Paragraph (i) remains a parent with two separately identified nested units: residence entry and workplace/place-of-study entry. Those nested units map to the two groups of premises kinds already represented by the unauthorised-entry predicate. No nested paragraph has been flattened into a top-level sibling, and the paragraph (j) residual harm/reasonable-belief condition remains confined to that residual form.

The implementation adds forward/reverse top-level mappings, round-trip theorems, exact-image proof, canonical source-ID inventory, nested paragraph-(i) grouping and active-core projections. Existing constituent predicates and tests are unchanged. Exact-head full CI is required before acceptance.
