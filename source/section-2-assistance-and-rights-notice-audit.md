# Section 2 — assistance and rights notice: source and semantic audit

**Primary source:** Domestic Violence Act 116 of 1998, s 2(a)–(c), official Justice consolidation updated to GG 48419 of 14 April 2023.  
**Source locator:** https://justice.gov.za/legislation/acts/1998-116.pdf, lines 376–383.  
**Audit date:** 19 December 2026.

## Statutory structure

The section imposes duties on every SAPS member at the scene of an incident, as soon thereafter as reasonably possible, or when the incident is reported:

- render assistance required in the circumstances, including helping or arranging for the complainant to find suitable shelter and obtain medical treatment (s 2(a));
- if reasonably possible, hand the complainant a prescribed information notice in the official language of the complainant's choice (s 2(b));
- if reasonably possible, explain the notice in the prescribed manner, including remedies under the Act and the right to lodge a criminal complaint, if applicable (s 2(c)).

The three duties must not be collapsed into a single conditional obligation. The reasonable-possibility qualification expressly attaches to the notice and explanation limbs, not to the underlying duty to render assistance required by the circumstances.

## Formal model

Model.lean now defines Section2AssistanceAssessment. It separates:
- response timing, which remains an evidence input because “as soon thereafter as is reasonably possible” is context-sensitive;
- assistance required by the circumstances and rendered;
- shelter and medical-treatment arrangements where required;
- reasonable possibility of handing the notice;
- actual handover in the complainant's chosen official language;
- reasonable possibility of explaining the notice;
- explanation of remedies and the criminal-complaint right where applicable.

The compliance predicate keeps the assistance duty unconditional and applies implications only to the notice and explanation duties when reasonably possible.

Verification.lean includes:
1. a positive boundary case in which notice and explanation are not reasonably possible, but assistance duties are still satisfied;
2. a negative case rejecting failure to hand over a notice when handing it was reasonably possible;
3. a negative case rejecting failure to explain remedies when explanation was reasonably possible.

## Limits

The model does not decide what assistance is required in a particular incident, whether notice/explanation was reasonably possible, whether timing was reasonable, or whether a criminal complaint right is applicable in the circumstances. Those remain evidence- and context-dependent inputs. The model also does not yet formalise every prescribed notice field, language/accessibility process, shelter/health referral protocol or operational SAPS instruction.
