# U-371 — section 6(3)(b) witness-scope alternatives

**Date:** 2 January 2027  
**DVA anchors:** s 6(3)(b); s 1 “domestic relationship”  
**Implementation:** `DVAActOnly/Section5And6ProtectionOrders.lean`, `DomesticViolenceActCore.lean`, `Main.lean`  
**Related hold:** U-299

## Question retained

Section 6(3)(b) refers to a request by “a witness who is in a domestic relationship with the respondent”. Section 1 defines “domestic relationship” by reference to a complainant and respondent. It remains unresolved whether the s 6 phrase imports that defined-term structure or uses the expression in its ordinary relational sense. The witness is not assumed to be the complainant in the proceeding.

## Formal alternatives

The model exposes two distinct interpretations:

1. **Section 1 defined-term reading.** The witness is represented as the complainant-side person in `DVASection1DomesticRelationshipEvidence`; the request identity is joined to that person, the relationship evidence is joined to the proceeding respondent, and the section 1 relationship predicate must hold.
2. **Ordinary-relational reading.** `DVASection6OrdinaryDomesticRelationshipWitnessEvidence` carries a witness identity, respondent identity and opaque relationship-established proposition. The request must identify that witness, and the evidence must identify the same respondent as the proceeding. The witness may differ from the proceeding complainant.

The defined-term reading remains the compatibility default. No legal conclusion is selected. The ordinary relationship proposition is opaque; the model imports no external relationship definition, threshold or evidential test.

## Regressions and projections

- Positive ordinary-reading witness distinct from proceeding complainant.
- Negative requester/witness identity mismatch.
- Negative witness-evidence/respondent identity mismatch.
- Negative absent relationship proposition.
- Negative ordinary constructor under the defined-term interpretation.
- Existing defined-term positive and negative relationship/respondent regressions retained.
- Active-core theorems expose interpretation inventory, provisional default and ordinary-reading identity joins.
- Main reports the two-entry interpretation inventory and unresolved U-299 status.

## Verification

Exact-head full CI [53342301075](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53342301075) passed all stages, including the 408-target Lean build and executable model inventory, at `4d76ebea67c5bc45f10c687f9040456a27f1bfb1`.

## Disposition

**Technical alternative formalisation accepted; U-299 remains OPEN.** Qualified South African legal interpretation is required to select or refine the construction. No A5 term count changes. This increment contributes to Batch 16D's bounded alternative/conditionality evidence but does not close any of the six global Batch 16 packages.
