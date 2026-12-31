# Section 7(7)(a) — refusal protection covers both statutory decision classes

**Date:** 31 December 2026  
**Current statutory unit:** Act 116 of 1998, s 7(7)(a)(i)–(ii)  
**Status:** accepted bounded regression increment.

The prohibition is not limited to refusing to issue a protection order. It also covers refusal to impose a condition or make an order which the court is competent to impose or make under section 7, merely because other legal remedies are available.

The regression suite now separately rejects a refusal on that sole ground for each modelled decision class: protection order, condition under section 7, and another order under section 7. The existing positive case where a condition is refused for a reason other than the mere availability of other remedies remains. The active refusal predicate and core projection are unchanged; this increment closes a branch-coverage gap only.

## Verification

Exact-head full CI [52948996505](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52948996505) passed at code head `7368b31bb5156412b99ae7bddc6419f3530d6f4d`, including the full Lean build and executable model inventory.

This is a bounded regression increment, not full AR-050 or whole-Act closure.
