# Section 17(1)(a) — link contravention to the issued section 7 order term

**Date:** 25 December 2026  
**DVA anchors:** s 17(1)(a), read with s 7(1)–(2) and the issued protection order.  
**Primary source:** Act 116 of 1998 as amended by Act 14 of 2021; section-level source collation and B1 source-unit ledger. The offence provision incorporates contravention of a prohibition, condition, obligation or order under s 7.

## Gap

The existing `Section17Subsection1Facts` represented the s 17(1)(a) offence as an abstract Boolean asserting contravention of a s 7 order term. It did not require that the term had actually been included in an issued protection order, nor bind the alleged breach to the same order, term or respondent.

## Implementation

Added `Section17Section7OrderBreachLink` and `Section17Section7OrderBreachLinkedOffenceCommitted` in `DomesticViolence/Offences.lean`.

The composed predicate requires:
- the selected offence constructor to be s 17(1)(a);
- the underlying s 17 offence predicate;
- an issued protection order;
- the alleged term to be included in that order;
- the order and breach event to identify the same protection order;
- the order and breach event to identify the same term;
- the alleged breaching respondent to match the respondent named in the s 7 prohibition facts; and
- an asserted contravention of that order term; and\n- the modeled section 7 prohibition term satisfies the existing `Section7ProhibitionPermitted` condition (including the best-interests condition for shared-residence exclusions).

This is a linkage layer over the existing order-term model; it does not decide criminal fault, admissibility, proof beyond reasonable doubt, or the interpretation of any particular order term. It does not import extra elements into paragraphs (b)–(d) of s 17(1).

## Regressions

Positive issued-order/same-term/same-respondent case. Negative cases reject an unissued order, a different protection order, a different term, a different respondent and an offence constructor other than s 17(1)(a).

## Verification

Code head: `046e69a6b1ffe06f2b80e4a6b2f92bbb541e97ac`. Exact-head CI pending. The initial theorem-projection correction and subsequent s 7 term-validity refinement are both included in this head. This closes only the identified s 17(1)(a) linkage gap; full order-term semantics, criminal proof and independent legal review remain open.


## Exact-head verification — accepted bounded increment

Latest code head `046e69a6b1ffe06f2b80e4a6b2f92bbb541e97ac` passed exact-head full CI [51687213879](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51687213879), including whitespace validation, proof-hole scan, Lake workspace resolution, full Lean build and executable model inventory. This accepts only the s 17(1)(a) issued-order/term/respondent linkage and modeled s 7 prohibition validity gate.
