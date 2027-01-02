# Section 1 semantic tranche U-329 — remaining contextual and unnumbered definitions (11 units)

**Date:** 2 January 2027  
**Status:** ACCEPTED — documentation-synchronised exact-head full CI [53307727796](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53307727796) passed at `9dc88b46a6593272cafc3f3f5c29e06870604353`, including executable model inventory.  
**Scope:** Eleven canonical source units from U-290's accepted structural inventory.

## Canonical source-unit inventory

| Canonical ID | Meaning |
|---|---|
| `DVA:s-1:L101:1` | section 1(1) definitions-context qualifier |
| `DVA:s1-def:L482:prescribed` | prescribed |
| `DVA:s1-def:L484:protection-order` | protection order |
| `DVA:s1-def:L484:section6-interim-exclusion` | s 6-specific interim-order exclusion |
| `DVA:s1-def:L487:related-person` | related person |
| `DVA:s1-def:L506:residence` | residence |
| `DVA:s1-def:L506:residence-examples` | inclusive residence examples |
| `DVA:s1-def:L507:residence-use-condition` | natural-person residential-use condition |
| `DVA:s1-def:L545:sheriff` | sheriff |
| `DVA:s1-def:L548:social-worker` | social worker |
| `DVA:s1-def:L578:this-act` | this Act |

## Semantic dispositions

- **Definitions-context qualifier:** records the section 1(1) contextual lead-in. It does not create a global rule that overrides an express provision-specific definition or silently resolves an ambiguity. Context-specific treatment must remain tied to the particular provision.
- **Prescribed:** `DVASection1PrescribedQualifies` requires the relevant matter to be provided for by a regulation made under DVA s 19. The 72-use inventory is a separate use-site inventory; this parent definition audit does not assert global A5 per-use closure.
- **Protection order and s 6 exclusion:** the active predicate is context-sensitive. It distinguishes the s 5 interim-order context from the s 6 final-order context; an interim s 5 order is excluded when the term is used in s 6. The exclusion is not generalised to all provisions.
- **Related person:** qualification remains family member OR member of complainant's household OR court-assessed close relationship concerning the same complainant/related-person identities. No shared-residence condition is imported into this definition. U-083 remains open on the judicial close-relationship assessment standard.
- **Residence:** the examples are inclusive, not exhaustive. Qualification requires use as a place of residence by a natural person. The ten example kinds remain separately inventoried. Consumer links retain the distinction between “residence” and “private residence”, and preserve same-place/party/order identity where the specific section requires it.
- **Sheriff:** the DVA's two routes remain appointment under the referenced Sheriffs Act s 2(1) OR acting-sheriff appointment under s 5(1). External appointment evidence remains opaque; the same service actor identity is bound to qualification.
- **Social worker:** external registration qualification remains opaque, but the same-person identity join is explicit in the DVA functionary predicate and its s 2A, s 2B, s 4 and s 18B consumers. No external registration criteria are imported.
- **This Act:** the definition maps only the “regulations” reference to an opaque `DVASection1ThisActExternalReference.regulations` value. No regulation content is imported.

## Proof/test and consumer evidence

The active structural and projection module is `DVAActOnly/RemainingSection1SourceUnits.lean`; it records an exact 11-entry inventory, three nested contextual units, parent-child maps for protection order and residence, and source IDs. It proves:
- `dva_remaining_section1_source_unit_inventory_has_eleven_entries`;
- `dva_remaining_section1_has_three_nested_qualifier_units`;
- `dva_remaining_section1_protection_order_parent_has_one_contextual_child`;
- `dva_remaining_section1_residence_parent_has_two_internal_units`;
- `dva_remaining_section1_prescribed_keeps_section19_regulation_condition`;
- `dva_remaining_section1_this_act_maps_only_to_regulations`;
- `dva_remaining_section1_residence_examples_reuse_ten_kinds`;
- `dva_remaining_section1_protection_order_excludes_interim_order_in_s6`;
- `dva_remaining_section1_residence_requires_natural_person_use`; and
- `dva_remaining_section1_related_person_preserves_three_alternatives`.

The A5 source audit records the bounded consumer joins for prescribed, protection order, related person, residence, sheriff and social worker. Those consumer dispositions do not waive global A5 occurrence-by-occurrence reconciliation, current-text/effective-interval reconciliation or independent legal review.

## Acceptance gates

- [x] Eleven canonical source units identified from the B1/B2 registers.
- [x] Protection-order parent and s 6-specific contextual exclusion distinguished.
- [x] Residence parent, inclusive examples and natural-person-use condition distinguished.
- [x] Related-person alternatives and no-shared-residence boundary preserved.
- [x] Prescribed and “this Act” external-reference boundaries retained.
- [x] Sheriff and social-worker external qualification boundaries retained.
- [x] Existing active-core source mappings and projections inventoried.
- [x] Exact-head full CI including executable model inventory — CI 53307727796.
- [x] Documentation-synchronised exact-head full CI — CI 53307727796.

**Acceptance:** U-329's eleven nodes are accepted. Section 1 detailed semantic evidence is 178/184; whole-Act unit-level evidence is 714/720. These are evidence-accounting measures, not legal-completeness percentages. U-083, s 6A commencement, source/effective-interval questions, global A5 and independent legal review remain open.
