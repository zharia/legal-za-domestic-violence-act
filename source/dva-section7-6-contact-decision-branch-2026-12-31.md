# Section 7(6) — contact conditions belong only to the contact-order branch

**Date:** 31 December 2026  
**Current statutory unit:** Act 116 of 1998, s 7(6)  
**Status:** accepted bounded correction.

## Defect

The model distinguished refusal of respondent contact from an order permitting contact, but its conditions reference was checked independently of that decision. It could therefore accept a refusal decision that simultaneously carried contact conditions. The statute presents the outcomes as alternatives: refusal of contact, or an order for contact on conditions the court considers appropriate.

## Correction

The active predicate is now decision-dependent:

- refusal of respondent contact requires no contact-conditions reference;
- an order for respondent contact may have no conditions, or may carry conditions only where they are specified by the court.

The model continues to require a DVA-qualified court, matching court identity, a DVA-defined child, the same child in the best-interests finding, the same respondent in the contact decision, and the court's best-interests satisfaction. The core theorem exposes the branch-specific condition rule.

A negative regression rejects a refusal decision carrying contact conditions, even where the conditions are purportedly court-specified. Existing positive refusal and contact-order cases remain, including a contact order with no conditions.

## Verification

Exact-head full CI [52948996505](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52948996505) passed at code head `7368b31bb5156412b99ae7bddc6419f3530d6f4d`, including the full Lean build and executable model inventory.

This is a bounded s 7(6) consistency correction; it does not close AR-050 or whole-Act review.
