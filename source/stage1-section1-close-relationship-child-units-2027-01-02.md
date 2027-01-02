# Section 1 “close relationship” — five nested criterion source-unit mapping

**Issue:** U-251  
**Date:** 2 January 2027  
**Source units:** `DVA:s-1:L123:a`, `DVA:s-1:L125:b`, `DVA:s-1:L127:c`, `DVA:s-1:L129:d`, `DVA:s-1:L131:e`  
**Implementation:** `DVAActOnly/Relationships.lean`, `DomesticViolenceActCore.lean`, `Main.lean`  
**Status:** ACCEPTED — exact-head implementation and documentation-synchronised full CI passed.

## Source and exact mapping

The current DVA s 1(1) definition enumerates five criteria for the court's consideration. The source transcription `source/domestic-violence-act-116-of-1998.md` records the five paragraphs at lines 131–139:

| Canonical source unit | Enacted criterion | DVA-only criterion constructor |
|---|---|---|
| `DVA:s-1:L123:a` | Degree of trust between the persons | `.degreeOfTrust` |
| `DVA:s-1:L125:b` | Each person's dependence on, and commitment to, the other | `.dependenceAndCommitment` |
| `DVA:s-1:L127:c` | Length of time the relationship has existed | `.lengthOfRelationship` |
| `DVA:s-1:L129:d` | Frequency of contact between the persons | `.frequencyOfContact` |
| `DVA:s-1:L131:e` | Degree of intimacy between the persons | `.degreeOfIntimacy` |

Paragraph (b) remains one source unit and one criterion constructor for the compound phrase “dependence on, and commitment to”. The source-unit inventory is separate from the criterion inventory; the two are mapped bijectively.

## Formalisation

Added `DVASection1CloseRelationshipSourceUnit` and the exact forward/reverse mappings:
- `dvaSection1CloseRelationshipCriterionForSourceUnit`;
- `dvaSection1CloseRelationshipSourceUnitForCriterion`.

Theorems prove both round-trips, the five-entry source-unit inventory and its exact declared list, and that the existing five-criterion list is exactly the image of the source-unit list under the forward mapping (`dva_s1_close_relationship_criterion_inventory_is_exact_image`). `DomesticViolenceActCore.lean` exposes the two round-trips, cardinality and exact-image result through `act_only_core_s1_close_relationship_source_units_map_bijectively_to_criteria`. `Main.lean` prints all five canonical source IDs and the executable inventory count.

## Interpretation boundary

This tranche closes the five nested source-unit-to-criterion mappings. It does not resolve U-083. The existing assessment model's non-empty considered-criteria condition remains provisional; no requirement that all five factors be considered, no positive-evidence threshold for each factor, and no judicial weighting rule is introduced. The word “or” and the court's evaluative role remain as recorded in the existing source/model audit. Independent qualified South African legal review remains required.

The existing five-criterion inventory and same-party assessment evidence remain unchanged. This tranche is source-unit traceability, not a new legal construction.

## Verification

Implementation commits: `d53903da` (source-unit/criterion bijection and round-trip proofs), `7cd40aaf` (active-core projection), `5fb8bf14` (executable inventory output), `8f94cd58` (exact-image proof), and `798e38aa` (active-core exact-image projection). Exact-head full CI [53251314523](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251314523) passed at implementation/source head `a059d3f25b5825f5c00a2f715dbce318ef288a26`, including executable model inventory. Documentation-synchronised head `e1dc7118696c24d7da702d18f16be3c21a46806c` passed exact-head full CI [53251585249](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53251585249), including executable model inventory. U-251 is accepted.
