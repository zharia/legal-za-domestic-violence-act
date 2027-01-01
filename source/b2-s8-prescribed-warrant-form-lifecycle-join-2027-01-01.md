# Batch 16C/16D — section 8 warrant prescribed-form evidence in both order lifecycles

**Date:** 1 January 2027  
**Provisions:** DVA ss 5(2), 6 and 8(1)(a)  
**Modules:** `DVAActOnly/Section8PrescribedLink.lean`, `DVAActOnly/Section8Section5LifecycleJoin.lean`, `DVAActOnly/Section8Section6LifecycleJoin.lean`, active projection in `DomesticViolenceActCore.lean`.

## Finding

The section 8(1)(a) prescribed-form predicate already required the s 1 prescribed-use evidence to qualify for the warrant event and protection-order matter, conditionally when the protection order and warrant are issued. Separate end-to-end s 8 joins connected warrant authorisation to the s 5(2) interim-order lifecycle and the s 6 final-order lifecycle. Those lifecycle compositions required the warrant lifecycle predicate, but did not require the prescribed-form evidence link to be attached to the very same authorisation facts. Thus the component prescribed-form rule could remain detached from the cross-section lifecycle.

## Correction

Added two composition wrappers:

- `DVASection8Section5InterimOrderPrescribedLifecycleCompliant`
- `DVASection8Section6FinalOrderPrescribedLifecycleCompliant`

Each requires (1) the corresponding existing cross-section lifecycle, (2) the existing conditional `DVASection8WarrantAuthorisationPrescribedLinked` evidence, and (3) structural equality between the prescribed-link authorisation facts and the authorisation facts embedded in the integrated lifecycle. The statutory condition remains conditional; no prescribed form is demanded when the order/warrant trigger is absent.

Added extraction theorems and active-core projections for both statutory order routes. The existing wrong-event theorem `dva_s8_1_a_warrant_form_rejects_wrong_warrant_event` remains the negative regression at the prescribed-use boundary; the new equality prevents detached evidence from another authorisation record being substituted into either lifecycle.

## Verification

Implementation commits:
- `2f7e2c0d0b35105785cc760e10b6358e025f3826` — lifecycle composition wrappers.
- `3f10d87e5f8ede4758c5b6d2812502005e99bec7` — active-core projections.

Exact-head full CI [53205327583](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53205327583) passed all gates: DVA-only import boundary, whitespace validation, proof-hole scan, pinned toolchain/Lake resolution, complete Lean build and executable model inventory. **U-213 is accepted** for this bounded s 8(1)(a) composition gap.

## Scope and remaining work

The correction closes only the identified s 8(1)(a) composition gap. It does not establish real-world form contents, authentication or delivery; prescribed contents remain opaque under the project mandate. Batch 16A–16F global assurance, U-157 substantive reverse traceability, statutory interpretation/commencement holds and independent qualified South African legal review remain open. Project status remains **IN PROGRESS — NOT COMPLETE**.
