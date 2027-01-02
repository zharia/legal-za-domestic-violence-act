# Section 1 “capture” — parent and conjunctive child source-unit mapping

**Issue:** U-288  
**Date:** 2 January 2027  
**Canonical parent:** `DVA:s1-def:L103:capture`  
**Implementation:** `DVAActOnly/CaptureSourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Enacted hierarchy

The single unnumbered definition parent has two conjunctive paragraph children:
- paragraph (a): manner;
- paragraph (b): format.

The enacted conjunction is preserved. The concluding integrated-electronic-repository and directive qualifier applies to the storage act and both manner/format conditions; it is not a third sibling child.

## Formalisation

The new active DVA-only source-unit module maps the parent and both children to their canonical source IDs:
- `DVA:s1-def:L103:capture`;
- `DVA:s-1:L105:a`;
- `DVA:s-1:L107:b`.

It proves the three-node inventory, the two-child parent mapping, and extraction of both cumulative manner and format requirements from the existing `DVASection1CaptureQualifies` predicate. The opaque directive content and integrated-repository qualification remain as before.

## Boundary

This source-unit mapping does not import directive content, infer that s 6A commenced (it was expressly excepted by Proclamation R.117/2023), or close A5's exhaustive per-use consumer audit. Existing document-specific capture consumer links remain separately governed by their own acceptance records.

## Acceptance

- [x] Parent and two enacted paragraph children identified.
- [x] Conjunctive manner AND format relationship preserved.
- [x] Shared repository/directive qualifier not misrepresented as a third child.
- [x] Active-core import and executable Main inventory added.
- [ ] Exact-head full CI including executable model inventory.
- [ ] Documentation-synchronised exact-head CI.
