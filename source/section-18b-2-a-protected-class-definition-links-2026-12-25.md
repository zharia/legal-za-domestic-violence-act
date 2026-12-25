# Section 18B(2)(a) — child, disability and older-person class links

**Date:** 25 December 2026  
**Source:** Domestic Violence Amendment Act 14 of 2021, s 24, GG 45824, printed folios 58–60; section 18B commenced 14 April 2023 under Proclamation R.117, GG 48419. Section 1 definitions are in the principal Act; older-person status is imported from the Older Persons Act.

## Formalisation

The disability-service class was already linked to the DVA section 1 disability predicate. This increment completes the other two class-level links:

- Child-service class: linked to `IsChild`, preserving the Act's under-18 definition.
- Older-person service class: linked to `OlderPersonStatus.qualifiesUnderOlderPersonsAct`, preserving the external statutory qualification without inventing a DVA age threshold.

Both are class predicates. The aggregate directive obligation does not require an individual child's age record or an individual older-person record as evidence of the class itself. The link merely ensures that the class named in the directive has the same legal boundary as the relevant definition.

## Regression coverage

- Positive child class equivalence.
- Negative exclusion of an adult from the child class.
- Positive older-person class equivalence using the imported status.
- Negative exclusion of a non-qualifying older-person status.

The existing disability link remains unchanged. No age threshold is invented for the Older Persons Act.

## Verification

**Status:** Accepted; exact-head full CI passed in [run 51696985632](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/51696985632) for code head `124906331aae8d7ba9992e2ab55a1a36974e0378`.

## Verification fixture declaration-order correction — 25 December 2026

The first child/older-person class-link inventory attempt found that both new link fixtures referenced section18bTestOperationalContent before its declaration. Each class-link fixture now supplies its own explicit vulnerable-service record, avoiding a forward reference while retaining the same six positive class/service conditions. Exact-head CI pending.
