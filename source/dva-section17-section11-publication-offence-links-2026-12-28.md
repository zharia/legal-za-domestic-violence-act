# DVA section 17(1)(b)–(c) — composition with section 11 publication rules

**Date:** 28 December 2026  
**Provision:** DVA s 17(1)(b)–(c), read with s 11(2)(a)–(b)  
**Primary wording:** DVA 116 of 1998, ss 11 and 17; Act 14 of 2021 s 17 substitutes s 11(2), and s 17(1)(b)–(c) retains the offence references.

## Statutory relationship

- **s 17(1)(b):** the offence is contravention of s 11(2)(a), the general prohibition on publishing information which might directly or indirectly reveal a party's identity.
- **s 17(1)(c):** the offence is failure to comply with a direction under s 11(2)(b). A valid direction must be within the DVA-defined court's power and its statutory conditions; the bona fide law-report exception means the direction does not apply to qualifying reports.

## Lean implementation

Updated `DVAActOnly/Offences.lean` to import and consume `DVAActOnly/Section11AttendancePublication.lean`.

Paragraph (b) now requires an actual publication and a breach of `DVASection11IdentityPublicationCompliant`, which captures direct and indirect identity risk. Paragraph (c) now requires a valid s 11(2)(b) court direction, the direction's actual application (including exclusion of the bona fide law-report exception), and non-compliance with that direction.

The s 17 paragraph (c) offence therefore cannot be triggered by a purported direction outside the DVA court/justice conditions or by a publication within the statutory law-report exception. Paragraph (b) remains independent: the law-report exception to a court direction does not displace the general s 11(2)(a) identity prohibition.

Core projections were added to `DomesticViolenceActCore.lean`.

## Regressions

Positive and negative paragraph (b) identity-publication cases; positive paragraph (c) valid direction plus non-compliance; negative paragraph (c) qualifying anonymous bona fide law report.

## Scope boundary

No external law, court rules, publication policy or commencement date is imported. Only DVA ss 11 and 17 and the amendment text substituting s 11(2) are composed.

## Verification

Exact-head full CI is pending; this increment is not yet accepted.
