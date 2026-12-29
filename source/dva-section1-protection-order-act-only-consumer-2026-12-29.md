# DVA section 1 protection order — Act-only context-sensitive consumer link

**Date:** 29 December 2026  
**DVA anchors:** s 1(1), definition of “protection order”; ss 5(2), 6 and 8(1).  
**Primary source:** Act 116 of 1998 s 1; Act 14 of 2021 s 2, GG 45824, printed p. 14; s 14, printed pp. 48–50. Exact wording is collated in source/section-1-protection-order-definition-exact-collation.md and source/section-8-exact-gazette-collation.md.

## Source-first semantic rule

A protection order is an order issued under s 5 or s 6. An interim order issued under s 5 is included in the general use of “protection order”, but is excluded where s 6 uses that term. The source of the order and the statutory context of use are therefore both material.

## DVA-only formalisation

Added DVAActOnly/ProtectionOrder.lean and integrated it into DomesticViolenceActCore.lean.

The new predicate has two issue-source alternatives:
- section 5 interim order: qualifies in the general context, but not when the term is used in s 6;
- section 6 final order: qualifies, including in the s 6 context.

The s 6 definition link binds the same order identity, requires s 6 context and requires a final s 6 order. Positive and negative regressions cover general inclusion of an s 5 interim order, acceptance of an s 6 final order in s 6 context, rejection of an interim order in s 6 context, and order-identity continuity.

Section 8(1) is an explicit general-context consumer: the DVA-only warrant-authorisation facts now carry the definition facts, bind them to the same issued protection-order identity, require the definition to qualify outside s 6 context, and then apply the s 8 warrant-authorisation and conditional-suspension duties. Positive regressions exercise both s 5 interim and s 6 final orders; a negative regression rejects a substituted order identity.

Section 6(5) is an explicit s 6-context consumer: the final-order service duty now requires a DVA-only section 6 protection-order definition link, which binds the same order identity and requires a final s 6 order. All six service fixtures carry that link; the s 6 definition predicate rejects an interim s 5 order in this context.

The earlier DomesticViolence/ProtectionOrders.lean implementation is legacy mixed-scope code. The new link is DVA-only and is the one counted for this A5 closure.

## Boundaries

No real-world issuance, service, authenticity or legal effect is inferred from the correlation identity. No external court, warrant or procedure rules are imported. The s 8(1) duty remains conditional on an order actually being issued.

## Verification

Integrated code head: 57ff1569e67686396c5308ec471d36a40b525157. Exact-head full CI [52417886500](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52417886500) has passed the full Lean build and is running the executable model inventory. Not yet accepted.
