# Section 13(2) — fee-charged trigger for State financial assistance

**Date:** 23 December 2026  
**Provision:** DVA s 13(2), unchanged in the source version reviewed.  
**Primary source:** Domestic Violence Act 116 of 1998, GG 19537, 2 December 1998, printed p. 18 (official government PDF: https://www.gov.za/sites/default/files/gcis_document/201409/a116-980.pdf; PDF page 9, lines 527–529).  
**B1 candidate:** `DVA:s-13:L1843:2`.  
**B2:** AR-070.

## Formalised distinction

Section 13(2) requires the regulations under s 19 to provide State financial assistance to a complainant or respondent who lacks the means to pay the fees of a service under the Act. The model already distinguishes (i) the scheme-level requirement to cover both party classes and (ii) the individual fee-bearing trigger. The earlier individual trigger treated any Act service plus lack of means as sufficient, without separately recording whether a fee was charged for that service.

`Section13ServiceFeeAssistanceFacts` now records `serviceFeeCharged`. `Section13StateFeeBearingRequired` triggers State fee-bearing only when all three conditions hold: the service is under the Act, a fee is charged for it, and the beneficiary lacks means to pay. Scheme-level coverage of complainants and respondents remains independent and mandatory. No monetary threshold or administrative means-test procedure has been invented.

## Regression coverage

- Positive: service under the Act + fee charged + beneficiary lacks means requires State fee-bearing.
- Negative boundary: no Act service does not trigger fee-bearing.
- Negative boundary: no fee charged does not trigger fee-bearing, even if the beneficiary lacks means.
- Negative boundary: a beneficiary who has means does not trigger fee-bearing.
- Existing respondent-class coverage remains separate from complainant coverage.

## Verification

**Verified code head:** `0a2f1202d5525ac32edeace4bbde762234ceafdd`. Exact-head full CI [run 51439291558](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51439291558) passed: pinned Lean toolchain, whitespace gate, proof-hole scan, Lake resolution, full formalisation build and executable model inventory. The preceding failed proof attempt was a regression projection error; it was corrected before this successful exact-head run.

## B1/B2 disposition

B1 candidate `DVA:s-13:L1843:2` is the section 13(2) source-unit locator. The original Act text confirms the phrase “fees of any service in terms of this Act”. AR-070 remains partial pending complete subunit/source-version validation and independent legal review.
