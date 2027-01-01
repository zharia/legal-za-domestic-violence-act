# Batch 16B — section 13 shared-residence service joined to the section 6 final-order documents

**Date:** 1 January 2027  
**Provisions:** DVA ss 6(5)(a)–(b), 13(1)(a)–(b)  
**Module:** `DVAActOnly/Section13Section6LifecycleJoin.lean`; active projection in `DomesticViolenceActCore.lean`.

## Finding

U-186 bound ordinary s 13 service and shared-residence personal hand service to the same document, actor and service event. The s 6 final-order lifecycle separately identified the order and warrant documents served on the respondent and complainant. The s 13 end-to-end model did not explicitly bind its document identity to the corresponding s 6(5)(a) or s 6(5)(b) document record.

## Correction

Added `DVASection13Section6FinalOrderServiceLifecycleFacts` and its compliance predicate. It requires a compliant s 6 final-order lifecycle and compliant s 13 ordinary/shared-residence end-to-end service. The document-group branch then binds:

- s 6(5)(a) respondent-side service to the s 6 respondent-service order identity and respondent; or
- s 6(5)(b) complainant-side service to either the s 6 complainant-service order identity or warrant identity, and to the complainant.

The existing s 13 end-to-end predicate continues to bind ordinary/shared service to the same document and event, actor and affected recipient. Added branch-specific extraction and a negative mismatch theorem for the respondent-side order document. The active core exposes the group-sensitive join.

The composition does not force the respondent-side document group onto complainant-side service or vice versa, and it does not introduce a new service actor or event duty.

## Verification

Code commits: `23f3650e40ff62294e0ec5aed5deb150bdf82961` (s 13-to-s 6 join module), `a3d5a8a928df262eed980b03305b0a84a2117361` (bind the service document to the actual recipient field), `4e4d4f4e8a86f7c97377edffb2d1a566469d1efe` (recipient/document mismatch regressions), and `fbadbbc2e1d2caa314cd404f8d1ce908e1259260` (active-core recipient projections). Exact-head full CI [53198545882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882) passed at `fbadbbc2e1d2caa314cd404f8d1ce908e1259260`, including DVA-only boundary, proof-hole scan, full Lean build and executable model inventory. **U-201 is closed** for this bounded s 13-to-s 6 document/recipient join.


## Follow-on regression correction — 1 January 2027

The shared-residence fact record's actual recipient field is `recipientIdentity` (not `personAffectedIdentity`, which belongs to the alternative-service execution record). The s 13-to-s 6 join and active-core projection now use the correct field. Added negative rejection theorems for a mismatched respondent recipient, mismatched complainant recipient, and a complainant document identity matching neither the s 6 complainant-side order nor warrant. These are regressions around the existing group-sensitive rule; they do not alter the conditional shared-residence service duty.

Implementation commits: `23f3650e40ff62294e0ec5aed5deb150bdf82961`, `02d2c73a137897c2b6b94114c3d4a2c5e85dd321`, `a3d5a8a928df262eed980b03305b0a84a2117361`, `fbadbbc2e1d2caa314cd404f8d1ce908e1259260`, and `4e4d4f4e8a86f7c97377edffb2d1a566469d1efe`. Exact-head full CI passed at `fbadbbc2e1d2caa314cd404f8d1ce908e1259260`, [workflow 53198545882](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53198545882), including DVA-only boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full Lean build and executable model inventory. **U-201 is closed** for this bounded s 13-to-s 6 document/recipient join.
