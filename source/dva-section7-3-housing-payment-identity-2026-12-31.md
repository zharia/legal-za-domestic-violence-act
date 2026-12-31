# Section 7(3) — housing-payment identity boundaries

**Date:** 31 December 2026  
**Status:** Exact-head CI accepted.  
**Current source:** Act 116 of 1998, s 7(3), `source/domestic-violence-act-116-of-1998.md`, lines 1522–1524.

Section 7(3) permits the court, when ordering the shared-residence prohibition in s 7(1)(c), to impose rent or mortgage-payment obligations on the respondent, having regard to the financial needs and resources of both the complainant and respondent.

The active `DVASection7_3HousingPaymentPermitted` predicate already binds the payment obligation to the same s 7(1)(c) prohibition, protection order, complainant, respondent and shared residence, requires the respondent to be the obligation bearer, and requires regard to both parties' financial needs and resources. The added regressions separately reject (1) a payer other than the respondent and (2) a payment residence different from the residence covered by the prohibition. Existing positive rent-only, mortgage-only and combined cases remain.

Exact-head full CI [52953675251](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52953675251) passed at code head `8b70a7a1186cc1c02fe31666d6c6c940d753c551`, including full Lean build and executable model inventory.

This closes the identified s 7(3) payer/residence regression gap only. The wider AR-050 section 7 source, semantic and reverse-traceability audit remains open.
