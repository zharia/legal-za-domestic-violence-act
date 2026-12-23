# Section 1 "related person" definition → section 8(5)(a), (d) breach assessment

**Checklist:** A5 — definition-to-operative-use reconciliation  
**DVA anchors:** s 1(1), "related person"; s 8(5)(a), (d), substituted by Act 14 of 2021 s 14(c), GG 45824, printed pp. 48–50.  
**Commencement:** 14 April 2023 under Proclamation R.117 of 2023.  
**Primary source:** `source/section-8-exact-gazette-collation.md`, subsection 2.3.

## Statutory connection

When considering whether the complainant is suffering or may suffer harm under s 8(4)(b), s 8(5)(a) requires the SAPS member to take into account risk to the safety, health or wellbeing of the complainant or related person, or damage to their property. Paragraph (d) requires consideration of the nature and extent of harm previously suffered in the domestic relationship by the complainant or a related person.

The model distinguishes use of the related-person alternative from the complainant-only alternative. It does not require a related person to exist or to be considered in every breach response.

## Lean consumer link

Extended `Section8BreachSAPSMemberDefinitionLink` so the canonical s 8(4)–(5) SAPS-member consumer carries the proceeding complainant identity and separate assertion/evidence pairs for a related person considered under s 8(5)(a) and s 8(5)(d). Each supplied related-person record must satisfy `IsRelatedPersonByStatutoryDefinition` relative to the same complainant and correspond to the relevant consideration field.

The s 8(4)–(5) SAPS-member qualification and same-member identity gate remain intact. The complainant-only route remains valid with no related-person evidence.

## Regressions

Positive cases cover a family-member risk target under paragraph (a) and a household-member prior-harm target under paragraph (d). Negative cases reject missing risk evidence, a risk record relative to another complainant, and a prior-harm record that does not satisfy any statutory related-person alternative. A no-related-person boundary fixture remains accepted.

## Boundaries

This link concerns only the related-person definition-use in s 8(5)(a) and (d). It does not determine whether the member's assessment is reasonable, whether harm occurred, or whether the evidence is sufficient. It does not alter s 8(4)'s arrest/notice alternatives, the member's statutory qualification, or the other s 8 procedures. A5 and A1/A2/A3 remain partial.

**Status:** verified. Exact-head CI passed in [run 51384355264](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51384355264) for code head `a83c616cb154d3ae1ca37b556475b00e094f8ef1`, including pinned Lean 4.19.0, whitespace, proof-hole, Lake resolution, full build and executable model inventory.
