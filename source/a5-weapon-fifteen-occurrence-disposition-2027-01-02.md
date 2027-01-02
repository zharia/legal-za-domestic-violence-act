# A5 — weapon fifteen-occurrence disposition (U-305)

**Date:** 2 January 2027  
**Status:** ACCEPTED — exact-head full CI [53303402543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53303402543) passed  
**Scope:** all literal “weapon” occurrences in the current consolidated DVA comparison transcription and all direct DVA-defined consumer groups.

## Literal occurrence count

The A5 secondary comparison index reports 15 literal occurrences, grouped as follows:

| Statutory location | Literal hits | Disposition |
|---|---:|---|
| s 1(1) | 1 | Definition occurrence; two mutually exclusive qualification routes. |
| s 7(2) | 1 | Optional protection-order surrender condition; same weapon identity as the s 9 seizure reference, respondent possession/control and respondent identity. |
| s 9(1)–(3) | 12 | Seizure ground, order, possession/control, specification, seizure, marking, custody/handling and Ministerial value/forfeiture references; preserve one weapon identity through the lifecycle. |
| s 18(1) | 1 | Weapon-threat aggravator; optional weapon evidence, when present, must satisfy the DVA definition. |
| **Total** | **15** | **15/15 classified** |

## Definition and consumer mapping

The section 1 definition has two mutually exclusive routes: (a) six named Firearms Control Act categories, retained as one opaque external qualification; OR (b) another object likely to inflict grievous bodily harm OR a dangerous wound if used to commit an assault. The model does not import Firearms Control Act tests, licensing rules or external criminal-law definitions.

The operative consumer groups are:

1. **s 7(2):** surrender condition uses DVA-qualified weapon evidence and binds it to the same weapon identity in the s 9 seizure reference, respondent possession/control and respondent identity.
2. **s 9:** seizure order, custody and handling preserve the same DVA-qualified weapon identity; possession/control, specification and statutory seizure ground remain separate conditions. The s 9(3)(b)(i) Ministerial value threshold binds the same weapon identity to the seized item, Gazette determination and court opinion.
3. **s 18(1):** weapon-threat aggravator is tied to the optional weapon-evidence record; if present, it must satisfy the DVA definition. No separate threat-item identity is invented where the Act's evidence record does not supply one.

Source/model record: `source/dva-section1-weapon-operative-consumer-2026-12-29.md`; active modules include `DVAActOnly/Weapon.lean`, `DVAActOnly/Section7AdditionalConditions.lean`, `DVAActOnly/Section9WeaponSeizure.lean`, `DVAActOnly/Section18Prosecution.lean` and `DVAActOnly/MinisterConsumers.lean`.

## Verification boundary

The current code head `c534b48efbb14d326c8d583cdf1bbb9c27b4ea41` passed exact-head full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454), including the full Lean build and executable model inventory. U-305 accepted: documentation-synchronised exact-head full CI [53303402543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53303402543) passed all gates, including executable model inventory.

## Limits

U-305 is a term-specific 15/15 occurrence classification and consumer-group disposition. It does not establish global A5 closure, whole-Act source-version/commencement correctness, or independent legal review.
