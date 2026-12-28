# DVA section 1 "residence" — Act-only section 7(1)(c)–(e) consumer link — 28 December 2026

## Source reconciliation

The current s 1 definition, as materially substituted by Act 14 of 2021 s 2 (effective 14 April 2023), contains an inclusive examples list: building, house, room, shed, hut, tent, mobile home, caravan, boat or other place. The qualifying condition is that the structure or place is used as a place of residence by a natural person. The definition does not require exclusive occupancy. See `source/b1-primary-source-reconciliation-section-1-residence-2026-12-25.md`.

## Act-only implementation

Added `DVAActOnly/ResidenceDefinition.lean` and `DVAActOnly/Section7ResidenceDefinitionLink.lean`, both imported by `DomesticViolenceActCore.lean`.

The new section 1 module records the ten non-exhaustive examples and the qualifying natural-person residential-use condition. It separately records whether other persons also occupy the place; that fact is deliberately not a qualification condition.

The section 7 consumer module composes the definition with:
- **s 7(1)(c):** shared-residence entry prohibition, preserving the complainant best-interests condition and binding the same complainant, respondent and residence;
- **s 7(1)(d):** specified-part prohibition, binding the part to the same shared residence and parties, without importing paragraph (c)'s best-interests proviso; and
- **s 7(1)(e):** complainant-residence entry prohibition, binding the same complainant and residence without inventing a shared-occupancy condition.

All three links preserve the discretionary no-imposition branch: the residence-definition evidence conditions apply when the prohibition is imposed, not when the court does not impose it.

## Regression coverage

- Positive shared boat used as a natural person's residence by the same parties.
- Positive specified part of that shared residence, without paragraph (c)'s best-interests condition.
- Positive complainant-only residence where the relation is not shared.
- Negative mismatched residence identity.
- Negative place not used as a natural person's residence.
- Non-exclusive occupancy retained as an irrelevant fact to qualification.

## Remaining consumers

This Act-only tranche closes the identified s 7(1)(c)–(e) consumers. The s 3A private-residence entry, s 4A joint-residence monitoring, s 1 domestic-relationship shared/formerly-shared-residence route and s 13 service consumers remain separate source-first work items. The legacy aggregate's earlier residence links are not imported into the Act-only core.

## Verification

Residence module commit: `a4db211f87fbea69f979f1a60a9b740feb581c3c`; non-exclusive occupancy refinement: `39656f3ade0481cc55c7361ababf93f13c1caf28`.
Section 7 consumer module commit: `7d77a10c65422c074174738eb762275e9c419acb`; conditional no-imposition refinement: `05b29858557988d4296a7cdd2449e60df5b74884`; fixture refinement: `2aca01e9e02480ef5175dfbef7961a9926ba2c38`.
Core integration: `3ca77cf6ff6a898863cf66490873deabf5bbc24f`. Exact-head full CI pending; acceptance requires whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.
