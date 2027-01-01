# DVA s 6(5) — recipient-specific service actor alternatives

**Date:** 1 January 2027  
**Source:** source/domestic-violence-act-116-of-1998.md, section 6(5)(a)–(b), including its common concluding phrase identifying the permitted service actors.  
**Model:** DVAActOnly/Section5And6ProtectionOrders.lean, DVAActOnly/Section6CaptureLifecycle.lean, DomesticViolenceActCore.lean.

## Source structure

Section 6(5)(a) concerns service of the original final protection order on the respondent. Paragraph (b) concerns service of a certified copy and the original warrant on the complainant. The provision places the authorised actor phrase after those two recipient-specific duties. The source text does not expressly repeat the actor list for each paragraph, nor expressly require the same natural person to perform both acts.

Two constructions therefore remain possible: a single individual may serve both recipients, or different individuals from the authorised DVA-defined classes may perform the respective service acts. This source note records the ambiguity; it does not claim an independent South African legal opinion or select a definitive construction.

## Model disposition

The model now permits both arrangements:

- The existing serviceActor evidence represents the respondent-side service actor.
- If complainantServiceActorOverride is absent, that same actor is used for complainant-side service.
- If the override is present, it carries distinct complainant-side route, actor identity and typed qualification evidence.

Each actor must independently qualify as a DVA-defined clerk of the court, sheriff or peace officer, with exact person-identity equality. A peace officer used for either recipient must be identified by the issuing/service court. The model does not import external professional qualification rules; those remain opaque where the DVA refers to another enactment.

## Regression and active-core evidence

The positive composed service regression uses a peace officer for respondent service and a different, DVA-qualified sheriff for complainant service. Negative evidence regressions reject (a) a sheriff evidence identity that differs from the complainant-side actor identity and (b) a peace officer whose identifying-court identity differs from the service court. The active core exposes the override qualification and the complainant-side peace-officer court-identity theorem.

Exact-head full CI passed at 6bb3e1f6fcef258cacf9337467273235255afa01, [workflow 53146809825](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53146809825), including the DVA-only import boundary, proof-hole scan, full Lean build and executable model inventory.

## Remaining legal question

U-177 remains open for independent South African legal interpretation of the common actor phrase in section 6(5). The code no longer hard-codes either construction: it permits one person to perform both services or two separately qualified persons to perform the respective services. A reviewer should determine whether the statute requires identity continuity, permits separate actors, or leaves the matter to the service arrangement.