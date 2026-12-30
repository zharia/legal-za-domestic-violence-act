# Section 1 “court” definition → date-versioned section 12 jurisdiction

**Date:** 25 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “court”; s 12(1)–(3).  
**Amendment:** Act 14 of 2021 s 18; effective 14 April 2023 under Proclamation R.117 of 2023. Source collation: `source/section-12-exact-gazette-collation.md`.

## Gap

The original section 12 territorial-jurisdiction model already linked a court qualification to the court's district. The later date-versioned model correctly distinguished the original and substituted statutory gateways—including the addition of study as a connection from 14 April 2023—but had no corresponding link to the section 1 DVA-court qualification.

That left a cross-section gap: the date-sensitive jurisdiction test could be satisfied without establishing that the court was a Magistrates' Court contemplated by the Magistrates' Courts Act and that its district matched the territorial area being tested.

## Implementation

Added `Section12VersionedCourtDefinitionLink` and `Section12VersionedCourtDefinitionLinkedJurisdiction` in `DomesticViolence/ProceedingsAndCosts.lean`.

The composed predicate requires:
1. a court satisfying `IsDvaCourt`;
2. the qualified court's district identity to equal the jurisdiction facts' court area; and
3. the existing date-versioned section 12 territorial jurisdiction predicate.

It does not collapse the statutory alternatives. Complainant/respondent territorial connections remain alternative to the cause-of-action gateway. The original version continues to exclude study; the substituted version admits study. The no-minimum-period rules and Republic-wide enforceability remain distinct.

## Regressions

Added executable examples for:
- a correctly qualified court using the amended respondent-study connection;
- rejection where the qualified court's district differs from the jurisdiction area;
- rejection of a non-Magistrates' Court despite a matching territorial connection; and
- rejection of study as a connection under the pre-14 April 2023 version, despite correct court qualification.

The model's district and party identifiers are formal correlation values, not real-world proof of a court's establishment, boundaries or jurisdiction.

## Verification

Code head: `8ab59e23a948434ebb5e68cfc4175fe6624cf9c4`. Exact-head CI pending. This closes the identified versioned section 12 consumer only; it does not complete the wider A5 court-definition audit or independently validate external statutory instruments.


## Exact-head verification — accepted bounded increment

Code head `8ab59e23a948434ebb5e68cfc4175fe6624cf9c4` passed exact-head full CI [51685868291](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51685868291), including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. This accepts the date-versioned section 12 court-definition link only; the wider A5 and AR-068 semantic/legal review remain open.


## Independent court-text version correction — 30 December 2026

The earlier cross-section note correctly identified the need to consume the DVA court definition, but its single `IsDvaCourt` framing did not preserve all three enacted s 1 text states. The current Act-only model now carries `DVASection12JurisdictionFacts.courtTextVersion : DVASection1CourtTextVersion` independently of the section 12 `textVersion`. This is necessary because the original s 12 territorial wording persisted through the separate Act 31 of 2008 substitution of the s 1 court definition. The jurisdiction predicate and both party bridges now use the explicit court version. Regressions accept the original family-court alternative only under the original s 1 definition, reject it under the 2008 and 2021 definitions, and accept the district-magistrates-court formulation under the latter two. Section 4 and capture consumers now supply the court version explicitly. The proclamation-derived effective dates stated in this historical design note are not used as operative inputs under the current scope mandate; version intervals remain governed by the permitted-source register. Exact-head full CI [52676418166](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52676418166) passed all gates. The wider A5 and AR-068 audits remain open.
