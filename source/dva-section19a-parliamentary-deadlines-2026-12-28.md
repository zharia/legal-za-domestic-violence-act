# DVA section 19A — parliamentary deadlines and failure reports

**Date:** 28 December 2026  
**Provision:** DVA s 19A(1)–(2), inserted by Domestic Violence Amendment Act 14 of 2021, s 26, effective 28 January 2022  
**Primary wording:** `source/domestic-violence-act-116-of-1998.md`, section 19A.

## Statutory deadlines

The Amendment Act was assented to on 28 January 2022. The 12-month period expires on **28 January 2023**. Where the required submission is not made within that period, the failure report must be made to Parliament, with reasons, before the end of the following month: **28 February 2023**. Further reports are required at intervals Parliament may determine.

- **s 19A(1)(a)–(b):** directives under s 18A and s 18B must be submitted within 12 months. On failure, the Director-General responsible for the relevant directives must report the failure and reasons by the February deadline and thereafter at Parliament-determined intervals.
- **s 19A(1)(c):** late submission does not affect the validity of directives submitted after the 12-month period and thereafter issued.
- **s 19A(2)(a)–(b):** regulations necessary or required for proper implementation and administration must be submitted within 12 months. On failure, the Minister must report the failure and reasons by the same deadline and thereafter at Parliament-determined intervals.
- **s 19A(2)(c):** late submission does not affect the validity of regulations submitted after the 12-month period and thereafter made.

## Lean implementation

Added `DVAActOnly/Section19AParliamentaryDeadlines.lean` and integrated it into `DomesticViolenceActCore.lean`.

The model distinguishes s 18A directives, s 18B directives and s 19 regulations. It limits the regulation deadline to regulations necessary or required for proper implementation and administration. Reporting authority is typed: the s 18A Director-General, a responsible s 18B Director-General, or the Minister for regulations. Failure reports must be made after expiry and by 28 February 2023, include reasons, be submitted to Parliament and preserve the continuing Parliament-determined reporting interval. Late submission is not treated as invalidating an instrument subsequently issued or made.

## Scope boundary

No parliamentary procedure, directive content, regulation text or external administrative law is imported. Parliament-determined subsequent intervals remain opaque.

## Verification

The module and core integration are committed on `main`. Exact-head full CI is pending; this increment is not yet accepted.

## Authority and deadline refinement — 28 December 2026

The reporting authority is typed by instrument: the s 18A Director-General,
one of the responsible s 18B Directors-General, or the Minister for s 19
regulations. The 12-month deadline for regulations is limited to regulations
necessary or required for proper implementation and administration, as stated
in s 19A(2)(a). Failure reports must occur after the 12-month period expires
and by the end of the following month. Later directives/regulations retain
validity where submitted after the deadline and thereafter issued/made.
