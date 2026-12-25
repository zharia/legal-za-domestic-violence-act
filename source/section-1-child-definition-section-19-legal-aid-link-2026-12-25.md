# Section 1 “child” definition → section 19(1)(c) legal-aid recipient

**Date:** 25 December 2026  
**Checklist:** A5 — definition-to-operative-use reconciliation  
**DVA anchors:** s 1(1), definition of “child”; s 19(1)(c), as substituted by Act 14 of 2021 s 25.  
**Primary sources:** Act 14 of 2021, GG 45824, s 2 printed p. 4 (child definition) and s 25 printed pp. 60–62 (s 19(1)(c)); commencement 14 April 2023 under Proclamation R.117 of 2023, GG 48419.  
**Existing source records:** `source/section-1-new-definitions-capture-through-controlling-behaviour-exact-collation.md`; `source/section-19-versioned-regulation-power-2026-12-24.md`.

## Legal proposition

Substituted s 19(1)(c) makes State-funded legal aid in appropriate cases, after consultation with Legal Aid South Africa, an express subject of the Minister's regulation-making power for five recipient classes: complainant, respondent, person with a disability, older person or child. The aid is to assist with an application for a protection order.

This is a regulation-making subject, not an automatic individual legal-aid entitlement. The defined DVA term “child” means a person under 18. When the child recipient route is selected, the model must consume that definition. It must not require child-age evidence for the other four recipient alternatives.

## Gap identified

`Section19LegalAidRecipient` already enumerates `.child`, but `Section19LegalAidWithinPower` previously qualified only the disability recipient route through `IsDvaDisability`. A child recipient could therefore pass without any under-18 evidence or same-recipient identity link.

## Implementation

`Section19LegalAidScopeFacts` now carries optional child-age evidence as an evidence identity paired with an age input. `Section19LegalAidChildRecipientQualified` requires, only for the `.child` route, evidence identity equal to the recipient identity and `IsChild` for the supplied age. `Section19LegalAidWithinPower` composes this with the existing disability route and the unchanged appropriate-case, State-expense, Legal Aid South Africa consultation and protection-order-application-purpose conditions.

The other four recipient alternatives remain independent; they do not acquire a child-age evidence requirement. Identity and age are model inputs, not authentication of a real person's identity or date of birth.

## Regressions

- Positive child recipient with age 17 and matching identity.
- Negative child recipient with no age evidence.
- Negative child recipient with a mismatched evidence/recipient identity.
- Negative child recipient at age 18.
- Positive non-child recipient without child-age evidence, including the disability route.
- The substituted regulation-subject wrapper rejects an invalid child recipient through the same predicate.

## Verification

The first exact-head run for `f4b81c1d4c3f666ebfbd0787b0d6824f41bbda5b` passed the full Lean build but failed executable inventory because the new age and non-child branches were not fully unfolded in several existing recipient-class examples. The regression simplification lists were corrected without changing the predicate. Corrected code head: `bc186d4385f322f0a625343b6b45f5e05d2050b0`; exact-head full CI [run 51813782786](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51813782786) is in progress at the time of this note update.

This is a bounded A5 link for the s 19(1)(c) child recipient only; it does not create an individual entitlement or formalise the Older Persons Act. The older-person qualification remains a separately bounded external dependency. The wider A5 and A1/A3 gates remain open.
