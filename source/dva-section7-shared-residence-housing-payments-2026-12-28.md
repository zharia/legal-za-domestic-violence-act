# DVA section 7(1)(c) and 7(3) — shared-residence and housing-payment formalisation

**Date:** 28 December 2026  
**Principal Act provisions:** DVA ss 7(1)(c) and 7(3)  
**Amendment source:** Domestic Violence Amendment Act 14 of 2021, s 13(a), substituting s 7(1) and (2)  
**Retained-text source:** Act 116 of 1998, GG 19537, 2 December 1998, printed folio 12; s 7(3) was not substituted by Act 14 of 2021 s 13.

## Source reconciliation

The current s 7(1)(c) shared-residence prohibition is part of the substituted text in Act 14 of 2021 s 13(a). It permits the court, by means of a protection order under s 5 or 6, to prohibit the respondent from entering a residence shared by the complainant and respondent, but only if the prohibition appears to be in the complainant's best interests.

Section 7(3) is retained original Act 116 text. The targeted retained-text collation identifies the original locator as GG 19537, printed folio 12, and confirms that Act 14 of 2021 s 13 did not substitute s 7(3). The provision permits rent or mortgage-payment obligations on the respondent only in the s 7(1)(c) shared-residence prohibition setting and having regard to the financial needs and resources of both complainant and respondent.

The source hierarchy is confirmed in:
- `source/sections-2-8-retained-text-collation.md` (s 7(3) retained-text collation);
- `source/b1-primary-source-reconciliation-section-7-2026-12-24.md` (s 7(1)(c) proviso hierarchy and the specific s 7(3) trigger);
- `source/section-7-exact-gazette-collation.md` (Act 14 s 13 substitution/retention boundaries).

## Lean implementation

Added `DVAActOnly/Section7SharedResidenceHousingPayments.lean` and integrated it into `DomesticViolenceActCore.lean`.

### Section 7(1)(c)

`DVASection7_1_CSharedResidenceProhibitionFacts` preserves:
- a protection-order source limited to section 5 or section 6;
- protection-order, court, complainant, respondent and shared-residence identities;
- qualification of the decision-maker under the DVA's current section 1 court definition;
- the fact that the residence is shared by complainant and respondent;
- the complainant's best-interests condition; and
- the discretionary prohibition outcome.

The predicate is conditional on the prohibition actually being imposed. It does not turn the court's `may` power into a duty.

### Section 7(3)

`DVASection7_3HousingPaymentFacts` enumerates the two statutory payment kinds (rent and mortgage) and binds any imposed obligation to:
- the same section 7(1)(c) protection order;
- the same complainant and respondent;
- the same shared residence;
- the respondent as the obligation-bearer;
- an actually imposed shared-residence prohibition;
- at least one of the two named payment kinds; and
- regard to both parties' financial needs and resources.

The no-obligation branch remains compliant without imposing the conditions for an order that was not made. No payment amount, property-law test, tenancy rule, mortgage rule or external financial law is invented.

## Regressions

Positive regressions cover a qualifying s 7(1)(c) prohibition and a rent/mortgage obligation linked to it. Negative regressions reject:
- a shared-residence prohibition without the complainant's best-interests condition;
- an obligation tied to a different respondent;
- an empty rent/mortgage payment-kind list; and
- failure to have regard to the respondent's financial needs and resources.

A no-obligation boundary regression preserves the discretionary nature of both powers.

## Scope exclusions

No external property, housing, tenancy, mortgage, family or financial law is imported. The residence-sharing fact is opaque because the DVA does not define the term in these provisions. The DVA court qualification is linked through section 1; the referenced Magistrates' Courts Act criteria remain opaque. This tranche does not formalise the remaining s 7(1) prohibitions or s 7(2), (4A), (5), (6) or (7).

## Verification

Implementation commits: `121085239aa8ed170a6c37a11e4044cdbeca1d1c`, `4d2536752770596a97dbea9d715763cca0c69b80`, `e3a74ab6aa450733d0752804417d0cec4d013165`, `1f42348d5e5bca91e258d388513683cce2a3fc79`.  
Core integration commit: `75a287dae8fffca0ed04f49963eedfb89ee0d6d0`.  
The first integrated run [52289891408](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52289891408) found an insufficiently unfolded negative respondent-mismatch fixture and malformed no-obligation fixture syntax. These were corrected; the no-obligation regression was simplified to change only the discretionary outcome. Exact-head full CI [52290204158](${run}) passed at code head `1f42348d5e5bca91e258d388513683cce2a3fc79`, including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Primary sources

- Original Act 116 of 1998, GG 19537, printed folio 12: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf
- Act 14 of 2021, s 13(a), GG 45824, printed folios 44–48: https://www.justice.gov.za/legislation/acts/2021-014.pdf


## Same-respondent evidence binding and two-party finance regressions — 29 December 2026

A focused B2 review found that the s 7(1)(c) shared-residence facts named the respondent but did not require the respondent identity carried by direct complainant evidence to match it. Added `DVASection7_1_CComplainantRespondentIdentityLinked`: direct evidence must name the same respondent; the child-in-care extension remains without an invented respondent field. The requirement is included in `DVASection7_1_CSharedResidenceProhibitionPermitted`, exposed by `dva_s7_1_c_shared_residence_prohibition_requires_DVA_court_and_best_interests`, and carried through the active core theorem. A negative regression substitutes the respondent identity in direct complainant evidence. The section 1 residence-definition consumer regressions were updated to unfold and preserve the same link.

The s 7(3) predicate already required regard to both parties' financial needs/resources; the existing negative regression isolated only the respondent side. Added a separate negative regression for failure to regard the complainant's financial needs/resources. This is test-coverage completion for an existing conjunct, not a change to the statutory rule.

Code commits: `d009c6f0d6b4af21d541752b42a0518f2d751663`, `07d9b12affb89aef77af10598d77be345676dbe6`, `1e4c6ac13781a6ea31a19af950eb60b041ef4c5d`, `c871a49401d189f894ce812c7c60cb072a26794d`. Exact-head full CI [52614025299](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52614025299) is running; do not accept this increment until all gates, including executable model inventory, pass.


## Acceptance — respondent identity and two-party finance regressions

Corrective code head `c871a49401d189f894ce812c7c60cb072a26794d` passed exact-head full CI [52614025299](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52614025299). All gates passed: DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. The s 7(1)(c) direct-evidence respondent identity link, its negative mismatch regression, the child-in-care boundary, and the additional s 7(3) complainant-finances negative regression are accepted as bounded increments. This does not close the complete nested-unit/source/version audit for AR-050/AR-051 or Stage 1.
