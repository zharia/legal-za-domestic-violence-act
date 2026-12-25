# Section 18B(2)(h) — risk-assessment service/referral alternative

**Date:** 25 December 2026  
**Source:** Domestic Violence Amendment Act 14 of 2021, s 24, GG 45824, printed folios 58–60; section 18B commenced 14 April 2023 under Proclamation R.117, GG 48419. Exact collation: `source/sections-18a-18b-exact-gazette-collation.md`.

## Enacted requirement

Section 18B(2)(h) requires directives to prescribe the manner in which risk assessments in respect of complainants are conducted in order to provide them with or refer them for further services.

## Formalisation

`Section18BRiskAssessment` now separates:
- specification of the manner of risk assessment;
- application to a complainant; and
- the two statutory further-service outcomes: direct provision and referral.

Completeness requires the assessment method and complainant focus, plus at least one of the direct-provision or referral routes. Both may be specified. This preserves the enacted alternative rather than collapsing it into an opaque Boolean.

## Regression coverage

- Positive: direct further-services provision route alone.
- Positive: referral route alone.
- Negative: neither route specified.

No clinical risk instrument, scoring system, threshold, mandatory referral, service level or time limit is invented. The model formalises required directive subject matter, not the adequacy of any actual risk assessment.

## Verification

**Status:** Accepted; exact-head full CI passed in [run 51696274723](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51696274723) for code head `c0dd8d504f676fa0fdd254e0c86914e8c20bc028`.