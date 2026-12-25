# Section 18B(2)(e) — registered SAPS-member duty coverage

**Date:** 25 December 2026  
**Source:** DVA s 18B(2)(e), inserted by Domestic Violence Amendment Act 14 of 2021, s 24; current Whole-Act statutory rule catalogue in `DomesticViolence/WholeAct.lean`.

## Formalisation

Public education now carries a separate list of the SAPS-member duty anchors currently registered in the Whole-Act catalogue. The derived register currently contains six duty anchors:

- s 2(a)–(c);
- s 3A(2);
- s 4A(7), (10);
- s 8(4);
- s 8(5)–(6); and
- s 9(2)–(3).

The public-education completeness predicate requires exact equality with this current register. The separate generic SAPS-obligations proposition remains in place. The functionary duty list and its section 2A(2) decomposition remain separate.

## Regression coverage

- Positive: the complete current register is accepted.
- Negative: omission of the s 9(2)–(3) duty anchor.
- Negative: duplication of the s 8(5)–(6) anchor cannot compensate for the omitted s 9(2)–(3) anchor.

## Boundary

This is register-relative coverage. The Whole-Act catalogue itself states that it is not yet an exhaustive semantic inventory of every operative paragraph. The six anchors are therefore not represented as a conclusive list of all SAPS obligations under the Act. A5 catalogue completeness and independent source reconciliation remain open.

## Verification

**Accepted:** exact-head full CI passed in [run 51701502455](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51701502455) for code head `b411ce4b8a91927aa9070852107365b5c223d246`.