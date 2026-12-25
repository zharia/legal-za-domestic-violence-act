# Section 17(1)(c) — issued direction and actual non-compliance regressions

**Date:** 25 December 2026  
**Code commit:** `54625623b1863d8e02b353a05b83b2cd8803423c`

## Regression extension

The section 17(1)(c) linked predicate already required the offence facts to identify an issued section 11(2)(b) direction, a direction that satisfies the versioned section 11 constraints, a prohibited-information scope, matching direction identity, matching court identity, and the applicable pre-/post-14-April-2023 scope rule.

Added explicit negative regressions for two indispensable conditions:
- a direction identity match without evidence that the direction was actually issued; and
- an issued, otherwise valid direction without an actual failure-to-comply fact.

The existing tests continue to exercise direction identity mismatch, court qualification identity mismatch, and the original versus substituted statutory scope.

## Legal boundary

The predicate does not turn the existence of a direction into proof of breach. The failure-to-comply proposition remains a fact to be established. The model does not decide evidential sufficiency, credibility, or the applicable standard of proof.

## Verification

Exact-head CI is pending for code commit `54625623b1863d8e02b353a05b83b2cd8803423c`. The preceding exact-head CI for section 17(1)(b) is [51756991973](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51756991973), queued at the time this note was prepared. No pass is claimed for the new head until the full workflow completes.
