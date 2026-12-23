# Section 10(1)–(2) — application role to variation merits consistency

**Date:** 23 December 2026  
**Source:** DVA s 10(1)–(2), substituted by Domestic Violence Amendment Act 14 of 2021 s 16, Government Gazette 45824, printed pp. 50–52; effective 14 April 2023 under Proclamation R.117 of 2023, Government Gazette 48419. Exact collation: `source/section-10-exact-gazette-collation.md`.  
**Lean:** `ProceedingsAndCosts.lean` — `Section10ApplicationMeritsLink`, `Section10ApplicationMeritsLinkedPermitted`, `section10_merits_role_matches_prescribed_application`; `Verification.lean` — complainant, respondent and mismatch regressions.  
**Status:** exact-head CI passed in [run 51418944812](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51418944812), code head `ebd5661d35f062a66792dfda3066e8de3b69fd2a`.

## 1. Gap

Section 10(1) records the applicant as either complainant or respondent. Section 10(2) separately carries a Boolean indicating whether the applicant is the complainant, because only a complainant's application must be free and voluntary.

The two models were independently satisfiable. A record could therefore identify the applicant as the complainant in the prescribed application while setting the merits flag to respondent, thereby bypassing the complainant-only free-and-voluntary condition; or the reverse, improperly imposing that condition on a respondent application.

## 2. Application/merits join

`Section10ApplicationMeritsLink` composes the complete written-notice/prescribed-manner application gateway with the existing material-change, court-determined good-cause, proper-service and free-and-voluntary merits predicate.

It requires the merits flag `applicantIsComplainant` to be logically equivalent to the application applicant being `.complainant`. The complainant-only condition therefore follows the role actually recorded in the application. The model does not add a free-and-voluntary condition to a respondent's application.

## 3. Regressions

- Positive: complainant applicant, merits role marked complainant, free-and-voluntary condition satisfied.
- Positive: respondent applicant, merits role marked respondent, no complainant-only free-and-voluntary condition invented.
- Negative: complainant application with respondent merits flag is rejected even though the standalone merits predicate is otherwise satisfied.

## 4. Limits

This closes the role-consistency join between the section 10 application and merits abstractions. It does not formalise actual applicant identity authentication, proof of service, judicial fact-finding in a real case or the full prescribed Form 25 process.
