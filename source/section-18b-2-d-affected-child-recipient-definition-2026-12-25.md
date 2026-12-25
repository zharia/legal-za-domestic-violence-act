# Section 18B(2)(d) — affected-child recipient boundary

**Date:** 25 December 2026  
**Source:** DVA s 18B(2)(d), inserted by Domestic Violence Amendment Act 14 of 2021, s 24; DVA s 1 child definition.

## Formalisation

The scene-assistance model now defines an affected-child recipient as:
- a person meeting the DVA under-18 child predicate; and
- a separate factual input that the child is affected by domestic violence.

The age boundary is sourced from the DVA definition. "Affected by domestic violence" remains an explicit factual predicate; the model does not invent a closed list of ways in which a child may be affected.

The scene-assistance content is complete only when its affected-child class definition is equivalent to this derived predicate, in addition to the four responder/recipient routes.

## Regression coverage

- Positive: an affected 17-year-old qualifies.
- Negative: an affected 18-year-old does not qualify as a child.
- Negative: a 17-year-old with no affectedness input does not qualify as an affected child.
- Negative: the scene-assistance class cannot redefine affected child to include a non-qualifying person.

## Verification

**Status:** Accepted; exact-head full CI passed in [run 51697992305](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51697992305) for code head `770f74bb971478c71ec8063e68f441713205607e`.