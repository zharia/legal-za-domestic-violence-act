# U-236 — Section 13 ordinary service of the Section 5(4)(a) application and affidavit packet

**Date:** 2 January 2027  
**Provisions:** DVA ss 5(4)(a), 13(1)(a)  
**Module:** `DVAActOnly/Section13Section5LifecycleJoin.lean`

## Finding

U-234 bound the s 5(4)(a) prescribed show-cause notice to its s 13(1)(a) ordinary-service record. The same s 5(4)(a) clerk-directed service duty also covers a copy of the application and supporting affidavits. The s 5 service predicate represented that packet as served, but there was no separate s 13 ordinary-service affected-recipient record tied to the application identity, respondent, event and clerk.

## Correction

Added `DVASection13Section5NoOrderApplicationPacketServiceLifecycleFacts` and `DVASection13Section5NoOrderApplicationPacketServiceLifecycleCompliant`. When the s 5(4)(a) clerk-service trigger is present, the composition requires a separate compliant s 13(1)(a) service record for the application packet, bound to:
- the exact s 5 application identity (used as the packet identity; no invented per-affidavit identifiers);
- the respondent derived from the same application/complainant evidence;
- the same service event as the s 5 clerk-directed service record;
- the same clerk identity, clerk facts and clerk route.

The existing U-234 show-cause notice record remains independently required under the same trigger. The extraction theorem is `dva_s13_s5_no_order_application_packet_uses_same_application_respondent_event_and_clerk`; negative regressions reject a wrong application document, respondent, event or clerk. A positive fixture `u236PositiveFixture` reuses the U-234 no-order lifecycle witness and supplies a distinct ordinary-service record for the application packet.

The active core exposes the result through `act_only_core_s13_s5_no_order_application_packet_uses_same_application_respondent_event_and_clerk`.

## Statutory boundary

This does not create separate document identities for each supporting affidavit. The current s 5 no-order model represents the copy of the application and supporting affidavits as one service packet proposition; the application identity is used as that packet's correlation identity. The s 13 service trigger remains conditional on the court directing the clerk to cause respondent service. The U-230 alternative-service route remains separate and is not forced to satisfy ordinary prescribed-manner service.

## Verification

Implementation commits:
- `51c0791b7c7103bcf74cd35d5454f82ee346bdf2` — composition, negative regressions and positive fixture.
- `153ff4d3dce42b17e40d19df2fedea92c781b0f4` — active-core projection.

Exact-head full CI passed at active-core head `153ff4d3dce42b17e40d19df2fedea92c781b0f4` ([workflow 53223034438](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53223034438)). The DVA-only import boundary, whitespace, proof-hole scan, pinned Lean/Lake resolution, full build and executable model inventory all passed. **U-236 is accepted** for this bounded application-packet service composition.

## Remaining scope

This is one bounded s 5(4)(a)/s 13(1)(a) application-packet composition. U-177, global Batch 16A–16F, U-157, statutory interpretation/commencement holds and independent qualified South African legal review remain open. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.
