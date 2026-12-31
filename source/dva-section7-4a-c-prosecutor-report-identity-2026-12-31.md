# Section 7(4A)(c) — prosecutor identity for report acquisition

**Date:** 31 December 2026  
**Status:** Implementation committed; exact-head CI pending.  
**Source:** Act 116 of 1998, s 7(4A)(c), `source/domestic-violence-act-116-of-1998.md`, within the s 7(4A) text at lines 1530–1555.

## Defect

The report-duty facts carried `prosecutorIdentity`, but the predicate only required that a prosecutor be attached to the relevant court and that a report was obtained. It did not bind the report acquisition to that prosecutor identity. The actor token was therefore unused, and the model could not prove that the attached prosecutor was the actor who obtained the report.

## Correction

Added `reportObtainedByProsecutorIdentity` and require it to equal `prosecutorIdentity` whenever the paragraph (a) appearance order has been issued. The core projection exposes this equality. Added a negative regression rejecting a report attributed to a different prosecutor. Removed the unused `magistrateIdentity` token from the paragraph (b) warrant facts; the statutory actor qualification remains represented by `magistrateBelongsToRelevantCourt` and the DVA-qualified relevant-court facts.

## Verification

The first exact-head runs after adding the field exposed an outdated theorem projection; it was corrected. Exact-head full CI [52954396965](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52954396965) is the acceptance gate for the prosecutor identity correction. The later field cleanup is included in the latest queued run [52954459500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52954459500). Do not claim acceptance until the latest exact-head run passes the full Lean build and executable model inventory.

