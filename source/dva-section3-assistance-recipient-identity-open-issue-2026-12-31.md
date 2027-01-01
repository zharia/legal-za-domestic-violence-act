# Section 3(3)(b) recipient and same-notice identity — CLOSED

**Date:** 31 December 2026  
**Issue:** U-124.  
**Source:** current consolidated Act transcription, section 3(3)(b)(i)–(iii).

## Defect and correction

The initial review correctly identified the need to make the recipient of the prescribed list, the recipient of the notice, and the recipient of the explanation explicit rather than relying on the surrounding complainant field. The active model now carries and enforces those identities:

- `prescribedListRecipientIdentity` equals the DVA-defined complainant identity whenever the s 3(3)(b) disjunctive gateway applies.
- Where handing the notice is reasonably possible, `noticeRecipientIdentity` equals that same complainant identity.
- Where explaining the notice is reasonably possible, `explainedNoticeIdentity` equals `noticeIdentity`, and `explanationRecipientIdentity` equals the same complainant identity.
- The list duty and the two reasonable-possibility conditions remain distinct; no notice-handling or explanation duty is imposed when its statutory possibility condition is false.

The implementation is in `DVAActOnly/Section3ArrestAssistance.lean`, in `DVASection3AssistanceFacts` and `DVASection3AssistanceCompliant`. The latest regression increment adds negative theorems/examples for a wrong list recipient, wrong notice recipient, wrong explained notice and wrong explanation recipient. These are explicit counterexamples to identity substitution, not merely theorem projections.

## Verification

The earlier exact-head full CI [53034471035](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53034471035) passed for the recipient-bound implementation before the final four-case regression expansion. The final regression expansion and its exact-head full CI are verified at `29ee5bc159d687514992fcd088ba8eae8f27a028` ([workflow 53110222352](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/53110222352)); the full Lean build and executable model inventory passed.

## Disposition

**CLOSED.** The substantive identity gap is corrected in the active predicate. Close U-124 only after exact-head full CI passes and the AR-010 crosswalk/reverse-traceability record is updated. The accepted s 3(3) actor interpretation remains unchanged: a non-SAPS peace officer responding to the same domestic-violence incident, with distinct SAPS assistance; no imported s 3(1)/(2) arrest threshold or scene-attendance condition.


## Final acceptance record — 1 January 2027

U-124 is closed. The four identity-negative regressions compile and pass in the exact-head full DVA-only workflow. Batch 1 AR-001–AR-010 is accepted for its 40-unit source/model/test matrix and reverse traceability in `source/b2-ar001-ar010-semantic-review-2026-12-31.md`.