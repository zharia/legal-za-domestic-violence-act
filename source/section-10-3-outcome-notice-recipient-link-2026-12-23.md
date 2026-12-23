# Section 10(3) — outcome notice recipient identity linkage

**Date:** 23 December 2026  
**Source unit:** B1 candidate `DVA:s-10:L1759:3` (snapshot locator; authoritative hierarchy/version validation remains part of B1).  
**Provision:** DVA s 10(3).  
**Lean:** `DomesticViolence/ProceedingsAndCosts.lean` — `Section10OutcomeNoticeRecipientLink`, `Section10OutcomeNoticeRecipientsLinkedCompliant`.

## Formalised rule

Where an order is varied or set aside, the clerk's prescribed notices must be forwarded to both the complainant and respondent. The new identity link binds the complainant and respondent notice recipients to the corresponding parties to the order. The existing duty to forward both notices remains conditional on an actual variation/set-aside outcome; the new link does not impose a notice duty where no such outcome occurred.

## Regressions / proof surface

- Positive projection theorem: `section10_outcome_notices_reach_both_order_parties`.
- Negative mismatch theorem for a substituted complainant recipient.
- Negative mismatch theorem for a substituted respondent recipient.
- The identity fields are optional recipients, so a missing recipient cannot satisfy the required `some partyIdentity` equality when the outcome trigger applies.

## Verification

Code commit: `cd2baa27e043281ff80f16e034dffe37adf6cd67`. Exact-head full CI [run 51432161420](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51432161420) completed successfully, including pinned Lean toolchain, whitespace validation, proof-hole scan, full build and executable model inventory.

## B2 disposition

AR-065 remains partial pending exact B1 source-unit hierarchy/version validation and full section 10 semantic audit. This closes only the recipient identity gap in s 10(3); it does not close the full subsection or Act.
