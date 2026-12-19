# Section 6 — issuing a final protection order

**Primary source:** Domestic Violence Act 116 of 1998, section 6, as substituted by section 11 of Domestic Violence Amendment Act 14 of 2021, effective 14 April 2023.  
**Official consolidated text:** https://justice.gov.za/legislation/acts/1998-116.pdf  
**Amending Act:** https://justice.gov.za/legislation/acts/2021-014.pdf

## Distinct statutory routes

| Route | Conditions and consequence |
|---|---|
| s 6(1): respondent absent after interim order | Proper service and prima facie evidence in the application that respondent committed/is committing domestic violence; court must issue final order. |
| s 6(1A): respondent absent after no-interim notice | Proper service; court hears matter; considers prior section 5(1) evidence and further directed affidavit/oral evidence; balance-of-probabilities finding; court must issue final order. |
| s 6(2): respondent appears to oppose | Hearing; consider prior and further evidence. If factual dispute and a party applies for adjournment, court may adjourn and must extend interim order. |
| s 6(2A): complainant absent on interim-order return date | On respondent appearance without complainant, or both absent, court must extend interim order and return date; clerk notifies complainant, and respondent too where both absent. Court may discharge if complainant is absent on extended date. |
| s 6(2B): complainant absent on no-interim return date | After due consideration of prior evidence, court may set new oral-evidence date or discharge matter; parties are notified of the new date if set. |
| s 6(3) | In the specified non-special-procedure circumstances, the court may in the interests of justice protect complainant/witness from direct cross-examination by an unrepresented respondent, requiring questions to be put through court. |
| s 6(4) | After an opposed hearing, a balance-of-probabilities finding of domestic violence requires a final order. |
| s 6(5)–(6) | Final order and complainant copy/warrant service, immediate forwarding to chosen police station, and repository capture of order, warrant and service returns. |
| s 6(7) | Final order effective on service of existence and content; remains in force until set aside subject to limited-period directions under ss 5C(3)(c) and 7(7)(b); appeal alone does not automatically suspend execution. |

## Formalisation

`DomesticViolence/FinalOrders.lean` models separate no-appearance routes, opposed hearing and adjournment consequences, interim/no-interim non-appearance handling, protected questioning, final finding, service/forwarding/repository administration, service-based effectiveness, limited-period qualification and appeal/stay distinction.

## Limitations

- Prima facie and balance-of-probabilities findings remain judicial/factual inputs.
- The detailed application of sections 51A and 51C of the Magistrates' Courts Act and the complete evidence/procedure law are external interfaces.
- Form-level validation, service returns and repository schemas need further work.
- This module does not complete sections 7 onward or independent legal review.

Compile-time regression examples are in `DomesticViolence/Verification.lean`. Exact-commit CI is pending.
