# Section 1 “court” definition → section 10(1)(a) variation/set-aside application

**Date:** 25 December 2026  
**Checklist:** A5 — defined-term use reconciliation  
**DVA anchors:** s 1(1), definition of “court”; s 10(1)(a).  
**Primary source:** Act 14 of 2021 s 16, GG 45824, printed p. 52; current s 10 commenced 14 April 2023 under Proclamation R.117 of 2023, GG 48419. Source record: `source/section-10-versioned-formalisation-2026-12-23.md`.

## Gap

The s 10(1)(a) application model already required an issued final s 6 order, the correct complainant/respondent applicant, written notice to the other party and written notice to the court holding the order. It did not require that the order-holding/notice-receiving court satisfy the section 1 DVA-court definition.

## Implementation

`Section10CourtDefinitionLink` and `Section10CourtDefinitionLinkedCompliant` in `DomesticViolence/ProceedingsAndCosts.lean` compose with the existing `Section10ApplicationOrderIdentityLink`. The link requires the order's court identity to equal the court qualification identity and requires `IsDvaCourt`. The underlying application, final-order, applicant identity and both notice-recipient requirements remain unchanged.

## Regressions

- positive complainant application to a final order held by a qualified DVA court;
- rejection of a non-Magistrates' Court; and
- rejection where the qualification identity does not match the court on the final order.

The court identity is an in-model correlation token; it does not authenticate a real court or establish territorial jurisdiction.

## Verification

Code head: `d60f8d202eb93dc7b07eb5c04fd47b5ce7ceb818`. Exact-head CI pending. This closes only the s 10(1)(a) court-definition use; opposition, merits, notices and other s 10 court uses remain distinct.


## Exact-head verification — 25 December 2026

The exact code head `d60f8d202eb93dc7b07eb5c04fd47b5ce7ceb818` passed full CI [51684261580](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51684261580), including the executable model inventory. This accepts the bounded s 10(1)(a) court-definition link; the rest of s 10 and the wider A5 audit remain open.
