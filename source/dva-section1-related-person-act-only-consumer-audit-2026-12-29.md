# DVA section 1(1) “related person” — Act-only consumer audit

**Date:** 29 December 2026  
**Source anchor:** DVA s 1(1), “related person” and “close relationship”; Act 14 of 2021, s 2, GG 45824, effective 14 April 2023. Current enacted-text collation and prior assessment are recorded in `source/section-1-related-person-definition-audit.md` and `source/b1-primary-source-reconciliation-section-1-related-person-2026-12-25.md`.

## Source-first inventory

A search of the current DVA text transcription found operative related-person wording in the following places:

| DVA use | Act-only module | Required relationship/identity join |
|---|---|---|
| s 1(1), harassment | `DVAActOnly/Harassment.lean` | Related-person target is available only for the enacted following/loitering routes. Evidence must be relative to the same complainant and its related-person identity must equal the target. Complainant-only routes reject related-person evidence. |
| s 1(1), related person abuse | `DVAActOnly/RelatedPersonAbuse.lean` and `DomesticViolenceUmbrella.lean` | Same complainant and related-person identities; actor equals respondent; four typed routes retain their own threat/completed-act distinctions and the common complainant-harm capability condition. |
| s 1(1), sexual harassment | `DVAActOnly/SexualHarassment.lean` | For the content route concerning a related person's sexual orientation, gender or gender expression, the related-person evidence must qualify relative to the same complainant. The sexual-harassment target itself remains the complainant; the related person is the subject of the content. |
| s 7(5)(a)–(b) | `DVAActOnly/Section7AddressProtection.lean` | Related-person address/contact protection is bound to the same complainant and protected-person identity, with the relevant protection-order identity carried separately. |
| s 7(5)(c) | `DVAActOnly/Section7ChildSafeguards.lean` | The related-person identity equals the protected-person identity; the child-age and inquiry/non-disclosure conditions apply to that same protected person. |
| s 8(5)(a), (d) | `DVAActOnly/Section8BreachResponse.lean` | Risk subject and prior-harm subject are separately typed and each related-person record is relative to the same complainant and same subject identity. The DVA does not require the two factors to concern one identical person. |
| s 9(1)(a) | `DVAActOnly/Section9WeaponSeizure.lean` | The related-person threat target is bound to the same complainant and target identity. |
| s 9(1)(b) | `DVAActOnly/Section9WeaponSeizure.lean` | The related-person best-interests subject is independently bound to the same complainant and subject identity. The two s 9 grounds may concern different people; no artificial same-target condition is added. |
| s 18(1)(b)(i)–(ii) | `DVAActOnly/Section18Prosecution.lean` | Each optional related-person aggravating fact (grievous bodily harm, dangerous wound, weapon threat) must identify a person who qualifies as related to the same complainant. The three aggravating features need not concern one person. |

The four section 1 definition routes remain family membership OR household membership OR a court-assessed close relationship. The close-relationship assessment is identity-bound to the complainant and related person. It does not inherit the separate domestic-relationship shared/formerly-shared-residence condition.

## Negative and positive coverage

The existing modules contain positive and negative identity regressions for the related-person target paths, including mismatched complainants, unqualified related persons, complainant-only harassment routes, and s 9 related-person grounds not represented in the aggregate ground. Section 18 includes a negative mismatched-complainant regression for a related-person weapon-threat aggravator. The DVA-only code compiles and its executable inventory passed exact-head full CI [52420449603](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52420449603) at code head `7c967bd9dc0d9c77f1ecdd0a24625ea548da81f7`.

## Literal-use disposition

The same source-text search found no additional operative “related person” use in ss 3, 11 or 17. The section 1 domestic-violence form inventory's “related person abuse” label is not treated as a separate use of the defined term. No further DVA-only consumer was identified in the current transcription beyond the modules listed above.

## Boundaries

Family and household membership, the court's close-relationship evaluation, and the underlying conduct/harm facts remain evidence inputs. U-083's interpretive question about the close-relationship criteria remains unresolved; this audit does not decide it. No external enactment or delegated instrument is imported. A5 overall remains partial pending the remaining definition inventory, source/version/effective-interval reconciliation and independent review.

**Disposition:** identified Act-only related-person consumer links audited; exact-head full CI passed. A5 row 41 consumer audit accepted.
