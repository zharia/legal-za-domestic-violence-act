# DVA section 1 exposing a child to domestic violence — Act-only formalisation — 27 December 2026

## Scope and source

This increment formalises only the DVA definition of "expose a child to domestic violence" in section 1(1), inserted by Act 14 of 2021, section 2. The exact Gazette wording and current-transcription comparison are in `source/section-1-new-definitions-expose-child-through-medical-practitioner-exact-collation.md`.

The DVA definition is: intentionally cause a child to (a) see or hear domestic violence; OR (b) experience the effects of domestic violence. The DVA's own section 1 definition of "child" supplies the under-18 threshold.

## Formalisation

Added `DVAActOnly/ChildExposure.lean`. It requires:
- the child to satisfy the DVA's own under-18 definition;
- intentional causation of exposure;
- at least one of the three exposure modes: seeing, hearing or experiencing effects of domestic violence;
- a linked underlying domestic-violence event concerning the same complainant and respondent.

The respondent may act directly or through a third-party actor used by the respondent. The third-party-actor qualification is represented as an opaque DVA-internal proposition pending its dedicated section 1 formalisation; no external rule is imported.

The underlying event's qualification as domestic violence under the DVA is also retained as a DVA-internal input pending complete umbrella composition. It is not an external legal definition and is not claimed to be fully resolved by this module.

## Regressions

Positive tests cover see, hear and experience-effects alternatives, and direct respondent/third-party actor attribution. Negative tests reject an adult aged 18, lack of intention, no exposure mode, a non-qualifying underlying DVA event, and an unqualified third-party actor.

## Verification

The module is integrated into `DomesticViolenceActCore`; the executable reports three exposure modes. Exact-head full CI is pending. The umbrella-event and third-party-actor links remain explicit internal integration points, not silent assumptions.


## Verification correction log

The first integration build failed in the concrete fixtures because the private `childExposureFixture` helper was not unfolded, leaving the actor-attribution match and record projections unreduced. The regressions now unfold the fixture explicitly in commit `c2062d4a0c7d827b4a1697c90646e7193612afd9`. Exact-head full CI 52172524641 is queued; acceptance remains pending.


## Verification acceptance

The module is integrated into `DomesticViolenceActCore`; the executable reports three exposure modes. Exact-head full CI [52172524641](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52172524641) passed at code head `c2062d4a0c7d827b4a1697c90646e7193612afd9`, including whitespace validation, proof-hole scan, Lake resolution, full DVA-only Lean build and executable inventory.


## Shared respondent-attribution refinement

The DVA-only definitions module now exposes a reusable `DVASection1RespondentAttribution` type for direct respondent action or a third-party actor used by the respondent. Child exposure now consumes that shared type rather than a local duplicate. The third-party-actor qualification remains an opaque DVA-internal proposition pending its own formalisation. Commits: `01b08804e934c038a42a843f691453ca1834cfb5` and `980fa86922cedd4524fddfad9fbd2fefc223edd7`.


## Corrected exact-head verification acceptance

The child/event identity fixture defaults were corrected so that the event evidence identity matches the underlying event identity, and theorem projections use explicit proof decomposition. Exact-head full CI [52182894315](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52182894315) passed at `99986d92720c46d24c030f03b1525fdf24519d42`, including the full DVA-only Lean build and executable inventory. This supersedes the earlier verification head; the child exposure semantics are unchanged.
