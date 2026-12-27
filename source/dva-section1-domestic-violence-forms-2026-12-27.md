# DVA section 1 domestic-violence form inventory and physical abuse — 27 December 2026

## Scope

This module formalises the DVA's own section 1 definition of domestic violence. It does not import external abuse definitions or the content of regulations, directives, National Instructions, other statutes or case law.

## Sixteen statutory forms

DVAActOnly/DomesticViolenceForms.lean now enumerates the 16 constituent forms carried by the DVA's definition:

1. physical abuse;
2. sexual abuse;
3. emotional, verbal or psychological abuse;
4. economic abuse;
5. intimidation;
6. harassment;
7. sexual harassment;
8. related-person abuse;
9. spiritual abuse;
10. damage to property;
11. elder abuse;
12. coercive behaviour;
13. controlling behaviour;
14. exposing a child to domestic violence;
15. unauthorised entry; and
16. residual conduct.

The inventory is not represented as a completed semantic model for all 16 forms. The remaining 15 form-specific predicates are still outstanding and are not treated as satisfied by an opaque umbrella flag.

## Physical abuse

The physical-abuse predicate is fully represented with nine statutory mechanisms: physical violence, threat of physical violence, deprivation of liberty, threat of deprivation of liberty, non-consensual harmful-substance administration, attempted administration, threatened administration, withholding medication and threatening to withhold medication.

Every route is complainant-directed. The three substance-administration routes additionally require absence of consent and a qualifying substance category. The DVA's cross-references to external drug/scheduled-substance definitions are retained only as category labels; no external statute is imported.

Positive and negative regressions cover direct physical violence, failure of the complainant-direction condition, a qualifying attempted harmful-substance administration and rejection where the substance category is absent.

## Verification

Exact-head workflow 52163255021 passed at code head 8bb07117544c6395afee272d474526d639649643, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory. Core and executable inventory updates were committed separately; their exact-head runs are queued.


## Subsequent constituent forms completed

The Act-only core now also includes separate DVASection1EconomicAbuse and DVASection1SexualAbuse predicates. The three detailed constituent predicates currently completed are physical abuse, economic abuse and sexual abuse. The other 13 forms in the 16-form inventory remain outstanding. The sexual-abuse model expressly ignores the external sexual-offence classification, as the DVA itself directs.
