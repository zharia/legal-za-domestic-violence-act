# Section 1 semantic tranche U-324 — domestic relationship parent and six routes

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53307041335](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307041335) passed at `ba9c75296453b701308f6df7937f2e4125696b31`, including executable model inventory.  
**Scope:** Seven detailed source units: one unnumbered parent and six numbered route units.

## Source-unit inventory

| Canonical source unit | Route |
|---|---|
| `DVA:s1-def:L186:domestic-relationship` | domestic-relationship parent |
| `DVA:s-1:L189:a` | married under law, custom or religion |
| `DVA:s-1:L192:b` | lives or lived together in a relationship in the nature of marriage |
| `DVA:s-1:L196:c` | parents of a child or persons with/having had parental responsibility |
| `DVA:s-1:L199:d` | family members related by consanguinity, affinity or adoption |
| `DVA:s-1:L201:e` | engaged, dating, customary, or actual/perceived romantic, intimate or sexual relationship |
| `DVA:s-1:L204:f` | close relationship AND shared/formerly shared residence |

## Active model

The active predicate and source-unit mapping are in `DVAActOnly/Relationships.lean`, `DVAActOnly/ResidenceDefinition.lean` and `DVAActOnly/Section1DomesticRelationshipResidenceLink.lean`. U-256 already adds a six-unit source-to-route bijection, forward/reverse round trips, exact-image theorem and executable inventory. U-294/U-295 add current same-party s 9(2)(a)–(b) and s 8(5)(d) consumer joins.

The six routes remain alternatives. Each route uses its own evidence field; the route label alone cannot qualify. Route (f) alone requires both a valid court close-relationship assessment concerning the same complainant/respondent pair AND shared/formerly shared residence. The other five routes do not inherit the residence condition.

The parent/parental-responsibility child enrichment binds the same child identity to both parties' parental-link evidence and the DVA under-18 condition. No external parental-responsibility law is imported. The related-person definition separately retains family OR household OR court-assessed close relationship; it does not inherit the domestic-relationship shared-residence condition.

## Close-relationship interpretation — U-083 remains open

The close-relationship assessment records five enacted criteria: degree of trust; each person's dependence on and commitment to the other (one combined paragraph-(b) criterion); length of association; frequency of contact; and degree of intimacy. The current provisional model requires a non-empty criteria-considered selection and a court evaluative conclusion, with same-party identity. It does not require all five factors to be positively proved and does not invent judicial weighting.

Whether “with regard to” requires broader collective consideration remains unresolved under U-083. The model is a provisional formalisation, not a final legal determination. This batch must not close U-083 by compilation.

## Proof/test evidence

- `dva_s1_domestic_relationship_source_unit_route_roundtrip`, `dva_s1_domestic_relationship_route_source_unit_roundtrip`, `dva_s1_domestic_relationship_source_unit_inventory_has_six_entries`, and `dva_s1_domestic_relationship_routes_are_exact_source_unit_image` prove source-route bijection.
- `dva_s1_domestic_relationship_has_six_routes` proves the route inventory.
- `dva_s1_relationship_close_route_requires_court_assessment_and_shared_residence` projects both cumulative conditions for route (f).
- `dva_s1_relationship_route_is_not_established_by_label_alone` rejects a route label without its matching fact.
- Positive and negative examples exercise marriage, cohabitation, family, engagement/dating/intimacy, close relationship with shared residence, missing route facts, missing close assessment and party mismatch.
- `dva_s1_parent_child_relationship_requires_DVA_child_and_same_child` and `dva_s1_parent_child_relationship_requires_both_parties_parental_link` project the child age and same-child parental links.
- `dva_s1_related_person_close_route_does_not_require_shared_residence` keeps the related-person close route separate from domestic-relationship route (f).

## Acceptance gates

- [x] Seven canonical source nodes mapped to six route alternatives.
- [x] Source-unit forward/reverse bijection and exact-image proof present.
- [x] Route-specific facts and route-label negative evidence inventoried.
- [x] Shared-residence condition confined to route (f).
- [x] Parent/child same-child identity and under-18 boundary recorded.
- [x] U-083 provisional interpretation and unresolved boundary retained.
- [x] Exact-head full CI including executable model inventory — CI 53307041335.
- [x] Documentation-synchronised exact-head full CI — CI 53307041335.

**Accounting correction:** U-324 provides supplemental semantic revalidation of the seven domestic-relationship nodes already counted in the accepted U-256 baseline. The additional proof/test review is accepted, but it does not add seven new nodes to the 184-node numerator or 720-unit numerator. U-083 and all source/effective-interval and independent legal-review holds remain open.
