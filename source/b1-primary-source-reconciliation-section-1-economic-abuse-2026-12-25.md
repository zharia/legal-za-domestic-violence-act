# B1 primary-source reconciliation — section 1 “economic abuse” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “economic abuse”  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 8; original Act 116 of 1998, GG 19537, printed p. 4  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023  
**Status:** source hierarchy and legal-effect disposition reconciled; the model now preserves the non-exhaustive statutory wording.

## 1. Source and version operation

The exact original/current collation is recorded in `source/section-1-damage-to-property-economic-abuse-exact-collation.md`. Act 14/2021 s 2 substitutes section 1 in full. The original definition contained two paragraphs. The substituted definition retains the opening word **“includes”**, removes “unreasonable” from the two retained/recast limbs, expands the examples in paragraph (a), adds an express permission condition to paragraph (b), adds unauthorised use of financial resources in paragraph (c), and adds coercion alternatives in paragraph (d)(i)–(ii).

The original wording applied from 15 December 1999 until 13 April 2023; the substituted wording applies from 14 April 2023. This note reuses the existing exact Gazette collation and page-image register; it does not claim a fresh image inspection.

## 2. Canonical B1 hierarchy

Canonical parent: `DVA:s1-def:L250:economic-abuse`.

The definition is one unnumbered parent beneath s 1(1), with four top-level paragraph children:
- `DVA:s-1:L252:a` — deprivation of economic/financial resources;
- `DVA:s-1:L257:b` — disposal of household effects or other property in which the complainant has an interest;
- `DVA:s-1:L260:c` — use of the complainant's financial resources without permission;
- `DVA:s-1:L262:d` — coercion of the complainant, with two nested children:
  - `DVA:s-1:L264:i` — relinquish control over assets or income;
  - `DVA:s-1:L266:ii` — sign a financial-management document.

Paragraph (d) is a parent with two nested subparagraphs, not a flat pair of sibling paragraphs. The word “includes” is retained and makes the listed routes non-exhaustive; the five specific routes represented by (a), (b), (c), (d)(i) and (d)(ii) must not be treated as a closed statutory inventory.

## 3. Element-level disposition

- Paragraph (a): deprivation must occur, and the resource must be legally due under law **or** required out of necessity. The listed education, household, mortgage/rent and accommodation examples are not converted into cumulative requirements.
- Paragraph (b): disposal must concern household effects **or** other property in which the complainant has an interest, and must be without the complainant's permission. The permission condition is cumulative with the property route.
- Paragraph (c): use of the complainant's financial resources and lack of permission are cumulative.
- Paragraph (d)(i): coercion to relinquish control over assets or income is one alternative.
- Paragraph (d)(ii): coercion to sign a legal document enabling another person to manage the complainant's finances is a separate alternative.

The former word “unreasonable” is omitted from paragraphs (a) and (b) by the 2021 amendment markup. It must not be restored as a general extra element.

## 4. Semantic composition and open wording

`EconomicAbuseQualifies` preserves the five specified routes and their internal disjunctions/conjunctions. A sixth model constructor, `otherIncludedEconomicAbuse`, now preserves the non-exhaustive “includes” wording. Its `otherConductFallsWithinEconomicAbuseMeaning` proposition is an externally supported characterisation; the model does not invent a further test for unenumerated conduct.

Positive/negative regressions cover both the additional route and rejection when the external characterisation is absent. The open route does not relax the explicit elements of paragraphs (a)–(d)(ii), nor does it decide whether particular conduct falls within the ordinary/statutory meaning.

## 5. Acceptance and remaining boundary

- [x] Validate one definition parent, four top-level paragraphs and two nested paragraph (d) children.
- [x] Reconcile original and substituted wording and the 14 April 2023 version boundary.
- [x] Preserve the two alternatives in paragraph (a), the permission gates in (b)–(c), and the distinct coercion routes in (d).
- [x] Preserve the non-exhaustive “includes” wording in the model.
- [x] Add positive and negative regressions for the open route.
- [x] Exact-head full Lean CI, including executable model inventory: [run 51766279832](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51766279832), code head `ab18b68f49cbbb25f49fdea0f1d33f9542315527`.
- [ ] Independent legal review of the open-textured residual meaning and evidential classification.

**This closes one bounded B1 definition hierarchy/model increment only. It does not close A1, B1, A5 or the Act as a whole.**


**Identity composition update:** economic-abuse complainant identity is bound to the incident target; positive and mismatch regressions are included. The combined code head passed full CI as recorded above.


## U-260 source-unit mapping — 2 January 2027

The parent `DVA:s1-def:L250:economic-abuse` has four numbered paragraph routes (a)–(d). Paragraph (d) is itself the parent of two nested coercion targets: relinquishing control over assets/income, or signing a legal document enabling another person to manage the complainant's finances. These nested units are preserved separately.

The model's `otherIncluded` constructor represents the non-exhaustive opening “includes”; it is not treated as a fifth numbered paragraph. The four numbered children map to four typed route tags, while the nested children map to the two `DVASection1EconomicCoercionTarget` constructors. Exact-image proofs and active-core projections preserve both hierarchies.

Implementation commit: `255ce697047f6f41ce209af655edcb3ea55aab15`. Exact-head full CI pending.
