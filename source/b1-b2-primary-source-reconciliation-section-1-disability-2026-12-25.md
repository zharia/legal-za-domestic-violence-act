# B1/B2 reconciliation — section 1(1) “disability” definition

**Review date:** 25 December 2026  
**DVA anchor:** s 1(1), defined term “disability”  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 2, GG 45824, printed folio 6  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023, GG 48419  
**Status:** Accepted; B1 parent hierarchy, B2 predicate and bounded A5 consumer links passed exact-head full CI [51692881816](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51692881816), code head a2013a3b23a0f3cf5811a1b2ae3ffe12d884170f.

## 1. Source and B1 hierarchy

The existing exact-text collation records that the Gazette wording and current transcription match. The definition was inserted by Act 14 of 2021 s 2 and commenced on 14 April 2023. Its canonical parent is DVA:s1-def:L182:disability.

The definition is one unnumbered parent beneath s 1(1). The six impairment domains—physical, sensory, communication, intellectual, mental and psychological—are listed in the sentence without enacted paragraph labels. They are not six B1 child units. The existing page-image coverage register records the Act 14 s 2 page sequence; this note does not claim fresh image inspection.

## 2. Semantic requirements

The definition requires a moderate-to-severe limitation of the person's ability to function or perform daily activities, caused by an impairment in one of the six listed domains. The severity threshold, functional/daily-activity limitation, causal relationship and enumerated impairment domain are cumulative. The six domains are alternatives.

## 3. Lean formalisation

The legacy mixed-scope model in DomesticViolence/Definitions.lean represents the cumulative conditions in DisabilityStatus / IsDvaDisability. The DVA-only model is DVAActOnly/Definitions.lean: DVASection1DisabilityFacts now records limitationSeverity, functional/daily-activity limitation and the impairment-to-limitation causal link. DVASection1DisabilityQualifies requires moderate OR severe limitation, actual functional/daily-activity limitation and causation from one of the six listed impairment domains. Negative regressions reject mild limitation, missing functional limitation and missing causation.

## 4. A5 consumer links

The DVA-only consumers are the section 1 care-giver protected-person class, the s 2A protected-person reporting trigger, and the s 7(4) emergency-maintenance beneficiary. The DVA-only s 19(1)(c) legal-aid class includes a person with a disability and now has an identity-bound candidate-recipient link to the corrected DVA predicate. No separate s 2B disability-evidence link is counted. The s 19 link and strengthened child-recipient identity join passed exact-head full CI [52416381138](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52416381138) at code head `48f270e1821e705d39431d40041e3401987d9be0`. The child and older-person routes remain separate; the older-person qualification remains opaque. The s 18B(1)–(2) aggregate duty to specify services remains a distinct obligation, not an individual clinical assessment.

## 5. Verification boundary

The DVA-only predicate and updated caregiver, s 2A and s 7(4) fixtures passed exact-head full CI [52415929348](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52415929348). The s 19(1)(c) candidate-recipient link and child-recipient identity strengthening are at code head 48f270e1821e705d39431d40041e3401987d9be0; exact-head full CI [52416381138](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52416381138) is running. Identity and disability evidence are model inputs, not authenticated medical findings or diagnoses.

**This closes only the identified disability predicate and bounded care-giver/s 2A/s 7(4)/s 19(1)(c) links. It does not close A5, E2 or the Act.**
