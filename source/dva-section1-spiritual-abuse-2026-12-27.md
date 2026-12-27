# DVA section 1 spiritual abuse — Act-only formalisation — 27 December 2026

## Scope and source

This increment formalises only the DVA definition of "spiritual abuse" in section 1(1), inserted by Act 14 of 2021, section 2. The exact Gazette wording is recorded in `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`, Act 14/2021 s 2, GG 45824, printed page 16. The current DVA transcription matches the enacted wording.

No external constitutional, religious, policy, administrative or case-law test is imported. The Act's reference to a constitutional right is retained as the DVA's own textual category, not expanded through external constitutional jurisprudence.

## Three statutory routes

(a) Advocating hatred against the complainant because of the complainant's religious or spiritual beliefs, where the advocacy constitutes incitement to cause harm to the complainant.

(b) Preventing the complainant from exercising the constitutional right to freedom of conscience, religion, thought, belief and opinion, including giving external manifestation to religious or spiritual convictions and beliefs.

(c) Manipulating the complainant's religious or spiritual convictions and beliefs to justify or rationalise abusing the complainant.

The three routes are alternatives. Route (a)'s belief nexus and incitement-to-harm condition are cumulative. Route (b) requires prevention of exercise and at least one identified freedom interest. Route (c) requires manipulation for the statutory justificatory/rationalising purpose; it does not add an actual-abuse event requirement absent from the definition.

## Formalisation

Added `DVAActOnly/SpiritualAbuse.lean`. The model includes three distinct mechanisms and six freedom-interest classes: conscience, religion, thought, belief, opinion and external manifestation of religious or spiritual convictions. It binds the actor to the respondent identity and preserves the complainant as the person whose beliefs, rights or interests are affected.

## Regressions

Positive/negative fixtures cover:
- hatred advocacy with and without the incitement condition;
- prevention of constitutional freedom with one or multiple listed interests, and rejection with no identified interest;
- manipulation to justify/rationalise abuse, and rejection where manipulation is absent;
- actor/respondent identity mismatch.

## Verification

The module is integrated into `DomesticViolenceActCore` and the executable inventory reports three routes and six freedom-interest classes. Exact-head full CI is pending; no acceptance claim is made until the full DVA-only build and executable inventory pass.


## Verification correction log

The first integrated build compiled all other modules but failed in the route-specific freedom theorem because simplification represented `¬ List.isEmpty` as list inequality with the empty list. The theorem's conclusion has been aligned to that equivalent normal form in commit `6d7ef1b71983099d6d0dfe2a1f25d0c8a0498b38`. Exact-head full CI is pending; no acceptance claim is made until the core and executable inventory pass.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable reports three routes and six freedom-interest classes. Exact-head full CI [52170088676](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52170088676) passed at code head `6d7ef1b71983099d6d0dfe2a1f25d0c8a0498b38`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.
