# B1 primary-source reconciliation — DVA section 1 "expose a child to domestic violence"

**DVA anchor:** s 1(1), definition of "expose a child to domestic violence"  
**Primary source:** Act 14 of 2021 s 2, GG 45824, printed p. 8  
**Commencement:** unresolved from the permitted Act/amending-Act text. Act 14 of 2021 s 28(1) subjects this amendment to proclamation; no external proclamation is used here.  
**Status:** exact Gazette wording and current transcription match; Act-only model and exact-head CI in progress.

## Source hierarchy and operative structure

One unnumbered definition parent beneath s 1(1), with two top-level alternatives:
- intentionally cause a child to see OR hear domestic violence; or
- intentionally cause a child to experience the effects of domestic violence.

"Child" uses the DVA's own section 1 definition. The alternatives are disjunctive. Intentional causation is common to both.

## Semantic boundaries

The model preserves three observable exposure modes (see, hear, experience effects). It binds the underlying domestic-violence event to the same complainant and respondent. The DVA's third-party-actor route is retained as an opaque DVA-internal qualification pending its own definition module. The underlying event's qualification as domestic violence remains an internal predicate input pending complete umbrella composition. Neither input imports external law.

## Formalisation and tests

See `DVAActOnly/ChildExposure.lean` and `source/dva-section1-child-exposure-2026-12-27.md`. Regressions cover all three exposure modes, the under-18 boundary, intentionality, the underlying DVA event and direct/third-party actor attribution.
