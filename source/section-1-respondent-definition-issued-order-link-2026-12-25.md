# Section 1 “respondent” definition → issued protection-order identity

**Date:** 25 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “respondent”; ss 5–6, protection-order issuance.  
**Primary source:** DVA 116 of 1998, s 1(1) definition as amended and consolidated in the 3 April 2024 working text; the definition is activated by a protection order being granted under the Act. The relevant order lifecycle is recorded in the section 5 and section 6 source collations.

## Gap

The respondent assessment already required the person to match the relationship's respondent and preserved the statutory alternatives of personal commission or use of a third-party actor. The evidence-backed relationship link bound the six statutory domestic-relationship routes. It did not yet require that the assessed person be the person named as respondent on an actually issued protection order.

## Implementation

`RespondentDefinitionProtectionOrderLink` and `RespondentDefinitionProtectionOrderLinked` in `DomesticViolence/Definitions.lean` compose the existing `RespondentDefinitionRelationshipLink` with an issued `ProtectionOrder`. The link requires:
- the evidence-backed relationship and respondent assessment to qualify;
- an actually issued protection order (interim and final order kinds remain both valid);
- the order's respondent to equal the assessed respondent; and
- the order's complainant to equal the complainant in the same relationship evidence.

The model does not activate the defined “respondent” status merely because a person is alleged to have committed domestic violence or is named in an application before any protection order is granted.

## Regressions

- positive interim protection order for the same complainant/respondent pair;
- rejection of a different respondent on the order;
- rejection of an unissued order; and
- rejection of an order naming a different complainant.

## Verification

Code head: `510e145c5233b70ca944efa858fe4474f8d3b2c4`. Exact-head CI pending. This closes only the issued-order consumer link; the broader respondent definition's source/effective-version and all downstream consumer audits remain open.


## Exact-head verification — 25 December 2026

The exact code head `510e145c5233b70ca944efa858fe4474f8d3b2c4` passed full CI [51685214684](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51685214684), including the executable model inventory. This accepts the bounded issued-order respondent-definition link; the wider respondent consumer audit and incorporated source-version questions remain open.
