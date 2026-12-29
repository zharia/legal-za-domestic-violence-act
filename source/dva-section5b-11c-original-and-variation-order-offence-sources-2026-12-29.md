# Section 5B(11)(c) — original and variation order offence sources

**Date:** 29 December 2026  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 10 inserting DVA s 5B(11)(c), GG 45824, printed p. 38.

## Finding

The offence paragraph covers failure to comply with an order to remove or disable access under s 5B(6)(a), or any variation under s 5B(6)(d). The prior offence facts represented a generic served removal/disabling order without distinguishing these two enacted sources. This left the variation-order limb implicit and unauditable.

## Correction

Added the typed DVASection5BRemovalOrderSource with two cases: initial order under s 5B(6)(a), and variation order under s 5B(6)(d). DVASection5BRemovalOrderFailure now carries the source type alongside service and non-compliance. Added a positive regression for each source and a negative regression for a complied-with variation order. Updated the s 17(3) consumer fixture to use the initial-order source.

## Verification

Exact-head full CI [52589030560](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52589030560) passed at `db62b013a252d854a6df95a08516af145f79397f`, including full Lean build and executable model inventory.

This is a bounded s 5B(11)(c) correction; it does not close the wider s 5B audit, Stage 1, or independent legal review.
