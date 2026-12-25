# Section 18B(2)(e) — registered functionary-obligation coverage

**Date:** 25 December 2026  
**Source:** DVA s 18B(2)(e); current Whole-Act rule register in `DomesticViolence/WholeAct.lean`.

## Formalisation

The public-education model now carries the anchors of all functionary-duty rules currently registered in `wholeActRules`. The list is derived from rows whose actor is `functionary` and whose legal force is `duty`. The current register contains the s 2A(2) functionary duty.

`Section18BFunctionaryObligationCoverageComplete` requires the education inventory to match the registered anchor list. This prevents the current registered duty from being silently omitted or substituted.

## Critical boundary

The Whole-Act module explicitly states that its descriptive rule catalogue is not yet an exhaustive semantic inventory of every operative paragraph. Accordingly:
- this increment proves coverage of the current register only;
- the broader `relevantFunctionaryObligationsExplained` proposition remains a separate requirement;
- the model does not claim that the current one-row register exhausts every functionary obligation in the Act.

As the Whole-Act catalogue is expanded, this derived anchor list and its regression theorem change with it. The outstanding A5/Whole-Act completeness audit remains open.

## Regression coverage

- Positive: the current registered s 2A(2) duty is included.
- Negative: omission of all registered anchors.
- Negative: substitution with an unregistered anchor.

## Verification

Exact-head full CI pending.