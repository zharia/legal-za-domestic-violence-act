# U-234 — Section 13 ordinary service of the Section 5(4)(a) show-cause notice

**Date:** 2 January 2027  
**Provisions:** DVA ss 5(4)(a), 13(1)(a)  
**Module:** `DVAActOnly/Section13Section5LifecycleJoin.lean`

## Finding

The s 13/s 5 model already joined shared-residence hand service and s 13(1)(c) alternative service to the s 5(4)(a) no-interim-order show-cause route. It did not provide a separate ordinary immediate-service composition for the prescribed show-cause notice when the court directs the clerk to cause respondent service. The s 5 no-order prescribed-service record and the s 13 ordinary affected-recipient record could therefore describe different notices, respondents, events or clerks.

## Correction

Added `DVASection13Section5NoOrderOrdinaryServiceLifecycleFacts` and `DVASection13Section5NoOrderOrdinaryServiceLifecycleCompliant`. When the s 5(4)(a) clerk-directed service trigger is present, the composition requires a compliant s 13(1)(a) ordinary-service record tied to:
- the same show-cause notice identity;
- the respondent derived from the same s 5 application/complainant evidence;
- the same service event;
- the same clerk identity and DVA clerk facts; and
- the clerk route under s 13.

The no-directed-service branch remains conditional: the s 13 ordinary-service obligations are not imposed when the s 5(4)(a) clerk-service trigger is absent. Court-authorised alternative service remains a separate route and is not forced to satisfy ordinary prescribed-manner service. The extraction theorem is `dva_s13_s5_no_order_ordinary_service_uses_same_notice_respondent_event_and_clerk`; negative theorems reject a wrong notice, respondent, event or clerk. The active core exposes the composition through `act_only_core_s13_s5_no_order_ordinary_service_uses_same_notice_respondent_event_and_clerk`.

## Statutory boundary

This composition concerns the show-cause notice itself. It does not invent separate document identities for the application or supporting affidavits, which the underlying s 5 record represents through its own service proposition. It does not alter the U-230 alternative-service branch.

## Verification

Implementation commits:
- `416ada233a8b304349ad2f5e5ec4dce425ab2feb` — lifecycle composition and negative regressions.
- `07b9cdd645cbdd34614aa075e53b6198fdc2f08f` — active-core projection.

The first exact-head run [53220076621](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53220076621) passed the full Lean build but failed the executable model inventory on one tuple projection in the positive extraction theorem: the theorem returned the entire conditional consequence instead of the required consequence after its compliance subpredicate. The proof was corrected by projecting the second component of the implication result, without changing the compliance predicate. Corrected code head: `30c2caa18b7ec101d3779429d951faeffcc8a7c2`. Exact-head full CI passed at corrected active-core head `30c2caa18b7ec101d3779429d951faeffcc8a7c2` ([workflow 53220304543](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53220304543)). A positive witness `u234PositiveFixture` was then added to prove satisfiability of the triggered clerk-service branch: the same show-cause notice, respondent, service event and DVA clerk facts satisfy both lifecycle predicates. The positive-witness head `076c7c7936317800a516a4b41d1ad6264e2bfb5f` passed exact-head full CI [53221500353](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53221500353), including executable model inventory. **U-234 is accepted** for this bounded s 5(4)(a)/s 13(1)(a) composition.

## Remaining scope

This is one bounded s 5/s 13 no-order ordinary-service composition. It does not close global Batch 16A–16F, U-157 substantive reverse traceability, statutory interpretation/commencement holds or independent qualified South African legal review. Whole-project status remains **IN PROGRESS — NOT COMPLETE**.

## Related packet-service composition — U-236

The application and supporting-affidavit packet is now separately joined to its s 13(1)(a) ordinary-service record by U-236, using the s 5 application identity as the packet identity and preserving the same respondent, clerk and service event. No per-affidavit identity is invented. U-236 is accepted at exact-head CI [53223034438](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53223034438); see `source/b2-s13-ordinary-s5-no-order-application-packet-service-lifecycle-join-2027-01-02.md`.
