# A5 Act-only consumer audit — disability definition

**Date:** 29 December 2026  
**DVA anchor:** s 1(1), definition of “disability”, inserted by Domestic Violence Amendment Act 14 of 2021 s 2, GG 45824, printed p. 6. Effective 14 April 2023 under Proclamation R.117 of 2023. Exact source collation: `source/section-1-new-definitions-social-worker-through-weapon-exact-collation.md`.

## Source-first definition

The DVA definition requires a moderate OR severe limitation of a person's ability to function OR perform daily activities, as a result of one of six impairment classes: physical, sensory, communication, intellectual, mental or psychological. The model preserves:
- all six impairment classes;
- moderate OR severe (not mild);
- limitation of function OR daily activities; and
- causation of that limitation by the impairment.

No separate external disability definition is imported.

## Direct Act-only consumers

The exact symbol search identifies three direct consumers:
1. **Section 1 protected-person / care-giver route:** the person-with-disability branch uses the same protected-person evidence; the caregiver must separately be older than 18 and responsible for daily needs OR in substantial contact. The recipient's identity is preserved.
2. **Section 2A functionary reporting:** the protected-person evidence includes a person with a disability; the functionary/reporting route preserves the same protected-person identity and the statutory reporter/trigger conditions.
3. **Section 7(4) emergency monetary relief:** the beneficiary class has a person-with-disability branch, requiring the DVA disability predicate and the same beneficiary identity.

Existing positive and negative regressions in `DVAActOnly/CareGiver.lean`, `Section2AFunctionaryReporting.lean` and `EmergencyMonetaryRelief.lean` exercise the disability branch, reject mild/insufficient impairment cases and preserve recipient identity.

## Boundary

No external disability statute, clinical classification or extra medical threshold is imported. The six DVA impairment classes and moderate/severe functional limitation are the complete modelled definition.

## Verification

No code change was required for this bounded audit; the three direct consumers already have positive/negative tests. The integrated code head `fdf1a52613d7ee5555e1d38602f8877c1903bf34` passed exact-head full CI [52414710271](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52414710271), including whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory. Accepted as an audit disposition.
