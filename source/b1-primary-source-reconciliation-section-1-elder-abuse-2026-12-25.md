# B1 primary-source reconciliation — section 1 “elder abuse” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), definition of “elder abuse”  
**DVA primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 8  
**Incorporated source:** Older Persons Act 13 of 2006, ss 1 and 30(2)  
**Status:** source hierarchy and incorporated elements formalised; external commencement and legal-review boundaries remain explicit.

## 1. DVA source operation

The DVA definition was introduced by Act 14/2021 s 2 as part of the substitution of s 1. It defines “elder abuse” as abuse of an older person contemplated in Older Persons Act s 30(2), **occurring within a domestic relationship**. The definition is a single unnumbered term; it has no enacted paragraph children.

The current DVA term therefore contains two distinct legal dependencies:
1. the person must be an “older person” under the Older Persons Act; and
2. the abuse must satisfy Older Persons Act s 30(2) and occur within a DVA domestic relationship.

The DVA's domestic-relationship condition is not the same as the Older Persons Act's relationship-of-trust condition. Both must be represented.

## 2. Incorporated Older Persons Act s 30(2) elements

Section 30(2) of the Older Persons Act defines abuse through:
- conduct **or** lack of appropriate action;
- occurrence within a relationship where there is an expectation of trust; and
- harm or distress **or** likelihood of harm or distress to an older person.

The model now represents these as separate fields and preserves the two disjunctions. It then adds the DVA-specific domestic-relationship condition. The older-person age status is supplied through the existing external threshold function rather than a duplicated or invented age rule.

## 3. Version and commencement

The operative Older Persons Act s 1 age definition remains:
- male: 65 years or older;
- female: 60 years or older.

Older Persons Amendment Act 1 of 2025 s 1(h) would substitute a gender-neutral threshold of 60 years or older. The official Government status page continues to list that amendment as awaiting proclamation; the model does not apply it before commencement. The external age audit is in `source/older-person-definition-external-statute-audit-2026-12-19.md`.

Act 1 of 2025 s 18(a) also substitutes Older Persons Act s 30(3), which lists abuse forms for purposes of s 30(2). That amendment is not applied before commencement. The DVA cross-reference expressly identifies s 30(2); the s 30(3) amendment is recorded as a future external-version dependency, not silently imported into the current model.

## 4. Formal representation

`OlderPersonsActAbuseFacts` and `OlderPersonsActAbuseQualifies` now encode the s 30(2) conduct/omission, expected-trust relationship and harm/distress OR likely-harm/distress elements. `ElderAbuseFacts` adds the operative older-person category/age and the DVA domestic-relationship condition.

The form-evidence composition also binds the older person's identity to the incident target/complainant. Regressions cover:
- a qualifying older person and abuse in a relationship of expected trust;
- absence of the trust relationship;
- absence of both actual and likely harm/distress;
- absence of the DVA domestic relationship;
- age below the operative threshold;
- a category not specified by the current age definition; and
- mismatch between the older person and the incident complainant.

This is a structured statutory representation. It does not decide contested facts, whether a relationship carries an expectation of trust, or the evidential sufficiency of a particular allegation.

## 5. Acceptance

- [x] Validate the single unnumbered DVA definition parent.
- [x] Decompose the incorporated s 30(2) elements.
- [x] Keep the OPA relationship-of-trust and DVA domestic-relationship conditions distinct.
- [x] Use the existing current OPA s 1 age thresholds and preserve the uncommenced 2025 amendment as a future version.
- [x] Bind older-person identity to the incident target.
- [x] Add positive, negative, threshold and identity regressions.
- [ ] Exact-head full Lean CI, including executable model inventory.
- [ ] Independent legal review of the incorporated external statute and the future s 30(3) version dependency.

**This closes one bounded B1 incorporated-definition tranche only. It does not close A1, B1, E2 or the Act as a whole.**
