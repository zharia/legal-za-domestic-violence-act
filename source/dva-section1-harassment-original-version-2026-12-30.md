# Section 1 harassment — original-version formalisation record

**Date:** 30 December 2026  
**DVA anchor:** Act 116 of 1998, s 1(1), original definition (xii); whole-section substitution by Act 14 of 2021 s 2.  
**Source:** `source/section-1-harassment-intimidation-physical-abuse-exact-collation.md`, original Act GG 19537 printed pp. 4 and 6; Act 14/2021 GG 45824 s 2.  
**Temporal treatment:** the substituted effective interval is unresolved under the binding source boundary. No proclamation-derived date is used.

## Original statutory structure

The original definition is a pattern of conduct inducing fear of harm to the complainant, including three limbs:

1. repeatedly watching, or loitering outside or near a place where the complainant resides, works, carries on business, studies or happens to be;
2. repeatedly making telephone calls, or inducing another person to make telephone calls, whether or not conversation ensues; and
3. repeatedly sending, delivering or causing delivery of letters, telegrams, packages, facsimiles, electronic mail or other objects to the complainant.

The original gateway is not the substituted definition's unreasonableness/belief formulation. The original text does not contain the substituted related-person target, electronic-service contact, communication disclosure, unauthorised-access, tracking, exclusive-property-entry/interference or other newly inserted routes.

## Act-only model

`DVAActOnly.Harassment` now contains a separate historical model:

- `DVASection1OriginalHarassmentQualifies` requires the original pattern and fear-of-harm conditions;
- `DVASection1OriginalHarassmentIllustration` keeps the three original illustrative limbs distinct;
- repeated watching, repeated telephone calls and repeated sending/delivery/cause-delivery are retained as separate qualifiers;
- the telephone-call illustration leaves conversation-ensued unconstrained, as the text expressly says whether or not conversation ensues;
- loitering is not given an invented repeatedness requirement;
- the original five place classes and six object classes are enumerated; and
- optional illustrations are kept separate from the general gateway, with `DVASection1OriginalHarassmentEvidenceWellFormed` available when an illustration is supplied.

The substituted harassment predicate remains separate and unchanged. The historical model does not add a new actor identity or import external law.

## Verification and remaining work

The historical model and its regression tests have been committed on `main`. Exact-head CI is pending. The source/version distinction is recorded here; the substituted effective interval remains unresolved. This is a bounded historical-version increment, not completion of the harassment definition's full semantic review, the 52-term A5 audit, Stage 1 or the project.
