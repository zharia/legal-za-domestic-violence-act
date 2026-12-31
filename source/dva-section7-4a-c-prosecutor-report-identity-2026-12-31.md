# Section 7(4A)(c) — prosecutor identity for report acquisition

**Date:** 31 December 2026  
**Status:** Accepted; exact-head full CI passed.  
**Source:** Act 116 of 1998, s 7(4A)(c), `source/domestic-violence-act-116-of-1998.md`, within the s 7(4A) text at lines 1530–1555.

## Defect

The report-duty facts carried `prosecutorIdentity`, but the predicate only required that a prosecutor be attached to the relevant court and that a report was obtained. It did not bind the report acquisition to that prosecutor identity. The actor token was therefore unused, and the model could not prove that the attached prosecutor was the actor who obtained the report.

## Correction

Added `reportObtainedByProsecutorIdentity` and require it to equal `prosecutorIdentity` whenever the paragraph (a) appearance order has been issued. The core projection exposes this equality. Added a negative regression rejecting a report attributed to a different prosecutor. Removed the unused `magistrateIdentity` token from the paragraph (b) warrant facts; the statutory actor qualification remains represented by `magistrateBelongsToRelevantCourt` and the DVA-qualified relevant-court facts.

## Verification

The first exact-head runs exposed an outdated theorem projection and an over-broad replacement in the warrant predicate; both were corrected. Exact-head full CI [52954752370](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52954752370) passed at code head `7329e7808d3922be76fdc8a10f6adf5c35f49073`, including full Lean build and executable model inventory. The unused magistrate identity field was removed; the relevant-court actor qualification remains.

