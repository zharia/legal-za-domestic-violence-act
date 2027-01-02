# Section 1 “functionary” — parent and two paragraph source-unit mapping

**Issue:** U-259  
**Date:** 2 January 2027  
**Parent source unit:** `DVA:s1-def:L354:functionary`  
**Child source units:** `DVA:s-1:L356:a`, `DVA:s-1:L359:b`  
**Implementation:** `DVAActOnly/FunctionarySourceUnits.lean`, `DomesticViolenceActCore.lean`, `Main.lean`

## Source hierarchy and mapping

The section 1 functionary definition has two top-level paragraph children:

| Source unit | Model route group | Count |
|---|---|---:|
| (a) | medical practitioner; health care personnel; social worker; public-health-establishment official; educator; care giver | 6 |
| (b) | any other person designated under s 2A(1) | 1 |

Paragraph (b)'s designation route remains distinct from the six direct occupational/care routes in paragraph (a). The mapping does not import external professional qualification law, s 18B directive contents or Gazette designation text.

## Formalisation and evidence

Added `DVASection1FunctionarySourceUnit`, source IDs, paragraph-to-route-group mapping, a two-entry inventory theorem, exact-image theorem and per-paragraph route-count proofs. The active core exposes the exact seven-route equality; Main prints the parent ID, child IDs and source-unit count.

Existing route qualification predicates and identity joins remain unchanged. In particular, external qualification evidence remains opaque; the s 18B designation conditions remain separate where required; and the s 2A(1) designated-person route remains a distinct alternative.

## Acceptance

- [x] Parent and two paragraph source units identified.
- [x] Paragraph (a) maps to six direct routes.
- [x] Paragraph (b) maps to the separate s 2A(1) designation route.
- [x] Exact-image proof and route-count theorems.
- [x] Active-core projection and executable inventory.
- [ ] Exact-head full CI including executable model inventory.
- [ ] Documentation-synchronised exact-head CI.

