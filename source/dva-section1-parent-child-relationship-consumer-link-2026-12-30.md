# DVA section 1 parent/parental-responsibility domestic-relationship consumer link

**Date:** 30 December 2026  
**Scope:** Act 116/1998 s 1(1), definitions of “child”, “complainant” and “domestic relationship”; DVA-only evidence and active Lean model.  
**Status:** accepted bounded consumer link; exact-head full CI [52651897426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52651897426) passed at code head `b4d7af62c233348d1cc2b619ae6d742c3cb3a3aa`, including DVA-only import boundary, whitespace, proof-hole scan, Lake resolution, full Lean build and executable model inventory.

## Statutory proposition

The DVA's domestic-relationship definition includes parties who are parents of a child or persons who have or had parental responsibility for that child, whether or not at the same time. The DVA's own definition of “child” is a person under 18. The relationship route therefore needs a common child identity, under-18 status, and the statutory parent/parental-responsibility relationship evidence for both parties.

The existing base predicate in `DVAActOnly/Relationships.lean` selected the parent/parental-responsibility route but its evidence field was a free-standing proposition. The enriched `DVASection1ParentChildRelationshipEvidence` already recorded the child identity, age, both parties' child references and both parental-responsibility propositions. This increment joins that enriched record to the same relationship evidence used by the DVA direct-complainant predicate.

## Implementation

Added `DVAActOnly/ParentChildRelationshipComplainantLink.lean` and imported it into `DomesticViolenceActCore.lean`.

`DVASection1ParentChildComplainantRelationshipLinked` requires:
1. the direct complainant facts to qualify under the DVA s 1 complainant predicate;
2. the enriched parent-child evidence to refer to exactly the same domestic-relationship record; and
3. the enriched parent-child predicate to qualify, including under-18 status, same-child identity for both parties, and both parties' parent/parental-responsibility evidence.

The bridge does not import external parental-responsibility law or add an external custody/guardianship test.

## Regression coverage

A positive example exercises the same relationship and child across both party records. Negative examples reject:
- different child identities for the complainant and respondent;
- an individual aged 18;
- absence of the complainant's parent/parental-responsibility link;
- absence of the respondent's parent/parental-responsibility link; and
- a parent-child relationship record detached from the direct complainant's relationship record.

Projection theorems expose the same relationship record, the under-18/common-child conditions and both party-specific parental links.

## Acceptance boundary

Exact-head full CI [52651897426](https://github.com/zharia/legal-za-domestic-violence-act/actions/runs/52651897426) passed. This bounded increment is accepted. This closes only the identified s 1 parent-child relationship consumer link; it does not close the child definition's remaining consumer audit, A5 or Stage 1.
