# Stage 1 section 1 semantic tranche — emotional, verbal or psychological abuse (9 source units) — U-311

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53305333571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53305333571) passed  
**Parent:** `DVA:s1-def:L324:emotional-verbal-or-psychological-abuse`  
**Source hierarchy:** `source/stage1-section1-emotional-abuse-source-units-2027-01-02.md`  
**Primary-source reconciliation:** `source/b1-primary-source-reconciliation-section-1-emotional-verbal-psychological-abuse-2026-12-25.md`  
**Semantic model:** `DVAActOnly/EmotionalVerbalPsychologicalAbuse.lean`

## Denominator and unit disposition

Nine source units: one unnumbered definition parent and eight labelled illustrative paragraphs (a)–(h). The six general conduct descriptors are parent-level alternatives; the eight listed examples are inclusive illustrations, not mandatory gateways.

| Source unit | Illustration | Model condition preserved |
|---|---|---|
| Definition parent | Degrading, manipulating, threatening, offensive, intimidating or humiliating conduct that causes mental or psychological harm. | `DVASection1EmotionalAbuseQualifies`; conduct descriptor and mental/psychological harm remain cumulative, with conduct directed toward the complainant. |
| (a) | Insults, ridicule or name calling. | Subject identity must equal complainant; conduct occurrence required. |
| (b) | Threats to cause emotional pain. | Subject identity and threat occurrence required. |
| (c) | Obsessive possessiveness or jealousy. | Conduct plus serious invasion of privacy, liberty, integrity or security. |
| (d) | Wilful damage to or destruction of property in close vicinity. | Wilfulness and property-vicinity identity bound to complainant. |
| (e) | Harm or threat to household pet or other animal. | Animal kind remains typed; harm/threat and animal-welfare effect on complainant required. |
| (f) | Non-consensual disclosure or threatened disclosure of private information. | Disclosure/threat, disclosure to others, absence of consent and private-information qualification required. |
| (g) | Threat against another person or their property. | Threat and statutory death/injury/property-damage subject matter required. |
| (h) | Threat of suicide or self-harm. | Threat occurrence and complainant subject identity required. |

## Semantic and regression evidence

`DVAActOnly/EmotionalVerbalPsychologicalAbuse.lean` defines six general conduct kinds and eight inclusive illustration constructors. `DVASection1EmotionalAbuseQualifies` requires direction toward the complainant and resulting mental/psychological harm; the eight illustrations are optional and do not independently become a mandatory gateway. `DVASection1EmotionalAbuseIllustrationQualifies` binds each illustration to the complainant and enforces its own route-specific qualifier. The two animal kinds (household pet and other animal) remain a nested qualifier, not extra source units.

The module includes exact six/eight inventories, the theorem that no listed illustration is required, the direction/harm requirements, and positive/negative regressions for illustration subject mismatch and each example's attached conditions. The source-unit mapping U-262 provides eight paragraph constructors, exact-image and round-trip evidence, active-core projection and executable inventory.

## Consumer and boundary

The parent definition maps to the DVA domestic-violence form inventory and flows through the complainant/respondent, s 4 application and ss 5–6 order evidence pathways. The open-ended “includes” structure is preserved: the model does not infer that unlisted conduct is excluded, and does not treat the examples as exhaustive. No external psychological diagnosis, clinical standard or evidential-weight rule is imported.

## Verification

U-262 source-unit mapping passed corrected exact-head full CI [53272367710](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53272367710) and documentation-synchronised full CI [53272438672](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53272438672). The current whole-repository code head `c534b48efbb14d326c8d583cdf1bbb9c27b4ea41` passed exact-head full CI [53301984454](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53301984454), including full Lean build and executable model inventory. U-311 accepted: documentation-synchronised full CI [53305333571](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53305333571) passed.

## Quantification

U-311 adds nine detailed semantic source units. Combined with the pending U-307–U-310 increments (22 units), the five tranches would add 31 nodes to the accepted 83/184 baseline, yielding 114/184 and 70 remaining once all five pass documentation-synchronised full CI.
