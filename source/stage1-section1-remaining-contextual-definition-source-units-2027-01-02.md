# Section 1 remaining contextual and unnumbered definition source units

**Issue:** U-290  
**Date:** 2 January 2027  
**Implementation:** `DVAActOnly/RemainingSection1SourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source-unit inventory

This batch closes the remaining eleven structural nodes in the detailed section 1 source-unit worklist:

| Source unit | Canonical ID |
|---|---|
| s 1(1) definitions-context qualifier | `DVA:s-1:L101:1` |
| prescribed | `DVA:s1-def:L482:prescribed` |
| protection order | `DVA:s1-def:L484:protection-order` |
| s 6 interim-order exclusion | `DVA:s1-def:L484:section6-interim-exclusion` |
| related person | `DVA:s1-def:L487:related-person` |
| residence | `DVA:s1-def:L506:residence` |
| residence inclusive examples | `DVA:s1-def:L506:residence-examples` |
| residence natural-person-use condition | `DVA:s1-def:L507:residence-use-condition` |
| sheriff | `DVA:s1-def:L545:sheriff` |
| social worker | `DVA:s1-def:L548:social-worker` |
| “this Act” | `DVA:s1-def:L578:this-act` |

The protection-order definition has one trailing contextual qualifier: the s 6 use excludes an interim s 5 order; the exclusion is not general. The residence definition has two internal unnumbered units: a non-exhaustive examples list and the final natural-person residential-use condition. The s 1(1) lead-in is recorded as a contextual qualifier, not a defined term.

## Formalisation

The new module provides an exact eleven-node source inventory, canonical source IDs and parent/child mappings. It proves:
- the protection-order exclusion is s 6-specific and excludes interim s 5 orders in that context;
- the residence definition requires use as a place of residence by a natural person, while its examples remain inclusive;
- the related-person definition retains family OR household OR a court-assessed close relationship, without adding shared residence;
- “prescribed” retains the DVA s 19 regulation condition; and
- “this Act” maps only to the opaque regulations reference.

Sheriff appointment and social-worker registration qualifications remain external/opaque inputs. No external statute or regulation content is imported.

## Acceptance

- [x] Eleven canonical source nodes identified from the B1 nested register.
- [x] Protection-order parent and contextual child mapped.
- [x] Residence parent and two internal units mapped.
- [x] Related-person alternatives and no-shared-residence boundary preserved.
- [x] Prescribed and “this Act” external-reference boundaries preserved.
- [x] Active-core import and executable inventory output added.
- [x] Exact-head full CI [53283612137](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283612137) passed, including executable model inventory.
- [x] Documentation-synchronised exact-head full CI [53284042983](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53284042983) passed.

## Acceptance status

U-290 is accepted. Implementation exact-head full CI [53283612137](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283612137) and documentation-synchronised exact-head full CI [53284042983](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53284042983) passed, including executable model inventory. The detailed 184-node section 1 source-unit tranche is now 184/184 (100%).

## Boundary

This batch completes the detailed section 1 source-unit worklist only if both CI gates pass. It does not itself close the global A5 per-use consumer audit, A1 source/version/effective-interval reconciliation, legal commencement holds, or independent South African legal review.


## Verification repair history

The initial source-unit draft at `3ec257ba` passed the Lean build but failed the executable model inventory. The malformed type signature and the related-person projection were corrected in `e9914571`; the source-to-predicate projection was strengthened in `65a2425b`. Exact-head full CI [53283612137](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53283612137) passed every gate, including executable model inventory. Project-wide documentation synchronisation remains pending.
