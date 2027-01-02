# Section 1 semantic tranche U-315 — related person abuse

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53305993210](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53305993210) passed at `f31d32472b53757e587595275f35c4218c815b4e`, including executable model inventory.  
**Scope:** Five detailed source units: one definition parent and four paragraph routes.

## Source-unit scope

| Canonical source unit | Enacted route |
|---|---|
| `DVA:s1-def:L490:related-person-abuse` | related-person-abuse parent |
| `DVA:s-1:L492:a` | threat to complainant concerning violence to or damage of related person's property |
| `DVA:s-1:L495:b` | threat to related person with violence or damage to their property |
| `DVA:s-1:L498:c` | threat to related person concerning violence to or damage of complainant's property |
| `DVA:s-1:L501:d` | completed violence against related person OR damage to related person's property |

## Active model and semantic gates

Active model: `DVAActOnly/RelatedPersonAbuse.lean`; source mapping: `DVAActOnly/RelatedPersonAbuseSourceUnits.lean`.

The four routes remain distinct. Paragraphs (a)–(c) each require a threat to the paragraph-specific recipient and retain violence OR property damage as alternatives. Paragraph (d) is a completed-act route and requires violence OR property damage, without a threat prerequisite. The shared concluding condition requires that the actions can in the circumstances be regarded as causing harm to the complainant.

The qualification predicate binds:
- the actor to the respondent;
- the related-person evidence to the same complainant and related person;
- a valid related-person route (family member OR household member OR assessed close relationship);
- the route-specific threat/completed-act condition; and
- the common complainant-harm condition.

Existing proof anchors include `dva_s1_related_person_abuse_has_four_routes`, `dva_s1_related_person_abuse_source_unit_route_roundtrip`, `dva_s1_related_person_abuse_route_source_unit_roundtrip`, `dva_s1_related_person_abuse_source_unit_inventory_has_four_entries`, `dva_s1_related_person_abuse_source_units_are_exact_route_image`, `dva_s1_related_person_abuse_requires_same_actor_as_respondent`, `dva_s1_related_person_abuse_requires_same_complainant_related_person_link`, and `dva_s1_related_person_abuse_requires_common_harm_condition`.

## U-315 regression repair

The earlier test set had positive examples for all four routes, but did not exercise the complementary violence/property-damage alternative in every route, nor systematically reject a missing threat in each of (a)–(c). The model test suite has now been strengthened with:
- complementary positive cases for the violence/property-damage disjunction in routes (a), (b), (c) and (d);
- negative cases where each threat route lacks its threat fact despite an otherwise positive violence/damage fact;
- a negative completed-act case with neither violence nor property damage; and
- a negative related-person identity mismatch.

The pre-existing negative cases for common harm, complainant identity and actor/respondent identity remain. The added cases are in `DVAActOnly/RelatedPersonAbuse.lean`. They do not change the statutory predicate; they improve coverage of its existing branches and identity joins.

## Source and legal boundary

The current section 1 definition derives from Act 14 of 2021, s 2. Commencement of s 2 remains proclamation-dependent under s 28(1), and the effective interval is unresolved under the repository's source mandate. The close-relationship route remains subject to U-083; this tranche does not determine the meaning of that legal standard or certify independent legal review.

## Acceptance gates

- [x] Five source nodes identified and mapped.
- [x] Four threat/completed-act routes kept distinct.
- [x] Violence OR property-damage alternatives retained per route.
- [x] Shared complainant-harm condition retained.
- [x] Actor/respondent and complainant/related-person identity joins tested.
- [x] Complementary positive and route-specific negative regressions added.
- [x] Exact-head full CI including executable model inventory — CI 53305993210.
- [x] Documentation-synchronised exact-head full CI — CI 53305993210.

**Acceptance:** U-315's five nodes are accepted at documentation-synchronised head `f31d3247`. U-315 adds five new nodes to the baseline: detailed semantic evidence advances from 118/184 to 123/184; whole-Act unit-level evidence advances from 654/720 to 659/720. This does not close global A5 per-occurrence assurance, Batch 16A–16F, U-083 or other legal/source holds, or independent legal review.
