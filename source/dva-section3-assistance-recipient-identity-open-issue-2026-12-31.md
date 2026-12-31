# Section 3(3)(b) recipient and same-notice identity — open review

**Date:** 31 December 2026  
**Status:** Open — U-124.  
**Source:** current consolidated Act transcription, section 3(3)(b)(i)–(iii).

The active model in DVAActOnly/Section3ArrestAssistance.lean represents the prescribed list's required contents, the notice's prescribed information and language, and the conditional explanation duties. The surrounding facts also carry the complainant identity. However, the list is not explicitly bound to a recipient identity; the notice has no explicit recipient identity; and the explanation is not explicitly bound to both the same notice and the complainant.

This is a model/traceability gap, not a claim that the Act's text is unclear. The recipient is expressly the complainant, and the explanation concerns the content of the notice. The model should preserve those identities rather than relying on the surrounding complainant field as an implicit association.

## Required batch

1. Add a recipient identity for the prescribed list and require equality with the DVA-defined complainant when the s 3(3)(b) gateway applies.
2. Add a recipient identity for the notice and bind it to the same complainant when handing the notice is reasonably possible.
3. Add an explained-notice identity and explanation-recipient identity; require the same notice and complainant when explanation is reasonably possible.
4. Keep the list duty and the two reasonable-possibility conditions distinct and conditional.
5. Add positive, negative and no-duty boundary regressions, update AR-010 and the 720-unit reverse traceability.

The accepted s 3(3) actor interpretation (non-SAPS peace officer responding to the same incident, separate SAPS assistance, no imported s 3(1)/(2) arrest threshold or scene-attendance condition) remains as documented in the AR-010 semantic review. This note does not reopen that decision; it records the separate recipient-identity gap.
