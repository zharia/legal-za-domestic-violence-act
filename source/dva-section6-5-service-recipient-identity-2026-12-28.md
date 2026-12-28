# DVA section 6(5) — final-order service recipient identity continuity — 28 December 2026

## Statutory requirement

On issue of a final protection order, the court must direct service of the original order on the respondent and a certified copy plus the original warrant on the complainant. The original order is to be served on the respondent within 48 hours or as soon as reasonably possible.

## Act-only implementation

Extended `DVASection6FinalOrderServiceFacts` with the respondent and complainant identities and the identities of the respective service recipients. `DVASection6FinalOrderServiceDutySatisfied` now requires the respondent service recipient to be the same respondent and the complainant service recipient to be the same complainant.

The s 6(5)–(6) lifecycle retains the same final-order and warrant identities across service, forwarding and repository capture. The s 6(7) lifecycle now additionally binds its respondent identity to the respondent identity in the s 6(5) service record. Service actors are now route-qualified: a clerk must satisfy the DVA section 1 clerk definition and match the actor identity; a peace officer must be identified by the court; the sheriff qualification remains opaque and is not imported.

## Regression coverage

- Positive same-respondent and same-complainant service.
- Negative substituted respondent service recipient.
- Positive qualified DVA clerk service actor.
- Negative clerk route without a DVA-qualified clerk and peace-officer route without court identification.
- Existing wrong-station and wrong-capture-kind regressions remain.
- Existing s 6(7) same-order/respondent/service-time lifecycle remains.

## Verification

Code heads: `914aa2edccf6097ed89a65770e8d1a66d4ec6afc` (service predicate identity conditions), `b00190c66487126b2a73cd18f800a5ed9349aaaf` (capture/effect lifecycle fixture and respondent binding), and `c2dd370c91867f61fdeb912b54b5c92a26d659d0` (corrected service theorem projections and completed all service fixtures). Initial exact-head CI [52373350579](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52373350579) and [52373415213](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52373415213) exposed theorem projection and fixture omissions; both were corrected. Exact-head full CI [52373712091](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52373712091) passed whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory at code head `c2dd370c91867f61fdeb912b54b5c92a26d659d0`. **Accepted for recipient identity.** The actor-qualification refinement is in code heads `0e4a7579683721114224a269d25c2f1dfa2e3388`, `a361e5fa132a27110b3d577a3e0861bbd8fbfd72`, `dcfb8d6a263fc1f9d6bebc3097fe3c6a740fbdb0` and `a1630efacee2ada126544ad9e63acd8a03c92c37`; initial runs [52374120861](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374120861), [52374280815](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374280815) and [52374315516](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374315516) exposed fixture/proof-reduction omissions, now corrected. Initial exact-head CI [52374532504](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374532504) built the library but failed in the executable inventory because the service-actor predicate was not unfolded in the lifecycle fixtures. Corrected in `8dc14dcf3c46fbb6e2d049a0bc1cb5288aa70fe7`; added an explicit positive sheriff-route regression at `951f7decce546fdf46673ccd6ea2e616ebef24be`. Exact-head full CI [52374837706](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374837706) passed all gates at code head `8dc14dcf3c46fbb6e2d049a0bc1cb5288aa70fe7`; exact-head full CI [52374897029](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52374897029) passed all gates, including executable model inventory, at code head `951f7decce546fdf46673ccd6ea2e616ebef24be`. **Actor qualification accepted.**

## Scope boundary

Only DVA s 6(5) service recipient identity continuity and its existing DVA s 6(6)–(7) lifecycle links are modelled. Prescribed service manner remains an opaque DVA reference; no external service rules are imported.
