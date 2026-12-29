# Section 1 disability definition → section 19(1)(c) legal-aid recipient

**Date:** 25 December 2026  
**Checklist:** A5 — definition-to-operative-use reconciliation  
**DVA anchors:** s 1(1), definition of “disability”; s 19(1)(c), as substituted by Act 14 of 2021 s 25.  
**Primary sources:** Act 14 of 2021, GG 45824, printed pp. 6 and 60–62; commencement 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Existing exact-text collations: `source/section-1-new-definitions-disclosure-through-electronic-identity-number-exact-collation.md` and `source/sections-19-19a-exact-gazette-collation.md`.

## Legal relationship

The substituted s 19(1)(c) makes State-funded legal aid in appropriate cases, after consultation with Legal Aid South Africa, an express subject of the Minister's regulation-making power. The listed recipient classes are a complainant, respondent, person with a disability, older person or child, and the aid is to assist with an application for a protection order.

This is a regulation-making subject, not an automatic individual entitlement. Where the legal-aid recipient route relies on the “person with a disability” class, the defined DVA s 1(1) qualification applies. The complainant, respondent, older-person and child routes remain independent alternatives; a person need not be reclassified as a person with a disability to qualify under another listed class.

## Lean implementation

`Section19LegalAidScopeFacts` now records the recipient identity and optional typed disability evidence. `Section19LegalAidDisabilityRecipientQualified` requires the disability route to supply evidence satisfying `IsDvaDisability` for the same recipient identity. `Section19LegalAidWithinPower` composes that qualification with the existing appropriate-case, State-expense, Legal Aid South Africa consultation and protection-order-application-purpose conditions. The existing `.stateLegalAid` regulation-subject constructor therefore cannot bypass the definition link.

The model does not authenticate a medical record, diagnose a person, or turn the regulation-making subject into an individual legal-aid entitlement.

## Regressions

Positive examples cover a qualified disability recipient and the resulting substituted s 19 regulation subject. Negative examples reject missing disability evidence, a mismatched recipient/evidence identity and insufficient severity. The existing complainant, respondent, older-person and child alternatives remain independently accepted without requiring disability evidence.

## Verification

**Accepted:** corrected code head `d136568aac0f5ebd35478fde68e1f9ad72d8df8e` passed exact-head full CI [51807355881](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51807355881), including full Lean build and executable model inventory. The first inventory run exposed a proof/test simplification issue; the helper was rewritten as an explicit optional-evidence match and the regression simplification sets now unfold it.


## Scope clarification — DVA-only versus legacy implementation (29 December 2026)

The implementation described above uses Section19LegalAidScopeFacts and IsDvaDisability in the legacy mixed-scope DomesticViolence/Offences.lean model. It remains useful legacy coverage but is not counted as the Act-only DVA formalisation. The DVA-only implementation is now in DVAActOnly/Section19Regulations.lean: the s 19(1)(c) disability-recipient candidate link requires DVASection1DisabilityQualifies and binds the evidence identity to the recipient identity. The DVA-only child-recipient link has also been strengthened to bind the candidate recipient identity to the s 19 provision facts. The DVA-only s 19 composition passed exact-head full CI [52416381138](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52416381138) at code head 48f270e1821e705d39431d40041e3401987d9be0.
