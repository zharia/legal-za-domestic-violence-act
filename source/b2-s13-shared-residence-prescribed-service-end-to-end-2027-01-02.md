# U-231 — Section 13 shared-residence ordinary service and prescribed evidence use the same event

**Date:** 2 January 2027  
**Provision:** DVA s 13(1)(a)–(b)  
**Modules:** `DVAActOnly/Section13ServiceAndFees.lean`, `DVAActOnly/Section9To13PrescribedLink.lean`, `DomesticViolenceActCore.lean`

## Finding

The shared-residence end-to-end composition connected the statutory shared-residence and ordinary personal-service requirements to an affected-recipient record. Separately, the s 13(1)(a) prescribed-manner evidence link was tied to an affected-recipient record. Without a composition, those could be different records, allowing prescribed-use evidence to be detached from the service event actually relied upon by the shared-residence route.

## Correction

Added `DVASection13SharedResidencePrescribedEndToEndFacts` and `DVASection13SharedResidencePrescribedEndToEndCompliant`. The composite requires:
- the complete shared-residence end-to-end service predicate;
- the ordinary-service prescribed-use predicate; and
- exact equality between the prescribed-link affected-recipient facts and the affected-recipient facts consumed by the end-to-end shared-residence route.

The extraction theorem `dva_s13_shared_residence_prescribed_service_uses_same_event_and_document` exposes the prescribed use-site, service-event identity and document identity from the exact shared service record. A detached-recipient rejection theorem prevents substitution of a second service record.

The active core now exposes this result through `act_only_core_s13_shared_residence_prescribed_service_uses_same_event_and_document`.

## Statutory boundary

The join is limited to the same statutory service record. It does not create a new service method, extend the personal-service requirement beyond the shared-residence route, or infer additional court/order conditions. Regulation contents remain opaque; only the prescribed-use evidence site, event and matter identities are joined.

## Verification

The supporting-module implementation is at `e9955630e17290e1f2ff2b286e189c2bea778e78`; its full CI run [53218378387](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218378387) passed, including executable model inventory.

The active-core projection was added at `dc9ddea6728588f984a21ce120071e47fdc4ff33`; exact-head full CI [53218995490](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53218995490) passed every gate, including executable model inventory. **U-231 is accepted** for this bounded s 13 prescribed-service composition.

## Remaining scope

This closes one bounded s 13 prescribed-service continuity gap only. Batch 16A–16F global assurance, U-157 substantive reverse traceability, statutory interpretation/commencement holds and independent qualified South African legal review remain open. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
