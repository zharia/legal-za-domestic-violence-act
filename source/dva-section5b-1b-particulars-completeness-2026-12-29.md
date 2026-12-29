# Section 5B(1)(b) — six-category particulars completeness

**Date:** 29 December 2026  
**Primary source:** Domestic Violence Amendment Act 14 of 2021, s 10 inserting DVA s 5B(1)(b), GG 45824, printed pp. 32–34.

## Finding

The DVASection5BDirectedParticularsFacts structure carried fields for all six information classes, but DVASection5BDirectedParticularsQualify constrained only the origin identity number, assigned person, complainant destination identity number and their identity joins. The predicate did not constrain the transmission indication, available discloser/provider/host identification information, or capability assessment. An existing positive example demonstrated that the facts could qualify with the transmission indication absent, all identification-information lists empty, and no substantive capability assessment.

## Correction

The predicate now requires:

1. a sent/not-sent indication, or an explicit fact that transmission information is unavailable in the provider's records;
2. where discloser-identification information is available, a non-empty corresponding information list;
3. where information identifying the service provider serving the discloser is available, a non-empty corresponding list;
4. where host/disclosure-provider identification information is available, at least one corresponding clue; and
5. a present typed capability assessment covering all four statutory possibilities: remove the communication, remove its link, disable access to the communication, or disable access to its link. Each Bool records whether the provider is in a position to perform that action.

The model does not require non-existent information to be invented. The unavailable-in-records branch remains available, and the s 5B(3)(b)(ii)(bb) cancellation route remains separately represented. The typed host/disclosure consumer still independently binds clues to the same communication and provider/service; full composition and reverse traceability remain open.

## Verification

Exact-head full CI [52590801520](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52590801520) passed at `6f88c823f7ea14a55b227b1c7bc1842e5c6207fc`, including DVA-only import boundary, whitespace validation, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

This closes only the bounded predicate omission in s 5B(1)(b); it does not close all of AR-031, all of s 5B, Stage 1, or independent legal review.
