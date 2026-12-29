# Section 5B(10)(d) — State-cost refund direction

**Date:** 29 December 2026  
**Source:** Domestic Violence Amendment Act 14 of 2021, s 10 inserting DVA s 5B(10)(d), GG 45824, printed p. 36. The operative text permits the court, where it has ordered the State to pay costs under paragraph (c), to direct who must refund the costs so paid by the State.

## Audit finding

The existing Section5BProviderRegisterAndCosts module formalised paragraphs (a)–(c) but had no semantic predicate for paragraph (d). This left the refund-direction power and its express preconditions outside the active model.

## Correction

Added DVASection5BStateCostRefundFacts and DVASection5BStateCostRefundDecisionCompliant. The model requires a prior order directing State payment. If a refund direction is made, it requires (i) the State actually paid the costs, (ii) the direction is made by the same court that made the State-payment order, and (iii) the person directed to refund is identified. It does not require the court to issue a refund direction: the enacted power is discretionary. It does not invent a refund duty where the court has made no such direction.

Positive and negative examples cover the no-direction discretionary branch, a valid same-court refund direction, no actual State payment, a different court, and an unidentified refunding party. The active core exposes the refund-direction proof.

## Acceptance boundary

This is a bounded s 5B(10)(d) semantic correction. It does not close all of s 5B(10), the full s 5B audit, Stage 1, or independent legal review. Exact-head full CI [52587523008](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52587523008) passed at `40fe315c51bd4e4016c1ffca57063a9376ef846b`, including full Lean build and executable model inventory. The s 5B effective interval remains unresolved under the permitted-source boundary.
