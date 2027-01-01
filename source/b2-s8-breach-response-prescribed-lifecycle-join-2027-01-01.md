# Batch 16B/16C/16D — section 8 breach-response prescribed records joined to both order lifecycles

**Date:** 1 January 2027  
**Provisions:** DVA ss 5(2), 6 and 8(4)(a), 8(4)(c)  
**Modules:** `DVAActOnly/Section8PrescribedLink.lean`; active projections in `DomesticViolenceActCore.lean`.

## Finding

The section 8(4)(a) breach-affidavit prescribed-form link and section 8(4)(c) written-notice prescribed-form link existed independently from the breach-response predicate. The s 5(2) and s 6 integrated warrant lifecycles required the base breach-response predicate when the warrant was handed to a SAPS member, but did not require the two prescribed-use records to be bound to the exact handover and notice facts consumed by that response. As with U-213, the local prescribed-use predicates could remain detached from the integrated lifecycle.

## Correction

Added `DVASection8BreachResponsePrescribedCompliant`, which composes the base breach-response predicate, the breach-affidavit prescribed link, the notice prescribed link, and structural equality of each link's underlying facts with the exact handover/notice facts in the breach response.

Added full-lifecycle wrappers for both statutory order routes:

- `DVASection8Section5InterimOrderFullPrescribedLifecycleCompliant`
- `DVASection8Section6FinalOrderFullPrescribedLifecycleCompliant`

Each composes the previously accepted U-213 s 8(1)(a) lifecycle wrapper with the breach-response prescribed composition and binds the breach-response facts to the exact response embedded in the s 5 or s 6 lifecycle. Active-core projections expose both compositions.

The s 8(4)(a) and s 8(4)(c) triggers remain conditional in their existing component predicates. No prescribed affidavit is demanded absent the relevant handover, and no prescribed notice is demanded absent notice issuance.

## Verification

Implementation commits:
- `f1aeed0d8d494e3194f800a82e7082b61f16dedd` — initial composition.
- `1b97ba46699f5af8f72af0ddfb85b73e3d6f9fd9` — remove an unnecessary draft theorem.
- `13ad19a97a450d6ead01b244fe57fd93eb9e952d` — active-core projections.

Exact-head full CI [53205718026](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53205718026) passed every gate, including the executable model inventory. **U-214 is accepted** for this bounded s 8(4)(a)/(c) composition gap.

## Remaining work

This is a bounded composition correction, not global section 8 or Batch 16 acceptance. Continue the section 8(3) further-warrant chronology/identity review and remaining Act-wide Batch 16A–16F and U-157 work. Statutory interpretation/commencement holds and independent qualified South African legal review remain release gates. Project status remains **IN PROGRESS — NOT COMPLETE**.
